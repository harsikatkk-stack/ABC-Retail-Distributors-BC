table 50200 "ABC Warranty Registration"
{
    Caption = 'ABC Warranty Registration';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Warranty No."; Code[20])
        {
            Caption = 'Warranty No.';
            DataClassification = CustomerContent;
        }

        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Customer No." = '' then
                    Error('Customer No. is mandatory.');
            end;
        }

        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Item No." = '' then
                    Error('Item No. is mandatory.');
            end;
        }

        field(4; "Serial No."; Code[50])
        {
            Caption = 'Serial No.';
            DataClassification = CustomerContent;
            NotBlank = true;

            trigger OnValidate()
            var
                WarrantyRegistration: Record "ABC Warranty Registration";
            begin
                if "Serial No." = '' then
                    Error('Serial No. is mandatory.');

                WarrantyRegistration.SetRange("Item No.", "Item No.");
                WarrantyRegistration.SetRange("Serial No.", "Serial No.");
                WarrantyRegistration.SetFilter("Warranty No.", '<>%1', "Warranty No.");

                if WarrantyRegistration.FindFirst() then
                    Error('This serial number is already registered for this item.');
            end;
        }

        field(5; "Purchase Date"; Date)
        {
            Caption = 'Purchase Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Purchase Date" = 0D then
                    Error('Purchase Date is mandatory.');

                if "Purchase Date" > Today then
                    Error('Purchase Date cannot be in the future.');
            end;

        }

        field(6; "Warranty Start Date"; Date)
        {
            Caption = 'Warranty Start Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Warranty Start Date" = 0D then
                    Error('Warranty Start Date is mandatory.');

                if ("Purchase Date" <> 0D) and
                   ("Warranty Start Date" < "Purchase Date") then
                    Error('Warranty Start Date cannot be earlier than Purchase Date.');
            end;

        }

        field(7; "Warranty End Date"; Date)
        {
            Caption = 'Warranty End Date';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if "Warranty End Date" = 0D then
                    Error('Warranty End Date is mandatory.');

                if ("Warranty Start Date" <> 0D) and
                   ("Warranty End Date" < "Warranty Start Date") then
                    Error('Warranty End Date cannot be earlier than Warranty Start Date.');

                if "Warranty Status" <> "Warranty Status"::Claimed then begin
                    if "Warranty End Date" < Today then
                        "Warranty Status" := "Warranty Status"::Expired
                    else
                        "Warranty Status" := "Warranty Status"::Active;
                end;
            end;
        }

        field(8; "Warranty Status"; Option)
        {
            Caption = 'Warranty Status';
            OptionMembers = Active,Expired,Claimed;
            DataClassification = CustomerContent;
        }
        field(9; "Customer Name"; Text[100])
        {
            Caption = 'Customer Name';
            FieldClass = FlowField;
            CalcFormula = lookup(Customer.Name where("No." = field("Customer No.")));
            Editable = false;
        }
        field(10; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Editable = false;
        }
    }

    keys
    {
        key(PK; "Warranty No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        WarrantyManagement: Codeunit "ABC Warranty Management";
    begin
        if "Warranty No." = '' then
            "Warranty No." := WarrantyManagement.GenerateWarrantyNo();
    end;

}