pageextension 52803 "YSKHItemListBT2" extends "YSKH Item List VinhTK"
{
    layout
    {
        modify("Unit Price")
        {
            Caption = 'Unit Price Excluding VAT';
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
        modify("Unit Cost")
        {
            Caption = 'Unit Cost Excluding VAT';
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
        }
        addlast(General)
        {
            field(Quantity; Rec.Quantity)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the quantity used to calculate this item value; this is not posted inventory.';
                trigger OnValidate()
                begin
                    CurrPage.Update(false);
                end;
            }
            field(Amount; Rec.Amount)
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the total value of the entered quantity including VAT.';
            }
            field("Total Cost"; Rec."Total Cost")
            {
                ApplicationArea = All;
                Editable = false;
                ToolTip = 'Specifies the total value of the entered quantity including VAT.';
            }
            field(Brand; Rec.Brand)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the item brand.';
            }
            field(Origin; Rec.Origin)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the item origin.';
            }
            field(Barcode; Rec.Barcode)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the item barcode.';
            }
            field(Weight; Rec.Weight)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the item weight.';
            }
            field("VAT %"; Rec."VAT %")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the default VAT percentage copied to new sales lines.';
            }

        }
    }
    actions
    {
        addlast(Processing)
        {
            action(OpenSalesOrders)
            {
                Caption = 'Sales Orders';
                ApplicationArea = All;
                Image = Order;
                RunObject = page "YSKH Sales Order List VinhTK";
                ToolTip = 'Opens sales orders to enter quantities and calculate order totals before and after VAT.';
            }
        }
        addlast(Promoted)
        {
            actionref(OpenSalesOrdersPromoted; OpenSalesOrders) { }
        }
    }
}
