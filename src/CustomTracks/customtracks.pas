unit customtracks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  GPTApiLibrary, Dialogs, OllamaLib, StdCtrls,GameEngineConfig, DynamicSkinForm, dsaadapter;

type
  TForm17 = class(TForm)
    Memo1: TMemo;
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Button3: TButton;
    Label2: TLabel;
    numtracks: TEdit;
    procedure Button3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form17: TForm17;
  cust_artist, cust_genre, cust_title: string;
implementation
uses MainForm;
{$R *.dfm}

procedure TForm17.Button3Click(Sender: TObject);
var prompt: string;
text_temp:tstrings;
temp:string;
var u: integer;
begin
text_temp:=TStringlist.Create;

prompt := 'Generate a tracklist for a '+numtracks.Text+' track '+cust_genre+' album named '+cust_title+' by '+cust_artist+'. Formatted in the format "<Track name> / <Length>", list tracks on each line"';
text_temp.text := OllamaResponse.generatetext(ollamamodel, prompt);
text_temp.Text := StringReplace(text_temp.Text, #13#10#13#10, '', []);

for u := 0 to text_temp.Count-1 do
  begin
  temp:=text_temp[u];

    if pos('.',temp)<>0 then
    begin
      delete(temp,1, pos('.',temp)+1);
      temp:=STringReplace(temp,'"','',[rfReplaceAll]);
      temp:=STringReplace(temp,cust_artist+' - ','',[rfReplaceAll]);
      temp:=STringReplace(temp,' - '+cust_artist,'',[rfReplaceAll]);
      text_temp[u] := temp;

    end;
  end;

    memo1.Text := text_temp.Text;
end;

end.
