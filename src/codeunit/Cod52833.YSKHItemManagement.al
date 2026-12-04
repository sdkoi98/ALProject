codeunit 52833 "YSKH Item Management"
{
    Access = Internal;

    procedure DeleteSelectedItems(var SelectedItems: Record "YSKH Item VinhTK"): Boolean
    var
        SelectedItemCount: Integer;
    begin
        SelectedItemCount := SelectedItems.Count();
        if SelectedItemCount = 0 then
            exit(false);

        if not Confirm(DeleteSelectedQst, false, SelectedItemCount) then
            exit(false);

        SelectedItems.DeleteAll(true);
        exit(true);
    end;

    var
        DeleteSelectedQst: Label 'Delete %1 selected item(s)?', Comment = '%1 = number of selected items';
}
