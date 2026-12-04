page 52801 "YSKH Course VinhTK Enroll List"
{
    ApplicationArea = All;
    Caption = 'YSKH Course VinhTK Enroll List';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "YSKH Course VinhTK Enrollment";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Count Enrollment"; Rec."Count Enrollment")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Count Enrollment field.', Comment = '%';
                }
                field("Course Code"; Rec."Course Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Course Code field.', Comment = '%';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the automatically assigned entry number.';
                }
                field("Student Name"; Rec."Student Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Student Name field.', Comment = '%';
                }
            }
        }
    }
}
