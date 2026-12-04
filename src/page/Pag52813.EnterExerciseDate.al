page 52813 "Enter Exercise Date"
{
    ApplicationArea = All;
    Caption = 'Choose a Date';
    PageType = StandardDialog;

    layout
    {
        area(Content)
        {
            field(InputDate; InputDate)
            {
                ApplicationArea = All;
                Caption = 'Input Date';
                ToolTip = 'Specifies the date to split into day,month and year';
            }

        }
    }
    var
        InputDate: Date;

    procedure GetInputDate(): Date
    begin
        exit(InputDate)
    end;
}
