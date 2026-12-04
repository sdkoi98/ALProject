pageextension 52802 "YSKH Item Card BT2" extends "YSKH Item Card VinhTK"
{
    layout
    {
        modify("Unit Cost")
        {
            Caption = 'Unit Cost Excluding VAT';
            trigger OnAfterValidate()
            begin
                CurrPage.Update(true);
            end;
        }
        addafter("Unit Cost")
        {
            field(UnitCostIncludingVAT; Round(Rec."Unit Cost" * (1 + Rec."VAT %" / 100), 0.01))
            {
                Caption = 'Unit Cost Including VAT';
                ApplicationArea = All;
                Editable = false;
                DecimalPlaces = 2 : 2;
                ToolTip = 'Specifies the cost for one unit including VAT, rounded to 0.01.';
            }
            field("Total Cost"; Rec."Total Cost")
            {
                Caption = 'Total Cost Including VAT';
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies quantity multiplied by unit cost, including the entered VAT percentage.';
            }
        }
        modify("Unit Price")
        {
            Caption = 'Unit Price Excluding VAT';
            trigger OnAfterValidate()
            begin
                CurrPage.Update(true);
            end;
        }
        addafter("Unit Price")
        {
            field(UnitPriceIncludingVAT; Round(Rec."Unit Price" * (1 + Rec."VAT %" / 100), 0.01))
            {
                Caption = 'Unit Price Including VAT';
                ApplicationArea = All;
                Editable = false;
                DecimalPlaces = 2 : 2;
                ToolTip = 'Specifies the price for one unit including VAT, rounded to 0.01.';
            }
        }
        addlast(General)
        {
            field(Quantity; Rec.Quantity)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the quantity used to calculate this item value; this is not posted inventory.';
                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
            field(Amount; Rec.Amount)
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the total value of the entered quantity including VAT.';
            }
            field(Brand; Rec.Brand)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Brand field.', Comment = '%';
            }
            field(Origin; Rec.Origin)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Origin field.', Comment = '%';
            }
            field(Barcode; Rec.Barcode)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Barcode field.', Comment = '%';
            }
            field(Weight; Rec.Weight)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Weight field.', Comment = '%';
            }
            field("VAT %"; Rec."VAT %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the VAT % field.', Comment = '%';
                trigger OnValidate()
                begin
                    CurrPage.Update(true);
                end;
            }
        }
    }
}
