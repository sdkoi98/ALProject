page 52810 "YSKH Item List VinhTK"
{
    Caption = 'YSKH Item List VinhTK';
    PageType = List;
    SourceTable = "YSKH Item VinhTK";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "YSKH Item Card VinhTK";
    Editable = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the automatically assigned item number.';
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
    actions
    {
        area(Processing)
        {
            action(DeleteSelected)
            {
                Caption = 'Delete Selected Items';
                ApplicationArea = All;
                Image = Delete;
                ToolTip = 'Deletes only the selected items after confirmation.';
                trigger OnAction()
                var
                    SelectedItems: Record "YSKH Item VinhTK";
                    ItemManagement: Codeunit "YSKH Item Management";
                begin
                    CurrPage.SetSelectionFilter(SelectedItems);
                    if ItemManagement.DeleteSelectedItems(SelectedItems) then
                        CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            actionref(DeleteSelectedPromoted; DeleteSelected) { }
        }
    }
}
