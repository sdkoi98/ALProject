page 52815 "Absolute Difference"
{
    ApplicationArea = All;
    Caption = 'Absolute Difference';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(InputA; InputA)
            {
                ApplicationArea = All;
                Caption = 'A';
                ToolTip = 'Specifies the first number.';
            }
        }
    }
    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = Action::OK then
            ShowAbsoluteDifference(InputA);
        exit(true);

    end;

    var
        inputA: Integer;

    local procedure ShowAbsoluteDifference(A: Integer)
    var
        B: Integer;
        Difference: BigInteger;
        DifferenceMsg: Label ' The difference between %1 and %2 and %3';
    begin
        B := Random(100);
        Difference := A;
        Difference := Abs(Difference - B);
        Message(DifferenceMsg, A, B, Difference);
    end;
}
