unit Engine_DebugMessages;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
  Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, System.SyncObjs;

type
  TEngine_DebugWND = class(TForm)
    Memo1: TMemo;
    autoscroll: TCheckBox;
    Timer1: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    procedure Add(const s: string);
    procedure AddImmediate(const s: string);
  end;

var
  Engine_DebugWND: TEngine_DebugWND;

implementation

uses GameStructures;

var
  LogBuffer: TStringList;
  BufferCS: TCriticalSection;

{$R *.dfm}

procedure TEngine_DebugWND.Add(const s: string);
begin
  BufferCS.Enter;
  try
    LogBuffer.Add(s);
  finally
    BufferCS.Leave;
  end;
end;

procedure TEngine_DebugWND.AddImmediate(const s: string);
var
  t: textfile;
begin
  BufferCS.Enter;
  try
    assignfile(t, extractfiledir(ParamStr(0)) + '\' + logfilename);
    if fileexists(extractfiledir(ParamStr(0)) + '\' + logfilename) then
      append(t)
    else
      rewrite(t);
    writeln(t, datetimetostr(now) + ': ' + s);
    closefile(t);
  finally
    BufferCS.Leave;
  end;

  TThread.Queue(nil,
    procedure
    begin
      if Memo1.Lines.Count > 1000 then
      begin
        Memo1.Lines.Clear;
      end;
      Memo1.Lines.Add(s);
      if Assigned(GameDebugLog) then
        GameDebugLog.Add(s);
      if autoscroll.Checked then
      begin
        Memo1.SelStart := Memo1.GetTextLen;
        Memo1.SelLength := 0;
      end;
    end);
end;

procedure TEngine_DebugWND.FormCreate(Sender: TObject);
begin
  Memo1.DoubleBuffered := True;
  BufferCS := TCriticalSection.Create;
  LogBuffer := TStringList.Create;
  Timer1.Enabled := True;
end;

procedure TEngine_DebugWND.FormDestroy(Sender: TObject);
begin
  Timer1.Enabled := False;
  BufferCS.Enter;
  try
    // Final flush
    if LogBuffer.Count > 0 then
    begin
      Memo1.Lines.AddStrings(LogBuffer);
      // Optionally write to file here as well if needed
    end;
    LogBuffer.Free;
  finally
    BufferCS.Leave;
  end;
  BufferCS.Free;
end;

procedure TEngine_DebugWND.Timer1Timer(Sender: TObject);
var
  TempList: TStringList;
  t: textfile;
  i: Integer;
begin
  if LogBuffer.Count = 0 then
    Exit;

  TempList := TStringList.Create;
  BufferCS.Enter;
  try
    TempList.AddStrings(LogBuffer);
    LogBuffer.Clear;
  finally
    BufferCS.Leave;
  end;

  if TempList.Count > 0 then
  begin
    Memo1.Lines.BeginUpdate;
    try
      if Memo1.Lines.Count > 2000 then
      begin
        Memo1.Lines.Clear;
      end;
      Memo1.Lines.AddStrings(TempList);
      if Assigned(GameDebugLog) then
        GameDebugLog.AddStrings(TempList);
      if autoscroll.Checked then
      begin
        Memo1.SelStart := Memo1.GetTextLen;
        Memo1.SelLength := 0;
      end;
    finally
      Memo1.Lines.EndUpdate;
    end;

    assignfile(t, extractfiledir(ParamStr(0)) + '\' + logfilename);
    if fileexists(extractfiledir(ParamStr(0)) + '\' + logfilename) then
      append(t)
    else
      rewrite(t);
    try
      for i := 0 to TempList.Count - 1 do
      begin
        writeln(t, datetimetostr(now) + ': ' + TempList[i]);
      end;
    finally
      closefile(t);
    end;
  end;

  TempList.Free;
end;

end.
