unit SelectCountryCity;

interface

uses
  Windows, Messages, mainform, countries, SysUtils, Variants, Classes,
  Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  Tchoosecountry = class(TForm)
    Label1:         TLabel;
    Label2:         TLabel;
    thecountrylist: TComboBox;
    thecitylist:    TComboBox;
    Button1:        TButton;
    Button2:        TButton;
    procedure thecountrylistClick(Sender: TObject);
    procedure thecitylistClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  choosecountry: Tchoosecountry;
  chosencountry, chosencity: string;

  procedure CSel_UpdateCountryList;
procedure CSel_UpdateCityList(countryindex: integer);

implementation

procedure CSel_UpdateCityList(countryindex: integer);
var
  t: integer;
begin
  choosecountry.thecitylist.Clear;
  for t := 0 to country.Country[countryindex].Count - 1 do
  begin
    choosecountry.thecitylist.Items.Add(country.Country[countryindex].City[t].Text);
  end;
end;

procedure CSel_UpdateCountryList;
var
  t: integer;
begin
  choosecountry.thecountrylist.Clear;
  for t := 0 to country.Count - 1 do
  begin
    choosecountry.thecountrylist.Items.Add(country.Country[t].Name);

  end;

end;


{$R *.dfm}

procedure Tchoosecountry.thecountrylistClick(Sender: TObject);
begin
  CSEL_UpdateCityList(thecountrylist.ItemIndex);
  chosencountry := thecountrylist.Text;

end;

procedure Tchoosecountry.thecitylistClick(Sender: TObject);
begin
  chosencity := thecitylist.Text;
end;

end.
