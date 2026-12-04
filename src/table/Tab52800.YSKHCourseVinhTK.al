table 52800 "YSKH Course VinhTK"
{
    Caption = 'YSKH Course VinhTK';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Course Code"; Code[20])
        {
            Caption = 'Course Code';
            DataClassification = CustomerContent;
        }
        field(2; Name; Text[100])
        {
            Caption = 'Name';
            DataClassification = CustomerContent;
        }
        field(3; "Duration Hour"; Decimal)
        {
            Caption = 'Duration Hour';
            DataClassification = CustomerContent;
        }
        field(4; "In Active"; Boolean)
        {
            Caption = 'In Active';
            DataClassification = CustomerContent;
        }
        field(5; "Price"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Price';
            trigger OnValidate()
            var
                myInteger: Integer;
            begin
                Message('Price xRec is %1', xrec.Price);
                Message('Price Rec is %1', Rec.Price);
            end;
        }
        field(6; "Count Enrollment"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("YSKH Course VinhTK Enrollment" WHERE("Course Code" = field("Course Code")));
        }
        field(7; "Course Type"; Enum "YSKH VINHTK Course Type")
        {
            Caption = 'Course Type';
            DataClassification = CustomerContent;
        }

    }
    keys
    {
        key(PK; "Course Code")
        {
            Clustered = true;
        }
    }
    var
        a1: Integer;

    trigger OnInsert()
    var
        myInteger: Integer;
    begin
        Message('Price xRec is %1', xRec.Price);
        Message('Price rec is %1', rec.Price);

    end;

    trigger OnDelete()
    var
        myInt: Integer;
    begin
        a1 := 1;
    end;

    local procedure a12()
    var
        myInt: Integer;
    begin
        a121;
        a122;
    end;

    local procedure a121()
    var
        myInt: Integer;
    begin
        myInt += 1;
    end;

    local procedure a122()
    var
        myInt: Integer;
    begin
    end;

    local procedure a123()
    var
        myInt: Integer;
    begin
        Clear(a1);
        a1 += 1;
    end;
}
