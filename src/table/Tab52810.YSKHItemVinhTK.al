table 52810 "YSKH Item VinhTK"
{
    Caption = 'YSKH Item VinhTK';
    DataClassification = CustomerContent;
    Permissions = tabledata "YSKH Item Number VinhTK" = ri;
    LookupPageId = "YSKH Item List VinhTK";
    DrillDownPageId = "YSKH Item List VinhTK";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Item No.';
            // The number is assigned in OnInsert; allow an empty value on a new card.
            Editable = false;
        }
        field(2; Name; Text[100]) { Caption = 'Name'; }
        field(3; Description; Text[250]) { Caption = 'Description'; }
        field(4; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure".Code;
            ValidateTableRelation = true;
        }
        field(5; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                if "Unit Price" < 0 then
                    Error(NonNegativeErr, FieldCaption("Unit Price"));
            end;
        }
        field(6; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                if "Unit Cost" < 0 then
                    Error(NonNegativeErr, FieldCaption("Unit Cost"));
            end;
        }
        field(7; Blocked; Boolean) { Caption = 'Blocked'; }
    }
    keys
    {
        key(PK; "No.") { Clustered = true; }
    }
    trigger OnInsert()
    begin
        if "No." = '' then
            "No." := GetNextItemNo();
        TestField("No.");
    end;

    trigger OnRename()
    begin
        TestField("No.");
    end;

    local procedure GetNextItemNo(): Code[20]
    var
        ItemNumber: Record "YSKH Item Number VinhTK";
        ExistingItem: Record "YSKH Item VinhTK";
        NumberText: Text;
        NewNo: Code[20];
    begin
        repeat
            ItemNumber.Init();
            ItemNumber."Entry No." := 0;
            ItemNumber.Insert(true);
            NumberText := Format(ItemNumber."Entry No.", 0, 9);
            if StrLen(NumberText) < 6 then
                NumberText := PadStr('', 6 - StrLen(NumberText), '0') + NumberText;
            NewNo := CopyStr('ITEM' + NumberText, 1, MaxStrLen(NewNo));
        until not ExistingItem.Get(NewNo);
        exit(NewNo);
    end;

    var
        NonNegativeErr: Label '%1 must be greater than or equal to 0.', Comment = '%1 = field caption';
}
