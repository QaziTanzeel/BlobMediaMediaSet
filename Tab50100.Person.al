table 50101 Person
{
    Caption = 'Person';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; Id; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Name; Text[100]) { }
        field(3; "Media 1"; Media)
        {
            Caption = 'Picture';
            DataClassification = ToBeClassified;

        }
        field(4; "Media Set 1"; MediaSet)
        {
            Caption = 'Picture';
            DataClassification = OrganizationIdentifiableInformation;

        }
        field(5; "Blob 1"; Blob)
        {
            Caption = 'Picture';
            DataClassification = OrganizationIdentifiableInformation;
            Subtype = Bitmap;
        }
    }
    keys
    {
        key(PK; Id) { Clustered = true; }

    }
    fieldgroups
    {
        fieldgroup(DropDown; Id, Name) { }
        fieldgroup(Brick; Name, "Media 1") { }
    }
    var
        ChangePhotoQst: Label 'The existing picture will be replaced. Do you want to continue?';
}
