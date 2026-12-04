table 52812 "YSKH Item Number VinhTK"
{
    Caption = 'YSKH Item Number VinhTK';
    DataClassification = SystemMetadata;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
    }
    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
    }
}
