unit BioEditor;

interface

uses
  Windows,
  Messages,
  GameStructures, SysUtils,
  Variants,
  Classes,
  Graphics,
  Controls,
  Forms,
  Dialogs,
  StdCtrls, DynamicSkinForm, GPTApiLibrary, artistpool_predefined, dsaadapter,
  Menus, spDialogs;

type
  TForm16 = class(TForm)
    Memo1: TMemo;
    Label1: TLabel;
    Label2: TLabel;
    ListBox1: TListBox;
    Label3: TLabel;
    Memo2: TMemo;
    Button1: TButton;
    dsaSkinAdapter1: TdsaSkinAdapter;
    Label4: TLabel;
    aliaslist: TListBox;
    GroupBox1: TGroupBox;
    Label5: TLabel;
    aliasbio: TMemo;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    isGroup: TLabel;
    aGenre: TLabel;
    hideMembers: TLabel;
    grpMembers: TLabel;
    Button2: TButton;
    PopupMenu1: TPopupMenu;
    InsertTextMacro1: TMenuItem;
    MemberFirstName1: TMenuItem;
    MemberLastName1: TMenuItem;
    MemberAlias1: TMenuItem;
    BandName1: TMenuItem;
    ListBandMembers1: TMenuItem;
    MemberCity1: TMenuItem;
    MemberCountry1: TMenuItem;
    AgeCalc1: TMenuItem;
    MemberBirthDate1: TMenuItem;
    Button3: TButton;
    spSkinTextDialog1: TspSkinTextDialog;
    BioContextMenu: TPopupMenu;
    Wraparoundptag1: TMenuItem;
    Button4: TButton;
    Button5: TButton;
    procedure ListBox1Click(Sender: TObject);
    procedure Memo2KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Memo1KeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure Button1Click(Sender: TObject);
    procedure aliaslistClick(Sender: TObject);
    procedure aliasbioKeyUp(Sender: TObject; var Key: word; Shift: TShiftState);
    procedure aliaslistKeyDown(Sender: TObject; var Key: word;
      Shift: TShiftState);
    procedure aliaslistMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: integer);
    procedure FormCreate(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Wraparoundptag1Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure Button5Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form16: TForm16;
  editmode: string;

procedure UpdateAliasList;

implementation

uses
  MainForm, DataEditor, GPT3GenericDialog;

{$R *.dfm}

procedure UpdateAliasList;
var
  u: integer;
begin
  Form16.aliaslist.Clear;
  for u := 0 to theband.Alt_Aliases.Count - 1 do
  begin
    Form16.aliaslist.Items.Add(theband.Alt_Aliases.Alias[u].Text);
  end;

end;

procedure TForm16.ListBox1Click(Sender: TObject);
begin
  if editmode = 'preview' then
  begin
    Memo2.Text := ProcessTextMacros(theband.Members.Artist[ListBox1.ItemIndex]
      .ArtistBio, game_date, theband, predefartists, PreDefRecordLabels,
      predefsongs, predefreleases);
  end
  else
   begin
    Memo2.Text := theband.Members.Artist[ListBox1.ItemIndex].ArtistBio;
    Memo2.Text := stringreplace(memo2.Text, #10, '\n',
    [rfReplaceAll]);
    memo2.Text := stringreplace(memo2.Text, '\n', #13#10,
    [rfReplaceAll]);
   end;

end;

procedure TForm16.Memo2KeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if editmode = 'edit' then
    theband.Members.Artist[ListBox1.ItemIndex].ArtistBio := Memo2.Text;

end;

procedure TForm16.Wraparoundptag1Click(Sender: TObject);
begin
  Memo1.SelText := '<p>' + Memo1.SelText + '</p>';
  theband.BandBiographyText := Memo1.Text;
end;

procedure TForm16.Memo1KeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  if editmode = 'edit' then
    theband.BandBiographyText := Memo1.Text;
end;

procedure TForm16.Button1Click(Sender: TObject);
begin
  modalresult := mrOk;

end;

procedure TForm16.aliaslistClick(Sender: TObject);
begin
  thisalias := theband.Alt_Aliases.Alias[aliaslist.ItemIndex];
  isGroup.Caption := BoolToStr(thisalias.AliasIsGroup, True);
  if thisalias.Genreoverride <> '' then
    aGenre.Caption := thisalias.Genreoverride
  else
    aGenre.Caption := theband.BandMainGenre + ' / ' + theband.BandSubGenre;
  if thisalias.AliasIsGroup = True then
  begin
    hideMembers.Caption := BoolToStr(thisalias.HideMembersInTitle, True);
    grpMembers.Caption := thisalias.GroupMembers;
  end
  else
  begin
    hideMembers.Caption := 'n/a';
    grpMembers.Caption := 'n/a';
  end;

  aliasbio.Text := thisalias.AliasProfile;
end;

procedure TForm16.aliasbioKeyUp(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin
  thisalias.AliasProfile := aliasbio.Text;

end;

procedure TForm16.aliaslistKeyDown(Sender: TObject; var Key: word;
  Shift: TShiftState);
begin;
end;

procedure TForm16.aliaslistMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: integer);
begin
  if aliaslist.ItemAtPos(Point(X, Y), True) = -1 then
  begin
    aliaslist.ItemIndex := -1;

    isGroup.Caption := '';

    aGenre.Caption := '';

    hideMembers.Caption := '';
    grpMembers.Caption := '';

    aliasbio.Text := '';

  end;
end;

procedure TForm16.FormCreate(Sender: TObject);
begin
  editmode := 'edit';
end;

procedure TForm16.Button2Click(Sender: TObject);
begin
  if editmode = 'edit' then
  begin
    editmode := 'preview';
    Button2.Caption := 'Edit Mode';
    Memo2.ReadOnly := True;
    Memo1.ReadOnly := True;
    Memo1.Text := ProcessTextMacros(theband.BandBiographyText, game_date,
      theband, predefartists, PreDefRecordLabels, predefsongs, predefreleases);
    Memo1.Text := Stringreplace(Form16.Memo1.Text, #10, '\n', [rfReplaceAll]);
    Memo1.Text := Stringreplace(Form16.Memo1.Text, '\n', #13#10,
      [rfReplaceAll]);
    if ListBox1.ItemIndex <> -1 then
    begin
      Memo2.Text := ProcessTextMacros(theband.Members.Artist[ListBox1.ItemIndex]
        .ArtistBio, game_date, theband, predefartists, PreDefRecordLabels,
        predefsongs, predefreleases);
      Memo2.Text := Stringreplace(Form16.Memo2.Text, #10, '\n', [rfReplaceAll]);
      Memo2.Text := Stringreplace(Form16.Memo2.Text, '\n', #13#10,
        [rfReplaceAll]);

    end;

  end
  else
  begin
    editmode := 'edit';
    Button2.Caption := 'Preview Mode';
    Memo1.ReadOnly := False;
    Memo2.ReadOnly := False;
    Memo1.Text := theband.BandBiographyText;
    Memo1.Text := Stringreplace(Form16.Memo1.Text, #10, '\n', [rfReplaceAll]);
    Memo1.Text := Stringreplace(Form16.Memo1.Text, '\n', #13#10,
      [rfReplaceAll]);

    if ListBox1.ItemIndex <> -1 then
    begin
      Memo2.Text := theband.Members.Artist[ListBox1.ItemIndex].ArtistBio;
      Memo2.Text := Stringreplace(Form16.Memo2.Text, #10, '\n', [rfReplaceAll]);
      Memo2.Text := Stringreplace(Form16.Memo2.Text, '\n', #13#10,
        [rfReplaceAll]);

    end;

  end;

end;

function ListBandMembers(theband: ixmlbandtype): string;
var
  u: integer;
var
  bandlist: TStrings;
begin
  bandlist := TStringlist.Create;
  for u := 0 to theband.Members.Count - 1 do
  begin
    bandlist.Add(theband.Members[u].FirstName + ' ' + theband.Members[u]
      .LastName + ' (gender: '+theband.Members[u].Gender+' - City: '+theband.Members[u].City+', '+theband.Members[u].Country+' - ' + theband.Members[u].PrimaryRole + ' / ' +
      theband.Members[u].SecondaryRole + ', born ' + theband.Members[u]
      .BirthDate + ')');
  end;
  result := ListTstrings(bandlist);
end;

function WrapTextInParagraphs(const Text: string): string;
var
  Paragraphs: TArray<string>;
  i: integer;
  ResultText: string;
begin
  // Split the input text into paragraphs based on newline characters
  Paragraphs := Text.Split([#13#10, #10]);
  ResultText := '';

  // Loop through each paragraph and wrap it in <p> tags
  for i := 0 to High(Paragraphs) do
  begin
    // Trim leading and trailing spaces for clean output
    if Paragraphs[i].Trim <> '' then
      ResultText := ResultText + '<p>' + Paragraphs[i].Trim + '</p>' +
        sLineBreak + sLineBreak;
  end;

  // Return the result with wrapped paragraphs
  result := ResultText;
end;

procedure TForm16.Button3Click(Sender: TObject);
var
  i: integer;
begin
  Genericgptapidialog.prompt.Clear;
  Genericgptapidialog.prompt.lines.Add
    ('Generate a biography text for an artist using the following notes:');
  Genericgptapidialog.prompt.lines.Add('');
  Genericgptapidialog.prompt.lines.Add('Name: ' + theband.Name);
  Genericgptapidialog.prompt.lines.Add('Members: ' + ListBandMembers(theband));
  Genericgptapidialog.prompt.lines.Add('Genre: ' + theband.BandMainGenre + ', '
    + theband.BandSubGenre);
  if theband.Alt_Aliases.Count > 0 then
  begin
  Genericgptapidialog.prompt.lines.Add('Aliases:');

    for i := 0 to theband.Alt_Aliases.Count - 1 do
    begin
    if theband.Alt_Aliases.Alias[i].Diff_genre=true then
      Genericgptapidialog.prompt.lines.Add(theband.Alt_Aliases.Alias[i].Text+' ('+theband.Alt_Aliases.Alias[i].Genreoverride+')') else

      Genericgptapidialog.prompt.lines.Add(theband.Alt_Aliases.Alias[i].Text);

    end;
  end;

  Genericgptapidialog.showmodal;
  if Genericgptapidialog.modalresult = mrOk then
  begin
    Memo1.Text := Genericgptapidialog.ollamaresult.Text;
    Memo1.Text := WrapTextInParagraphs(Memo1.Text);
    theband.BandBiographyText := Memo1.Text;
  end;
end;

procedure TForm16.Button4Click(Sender: TObject);
begin
  Genericgptapidialog.prompt.Clear;
  Genericgptapidialog.prompt.lines.Add
    ('Generate a personal bio text for a band member using the following notes:');
  Genericgptapidialog.prompt.lines.Add('');
  Genericgptapidialog.prompt.lines.Add('Member of band: ' + theband.Name);
  Genericgptapidialog.prompt.lines.Add('Name: ' + theband.Members
    [ListBox1.ItemIndex].FirstName + ' ' + theband.Members[ListBox1.ItemIndex]
    .LastName);
  Genericgptapidialog.prompt.lines.Add('Born: ' + theband.Members
    [ListBox1.ItemIndex].BirthDate);

  Genericgptapidialog.prompt.lines.Add('Genre: ' + theband.BandMainGenre + ', '
    + theband.BandSubGenre);

  Genericgptapidialog.showmodal;
  if Genericgptapidialog.modalresult = mrOk then
  begin
    Memo2.Text := Genericgptapidialog.ollamaresult.Text;
    Memo2.Text := WrapTextInParagraphs(Memo2.Text);
    theband.Members[ListBox1.ItemIndex].ArtistBio := Memo2.Text;
  end;
end;

 function ConvertMarkdownToHTML(const Text: string): string;
var
  i: Integer;
  CurrentTag: string;
  InBold, InItalic, InUnderline: Boolean;
begin
  Result := '';
  InBold := False;
  InItalic := False;
  InUnderline := False;

  i := 1;
  while i <= Length(Text) do
  begin
    // Check for bold tag **
    if (i < Length(Text)) and (Text[i] = '*') and (Text[i+1] = '*') then
    begin
      if InBold then
        Result := Result + '</strong>'
      else
        Result := Result + '<strong>';

      InBold := not InBold;
      Inc(i, 2);
      Continue;
    end;

    // Check for italic tag *
    if (Text[i] = '*') and ((i = 1) or (Text[i-1] <> '*')) and
       ((i = Length(Text)) or (Text[i+1] <> '*')) then
    begin
      if InItalic then
        Result := Result + '</em>'
      else
        Result := Result + '<em>';

      InItalic := not InItalic;
      Inc(i);
      Continue;
    end;

    // Check for underline tag __
    if (i < Length(Text)) and (Text[i] = '_') and (Text[i+1] = '_') then
    begin
      if InUnderline then
        Result := Result + '</u>'
      else
        Result := Result + '<u>';

      InUnderline := not InUnderline;
      Inc(i, 2);
      Continue;
    end;

    // Regular character
    Result := Result + Text[i];
    Inc(i);
  end;

  // Close any unclosed tags
  if InBold then Result := Result + '</strong>';
  if InItalic then Result := Result + '</em>';
  if InUnderline then Result := Result + '</u>';
end;


procedure TForm16.Button5Click(Sender: TObject);
begin
     memo1.Text := ConvertMarkdownToHTML(memo1.text);
     theband.BandBiographyText:=memo1.Text;
end;

end.
