page 52803 "YSKH Course Card VinhTK"
{
    ApplicationArea = All;
    Caption = 'YSKH Course Card VinhTK';
    PageType = Card;
    SourceTable = "YSKH Course VinhTK";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Course Code"; Rec."Course Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field("Duration Hour"; Rec."Duration Hour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Duration Hour field.', Comment = '%';
                }
                field("In Active"; Rec."In Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the In Active field.', Comment = '%';
                }
                field(Price; Rec.Price)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Price field.', Comment = '%';
                }
                field("Type of Course"; Rec."Course Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type of Course field.', Comment = '%';
                }
            }
            part(Enrollments; "YSKH Course ListPart VinhTK ")
            {
                SubPageLink = "Course Code" = field("Course Code");
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action(ShowEnrollments)
            {
                ApplicationArea = All;
                Image = AbsenceCalendar;
                trigger OnAction()
                begin
                    Message('Course A');
                end;
            }
        }
    }
}
