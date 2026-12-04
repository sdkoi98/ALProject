table 52820 "YSKH Sales Header VinhTK"
{
    Caption = 'YSKH Sales Header VinhTK';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'Order No.';
            NotBlank = true;
        }
        field(2; "Order Date"; Date)
        {
            Caption = 'Order Date';
            trigger OnValidate()
            begin
                TestField("Order Date");
            end;
        }
        field(3; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            trigger OnValidate()
            var
                Customer: Record Customer;
            begin
                if "Customer No." = '' then begin
                    "Customer Name" := '';
                    exit;
                end;
                Customer.Get("Customer No.");
                "Customer Name" := Customer.Name;
            end;
        }
        field(4; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            Editable = false;
        }
        field(10; Amount; Decimal)
        {
            Caption = 'Amount Excluding VAT';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK".Amount where("Document No." = field("No.")));
        }
        field(11; "VAT Amount"; Decimal)
        {
            Caption = 'VAT Amount';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK"."VAT Amount" where("Document No." = field("No.")));
        }
        field(12; "Amount Including VAT"; Decimal)
        {
            Caption = 'Amount Including VAT';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK"."Amount Including VAT" where("Document No." = field("No.")));
        }
        field(13; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK"."Total Cost" where("Document No." = field("No.")));
        }
        field(14; "VAT Total Cost"; Decimal)
        {
            Caption = 'VAT Total Cost';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK"."VAT Total Cost" where("Document No." = field("No.")));
        }
        field(15; "Total Cost Including VAT"; Decimal)
        {
            Caption = 'Total Cost Including VAT';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("YSKH Sales Line VinhTK"."Total Cost Including VAT" where("Document No." = field("No.")));
        }
    }
    keys
    {
        key(PK; "No.") { Clustered = true; }
    }
    trigger OnInsert()
    begin
        TestField("No.");
        if "Order Date" = 0D then
            "Order Date" := WorkDate();
    end;

    trigger OnDelete()
    var
        SalesLine: Record "YSKH Sales Line VinhTK";
    begin
        SalesLine.SetRange("Document No.", "No.");
        SalesLine.DeleteAll(true);
    end;

    trigger OnRename()
    begin
        if not AllowDocumentNoIncrement then
            Error('The order number cannot be changed after the order is created.');
        TestField("No.");
    end;

    var
        AllowDocumentNoIncrement: Boolean;

    internal procedure RenameForDocumentNoIncrement(NewOrderNo: Code[20])
    begin
        AllowDocumentNoIncrement := true;
        Rec.Rename(NewOrderNo);
        AllowDocumentNoIncrement := false;
    end;
}
