codeunit 52832 "YSKH Invoice Print Management"
{
    procedure ApplyItemFilter(var SalesLine: Record "YSKH Sales Line VinhTK";
                              ItemNoFilter: Text)
    var
        PreviousFilterGroup: Integer;
    begin
        if ItemNoFilter = '' then
            exit;

        PreviousFilterGroup := SalesLine.FilterGroup();
        SalesLine.FilterGroup(100);
        SalesLine.SetFilter("Item No.", ItemNoFilter);
        SalesLine.FilterGroup(PreviousFilterGroup);
    end;
}
