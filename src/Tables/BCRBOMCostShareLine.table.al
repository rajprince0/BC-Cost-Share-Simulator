table 60550 "BCR BOM Cost Share Line"
{
    Caption = 'Update BOM Cost Shares';
    DataCaptionFields = "Item No.", Description;
    LookupPageID = "BCR BOM Cost Share Line";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            dataClassification = ToBeClassified;
            Editable = false;
        }
        field(2; "Parent Item No."; Code[20])
        {
            dataClassification = ToBeClassified;
            tableRelation = Item;
            Editable = false;
        }
        field(3; "Item No."; Code[20])
        {
            dataClassification = ToBeClassified;
            tableRelation = Item;
            Editable = false;
        }
        field(4; Description; Text[100])
        {
            dataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Qty. per Parent"; Decimal)
        {
            dataClassification = ToBeClassified;
            Editable = false;
            AutoFormatType = 0;
            DecimalPlaces = 0 : 5;
        }
        field(6; "Qty. per Top Item"; Decimal)
        {
            dataClassification = ToBeClassified;
            Editable = false;
            AutoFormatType = 0;
            DecimalPlaces = 0 : 5;
        }
        field(7; "Unit of Measure Code"; Code[10])
        {
            dataClassification = ToBeClassified;
            Editable = false;
            TableRelation = "Unit of Measure";
        }
        field(8; "Unit Cost"; Decimal)
        {
            dataClassification = ToBeClassified;
            AutoFormatType = 0;
            DecimalPlaces = 0 : 5;

        }
        field(9; "Rolled-up Material Cost"; Decimal)
        {
            dataClassification = ToBeClassified;
            AutoFormatType = 0;
            DecimalPlaces = 0 : 5;
            Editable = false;
        }
        field(10; "Replenishment System"; Enum "Replenishment System")
        {
            dataClassification = ToBeClassified;
            Editable = false;
        }

        field(11; Indentation; Integer)
        {
            dataClassification = ToBeClassified;
            Editable = false;
        }

    }

    keys
    {
        key(PK; "Parent Item No.", "Entry No.")
        {
            Clustered = true;
        }
    }

}
