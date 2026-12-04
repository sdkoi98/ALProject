codeunit 52800 "System Functions Demo"
{
    trigger OnRun()
    begin
        MyInt := 100;
        MyDecimal := 123.45;
        MyText := '250';
        MyDate := DMY2Date(1, 11, 2025);

        if not Evaluate(MyInt, MyText) then
            Error('Cannot convert "%1" to an integer.', MyText);
        Message(
            'MyInt:%1,MyDecimal:%2,MyText:%3', MyInt, Format(MyDecimal, 0, '<Precision,2:2><Standard Format,2>'), Format(MyDate, 0, '<Day,2>/<Month,2>/<Year4>'));
        Clear(MyText);
        Message('After Clear: MyText = "%1"', MyText);

        ClearAll();
        Message('After ClearAll: MyInt = %1, MyDecimal = %2, MyDate = "%3"', MyInt, MyDecimal, MyDate);
    end;

    var
        MyInt: Integer;
        MyDecimal: Decimal;
        MyText: Text;
        MyDate: Date;
}
