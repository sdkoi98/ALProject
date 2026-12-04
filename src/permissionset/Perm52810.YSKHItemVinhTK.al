permissionset 52810 "YSKH ITEM VINHTK"
{
    Assignable = true;
    Caption = 'YSKH Item VinhTK';
    Permissions = tabledata "YSKH Item VinhTK" = RIMD,
                  tabledata "Item Inventory History Check" = RI,
                  table "Item Inventory History Check" = X,
                  table "YSKH Item VinhTK" = X,
                  tabledata "YSKH Item Number VinhTK" = ri,
                  table "YSKH Item Number VinhTK" = X,
                  page "YSKH Item List VinhTK" = X,
                  page "YSKH Item Card VinhTK" = X,
                  codeunit "YSKH Item Management" = X,
                  codeunit "YSKH Amount Management" = X,
                  tabledata "YSKH Sales Header VinhTK" = RIMD,
                  tabledata "YSKH Sales Line VinhTK" = RIMD,
                  table "YSKH Sales Header VinhTK" = X,
                  table "YSKH Sales Line VinhTK" = X,
                  page "YSKH Sales Order List VinhTK" = X,
                  page "Enter Document No." = X,
                  page "YSKH Sales Order VinhTK" = X,
                  report "YSKH Sales Invoice Print" = X,
                  codeunit "YSKH Invoice Print Management" = X,
                  page "YSKH Sales Subform VinhTK" = X;
}
