
page 50201 "ABC Warranty Registration List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "ABC Warranty Registration";
    CardPageId = "ABC Warranty Registration Card";
    Caption = 'Warranty Registrations';

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Warranty No."; Rec."Warranty No.")
                {
                    ApplicationArea = All;
                }

                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    Caption = 'Customer Name';
                    Editable = false;
                }

                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Caption = 'Item Description';
                    Editable = false;
                }

                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                }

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
                    StyleExpr = WarrantyStatusStyle;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowExpiringWarranties)
            {
                ApplicationArea = All;
                Caption = 'Check Expiring Warranties';
                Image = Reminder;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WarrantyManagement: Codeunit "ABC Warranty Management";
                    ExpiringCount: Integer;
                begin
                    ExpiringCount := WarrantyManagement.GetExpiringWarrantyCount();

                    Message(
                        'There are %1 active warranties expiring within the next 30 days.',
                        ExpiringCount);
                end;
            }

            action(UpdateExpiredWarranties)
            {
                ApplicationArea = All;
                Caption = 'Update Expired Warranties';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    WarrantyManagement: Codeunit "ABC Warranty Management";
                begin
                    WarrantyManagement.UpdateExpiredWarranties();
                    CurrPage.Update(false);
                    Message('Expired warranty statuses have been updated.');
                end;
            }
            action(FilterActiveWarranties)
            {
                ApplicationArea = All;
                Caption = 'Show Active Warranties';
                Image = Filter;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange(
                        "Warranty Status",
                        Rec."Warranty Status"::Active);
                    CurrPage.Update(false);
                end;
            }
            action(FilterExpiredWarranties)
            {
                ApplicationArea = All;
                Caption = 'Show Expired Warranties';
                Image = Filter;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange(
                        "Warranty Status",
                        Rec."Warranty Status"::Expired);
                    CurrPage.Update(false);
                end;
            }
            action(FilterClaimedWarranties)
            {
                ApplicationArea = All;
                Caption = 'Show Claimed Warranties';
                Image = Filter;

                trigger OnAction()
                begin
                    Rec.Reset();
                    Rec.SetRange(
                        "Warranty Status",
                        Rec."Warranty Status"::Claimed);
                    CurrPage.Update(false);
                end;
            }
            action(ShowAllWarranties)
            {
                ApplicationArea = All;
                Caption = 'Show All Warranties';
                Image = ClearFilter;

                trigger OnAction()
                begin
                    Rec.Reset();
                    CurrPage.Update(false);
                end;
            }

        }
    }

    trigger OnAfterGetRecord()
    begin
        case Rec."Warranty Status" of
            Rec."Warranty Status"::Active:
                WarrantyStatusStyle := 'Favorable';

            Rec."Warranty Status"::Expired:
                WarrantyStatusStyle := 'Unfavorable';

            Rec."Warranty Status"::Claimed:
                WarrantyStatusStyle := 'Attention';
        end;
    end;

    var
        WarrantyStatusStyle: Text;
}
