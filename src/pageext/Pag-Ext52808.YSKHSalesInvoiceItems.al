pageextension 52808 "YSKH Sales Invoice Items" extends "Sales Invoice"
{
    layout
    {
        movefirst(FactBoxes; Control1901314507)
    }

    actions
    {
        addlast(Processing)
        {
            action(YSKHAddInvoiceItems)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Add Items';
                Image = NewItem;
                ToolTip = 'Choose items from the item list and add them as new lines on this sales invoice.';
                AccessByPermission = tabledata "Sales Line" = I;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                    SalesLine: Record "Sales Line";
                    ItemList: Page "Item List";
                    SelectionFilter: Text;
                begin
                    if not CurrPage.Editable() then
                        Error(EditModeRequiredErr);
                    Rec.TestField(Status, Rec.Status::Open);
                    Rec.TestField("Sell-to Customer No.");

                    SelectionFilter := ItemList.SelectActiveItemsForSale();
                    if SelectionFilter = '' then
                        exit;

                    CurrPage.SaveRecord();
                    SalesHeader.LockTable();
                    SalesHeader.Get(Rec."Document Type", Rec."No.");
                    SalesHeader.TestField(Status, SalesHeader.Status::Open);
                    if not SalesHeader.SalesLinesEditable() then
                        Error(SalesLinesNotEditableErr);

                    SalesLine.LockTable();
                    SalesLine."Document Type" := SalesHeader."Document Type";
                    SalesLine."Document No." := SalesHeader."No.";
                    SalesLine.AddItems(SelectionFilter);

                    CurrPage.SalesLines.Page.ForceTotalsCalculation();
                    CurrPage.Update(false);
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref(YSKHAddInvoiceItemsPromoted; YSKHAddInvoiceItems)
            {
            }
        }
    }

    var
        EditModeRequiredErr: Label 'Switch to Edit mode before adding items to the invoice.';
        SalesLinesNotEditableErr: Label 'The lines on this sales invoice cannot be edited.';
}
