unit GPUScaperMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.RegularExpressions,  System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, System.Net.URLClient,
  System.Net.HttpClient, System.Net.HttpClientComponent;

type
  TForm1 = class(TForm)
    Memo1: TMemo;
    Button1: TButton;
    NetHTTPClient1: TNetHTTPClient;

    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
var
  HTMLContent: string;
  GPUNames, GPUSpecs: TRegEx;
  Match: TMatch;
  Matches: TMatchCollection;
begin
  // Fetch the HTML content from the URL
  HTMLContent := NetHTTPClient1.Get('https://www.techpowerup.com/gpu-specs/geforce-rtx-2080-ti.c3305').ContentAsString;

  // Define regular expressions to find the GPU name and specifications
  GPUNames := TRegEx.Create('<h1 class="gpudb-name">(.*?)</h1>');
  GPUSpecs := TRegEx.Create('<section class="details">(.*?)</section>');

  // Find and display the GPU name
  Match := GPUNames.Match(HTMLContent);
  if Match.Success then
    Memo1.Lines.Add('GPU Name: ' + Match.Groups[1].Value);

  // Find and display the GPU specifications
  Matches := GPUSpecs.Matches(HTMLContent);
  for Match in Matches do
    Memo1.Lines.Add('Spec: ' + Match.Groups[1].Value);
end;

end.
