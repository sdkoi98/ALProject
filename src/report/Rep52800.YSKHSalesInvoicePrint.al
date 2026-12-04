report 52800 "YSKH Sales Invoice Print"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'YSKH Sales Invoice Print';
    DefaultRenderingLayout = InvoiceLayout;

    dataset
    {
        dataitem(SalesOrder; "YSKH Sales Header VinhTK")
        {
            RequestFilterFields = "No.", "Order Date";
            PrintOnlyIfDetail = true;

            column(InvoiceNo; "No.") { }
            column(OrderDate; "Order Date") { }
            column(CustomerNo; "Customer No.") { }
            column(CustomerName; "Customer Name") { }

            dataitem(SalesLine; "YSKH Sales Line VinhTK")
            {
                DataItemLink = "Document No." = field("No.");

                column(LineNo; "Line No.") { }
                column(ItemNo; "Item No.") { }
                column(LineDescription; Description) { }
                column(UnitOfMeasureCode; "Unit of Measure") { }
                column(Quantity; Quantity) { }
                column(UnitPrice; "Unit Price") { }
                column(NetAmount; Amount) { }
                column(VatAmount; "VAT Amount") { }
                column(GrossAmount; "Amount Including VAT") { }

                trigger OnPreDataItem()
                var
                    InvoicePrintManagement: Codeunit "YSKH Invoice Print Management";
                begin
                    InvoicePrintManagement.ApplyItemFilter(SalesLine, ItemNoFilter);
                end;

                trigger OnAfterGetRecord()
                begin
                    if ("Item No." = '') and (Description = '') and ("Unit Price" = 0) and
                       (Amount = 0) and ("VAT Amount" = 0) and ("Amount Including VAT" = 0)
                    then begin
                        CurrReport.Skip();
                        exit;
                    end;
                    HasMatchingInvoiceLine := true;
                end;
            }

            trigger OnPreDataItem()
            var
                PreviousFilterGroup: Integer;
            begin
                PreviousFilterGroup := SalesOrder.FilterGroup();
                SalesOrder.FilterGroup(100);
                SalesOrder.SetFilter("No.", OrderNoFilter);
                case true of
                    (FromOrderDate <> 0D) and (ToOrderDate <> 0D):
                        SalesOrder.SetRange("Order Date", FromOrderDate, ToOrderDate);
                    FromOrderDate <> 0D:
                        SalesOrder.SetFilter("Order Date", '>=%1', FromOrderDate);
                    ToOrderDate <> 0D:
                        SalesOrder.SetFilter("Order Date", '<=%1', ToOrderDate);
                end;
                SalesOrder.FilterGroup(PreviousFilterGroup);
                if SalesOrder.IsEmpty() then
                    Error(NoMatchingOrdersErr);
            end;

            trigger OnPostDataItem()
            begin
                if HasMatchingInvoiceLine then
                    exit;
                if ItemNoFilter <> '' then
                    Error(NoMatchingInvoiceLinesErr, ItemNoFilter);
                Error(NoOrderLinesErr);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(OrderDates)
                {
                    Caption = 'Order Date';

                    field(FromOrderDate; FromOrderDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Order Date';
                        ToolTip = 'Specifies the first order date to include.';
                        trigger OnValidate()
                        begin
                            ValidateOrderDateRange();
                        end;
                    }
                    field(ToOrderDate; ToOrderDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Order Date';
                        ToolTip = 'Specifies the last order date to include.';
                        trigger OnValidate()
                        begin
                            ValidateOrderDateRange();
                        end;
                    }
                }
                group(DocumentFilters)
                {
                    Caption = 'Order and Item Filters';

                    field(OrderNoFilter; OrderNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Sales Order No.';
                        Lookup = true;
                        ToolTip = 'Use the lookup to add YSKH sales orders to the current filter. Clear the field to start over.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SelectedOrders: Record "YSKH Sales Header VinhTK";
                            OrderList: Page "YSKH Sales Order List VinhTK";
                            SelectedRecords: RecordRef;
                            SelectionFilterManagement: Codeunit SelectionFilterManagement;
                        begin
                            OrderList.LookupMode(true);
                            if OrderList.RunModal() <> Action::LookupOK then
                                exit(false);

                            OrderList.SetSelectionFilter(SelectedOrders);
                            SelectedOrders.SetCurrentKey("No.");
                            SelectedOrders.Ascending(true);
                            SelectedRecords.GetTable(SelectedOrders);
                            Text := AppendSelectionFilter(
                                Text, SelectionFilterManagement.GetSelectionFilter(SelectedRecords, SelectedOrders.FieldNo("No."), false));
                            exit(true);
                        end;
                    }

                    field(ItemNoFilter; ItemNoFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'Item No.';
                        Lookup = true;
                        ToolTip = 'Use the lookup to add YSKH items to the current filter. Clear the field to include all order lines.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SelectedItems: Record "YSKH Item VinhTK";
                            ItemList: Page "YSKH Item List VinhTK";
                            SelectedRecords: RecordRef;
                            SelectionFilterManagement: Codeunit SelectionFilterManagement;
                        begin
                            ItemList.LookupMode(true);
                            if ItemList.RunModal() <> Action::LookupOK then
                                exit(false);

                            ItemList.SetSelectionFilter(SelectedItems);
                            SelectedItems.SetCurrentKey("No.");
                            SelectedItems.Ascending(true);
                            SelectedRecords.GetTable(SelectedItems);
                            Text := AppendSelectionFilter(
                                Text, SelectionFilterManagement.GetSelectionFilter(SelectedRecords, SelectedItems.FieldNo("No."), false));
                            exit(true);
                        end;
                    }
                }
            }
        }
    }

    rendering
    {
        layout(InvoiceLayout)
        {
            Type = RDLC;
            LayoutFile = 'src/report/YSKHSalesInvoicePrint.rdlc';
            Caption = 'Sales Invoice Layout';
        }
    }
    local procedure AppendSelectionFilter(CurrentFilter: Text; SelectionFilter: Text): Text
    begin
        if (SelectionFilter = '') or (CurrentFilter = SelectionFilter) then
            exit(CurrentFilter);

        if CurrentFilter = '' then
            exit(SelectionFilter);

        exit(CurrentFilter + '|' + SelectionFilter);
    end;

    local procedure ValidateOrderDateRange()
    begin
        if (FromOrderDate <> 0D) and (ToOrderDate <> 0D) and (FromOrderDate > ToOrderDate) then
            Error(OrderDateRangeErr);
    end;

    trigger OnPreReport()
    begin
        HasMatchingInvoiceLine := false;
        ValidateOrderDateRange();
    end;

    var
        FromOrderDate: Date;
        ToOrderDate: Date;
        OrderNoFilter: Text;
        ItemNoFilter: Text;
        HasMatchingInvoiceLine: Boolean;
        OrderDateRangeErr: Label 'From Order Date must be on or before To Order Date.';
        NoMatchingOrdersErr: Label 'No YSKH sales orders match the order number and date filters.';
        NoOrderLinesErr: Label 'The selected YSKH sales orders have no lines to print.';
        NoMatchingInvoiceLinesErr: Label 'No YSKH sales order lines match item filter %1 within the selected order and date filters.', Comment = '%1 = item number filter';
}
