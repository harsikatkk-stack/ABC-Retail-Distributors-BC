
codeunit 50203 "ABC Warranty Management"
{
    trigger OnRun()
    begin
    end;

    procedure GenerateWarrantyNo(): Code[20]
    var
        NoSeries: Codeunit "No. Series";
        WarrantySetup: Record "ABC Warranty Registration";
    begin
        exit(NoSeries.GetNextNo('WARRANTY', Today, true));
    end;

    procedure MarkWarrantyAsClaimed(var WarrantyRec: Record "ABC Warranty Registration")
    begin
        if WarrantyRec."Warranty No." = '' then
            Error('Please select a registered warranty.');

        if WarrantyRec."Warranty Status" = WarrantyRec."Warranty Status"::Expired then
            Error('An expired warranty cannot be claimed.');

        if WarrantyRec."Warranty Status" = WarrantyRec."Warranty Status"::Claimed then
            Error('This warranty has already been claimed.');

        WarrantyRec.Validate("Warranty Status", WarrantyRec."Warranty Status"::Claimed);
        WarrantyRec.Modify(true);
    end;

    procedure GetExpiringWarrantyCount(): Integer
    var
        WarrantyRec: Record "ABC Warranty Registration";
        TodayDate: Date;
        ExpiryDate: Date;
    begin
        TodayDate := Today;
        ExpiryDate := CalcDate('<30D>', TodayDate);

        WarrantyRec.SetRange("Warranty Status", WarrantyRec."Warranty Status"::Active);
        WarrantyRec.SetFilter("Warranty End Date", '%1..%2', TodayDate, ExpiryDate);

        exit(WarrantyRec.Count());
    end;

    procedure UpdateExpiredWarranties()
    var
        WarrantyRec: Record "ABC Warranty Registration";
    begin
        WarrantyRec.SetRange(
            "Warranty Status",
            WarrantyRec."Warranty Status"::Active);

        WarrantyRec.SetFilter("Warranty End Date", '<%1', Today);

        if WarrantyRec.FindSet(true) then
            repeat
                WarrantyRec.Validate(
                    "Warranty Status",
                    WarrantyRec."Warranty Status"::Expired);
                WarrantyRec.Modify(true);
            until WarrantyRec.Next() = 0;
    end;

}
