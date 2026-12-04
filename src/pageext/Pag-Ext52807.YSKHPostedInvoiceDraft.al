pageextension 52807 "YSKH Posted Invoice Draft" extends "Posted Sales Invoice"
{
    actions
    {
        addlast(Processing)
        {
            action(YSKHCreateDraftInvoice)
            {
                ApplicationArea = All;
                Caption = 'Create Draft Invoice';
                Image = CopyDocument;
                ToolTip = 'Copy this posted invoice to a new sales invoice where you can add or remove lines.';
                AccessByPermission = tabledata "Sales Header" = I;

                trigger OnAction()
                var
                    DraftInvoice: Record "Sales Header";
                    SalesSetup: Record "Sales & Receivables Setup";
                    CopyDocumentMgt: Codeunit "Copy Document Mgt.";
                    DraftInvoicePage: Page "Sales Invoice";
                begin
                    Rec.TestField("No.");
                    SalesSetup.Get();

                    DraftInvoice."Document Type" := DraftInvoice."Document Type"::Invoice;
                    DraftInvoice.Insert(true);

                    CopyDocumentMgt.SetProperties(true, true, false, false, false, SalesSetup."Exact Cost Reversing Mandatory", false);
                    CopyDocumentMgt.CopySalesDoc("Sales Document Type From"::"Posted Invoice", Rec."No.", DraftInvoice);
                    DraftInvoice.Get(DraftInvoice."Document Type", DraftInvoice."No.");

                    DraftInvoicePage.SetRecord(DraftInvoice);
                    DraftInvoicePage.Editable(true);
                    DraftInvoicePage.Run();
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(YSKHCreateDraftInvoicePromoted; YSKHCreateDraftInvoice)
            {
            }
        }
    }
}
