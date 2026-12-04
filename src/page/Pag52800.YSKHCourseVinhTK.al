page 52800 "YSKH Course VinhTK"
{
    ApplicationArea = All;
    Caption = 'YSKH Course VinhTK';
    PageType = List;
    CardPageId = "YSKH Course Card VinhTK";
    SourceTable = "YSKH Course VinhTK";
    Editable = false;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Course Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Code field.', Comment = '%';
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
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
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
        }
    }
}
