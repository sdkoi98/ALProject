codeunit 52831 "YSKH Amount Management"
{
    procedure CalculateAmounts(Quantity: Decimal; UnitValue: Decimal;
                               VATPercent: Decimal; var NetAmount: Decimal;
                               var VATAmount: Decimal; var GrossAmount: Decimal)
    begin
        NetAmount := Round(Quantity * UnitValue, 0.01);
        VATAmount := Round(NetAmount * VATPercent / 100, 0.01);
        GrossAmount := NetAmount + VATAmount;
    end;

    procedure ItemTotal(Item: Record "YSKH Item VinhTK";
                        Basis: Enum "YSKH Item Value Basis"): Decimal
    var
        UnitValue: Decimal;
        NetAmount: Decimal;
        VATAmount: Decimal;
        GrossAmount: Decimal;
    begin
        case Basis of
            Basis::"Unit Price":
                UnitValue := Item."Unit Price";
            Basis::"Unit Cost":
                UnitValue := Item."Unit Cost";
        end;

        CalculateAmounts(Item.Quantity, UnitValue, Item."VAT %",
                         NetAmount, VATAmount, GrossAmount);
        exit(GrossAmount);
    end;
}
