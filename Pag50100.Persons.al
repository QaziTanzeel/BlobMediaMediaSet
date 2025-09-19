page 50100 Persons
{
    ApplicationArea = All;
    Caption = 'Persons';
    PageType = List;
    SourceTable = Person;
    UsageCategory = Lists;
    CardPageId = Person;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Id; Rec.Id)
                {
                    ToolTip = 'Specifies the value of the Id field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
            }
        }
    }

}
