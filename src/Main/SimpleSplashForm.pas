unit SimpleSplashForm;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes, Vcl.Graphics, Vcl.Controls,
  Vcl.Forms, Vcl.ExtCtrls, Vcl.StdCtrls, MinimalVFS;

type
  TSimpleSplash = class(TForm)
    Image1: TImage;
    Label1: TLabel;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    procedure UpdateCaption(const AText: string);
    procedure LoadSplashFromVFS(const VFSHeader: TMinimalVFSHeader; const Pattern: string);
  end;

var
  SimpleSplash: TSimpleSplash;

implementation

{$R *.dfm}

uses
  System.Math, Vcl.Imaging.Jpeg;

procedure TSimpleSplash.FormCreate(Sender: TObject);
begin
  // Set up form
  BorderStyle := bsNone;
  Position := poScreenCenter;
  Width := 720;
  Height := 450;
  Color := clBlack;
  
  // Set up image
  Image1.Align := alClient;
  Image1.Stretch := True;
  Image1.Center := True;
  
  // Set up label
  Label1.Parent := Self;
  Label1.Align := alBottom;
  Label1.Height := 40;
  Label1.Alignment := taCenter;
  Label1.Font.Size := 12;
  Label1.Font.Color := clWhite;
  Label1.Font.Style := [fsBold];
  Label1.Color := clBlack;
  Label1.Caption := 'ElektroMania - Loading...';
end;

procedure TSimpleSplash.UpdateCaption(const AText: string);
begin
  Label1.Caption := AText;
  Application.ProcessMessages;
end;

procedure TSimpleSplash.LoadSplashFromVFS(const VFSHeader: TMinimalVFSHeader; const Pattern: string);
var
  MatchingFiles: TStringList;
  SelectedIndex: Integer;
  FileName: string;
  Stream: TMemoryStream;
  JpegImage: TJPEGImage;
begin
  MatchingFiles := TStringList.Create;
  try
    // Find all files matching the pattern
    FindFilesInVFS(VFSHeader, 'GFX\MISC\ELEKTROMANIASPLASH', MatchingFiles);

    if MatchingFiles.Count = 0 then
    begin
      UpdateCaption('No splash screens found in VFS');
      Exit;
    end;

    // Randomly select one
    Randomize;
    SelectedIndex := Random(MatchingFiles.Count);
    FileName := MatchingFiles[SelectedIndex];

    UpdateCaption('Loading: ' + ExtractFileName(FileName));

    // Load the image from VFS
    Stream := TMemoryStream.Create;
    try
      if ExtractFileToStream(VFSHeader, FileName, Stream) then
      begin
        Stream.Position := 0;
        JpegImage := TJPEGImage.Create;
        try
          JpegImage.LoadFromStream(Stream);
          Image1.Picture.Assign(JpegImage);
          UpdateCaption('Splash screen loaded: ' + ExtractFileName(FileName));
        finally
          JpegImage.Free;
        end;
      end
      else
      begin
        UpdateCaption('Failed to load splash from VFS');
      end;
    finally
      Stream.Free;
    end;
  finally
    MatchingFiles.Free;
  end;
end;

end.

