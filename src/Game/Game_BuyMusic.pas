unit Game_BuyMusic;

interface

uses
    GameStructures, Winapi.Windows, MusicStores, PredefinedReleases, Winapi.Messages, System.SysUtils, System.Variants,
   System.Classes, MusicReleaseTypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms,
   engine_gameworldsimulator, Vcl.Dialogs, SkinCtrls, SkinBoxCtrls, Vcl.StdCtrls, System.StrUtils;

type
  TBuyMusicForm = class(TForm)
    spSkinStdLabel1:  TspSkinStdLabel;
    rellist:          TspSkinListBox;
    spSkinStdLabel2:  TspSkinStdLabel;
    shoppingcart:     TspSkinListBox;
    addtocartbutton:  TspSkinButton;
    spSkinStdLabel57: TspSkinStdLabel;
    spSkinStdLabel58: TspSkinStdLabel;
    spSkinStdLabel59: TspSkinStdLabel;
    spSkinStdLabel60: TspSkinStdLabel;
    spSkinStdLabel62: TspSkinStdLabel;
    spSkinStdLabel63: TspSkinStdLabel;
    relartist:        TspSkinLabel;
    reltitle:         TspSkinLabel;
    relfmt:           TspSkinLabel;
    relreclabel:      TspSkinLabel;
    reltrklist:       TspSkinListBox;
    relcatno:         TspSkinLabel;
    spSkinButton2:    TspSkinButton;
    spSkinButton3:    TspSkinButton;
    reldesc:          TspSkinMemo;
    spSkinStdLabel3:  TspSkinStdLabel;
    spSkinStdLabel4:  TspSkinStdLabel;
    relcost:          TspSkinLabel;
    spSkinScrollBar1: TspSkinScrollBar;
    spSkinStdLabel5:  TspSkinStdLabel;
    relreldate:       TspSkinLabel;
    spSkinStdLabel6:  TspSkinStdLabel;
    relgenre:         TspSkinLabel;
    spSkinStdLabel7:  TspSkinStdLabel;
    totalcost:        TspSkinLabel;
    spSkinButton1:    TspSkinButton;
    formatchoicelabel: TspSkinStdLabel;
    formatchoice:     TspSkinComboBox;
    bitratelabel:     TspSkinStdLabel;
    bitrate:          TspSkinComboBox;
    itemstatuslabel: TspSkinStdLabel;
    itemstatus: TspSkinLabel;
    spSkinStdLabel8: TspSkinStdLabel;
    shippingcosts: TspSkinLabel;
    shippingetalbl: TspSkinStdLabel;
    shippingeta: TspSkinStdLabel;
    procedure rellistListBoxClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure addtocartbuttonClick(Sender: TObject);
    procedure spSkinButton1Click(Sender: TObject);
    procedure shoppingcartListBoxClick(Sender: TObject);
    procedure formatchoiceClick(Sender: TObject);
  private
    { Private declarations }
    procedure UpdateReleaseDetails;
  public
    { Public declarations }
  end;

var
  BuyMusicForm:        TBuyMusicForm;
  cost:          extended;
  shippingcost:  extended;
  pricepertrack: extended;
  temprel:       IXMLReleaseType;
  // keep these two in sync
  current_cart:  TStrings;
  itemprice: TStrings;
  selectedmusicshop: IXMLStoreType;

procedure InitShopData(Name: string);
procedure ResolveItems;
function GetStockItemID(const catalogno: string): IXMLReleaseIDType;


implementation

uses MainForm;
function finddigitalformatdata(const formatname: string): TStrings;
begin
  Result := TStringList.Create;
  if formatname = 'mp3' then
  begin
    Result.Add('128');
    Result.Add('192');
    Result.Add('320');
  end
  else if formatname = 'wav' then
  begin
    Result.Add('1411');
  end
  else if formatname = 'flac' then
  begin
    Result.Add('lossless');
  end
  else
  begin
    Result.Add('default');
  end;
end;


function GetMusicStore(const Name: string): IXMLStoreType;
var
  i: integer;
  Store: IXMLStoreType;
begin
  Result := nil;
  for i := 0 to gamemusicshops.Count - 1 do
  begin
    Store := gamemusicshops.Store[i];
    if Name = Store.Name then
    begin
      Result := Store;
      Exit;
    end;
  end;
end;

function GetCurrentPricePerTrack(const AFormat: string): extended;
var
  i: integer;
  FormatInfo: IXMLFormatType;
begin
  Result := 0.0;
  for i := 0 to selectedmusicshop.DigitalFormats.Count - 1 do
  begin
    FormatInfo := selectedmusicshop.DigitalFormats.Format[i];
    if AFormat = FormatInfo.Text then
    begin
      Result := FormatInfo.Pricepertrack;
      Exit;
    end;
  end;
end;

procedure InitShopData(Name: string);
var
  ReleaseID: IXMLReleaseIDType;
  DigitalFormat: IXMLFormatType;
  i: integer;
begin
  debug('InitShopData called with Name: ' + Name);
  current_cart.Clear;
  selectedmusicshop := GetMusicStore(Name);
  if selectedmusicshop <> nil then
    debug('selectedmusicshop: found')
  else
    debug('selectedmusicshop: nil');
  if selectedmusicshop <> nil then
  begin
    BuyMusicForm.rellist.Clear;
    debug('MusicStockList.Count: ' + IntToStr(selectedmusicshop.MusicStockList.Count));
    for i := 0 to selectedmusicshop.MusicStockList.Count - 1 do
    begin
      ReleaseID := selectedmusicshop.MusicStockList.ReleaseID[i];
      debug('Processing ReleaseID: ' + ReleaseID.Text);
      temprel := FindReleaseByUID(gamerecordlabels, gamereleases, ReleaseID.Text);
      if temprel <> nil then
        BuyMusicForm.rellist.Items.add(GetReleaseTitle(temprel, gamerecordlabels, True))
      else
        debug('Error: Release not found with UID: ' + ReleaseID.Text);
    end;

    if Pos('Digital', string(selectedmusicshop.MediaType)) > 0 then
    begin
      BuyMusicForm.formatchoicelabel.Visible := True;
      BuyMusicForm.formatchoice.Visible := True;

      BuyMusicForm.formatchoice.Items.Clear;
      for i := 0 to selectedmusicshop.DigitalFormats.Count - 1 do
      begin
        BuyMusicForm.formatchoice.Items.Add(selectedmusicshop.DigitalFormats.Format[i].Text);
      end;

      BuyMusicForm.formatchoice.ItemIndex := 0;
      pricepertrack := GetCurrentPricePerTrack(BuyMusicForm.formatchoice.Text);
      debug('pricepertrack set to: ' + FloatToStr(pricepertrack));
    end
    else
    begin
      BuyMusicForm.formatchoicelabel.Visible := False;
      BuyMusicForm.formatchoice.Visible := False;
    end;
  end;
  resolveitems;
end;

{$R *.dfm}

procedure TBuyMusicForm.UpdateReleaseDetails;
var
  s, f: integer;
  digitalprice: extended;
  stockItem: IXMLReleaseIDType;
begin
  if temprel = nil then
    Exit;

  reltitle.Caption := temprel.Title;
  relartist.Caption := GetReleaseArtist(temprel);
  if temprel.VariousArtists and temprel.Artist.IsEmpty then
    relartist.Caption := 'Various Artists';

  relfmt.Caption := temprel.Format + ' - ' + temprel.FormatSubtype;
  if temprel.CDrFlag then
    relreclabel.Caption := 'CDr'
  else
    relreclabel.Caption := temprel.RecordLabel;
  relcatno.Caption := GetCatalogNo(temprel, gamerecordlabels);
  reldesc.Text := temprel.LabelHypeText;
  reltrklist.Clear;
  relgenre.Caption := temprel.genre;
  relreldate.Caption := FormatDateTime('dd/mm/yy', StrToDate(temprel.ReleaseDate));
  reltrklist.Items.Text := GetTracklist(temprel);

  addtocartbutton.Enabled := current_cart.IndexOf(selectedmusicshop.MusicStockList.ReleaseID[rellist.ItemIndex].text) = -1;

  if temprel.Format = 'Digital' then
  begin
    formatchoicelabel.Visible := True;
    formatchoice.Visible := True;
    bitrate.Visible := True;
    bitratelabel.Visible := True;

    digitalprice := 0.0;
    for s := 0 to temprel.Tracklist.Count - 1 do
    begin
      for f := 0 to temprel.Tracklist.Disc[s].Count - 1 do
      begin
        digitalprice := digitalprice + pricepertrack;
      end;
    end;

    relcost.Caption := Format('%0.2m', [digitalprice]);
    addtocartbutton.Enabled := playerband.cash >= digitalprice;
  end
  else
  begin
    formatchoicelabel.Visible := False;
    formatchoice.Visible := False;
    bitrate.Visible := False;
    bitratelabel.Visible := False;
    stockItem := selectedmusicshop.MusicStockList.ReleaseID[rellist.ItemIndex];
    relcost.Caption := Format('%0.2m', [stockItem.PhysicalCopyPrice]);
    addtocartbutton.Enabled := playerband.cash >= stockItem.PhysicalCopyPrice;
  end;

  if temprel.Artist = Playerband.Name then
  begin
    // FREE TRACKS FOR SELF!!
    relcost.Caption := 'Free';
    addtocartbutton.Enabled := True;
  end;

  if temprel.Format <> 'Digital' then
  begin
    stockItem := selectedmusicshop.MusicStockList.ReleaseID[rellist.ItemIndex];
  debug('stockItem.NextRestockDate: ' + stockItem.NextRestockDate);
  debug('Length of NextRestockDate: ' + IntToStr(Length(stockItem.NextRestockDate)));
  debug('NextRestockDate = empty string: ' + BoolToStr(stockItem.NextRestockDate = '', True));
    itemstatus.Caption := IntToStr(stockItem.PhysicalCopies) + ' copies in stock.';
    if stockItem.PhysicalCopies = 0 then
    begin
      if stockItem.NextRestockDate <> '' then
        itemstatus.Caption := 'Sold out, more available on ' + stockItem.NextRestockDate
      else
        itemstatus.Caption := 'Out of print';
      addtocartbutton.Enabled := False;
    end;
  end
  else
  begin
    itemstatus.Caption := 'n/a (Digital release)';
  end;
end;

procedure TBuyMusicForm.rellistListBoxClick(Sender: TObject);
var
  id: string;
begin
  if rellist.ItemIndex < 0 then Exit;
  id := selectedmusicshop.MusicStockList.ReleaseID[rellist.ItemIndex].Text;
  temprel := FindReleaseByUID(gamerecordlabels, gamereleases, id);
  UpdateReleaseDetails;
end;

function GetStockItemID(const catalogno: string): IXMLReleaseIDType;
var
  i: integer;
  item: IXMLReleaseIDType;
begin
  Result := nil;
  for i := 0 to selectedmusicshop.MusicStockList.Count - 1 do
  begin
    item := selectedmusicshop.MusicStockList.ReleaseID[i];
    if catalogno = item.Text then
    begin
      Result := item;
      Exit;
    end;
  end;
end;

procedure ResolveItems;
var
  s, f, i: integer;
  digitalprice: extended;
  itemcost: extended;
  relid: IXMLReleaseIdType;
  cartItem: string;
begin
  cost := 0;
  shippingcost := 0;
  itemprice.Clear;
  BuyMusicForm.shoppingcart.Clear;

  for cartItem in current_cart do
  begin
    temprel := FindReleaseByUID(gamerecordlabels, gamereleases, returnfirststringfrompath(cartItem));
    if temprel <> nil then
    begin
      itemcost := 0;
      if temprel.artist = Playerband.Name then
      begin
        debug(temprel.title + ' was done by the player so it won''t cost anything!');
      end
      else
      begin
        if temprel.format = 'Digital' then
        begin
          digitalprice := 0.0;
          for s := 0 to temprel.Tracklist.Count - 1 do
          begin
            for f := 0 to temprel.Tracklist.Disc[s].Count - 1 do
            begin
              digitalprice := digitalprice + pricepertrack;
            end;
          end;
          itemcost := digitalprice;
          cost := cost + digitalprice;
        end
        else
        begin
          relid := GetStockItemID(returnfirststringfrompath(cartItem));
          if relid <> nil then
          begin
            cost := cost + relid.PhysicalCopyPrice;
            itemcost := relid.PhysicalCopyPrice;
            shippingcost := shippingcost + selectedmusicshop.PhysicalCopyShippingCost;
          end
          else
          begin
            debug('ERROR: RELEASEID WAS NIL!');
            cost := cost + temprel.retailprice;
            itemcost := temprel.retailprice;
            shippingcost := shippingcost + selectedmusicshop.PhysicalCopyShippingCost;
          end;
        end;
      end;
      BuyMusicForm.shoppingcart.Items.add(GetReleaseTitle(temprel, gamerecordlabels, True) + ' (' + format('%0.2m', [itemcost]) + ')');
      itemprice.Add(floattostr(itemcost));
    end;
  end;

  BuyMusicForm.shippingeta.visible := shippingcost > 0;
  BuyMusicForm.shippingetalbl.visible := shippingcost > 0;
  if shippingcost > 0 then
    BuyMusicForm.shippingeta.Caption := '1-' + inttostr(selectedmusicshop.MaxShippingDays) + ' days'
  else
    BuyMusicForm.shippingeta.Caption := '';

  BuyMusicForm.shippingcosts.Caption := format('%0.2m', [shippingcost]);
  BuyMusicForm.totalcost.Caption := format('%0.2m', [cost]);
end;

procedure TBuyMusicForm.FormCreate(Sender: TObject);
begin
  current_cart := TStringList.Create;
  itemprice := TStringlist.create;
end;

procedure TBuyMusicForm.addtocartbuttonClick(Sender: TObject);
var
  cartEntry: string;
begin
  if rellist.ItemIndex < 0 then Exit;

  cartEntry := selectedmusicshop.MusicStockList.ReleaseID[rellist.ItemIndex].text;
  if temprel.format = 'Digital' then
    cartEntry := cartEntry + ' / ' + formatchoice.Text + ',' + bitrate.Text
  else
    cartEntry := cartEntry + ' / -- ';

  current_cart.Add(cartEntry);
  resolveitems;
  rellistListBoxClick(nil);
end;

procedure TBuyMusicForm.spSkinButton1Click(Sender: TObject);
begin
  if shoppingcart.ItemIndex > -1 then
  begin
    current_cart.Delete(shoppingcart.ItemIndex);
    itemprice.delete(shoppingcart.ItemIndex);
    ResolveItems;
  end;
end;

procedure TBuyMusicForm.shoppingcartListBoxClick(Sender: TObject);
begin
  spSkinButton1.Enabled := shoppingcart.ItemIndex > -1;
end;

procedure TBuyMusicForm.formatchoiceClick(Sender: TObject);
var
  f, s: integer;
  digitalprice: extended;
  theformats: TStrings;
begin
  pricepertrack := GetCurrentPricePerTrack(BuyMusicForm.formatchoice.Text);
  if temprel <> nil then
  begin
    bitrate.Items.Clear;

    theformats := finddigitalformatdata(formatchoice.Text);
    try
      bitrate.Items.Assign(theformats);
      if bitrate.Items.Count > 0 then
        bitrate.ItemIndex := 0;
    finally
      theformats.Free;
    end;

    digitalprice := 0.0;
    for s := 0 to temprel.Tracklist.Count - 1 do
    begin
      for f := 0 to temprel.Tracklist.Disc[s].Count - 1 do
      begin
        digitalprice := digitalprice + pricepertrack;
      end;
    end;

    // cost based on price per track
    relcost.Caption := Format('%0.2m', [digitalprice]);
  end;
end;

end.
