unit Editor_DiscoGSSearchResults;

interface

uses
 gamestructures,  discogsapi, DiscoGSResponse, Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, DynamicSkinForm, dsaadapter;

type
  TSearchResults = class(TForm)
    Label1:   TLabel;
    ListBox1: TListBox;
    Label2:   TLabel;
    Memo1:    TMemo;
    Label3:   TLabel;
    url:      TLabel;
    Button1:  TButton;
    Label4: TLabel;
    exactmatches: TListBox;
    dsaSkinAdapter1: TdsaSkinAdapter;
    procedure ListBox1DblClick(Sender: TObject);
    procedure ListBox1Click(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure exactmatchesClick(Sender: TObject);
    procedure exactmatchesDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SearchResults: TSearchResults;
  resultmode:    string;
  selected:      string;
  targeturl:     string;
  selectedname:  string;

procedure ShowResults(const theresults: IXMLResp);

implementation


uses Editor_DiscoGSArtistImport,MainFOrm;

{$R *.dfm}

procedure TSearchResults.ListBox1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TSearchResults.ListBox1Click(Sender: TObject);
begin
  selectedname := listbox1.Items[listbox1.ItemIndex];

    memo1.Text := searchresult.Searchresults.Result[ListBox1.ItemIndex].Summary;
    selected := searchresult.Searchresults.Result[ListBox1.ItemIndex].Title;

  //url.Caption := ConvertApi2URL(selected);
end;

procedure ShowResults(const theresults: IXMLResp);
var
  i: integer;
begin
   searchresults.exactmatches.Items.Clear;
  if (theresults.Exactresults.Count > 0) then
  begin
    debug('SHOWING EXACT VITUN RESULTS!');


    for i := 0 to theresults.Exactresults.Count - 1 do
    begin
      searchresults.exactmatches.Items.Add(theresults.Exactresults.Result[i].Title);

    end;
  end;

    searchresults.ListBox1.Items.Clear;

    for i := 0 to theresults.Searchresults.Count - 1 do
    begin
      searchresults.ListBox1.Items.Add(theresults.Searchresults.Result[i].Title);

    end;
    resultmode := 'matched';

   searchresult := theresults;
    searchresults.showmodal;
    if searchresults.ModalResult = mrCancel then
    targeturl :='' else
    targeturl := selected;


end;

procedure TSearchResults.Button1Click(Sender: TObject);
begin
  targeturl := '';

end;

procedure TSearchResults.exactmatchesClick(Sender: TObject);
begin
 debug('EXACT MATCH SELECTED!');
    memo1.Text := searchresult.Exactresults.Result[exactmatches.ItemIndex].Summary;
    selected := searchresult.Exactresults.Result[exactmatches.ItemIndex].Uri;
   debug('URL = '+selected);
    url.Caption := selected;
      //url.Caption := ConvertApi2URL(selected);

end;

procedure TSearchResults.exactmatchesDblClick(Sender: TObject);
begin
modalresult:=mrOk;
end;

end.
