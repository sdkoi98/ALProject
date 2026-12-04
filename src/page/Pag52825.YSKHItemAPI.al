page 52825 "YSKH Item API"
{
    PageType = API;
    APIPublisher = 'yskh';
    APIGroup = 'training';
    APIVersion = 'v1.0';
    EntityName = 'item';
    EntitySetName = 'items';
    SourceTable = "YSKH Item VinhTK";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    Extensible = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.SystemId)
                {
                    Caption = 'ID';
                    Editable = false;
                }
                field(number; Rec."No.")
                {
                    Caption = 'No.';
                    Editable = false;
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(unitOfMeasure; Rec."Unit of Measure")
                {
                    Caption = 'Unit of Measure';
                }
                field(quantity; Rec.Quantity)
                {
                    Caption = 'Quantity';
                }
                field(unitPrice; Rec."Unit Price")
                {
                    Caption = 'Unit Price';
                }
                field(unitCost; Rec."Unit Cost")
                {
                    Caption = 'Unit Cost';
                }
                field(vatPercent; Rec."VAT %")
                {
                    Caption = 'VAT %';
                }
                field(blocked; Rec.Blocked)
                {
                    Caption = 'Blocked';
                }
            }
        }
    }
    trigger OnDeleteRecord(): Boolean
    var
        SalesLine: Record "YSKH Sales Line VinhTK";
        ItemInUseErr: Label 'Item %1 cannot be deleted because it is used on a sales order.';
    begin
        SalesLine.SetRange("Item No.", Rec."No.");
        if not SalesLine.IsEmpty() then
            Error(ItemInUseErr, Rec."No.");

        exit(true);
    end;

}
