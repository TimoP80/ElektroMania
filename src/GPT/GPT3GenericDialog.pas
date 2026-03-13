unit GPT3GenericDialog;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics, GameEngineConfig,
  Vcl.Controls, Vcl.Forms, gamestructures, Vcl.Dialogs, OllamaLib,
  Vcl.StdCtrls, GPTApiLibrary;

type
  TGenericGPTApiDialog = class(TForm)
    Label1: TLabel;
    prompt: TMemo;
    Label2: TLabel;
    ollamaresult: TMemo;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    striplinebreaks: TCheckBox;
    procedure Button3Click(Sender: TObject);
procedure HandleStreamingResponse(const AChunk: string; var AContinue: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  GenericGPTApiDialog: TGenericGPTApiDialog;
  PartialLineBuffer: string; // Declare this as a form-level variable

implementation

uses MainFOrm, Game_WaitScreen;
{$R *.dfm}

procedure TGenericGPTApiDialog.HandleStreamingResponse(const AChunk: string; var AContinue: Boolean);
var
  Lines: TStringList;
  I: Integer;
begin
debug('Receiving chunk: '+achunk);
  // Append the new chunk to the buffer
  PartialLineBuffer := PartialLineBuffer + AChunk;

  // Split the buffer into lines
  Lines := TStringList.Create;
  try
    Lines.Text := PartialLineBuffer;

    // Add all complete lines to the memo
    for I := 0 to Lines.Count - 2 do // Skip the last line (it might be incomplete)
    begin
      ollamaresult.Lines.Add(Lines[I]);
    end;

    // Keep the last line in the buffer (it might be incomplete)
    if Lines.Count > 0 then
      PartialLineBuffer := Lines[Lines.Count - 1]
    else
      PartialLineBuffer := '';
  finally
    Lines.Free;
  end;

  AContinue := True; // Set to False to stop further processing
end;

procedure TGenericGPTApiDialog.Button3Click(Sender: TObject);
var
  perfstarttime64, perffreq64: int64;
begin
  debug('Starting text generation...');
  startoperationtimemeasurement(perfstarttime64, perffreq64);
  ollamaresult.text := '';
  form24.displaywaitscreen('Generating text',false,false,false);
  ollamaresponse.OnStreamingResponse := HandleStreamingResponse;
  ollamaresult.text := OllamaResponse.GenerateText(ollamamodel, prompt.Text);
  endoperationtimemeasurement(perfstarttime64, perffreq64,
    'Text generation time: ');
    Form24.HideWaitScreen;
end;

end.
