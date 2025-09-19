page 50101 Person
{
    ApplicationArea = All;
    Caption = 'Person';
    PageType = Card;
    SourceTable = Person;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Id; Rec.Id) { ApplicationArea = All; }
                field(Name; Rec.Name) { ApplicationArea = All; }
                field(Media; Rec."Media 1")
                {
                    ApplicationArea = All;
                    ShowCaption = false;
                    Visible = true;

                }
                field(Blob; Rec."Blob 1") { }
                group(Image)
                {
                    ShowCaption = false;
                    part(Picture1; "Person Picture Factbox")
                    {
                        ApplicationArea = All;
                        SubPageLink = Id = field(Id);
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(MediaSetPart; "Person Picture Factbox")
            {
                ApplicationArea = All;
                SubPageLink = Id = FIELD(Id);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ChangePicture)
            {
                ApplicationArea = All;
                Caption = 'Change Picture';
                ToolTip = 'Change the picture.';

                trigger OnAction()
                var
                    InS: InStream;
                    OutS: OutStream;
                    FileName: Text;
                begin
                    if IsPicturePresent then
                        if not Confirm(OverrideImageQst) then
                            exit;

                    if UploadIntoStream('Select Picture', '', 'Image Files (*.jpg;*.jpeg;*.png;*.gif;*.bmp)|*.jpg;*.jpeg;*.png;*.gif;*.bmp', FileName, InS) then begin
                        Clear(Rec."Media 1");
                        Rec."Media 1".ImportStream(InS, FileName);
                        Rec.Modify(true);
                        IsPicturePresent := Rec."Media 1".HasValue();
                        MediaId := Rec."Media 1".MediaId;
                        CurrPage.Update(false);
                    end;
                end;
            }
            action(DownloadBlob)
            {
                ApplicationArea = All;
                Caption = 'Download Blob';
                Image = Download;
                Enabled = BlobExists;

                trigger OnAction()
                var
                    InS: InStream;
                    FileName: Text;
                begin
                    Rec.CalcFields("Blob 1");
                    if Rec."Blob 1".HasValue then begin
                        Rec."Blob 1".CreateInStream(InS);
                        FileName := 'Document_' + Format(Rec.Id) + '.pdf';
                        DownloadFromStream(InS, 'Download', '', '', FileName);
                    end;
                end;
            }
        }
    }
    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields("Blob 1");
        BlobExists := Rec."Blob 1".HasValue();
        // Rec.CalcFields("Media Set", Media);
        IsPicturePresent := Rec."Media 1".HasValue();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Media 1".HasValue() then
            MediaId := Rec."Media 1".MediaId;
    end;

    var
        IsPicturePresent: Boolean;
        Customer: Record Customer;
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';
        MediaId: Guid;
        BlobExists: Boolean;
}