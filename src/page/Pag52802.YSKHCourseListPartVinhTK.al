page 52802 "YSKH Course ListPart VinhTK "
{
    ApplicationArea = All;
    Caption = 'YSKH Course ListPart VinhTK ';
    PageType = ListPart;
    SourceTable = "YSKH Course VinhTK Enrollment";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the automatically assigned entry number.';
                }
                field("Course Code"; Rec."Course Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Course Code field.', Comment = '%';
                }
                field("Student Name"; Rec."Student Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Student Name field.', Comment = '%';
                }
                field("Count Enrollment"; Rec."Count Enrollment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Count Enrollment field.', Comment = '%';
                }
            }
        }
    }
}
