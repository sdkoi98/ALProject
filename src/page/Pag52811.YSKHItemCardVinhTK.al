page 52811 "YSKH Item Card VinhTK"
{
    Caption = 'YSKH Item Card VinhTK';
    PageType = Card;
    SourceTable = "YSKH Item VinhTK";
    DelayedInsert = true;
    ApplicationArea = All;
    DataCaptionFields = "No.", Name;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the item number assigned automatically when the item is saved.';
                }
                field(Name; Rec.Name) { ToolTip = 'Specifies the item name.'; }
                field(Description; Rec.Description) { ToolTip = 'Specifies the item description.'; }
                field("Unit of Measure"; Rec."Unit of Measure") { ToolTip = 'Specifies the unit, for example PCS or BOX.'; }
                field("Unit Price"; Rec."Unit Price") { ToolTip = 'Specifies the selling price per unit.'; }
                field("Unit Cost"; Rec."Unit Cost") { ToolTip = 'Specifies the cost per unit.'; }
                field(Blocked; Rec.Blocked) { ToolTip = 'Specifies whether the item is marked as blocked.'; }
            }
        }
    }
}
