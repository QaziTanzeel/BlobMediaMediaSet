page 50102 "Person Picture Factbox"
{
    ApplicationArea = All;
    Caption = 'Person Picture Factbox';
    PageType = CardPart;
    SourceTable = Person;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                ShowCaption = false;
                field(Name; Rec."Media 1")
                {
                    ApplicationArea = All;
                    Caption = 'Picture';
                    ShowCaption = false;
                    DrillDown = true;
                    trigger OnDrillDown()
                    begin
                        UploadaNewPicture;
                    end;
                }
            }
        }

    }
    actions
    {
        area(Processing)
        {

            action(UploadPicture)
            {
                ApplicationArea = All;
                Caption = 'Upload Picture';
                ToolTip = 'Upload a new picture.';

                trigger OnAction()
                begin
                    UploadaNewPicture;
                end;


            }
        }
    }
    procedure UploadaNewPicture()
    var
        InS: InStream;
        OutS: OutStream;
        FileName: Text;
    begin
        if Confirm('If you upload a new picture, the existing picture will be replaced. Do you want to continue?', false) then begin
            if UploadIntoStream('Select Picture', '', 'Image Files (*.jpg;*.jpeg;*.png;*.bmp)|*.jpg;*.jpeg;*.png;*.bmp', FileName, InS) then begin
                Clear(Rec."Media 1");
                Rec."Media 1".ImportStream(InS, FileName);
                Rec.Modify(true);
                Message('Picture uploaded successfully.');
                CurrPage.Update(false);
            end;
        end;
    end;
}
