tableextension 52801 "YSKH Item BT2" extends "YSKH Item VinhTK"
{
    fields
    {
        field(52800; Brand; Text[50])
        {
            Caption = 'Brand';
            DataClassification = CustomerContent;
        }
        field(52801; Origin; Code[10])
        {
            Caption = 'Origin';
            DataClassification = CustomerContent;
        }
        field(52802; Barcode; Code[50])
        {
            Caption = 'Barcode';
            DataClassification = CustomerContent;
        }
        field(52803; Weight; Decimal)
        {
            Caption = 'Weight';
            DataClassification = CustomerContent;
            MinValue = 0;
        }
        field(52804; "VAT %"; Decimal)
        {
            Caption = 'VAT %';
            DataClassification = CustomerContent;
            MinValue = 0;
            MaxValue = 100;
            trigger OnValidate()
            begin
                if ("VAT %" < 0) or ("VAT %" > 100) then
                    Error('VAT must be between 0 and 100.');
                CalculateItemAmount();
            end;
        }
        field(52805; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            MinValue = 0;
            trigger OnValidate()
            begin
                CalculateItemAmount();
            end;
        }
        field(52807; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        modify("Unit Cost")
        {
            trigger OnAfterValidate()
            begin
                CalculateTotalCost();
            end;
        }
        field(52806; Amount; Decimal)
        {
            Caption = 'Amount Including VAT';
            DataClassification = CustomerContent;
            DecimalPlaces = 2 : 2;
            Editable = false;
        }
        modify("Unit Price")
        {
            trigger OnAfterValidate()
            begin
                CalculateItemAmount();
            end;
        }
    }

    trigger OnBeforeInsert()
    begin
        CalculateItemAmount();
    end;

    trigger OnBeforeModify()
    begin
        CalculateItemAmount();
    end;

    local procedure CalculateItemAmount()
    var
        AmountManagement: Codeunit "YSKH Amount Management";
    begin
        if Quantity < 0 then
            Error('Quantity must be greater than or equal to 0.');
        Amount := AmountManagement.ItemTotal(Rec, "YSKH Item Value Basis"::"Unit Price");
        CalculateTotalCost();
    end;

    local procedure CalculateTotalCost()
    var
        AmountManagement: Codeunit "YSKH Amount Management";
    begin
        if Quantity < 0 then
            Error('Quantity must be greater than or equal to 0.');
        "Total Cost" := AmountManagement.ItemTotal(Rec, "YSKH Item Value Basis"::"Unit Cost");
    end;
}

