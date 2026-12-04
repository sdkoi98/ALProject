pageextension 52809 "YSKH Invoice Line Item Lookup" extends "Sales Invoice Subform"
{
    layout
    {
        moveafter(Quantity; "Unit of Measure Code", "Unit Price", "Line Amount", "VAT Prod. Posting Group")
        modify("Unit Price")
        {
            BlankZero = false;
            Editable = (Rec.Type <> Rec.Type::" ") and (Rec."No." <> '');
            Enabled = (Rec.Type <> Rec.Type::" ") and (Rec."No." <> '');
        }
        modify("Line Amount")
        {
            Editable = (Rec.Type <> Rec.Type::" ") and (Rec."No." <> '');
            Enabled = (Rec.Type <> Rec.Type::" ") and (Rec."No." <> '');
        }
        modify("VAT Prod. Posting Group")
        {
            Enabled = (Rec.Type <> Rec.Type::" ") and (Rec."No." <> '');
            Visible = true;
        }
        addafter("VAT Prod. Posting Group")
        {
            field(YSKHVATPercent; Rec."VAT %")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT %';
                Editable = false;
                ToolTip = 'Shows the VAT rate calculated from the VAT business and product posting groups on this line.';
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        SalesHeader: Record "Sales Header";
    begin
        if not CurrPage.Editable() or (Rec.Type <> Rec.Type::" ") or (Rec."No." <> '') then
            exit;
        if not SalesHeader.Get(Rec."Document Type", Rec."Document No.") then
            exit;
        if SalesHeader.Status <> SalesHeader.Status::Open then
            exit;

        Rec.Type := Rec.Type::Item;
        UpdateEditableOnRow();
        UpdateTypeText();
    end;
}
