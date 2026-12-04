table 52821 "YSKH Sales Line VinhTK"
{
    Caption = 'YSKH Sales Line VinhTK';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "YSKH Sales Header VinhTK"."No.";
        }
        field(2; "Line No."; Integer) { Caption = 'Line No.'; }
        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = "YSKH Item VinhTK"."No." where(Blocked = const(false));
            trigger OnValidate()
            var
                Item: Record "YSKH Item VinhTK";
            begin
                if "Item No." = '' then begin
                    Description := '';
                    "Unit of Measure" := '';
                    "Unit Price" := 0;
                    "VAT %" := 0;
                    CalculateAmounts();
                    exit;
                end;
                Item.Get("Item No.");
                Item.TestField(Blocked, false);
                Description := Item.Name;
                "Unit of Measure" := Item."Unit of Measure";
                Validate("Unit Price", Item."Unit Price");
                Validate("VAT %", Item."VAT %");
            end;
        }
        field(4; Description; Text[250]) { Caption = 'Description'; }
        field(5; "Unit of Measure"; Code[10])
        {
            Caption = 'Unit of Measure';
            TableRelation = "Unit of Measure".Code;
        }
        field(6; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            InitValue = 1;
            trigger OnValidate()
            begin
                if Quantity <= 0 then
                    Error('Quantity must be greater than 0.');
                CalculateAmounts();
            end;
        }
        field(7; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                if "Unit Price" < 0 then
                    Error('Unit Price must be greater than or equal to 0.');
                CheckPriceAndVAT();
                CalculateAmounts();
            end;
        }
        field(9; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                if "Unit Cost" < 0 then
                    Error('Unit Cost must be greater than or equal to 0.');
                CheckPriceAndVAT();
                GetTotalCost();
            end;
        }


        field(8; "VAT %"; Decimal)
        {
            Caption = 'VAT %';
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                CheckPriceAndVAT();
                CalculateAmounts();
            end;
        }
        field(10; Amount; Decimal)
        {
            Caption = 'Amount Excluding VAT';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
        field(11; "VAT Amount"; Decimal)
        {
            Caption = 'VAT Amount';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
        field(12; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
        field(13; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
        field(15; "VAT Total Cost"; Decimal)
        {
            Caption = 'VAT Total Cost';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
        field(14; "Total Cost Including VAT"; Decimal)
        {
            Caption = 'Total Cost Including VAT';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
    }
    keys
    {
        key(PK; "Document No.", "Line No.")
        {
            Clustered = true;
            SumIndexFields = Amount, "VAT Amount", "Amount Including VAT";
        }
    }

    trigger OnInsert()
    begin
        CheckLine();
        CalculateAmounts();
    end;

    trigger OnModify()
    begin
        CheckLine();
        CalculateAmounts();
    end;

    trigger OnRename()
    begin
        Error('The order number and line number cannot be changed after the line is created.');
    end;

    local procedure CheckLine()
    var
        SalesHeader: Record "YSKH Sales Header VinhTK";
        Item: Record "YSKH Item VinhTK";
    begin
        TestField("Document No.");
        SalesHeader.Get("Document No.");
        if "Line No." <= 0 then
            Error('Line No. must be greater than 0.');
        TestField("Item No.");
        Item.Get("Item No.");
        Item.TestField(Blocked, false);
        if Quantity <= 0 then
            Error('Quantity must be greater than 0.');
        CheckPriceAndVAT();
    end;

    local procedure CheckPriceAndVAT()
    begin
        if "Unit Price" < 0 then
            Error('Unit Price must be greater than or equal to 0.');
        if ("VAT %" < 0) or ("VAT %" > 100) then
            Error('VAT must be between 0 and 100.');
    end;

    local procedure CalculateAmounts()
    var
        AmountMgt: Codeunit "YSKH Amount Management";
    begin
        // Exercise convention: prices exclude VAT; round amounts to 0.01.
        AmountMgt.CalculateAmounts(
            Quantity, "Unit Price", "VAT %", Amount, "VAT Amount", "Amount Including VAT");
    end;

    local procedure GetTotalCost()
    begin
        "Total Cost" := Round(Quantity * "Unit Cost", 0.01);
        "VAT Total Cost" := Round("Unit Cost" * "VAT %" / 100, 0.01);
        "Total Cost Including VAT" := "Total Cost" + "VAT Total Cost";
    end;

}

