unit digitalformateditor;

interface

uses
    Windows,
    Musicreleasetypes,
    Messages,
    SysUtils,
    Variants,
    Classes,
    Graphics,
    Controls,
    Forms,
    Dialogs,
    StdCtrls,
    ExtCtrls;

type
    TForm13 = class(TForm)
        Label1: TLabel;
        Bitratelist: TListBox;
        Label2: TLabel;
        descname: TEdit;
        Label3: TLabel;
        bps: TEdit;
        Label4: TLabel;
        bitrate: TEdit;
        Label5: TLabel;
        bitdepth: TComboBox;
        Label6: TLabel;
        samplerate: TEdit;
        Label7: TLabel;
        Button1: TButton;
        Bevel1: TBevel;
        Bevel2: TBevel;
        Button2: TButton;
        Button3: TButton;
        Label9: TLabel;
        example: TLabel;
        procedure BitratelistClick(Sender: TObject);
        procedure descnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
        procedure Button2Click(Sender: TObject);
        procedure Button3Click(Sender: TObject);
        procedure bpsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
        procedure bitrateKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
        procedure samplerateKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    private
    { Private declarations }
    public
    { Public declarations }
    end;

var
    Form13: TForm13;
    thebitrate: IXMLBitrateType;

procedure UpdateBitrateList;

implementation

uses
    DataEditor;

{$R *.dfm}



procedure UpdateBitrateList;
var
    t: integer;
begin
    form13.label7.caption := 'Editing ' + currentdigiformat.Formatdesc;
    form13.Bitratelist.clear;
    for t := 0 to currentdigiformat.Count - 1 do
        begin
        form13.Bitratelist.Items.Add(currentdigiformat.Bitrate[t].text);
        end;

end;

procedure TForm13.BitratelistClick(Sender: TObject);
var
    calcresult: integer;
begin
    if bitratelist.itemindex = -1 then
        begin
        exit
        end;
    thebitrate := currentdigiformat.Bitrate[bitratelist.itemindex];
    descname.Text := thebitrate.Text;
    bps.text := inttostr(thebitrate.Sizepersecond);
    bitrate.Text := inttostr(thebitrate.Amount);
    bitdepth.ItemIndex := bitdepth.items.indexof(inttostr(thebitrate.Bitdepth));
    samplerate.text := inttostr(thebitrate.Samplerate);
    calcresult := 240 * thebitrate.Sizepersecond;
    example.caption := inttostr(calcresult) + ' bytes';
end;

procedure TForm13.descnameKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
    thebitrate.Text := descname.Text;
    Bitratelist.Items[bitratelist.itemindex] := thebitrate.text;
end;

procedure TForm13.Button2Click(Sender: TObject);
begin
    thebitrate := currentdigiformat.Add;
    thebitrate.Bitdepth := 16;
    thebitrate.Samplerate := 44100;
    thebitrate.Amount := 0;
    thebitrate.Sizepersecond := 0;
    thebitrate.Text := '<new format>';
    updatebitratelist;

end;

procedure TForm13.Button3Click(Sender: TObject);
begin
    currentdigiformat.Delete(Bitratelist.itemindex);
    UpdateBitrateList;
end;

procedure TForm13.bpsKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
var
    calcresult: integer;
begin
    if bps.text <> '' then
        begin
        thebitrate.Sizepersecond := strtoint(bps.text);
        calcresult := 240 * thebitrate.Sizepersecond;
        example.caption := inttostr(calcresult) + ' bytes';
        end;

end;

procedure TForm13.bitrateKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
    if bitrate.text <> '' then
        begin
        thebitrate.Amount := strtoint(bitrate.text);
        end;

end;

procedure TForm13.samplerateKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
begin
    if samplerate.text <> '' then
        begin
        thebitrate.Samplerate := strtoint(samplerate.text)
        end;

end;

end.

