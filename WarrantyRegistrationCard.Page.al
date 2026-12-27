
page 50202 "ABC Warranty Registration Card"
{
    PageType = Card;
    SourceTable = "ABC Warranty Registration";
    Caption = 'Warranty Registration';
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General Details';

                field("Warranty No."; Rec."Warranty No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }

                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                }
            }

            group(WarrantyDetails)
            {
                Caption = 'Warranty Details';

                field("Purchase Date"; Rec."Purchase Date")
                {
                    ApplicationArea = All;
                }

                field("Warranty Start Date"; Rec."Warranty Start Date")
                {
                    ApplicationArea = All;
                }

                field("Warranty End Date"; Rec."Warranty End Date")
                {
                    ApplicationArea = All;
                }

                field("Warranty Status"; Rec."Warranty Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(MarkAsClaimed)
            {
                ApplicationArea = All;
                Caption = 'Mark as Claimed';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WarrantyManagement: Codeunit "ABC Warranty Management";
                begin
                    WarrantyManagement.MarkWarrantyAsClaimed(Rec);
                    CurrPage.Update(false);
                    Message('Warranty %1 has been marked as Claimed.', Rec."Warranty No.");
                end;
            }
        }
    }
}
