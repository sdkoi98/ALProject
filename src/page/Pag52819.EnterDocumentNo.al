page 52819 "Enter Document No."
{
    PageType = StandardDialog;
    Caption = 'Increment Document No.';

    layout
    {
        area(Content)
        {
            field(DocumentNo; DocumentNo)
            {
                ApplicationArea = All;
                Caption = 'Document No. to Increment';
                ToolTip = 'Enter the starting number in a format like INV-0097.';
            }
        }
    }

    var
        DocumentNo: Text;

    procedure SetDocumentNo(StartingDocumentNo: Code[20])
    begin
        DocumentNo := StartingDocumentNo;
    end;

    procedure GetDocumentNo(): Text
    begin
        exit(DocumentNo);
    end;
}
