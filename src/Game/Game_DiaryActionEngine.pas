(*

ElektroMania - Diary Action Engine
----------------------------------

This unit contains functions related to adding diary entries to the player's journal.
They are also used by various parts of the editor to preview these entries.

*)


unit Game_DiaryActionEngine;

interface

uses
  System.SysUtils,
  gamestructures, Game.GlobalData,
  RecordLabels, softwareequipment,
  GameEngineConfig, equipmentcategories,
  PlayerDiary,
  samplelibraries,
  helptext,
  hardwareequipment,
  artistpool_predefined;

function ReplaceRandomTextGeneric(thestr: string; thetextdb: IXMLTextDBType): string;
function DiaryActionCreateText_PurchaseHardware(hwitem: IXMLGearItemType;
  textdbID: string): string;
function DiaryActionCreateText_PurchaseSoftware(switem: IXMLSoftwareItemType;
  textdbID: string): string;
function DiaryActionCreateText_PurchaseSamplelib(slitem: IXMLSLibraryItemType;
  textdbID: string): string;
function SongGenerator_GenerateSongName(names_id: string): string;
procedure Add_Diary_Entry(date: string; Text: string);
procedure AddEntry_Player_Enter_Game;
function FindDiaryDate(date: string): IXMLDayType;
function RemixGenerator_GenerateRemixName(names_id: string): string;
procedure AddEntry_Player_Gets_Signed(reclabel: IXMLRecordLabelType;
  contract: IXMLContractType; date: string);
procedure AddEntry_Player_Rejects_Contract(reclabel: IXMLRecordLabelType;
  contract: IXMLContractType; date: string);

implementation



function ReplaceRandomTextGeneric(thestr: string; thetextdb: IXMLTextDBType): string;
var
  temp: string;
  t: integer;
begin
  temp := thestr;
  for t := 0 to thetextdb.RandomTextDB.Count - 1 do
  begin
    temp := StringReplace(temp, '%' + thetextdb.RandomTextDB.RandomText[t].Id +
      '%', GetRandomTextString(thetextdb, thetextdb.RandomTextDB.RandomText[t].Id),
      [rfReplaceAll]);
  end;
  Result := temp;
end;


function FindDiaryDate(date: string): IXMLDayType;
var
  t: integer;
begin
  Result := nil;
  for t := 0 to gameplayerdiary.Count - 1 do
  begin
    if date = gameplayerdiary.day[t].Date then
    begin
      Result := gameplayerdiary.day[t];
      exit;
    end;

  end;

end;

procedure Add_Diary_Entry(date: string; Text: string);
var
  Data: IXMLDayType;
begin
  Data := finddiarydate(date);
  if Data <> nil then
  begin
    Data.Add(Text);
  end else
  begin
    Data := gameplayerdiary.Add;
    Data.Date := date;
    Data.Add(Text);
  end;

end;

procedure AddEntry_Player_Rejects_Contract(reclabel: IXMLRecordLabelType;
  contract: IXMLContractType; date: string);
var
  basetext: string;
begin
  if playerband.Members.Count = 1 then

    basetext := GetSTaticTextString(gamediaryentries, 'DIARYACTION_REJECTED_DEAL_SOLO')
  else
  if playerband.Members.Count > 1 then
    basetext := GetSTaticTextString(gamediaryentries, 'DIARYACTION_REJECTED_DEAL_MULTI');

  basetext := ReplaceRandomTextGeneric(basetext, gamediaryentries);
  basetext := StringReplace(basetext, '%RECORDLABEL%', reclabel.Name, [rfReplaceAll]);
  basetext := StringReplace(basetext, '%EXPIRYDATE%', contract.Contract_expire,
    [rfReplaceAll]);

  basetext := StringReplace(basetext, '%CONTRACTSTARTDATE%',
    contract.Signed_since, [rfReplaceAll]);

  basetext := StringReplace(basetext, '%NUMSINGLES%',
    IntToStr(contract.Release_singles), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%NUMALBUMS%', IntToStr(contract.Release_albums),
    [rfReplaceAll]);
  basetext := StringReplace(basetext, '%ARTISTPERCENT%',
    format('%0.1f%%', [contract.Releaseroyalty_artist * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LABELPERCENT%',
    format('%0.1f%%', [contract.Releaseroyalty_label * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LIVEARTISTPERCENT%',
    format('%0.1f%%', [contract.Livecut_artist * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LIVELABELPERCENT%',
    format('%0.1f%%', [contract.Livecut_label * 100]), [rfReplaceAll]);
  Add_Diary_Entry(date, basetext);
end;

procedure AddEntry_Player_Gets_Signed(reclabel: IXMLRecordLabelType;
  contract: IXMLContractType; date: string);
var
  basetext: string;
begin
  if playerband.Members.Count = 1 then

    basetext := GetSTaticTextString(gamediaryentries, 'DIARYACTION_SIGNED_DEAL_SOLO')
  else
  if playerband.Members.Count > 1 then
    basetext := GetSTaticTextString(gamediaryentries, 'DIARYACTION_SIGNED_DEAL_MULTI');
  basetext := ReplaceRandomTextGeneric(basetext, gamediaryentries);

  basetext := StringReplace(basetext, '%RECORDLABEL%', reclabel.Name, [rfReplaceAll]);
  basetext := StringReplace(basetext, '%EXPIRYDATE%', contract.Contract_expire,
    [rfReplaceAll]);

  basetext := StringReplace(basetext, '%CONTRACTSTARTDATE%',
    contract.Signed_since, [rfReplaceAll]);

  basetext := StringReplace(basetext, '%NUMSINGLES%',
    IntToStr(contract.Release_singles), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%NUMALBUMS%', IntToStr(contract.Release_albums),
    [rfReplaceAll]);
  basetext := StringReplace(basetext, '%ARTISTPERCENT%',
    format('%0.1f%%', [contract.Releaseroyalty_artist * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LABELPERCENT%',
    format('%0.1f%%', [contract.Releaseroyalty_label * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LIVEARTISTPERCENT%',
    format('%0.1f%%', [contract.Livecut_artist * 100]), [rfReplaceAll]);
  basetext := StringReplace(basetext, '%LIVELABELPERCENT%',
    format('%0.1f%%', [contract.Livecut_label * 100]), [rfReplaceAll]);
  Add_Diary_Entry(date, basetext);
end;

procedure AddEntry_Player_Enter_Game;
var
  basetext: string;
  startcash, cash: extended;
begin
  startcash := StartingCash;
  cash := playerband.cash;
  if Player.PrimaryRole = 'Producer' then
    basetext := GetStaticTextString(gamediaryentries,
      'DIARYACTION_ENTER_WORLD_PRODUCER');
  if Player.PrimaryRole = 'DJ' then
    basetext := GetStaticTextString(gamediaryentries, 'DIARYACTION_ENTER_WORLD_DJ');
  // add other types here also!!! to be done, though. dj & producer will be fine for now


  basetext := StringReplace(basetext, '%CITY%', player.City, [rfReplaceAll]);
  basetext := StringReplace(basetext, '%COUNTRY%', player.Country, [rfReplaceAll]);
  basetext := StringReplace(basetext, '%PROJECTNAME%', playerband.Name, [rfReplaceAll]);
  basetext := StringReplace(basetext, '%MONEY%', format('%0.0m', [cash]),
    [rfReplaceAll]);

  basetext := StringReplace(basetext, '%STARTMONEY%', format('%0.0m', [startcash]),
    [rfReplaceAll]);
  Add_Diary_Entry(DateToStr(game_date), basetext);
end;


function ReplaceRandomText(thestr: string): string;
var
  temp: string;
  t: integer;
begin
  temp := thestr;
  for t := 0 to gamediaryentries.RandomTextDB.Count - 1 do
  begin
    temp := StringReplace(temp, '%' +
      gamediaryentries.RandomTextDB.RandomText[t].Id + '%',
      GetRandomTextString(gamediaryentries,
      gamediaryentries.RandomTextDB.RandomText[t].Id), [rfReplaceAll]);
  end;
  Result := temp;
end;


function ReplaceRandomText_DB(db: IXMLTextDBType; thestr: string): string;
var
  temp: string;
  t: integer;
begin
  temp := thestr;
  for t := 0 to DB.RandomTextDB.Count - 1 do
  begin
    temp := StringReplace(temp, '%' + DB.RandomTextDB.RandomText[t].Id +
      '%', GetRandomTextString(db, DB.RandomTextDB.RandomText[t].Id), [rfReplaceAll]);
  end;
  Result := temp;
end;

function DiaryActionCreateText_PurchaseHardware(hwitem: IXMLGearItemType;
  textdbID: string): string;
var
  hwprice: extended;
  temp: string;
begin
  hwprice := hwitem.Price.BasicPrice;
  temp := GetStaticTextString(gamediaryentries, textdbid);
  temp := ReplaceRandomText(temp);
  temp := StringReplace(temp, '%MANUFACTURER%', hwitem.Manufacturer, [rfReplaceAll]);
  temp := StringReplace(temp, '%PRICE%', format('%0.2m', [hwprice]), [rfReplaceAll]);
  temp := StringReplace(temp, '%MODEL%', hwitem.Name, [rfReplaceAll]);
  temp := StringReplace(temp, '%MAINCATEGORY%', hwitem.Categorization.MainCategory,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%SUBCATEGORY%', hwitem.Categorization.SubCategory,
    [rfReplaceAll]);
  Result := temp;
end;

function RemixGenerator_GenerateRemixName(names_id: string): string;
var
  temp: string;
begin
  temp := GetStaticTextString(remixtitles, names_id);
  temp := ReplaceRandomText_DB(remixtitles, temp);
  Result := temp;
end;

function SongGenerator_GenerateSongName(names_id: string): string;
var
  temp: string;
begin
  temp := GetStaticTextString(songnamegenerators, names_id);
  temp := ReplaceRandomText_DB(songnamegenerators, temp);
  Result := temp;
end;



function DiaryActionCreateText_PurchaseSoftware(switem: IXMLSoftwareItemType;
  textdbID: string): string;
var
  swprice: extended;
  temp: string;
begin
  swprice := switem.Price;
  temp := GetStaticTextString(gamediaryentries, textdbid);
  temp := ReplaceRandomText(temp);
  temp := StringReplace(temp, '%MANUFACTURER%', switem.Manufacturer, [rfReplaceAll]);
  temp := StringReplace(temp, '%PRICE%', format('%0.2m', [swprice]), [rfReplaceAll]);
  temp := StringReplace(temp, '%MODEL%', switem.Name, [rfReplaceAll]);
  temp := StringReplace(temp, '%MAINCATEGORY%', switem.Categorization.MainCategory,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%SUBCATEGORY%', switem.Categorization.SubCategory,
    [rfReplaceAll]);
  Result := temp;
end;

function DiaryActionCreateText_PurchaseSamplelib(slitem: IXMLSLibraryItemType;
  textdbID: string): string;
var
  slprice: extended;
  temp: string;
begin
  slprice := slitem.Price;
  temp := GetStaticTextString(gamediaryentries, textdbid);
  temp := ReplaceRandomText(temp);
  temp := StringReplace(temp, '%MANUFACTURER%', slitem.Manufacturer, [rfReplaceAll]);
  temp := StringReplace(temp, '%PRICE%', format('%0.2m', [slprice]), [rfReplaceAll]);
  temp := StringReplace(temp, '%NAME%', slitem.Name, [rfReplaceAll]);
  temp := StringReplace(temp, '%MAINCATEGORY%', slitem.Categorization.MainCategory,
    [rfReplaceAll]);
  temp := StringReplace(temp, '%SUBCATEGORY%', slitem.Categorization.SubCategory,
    [rfReplaceAll]);
  Result := temp;
end;

end.

