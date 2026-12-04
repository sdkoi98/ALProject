page 52814 "Discount Calculator"
{
    ApplicationArea = All;
    Caption = 'Discount Calculator';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(Amount; Amount)
            {
                ApplicationArea = All;
                Caption = 'Amount';
                ToolTip = 'Specifies the amount before discount.';
            }
            field(DiscountPercent; DiscountPercent)
            {
                ApplicationArea = All;
                Caption = 'Discount %';
                ToolTip = 'Specifies a whole percentage from 0 to 100.';
            }
        }
    }

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        RemainingAmount: Decimal;
        RemainingAmountMsg: Label 'Amount after discount: %1';
    begin
        if CloseAction = Action::OK then begin
            RemainingAmount := CalculateDiscountedAmount(Amount, DiscountPercent);
            Message(RemainingAmountMsg, RemainingAmount);
        end;

        exit(true);
    end;

    var
        Amount: Decimal;
        DiscountPercent: Integer;

    local procedure CalculateDiscountedAmount(Amount: Decimal; DiscountPercent: Integer): Decimal
    var
        RemainingAmount: Decimal;
        InvalidDiscountErr: Label 'Discount percent must be between 0 and 100.';
    begin
        if (DiscountPercent < 0) or (DiscountPercent > 100) then
            Error(InvalidDiscountErr);

        RemainingAmount := Amount - (Amount * DiscountPercent / 100);
        exit(Round(RemainingAmount, 0.01, '='));
    end;
}
