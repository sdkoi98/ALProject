table 52802 "Item Inventory History Check"
{
    Caption = 'Item Inventory History Check';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "Item No."; Code[20])
        {
            TableRelation = Item."No.";
        }
        field(3; Inventory; Decimal)
        {
        }
        field(4; "In Stock"; Boolean)
        {
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
