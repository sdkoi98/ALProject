page 52806 "YSKH Sales Order List VinhTK"
{
    Caption = 'YSKH Sales Order List VinhTK';
    PageType = List;
    SourceTable = "YSKH Sales Header VinhTK";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "YSKH Sales Order VinhTK";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Orders)
            {
                field("No."; Rec."No.") { }
                field("Order Date"; Rec."Order Date") { }
                field("Customer No."; Rec."Customer No.") { }
                field("Customer Name"; Rec."Customer Name") { }
                field(Amount; Rec.Amount) { }
                field("VAT Amount"; Rec."VAT Amount") { }
                field("Amount Including VAT"; Rec."Amount Including VAT") { }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(TestSystemFunctions)
            {
                ApplicationArea = All;
                Caption = 'Test System Functions';
                RunObject = codeunit "System Functions Demo";
            }
            action(TestTextListFunctions)
            {
                ApplicationArea = All;
                Caption = 'Test Text List Functions';

                trigger OnAction()
                var
                    Fruit: List of [Text];
                    SubList: List of [Text];
                    OriginalIndexOfOrange: Integer;
                    ResultMsg: Label 'OriginalIndexOfOrange: %1, SubList: %2, FinalList: %3';
                begin
                    Fruit.AddRange('Apple', 'Banana', 'Orange', 'Grape', 'Mango');
                    OriginalIndexOfOrange := Fruit.IndexOf('Orange');
                    Fruit.GetRange(2, 3, SubList);
                    Fruit.Reverse();
                    Fruit.RemoveRange(4, 2);

                    Message(ResultMsg, OriginalIndexOfOrange, JoinTextList(SubList), JoinTextList(Fruit));
                end;
            }
            action(TestListFunctions)
            {
                ApplicationArea = All;
                Caption = 'Test List Functions';

                trigger OnAction()
                var
                    Numbers: List of [Integer];
                    Number: Integer;
                    Contains20: Boolean;
                    ListText: Text;
                    Separator: Text;
                    ResultMsg: Label 'List: %1, Contains20: %2, Count: %3';
                begin
                    Numbers.Add(10);
                    Numbers.Add(20);
                    Numbers.Add(30);

                    Contains20 := Numbers.Contains(20);
                    Numbers.Insert(1, 15);
                    Numbers.RemoveAt(3);

                    foreach Number in Numbers do begin
                        ListText += Separator + Format(Number);
                        Separator := ',';
                    end;

                    Message(ResultMsg, ListText, Format(Contains20, 0, 9), Numbers.Count());
                end;
            }
            action(TestAbsoluteDifference)
            {
                ApplicationArea = All;
                Caption = 'Test Absolute Difference';

                trigger OnAction()
                var
                    DifferenceDialog: Page "Absolute Difference";
                begin
                    DifferenceDialog.RunModal();
                end;
            }
            action(TestCalculateDiscount)
            {
                ApplicationArea = All;
                Caption = 'Test Calculate Discount';

                trigger OnAction()
                var
                    DiscountDialog: Page "Discount Calculator";
                begin
                    DiscountDialog.RunModal();
                end;
            }
            action(TestDate2DMY)
            {
                ApplicationArea = All;
                Caption = 'Test Date2DMY';
                trigger OnAction()
                var
                    DateDialog: Page "Enter Exercise Date";
                    SelectedDate: Date;
                    DateRequiredErr: Label 'Please select a date';
                    DatePartsMsg: Label 'Date: %1, Month: %2, Year: %3';
                begin
                    if DateDialog.RunModal() <> Action::Ok then
                        exit;

                    SelectedDate := DateDialog.GetInputDate();
                    if SelectedDate = 0D then
                        Error(DateRequiredErr);

                    Message(
                        DatePartsMsg,
                        Date2DMY(SelectedDate, 1),
                        Date2DMY(SelectedDate, 2),
                        Date2DMY(SelectedDate, 3)

                    );

                end;

            }
            action(TestIncrementDocumentNo)
            {
                ApplicationArea = All;
                Caption = 'Increment Document No.';

                trigger OnAction()
                var
                    DocumentNoDialog: Page "Enter Document No.";
                    NewDocumentNo: Text;
                    NewOrderNo: Code[20];
                    OldOrderNo: Code[20];
                    ConfirmRenameQst: Label 'Change order number from %1 to %2?';
                    DocumentNoTooLongErr: Label 'The new order number cannot exceed %1 characters.';
                    OrderRenamedMsg: Label 'Order number changed from %1 to %2.';
                begin
                    Rec.TestField("No.");
                    OldOrderNo := Rec."No.";
                    DocumentNoDialog.SetDocumentNo(OldOrderNo);
                    if DocumentNoDialog.RunModal() <> Action::OK then
                        exit;

                    NewDocumentNo := IncrementDocumentNo(DocumentNoDialog.GetDocumentNo());
                    if StrLen(NewDocumentNo) > MaxStrLen(NewOrderNo) then
                        Error(DocumentNoTooLongErr, MaxStrLen(NewOrderNo));
                    NewOrderNo := NewDocumentNo;
                    if NewOrderNo = OldOrderNo then
                        exit;

                    if not Confirm(ConfirmRenameQst, false, OldOrderNo, NewOrderNo) then
                        exit;

                    Rec.RenameForDocumentNoIncrement(NewOrderNo);
                    CurrPage.Update(false);
                    Message(OrderRenamedMsg, OldOrderNo, NewOrderNo);
                end;
            }
        }
    }
    local procedure IncrementDocumentNo(DocumentNo: Text): Text
    var
        Parts: List of [Text];
        Prefix: Text;
        NumberPart: Text;
        InvalidFormatErr: Label 'Document number %1 must have a format like INV-0097.';
    begin
        Parts := DocumentNo.Split('-');
        if Parts.Count() <> 2 then
            Error(InvalidFormatErr, DocumentNo);

        Prefix := Parts.Get(1);
        NumberPart := Parts.Get(2);

        if (Prefix = '') or (NumberPart = '') or
           (DelChr(NumberPart, '=', '0123456789') <> '') then
            Error(InvalidFormatErr, DocumentNo);

        exit(Prefix + '-' + IncStr(NumberPart))
    end;

    local procedure JoinTextList(Values: List of [Text]): Text
    var
        Value: Text;
        Result: Text;
        Separator: Text;
    begin
        foreach Value in Values do begin
            Result += Separator + Value;
            Separator := ',';
        end;
        exit(Result);
    end;
}
