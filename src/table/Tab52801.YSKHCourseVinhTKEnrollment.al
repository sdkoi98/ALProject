table 52801 "YSKH Course VinhTK Enrollment"
{
    Caption = 'YSKH Course VinhTK Enrollment';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            Editable = false;
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                CheckEntryNo();
            end;

        }
        field(2; "Course Code"; Code[20])
        {
            Caption = 'Course Code';
            DataClassification = CustomerContent;
            TableRelation = "YSKH Course VinhTK"."Course Code";
        }
        field(3; "Student Name"; Text[100])
        {
            Caption = 'Student Name';
            DataClassification = CustomerContent;
        }
        field(4; "Count Enrollment"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("YSKH Course VinhTK Enrollment" WHERE("Course Code" = field("Course Code")));
        }

    }
    keys
    {
        key(PK; "Entry No.", "Course Code")
        {
            Clustered = true;
        }
        key(CourseCode; "Course Code")
        {
        }
    }

    trigger OnRename()
    begin
        CheckEntryNo();
    end;

    local procedure CheckEntryNo()
    begin
        if "Entry No." <= 0 then
            Error(EntryNoMustBePositiveErr);
    end;

    var
        EntryNoMustBePositiveErr: Label 'Entry No. must be greater than 0.';
}
