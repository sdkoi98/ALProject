page 52805 "YSKH Sales Order VinhTK"
{
    Caption = 'YSKH Sales Order VinhTK';
    PageType = Document;
    SourceTable = "YSKH Sales Header VinhTK";
    ApplicationArea = All;
    DataCaptionFields = "No.", "Customer Name";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.") { }
                field("Order Date"; Rec."Order Date") { }

                field("Customer No."; Rec."Customer No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    Editable = false;
                }
            }

            part(Lines; "YSKH Sales Subform VinhTK")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }

            group(Totals)
            {
                Caption = 'Totals';

                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("VAT Amount"; Rec."VAT Amount")
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(PrintYSKHInvoice)
            {
                Caption = 'Print YSKH Invoice';
                Image = Print;
                ApplicationArea = All;
                ToolTip = 'Opens the invoice report for this YSKH sales order.';

                trigger OnAction()
                var
                    OrderToPrint: Record "YSKH Sales Header VinhTK";
                    SalesInvoicePrint: Report "YSKH Sales Invoice Print";
                begin
                    CurrPage.SaveRecord();
                    Rec.TestField("No.");
                    OrderToPrint.SetRange("No.", Rec."No.");
                    SalesInvoicePrint.SetTableView(OrderToPrint);
                    SalesInvoicePrint.RunModal();
                end;
            }

            action(RefreshTotals)
            {
                Caption = 'Refresh Totals';
                Image = Refresh;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    CurrPage.Update();
                end;
            }
        }
        area(Promoted)
        {
            actionref(PrintYSKHInvoicePromoted; PrintYSKHInvoice) { }
        }
    }
}
