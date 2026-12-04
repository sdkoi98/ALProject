permissionset 52812 "YSKH TRAINING API"
{
    Assignable = true;
    Caption = 'YSKH Training API';

    Permissions = page "YSKH Item API" = X,
                  page "YSKH Sales Order API" = X,
                  page "YSKH Sales Order Line API" = X,
                  codeunit "YSKH Amount Management" = X,
                  tabledata "YSKH Item VinhTK" = RIMD,
                  tabledata "YSKH Sales Header VinhTK" = RI,
                  tabledata "YSKH Sales Line VinhTK" = RI,
                  tabledata Customer = R,
                  tabledata "Unit of Measure" = R;
}
