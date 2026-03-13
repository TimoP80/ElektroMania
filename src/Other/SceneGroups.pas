
{*****************************************************************************************}
{                                                                                         }
{                                    XML Data Binding                                     }
{                                                                                         }
{         Generated on: 25.8.2011 19:29:35                                                }
{       Generated from: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\SceneGroups.xdb   }
{   Settings stored in: C:\CodeProjects\ElektroMania\Data\Mods\base\XML\SceneGroups.xdb   }
{                                                                                         }
{*****************************************************************************************}

unit SceneGroups;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLReleaseGroupDBType = interface;
  IXMLSceneGroupType = interface;
  IXMLReleaseCommentMessagesType = interface;
  IXMLMsgDataType = interface;
  IXMLReleaseNoteMessagesType = interface;
  IXMLNFOSettingsType = interface;
  IXMLReleaseGenresType = interface;
  IXMLReleaseFormatsType = interface;
  IXMLOutputFormatsType = interface;

{ IXMLReleaseGroupDBType }

  IXMLReleaseGroupDBType = interface(IXMLNodeCollection)
    ['{ED2B9E36-CD89-4047-A280-6A9FD07F60A1}']
    { Property Accessors }
    function Get_SceneGroup(Index: Integer): IXMLSceneGroupType;
    { Methods & Properties }
    function Add: IXMLSceneGroupType;
    function Insert(const Index: Integer): IXMLSceneGroupType;
    property SceneGroup[Index: Integer]: IXMLSceneGroupType read Get_SceneGroup; default;
  end;

{ IXMLSceneGroupType }

  IXMLSceneGroupType = interface(IXMLNode)
    ['{F05AB7DB-0A86-4800-B0C8-95F01C4E17F1}']
    { Property Accessors }
    function Get_ReleaseCommentMessages: IXMLReleaseCommentMessagesType;
    function Get_ReleaseNoteMessages: IXMLReleaseNoteMessagesType;
    function Get_NFOSettings: IXMLNFOSettingsType;
    function Get_Name: WideString;
    function Get_Abbreviation: WideString;
    function Get_ReleaseGenres: IXMLReleaseGenresType;
    function Get_ReleaseFormats: IXMLReleaseFormatsType;
    function Get_GroupSkill: Integer;
    function Get_OutputFormats: IXMLOutputFormatsType;
    function Get_GroupComment: WideString;
    function Get_NFOTemplate: WideString;
    function Get_IncludeCatalogNo: Boolean;
    procedure Set_Name(Value: WideString);
    procedure Set_Abbreviation(Value: WideString);
    procedure Set_GroupSkill(Value: Integer);
    procedure Set_GroupComment(Value: WideString);
    procedure Set_NFOTemplate(Value: WideString);
    procedure Set_IncludeCatalogNo(Value: Boolean);
    { Methods & Properties }
    property ReleaseCommentMessages: IXMLReleaseCommentMessagesType read Get_ReleaseCommentMessages;
    property ReleaseNoteMessages: IXMLReleaseNoteMessagesType read Get_ReleaseNoteMessages;
    property NFOSettings: IXMLNFOSettingsType read Get_NFOSettings;
    property Name: WideString read Get_Name write Set_Name;
    property Abbreviation: WideString read Get_Abbreviation write Set_Abbreviation;
    property ReleaseGenres: IXMLReleaseGenresType read Get_ReleaseGenres;
    property ReleaseFormats: IXMLReleaseFormatsType read Get_ReleaseFormats;
    property GroupSkill: Integer read Get_GroupSkill write Set_GroupSkill;
    property OutputFormats: IXMLOutputFormatsType read Get_OutputFormats;
    property GroupComment: WideString read Get_GroupComment write Set_GroupComment;
    property NFOTemplate: WideString read Get_NFOTemplate write Set_NFOTemplate;
    property IncludeCatalogNo: Boolean read Get_IncludeCatalogNo write Set_IncludeCatalogNo;
  end;

{ IXMLReleaseCommentMessagesType }

  IXMLReleaseCommentMessagesType = interface(IXMLNodeCollection)
    ['{7117782B-DF18-4850-8358-30075665BF57}']
    { Property Accessors }
    function Get_MsgData(Index: Integer): IXMLMsgDataType;
    { Methods & Properties }
    function Add: IXMLMsgDataType;
    function Insert(const Index: Integer): IXMLMsgDataType;
    property MsgData[Index: Integer]: IXMLMsgDataType read Get_MsgData; default;
  end;

{ IXMLMsgDataType }

  IXMLMsgDataType = interface(IXMLNodeCollection)
    ['{4E7C1367-B545-49FF-8C97-40353D5DE1E1}']
    { Property Accessors }
    function Get_Id: WideString;
    function Get_RandomMsg(Index: Integer): WideString;
    procedure Set_Id(Value: WideString);
    { Methods & Properties }
    function Add(const RandomMsg: WideString): IXMLNode;
    function Insert(const Index: Integer; const RandomMsg: WideString): IXMLNode;
    property Id: WideString read Get_Id write Set_Id;
    property RandomMsg[Index: Integer]: WideString read Get_RandomMsg; default;
  end;

{ IXMLReleaseNoteMessagesType }

  IXMLReleaseNoteMessagesType = interface(IXMLNodeCollection)
    ['{5BC1775A-49F4-4E75-8C92-A8323FD4CD2F}']
    { Property Accessors }
    function Get_MsgData(Index: Integer): IXMLMsgDataType;
    { Methods & Properties }
    function Add: IXMLMsgDataType;
    function Insert(const Index: Integer): IXMLMsgDataType;
    property MsgData[Index: Integer]: IXMLMsgDataType read Get_MsgData; default;
  end;

{ IXMLNFOSettingsType }

  IXMLNFOSettingsType = interface(IXMLNode)
    ['{E0BD0D85-A112-459B-9425-9E8006143026}']
    { Property Accessors }
    function Get_WordWrapWidth: Integer;
    function Get_CenteringLength: Integer;
    function Get_MaxTitleLength: Integer;
    function Get_TrackListFormatLine: WideString;
    function Get_TrackListTotalsOneCD: WideString;
    function Get_TrackListTotalsMultiCD: WideString;
    procedure Set_WordWrapWidth(Value: Integer);
    procedure Set_CenteringLength(Value: Integer);
    procedure Set_MaxTitleLength(Value: Integer);
    procedure Set_TrackListFormatLine(Value: WideString);
    procedure Set_TrackListTotalsOneCD(Value: WideString);
    procedure Set_TrackListTotalsMultiCD(Value: WideString);
    { Methods & Properties }
    property WordWrapWidth: Integer read Get_WordWrapWidth write Set_WordWrapWidth;
    property CenteringLength: Integer read Get_CenteringLength write Set_CenteringLength;
    property MaxTitleLength: Integer read Get_MaxTitleLength write Set_MaxTitleLength;
    property TrackListFormatLine: WideString read Get_TrackListFormatLine write Set_TrackListFormatLine;
    property TrackListTotalsOneCD: WideString read Get_TrackListTotalsOneCD write Set_TrackListTotalsOneCD;
    property TrackListTotalsMultiCD: WideString read Get_TrackListTotalsMultiCD write Set_TrackListTotalsMultiCD;
  end;

{ IXMLReleaseGenresType }

  IXMLReleaseGenresType = interface(IXMLNodeCollection)
    ['{80EAAD3F-4AE7-4D46-85A1-29698F64778F}']
    { Property Accessors }
    function Get_RelGenreData(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const RelGenreData: WideString): IXMLNode;
    function Insert(const Index: Integer; const RelGenreData: WideString): IXMLNode;
    property RelGenreData[Index: Integer]: WideString read Get_RelGenreData; default;
  end;

{ IXMLReleaseFormatsType }

  IXMLReleaseFormatsType = interface(IXMLNodeCollection)
    ['{66A79FD2-847B-4E4E-9C09-9945572CF4FE}']
    { Property Accessors }
    function Get_RelFMT(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const RelFMT: WideString): IXMLNode;
    function Insert(const Index: Integer; const RelFMT: WideString): IXMLNode;
    property RelFMT[Index: Integer]: WideString read Get_RelFMT; default;
  end;

{ IXMLOutputFormatsType }

  IXMLOutputFormatsType = interface(IXMLNodeCollection)
    ['{4B437142-B599-40F0-A07B-BA458C837F54}']
    { Property Accessors }
    function Get_OutFMT(Index: Integer): WideString;
    { Methods & Properties }
    function Add(const OutFMT: WideString): IXMLNode;
    function Insert(const Index: Integer; const OutFMT: WideString): IXMLNode;
    property OutFMT[Index: Integer]: WideString read Get_OutFMT; default;
  end;

{ Forward Decls }

  TXMLReleaseGroupDBType = class;
  TXMLSceneGroupType = class;
  TXMLReleaseCommentMessagesType = class;
  TXMLMsgDataType = class;
  TXMLReleaseNoteMessagesType = class;
  TXMLNFOSettingsType = class;
  TXMLReleaseGenresType = class;
  TXMLReleaseFormatsType = class;
  TXMLOutputFormatsType = class;

{ TXMLReleaseGroupDBType }

  TXMLReleaseGroupDBType = class(TXMLNodeCollection, IXMLReleaseGroupDBType)
  protected
    { IXMLReleaseGroupDBType }
    function Get_SceneGroup(Index: Integer): IXMLSceneGroupType;
    function Add: IXMLSceneGroupType;
    function Insert(const Index: Integer): IXMLSceneGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSceneGroupType }

  TXMLSceneGroupType = class(TXMLNode, IXMLSceneGroupType)
  protected
    { IXMLSceneGroupType }
    function Get_ReleaseCommentMessages: IXMLReleaseCommentMessagesType;
    function Get_ReleaseNoteMessages: IXMLReleaseNoteMessagesType;
    function Get_NFOSettings: IXMLNFOSettingsType;
    function Get_Name: WideString;
    function Get_Abbreviation: WideString;
    function Get_ReleaseGenres: IXMLReleaseGenresType;
    function Get_ReleaseFormats: IXMLReleaseFormatsType;
    function Get_GroupSkill: Integer;
    function Get_OutputFormats: IXMLOutputFormatsType;
    function Get_GroupComment: WideString;
    function Get_NFOTemplate: WideString;
    function Get_IncludeCatalogNo: Boolean;
    procedure Set_Name(Value: WideString);
    procedure Set_Abbreviation(Value: WideString);
    procedure Set_GroupSkill(Value: Integer);
    procedure Set_GroupComment(Value: WideString);
    procedure Set_NFOTemplate(Value: WideString);
    procedure Set_IncludeCatalogNo(Value: Boolean);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseCommentMessagesType }

  TXMLReleaseCommentMessagesType = class(TXMLNodeCollection, IXMLReleaseCommentMessagesType)
  protected
    { IXMLReleaseCommentMessagesType }
    function Get_MsgData(Index: Integer): IXMLMsgDataType;
    function Add: IXMLMsgDataType;
    function Insert(const Index: Integer): IXMLMsgDataType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMsgDataType }

  TXMLMsgDataType = class(TXMLNodeCollection, IXMLMsgDataType)
  protected
    { IXMLMsgDataType }
    function Get_Id: WideString;
    function Get_RandomMsg(Index: Integer): WideString;
    procedure Set_Id(Value: WideString);
    function Add(const RandomMsg: WideString): IXMLNode;
    function Insert(const Index: Integer; const RandomMsg: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseNoteMessagesType }

  TXMLReleaseNoteMessagesType = class(TXMLNodeCollection, IXMLReleaseNoteMessagesType)
  protected
    { IXMLReleaseNoteMessagesType }
    function Get_MsgData(Index: Integer): IXMLMsgDataType;
    function Add: IXMLMsgDataType;
    function Insert(const Index: Integer): IXMLMsgDataType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLNFOSettingsType }

  TXMLNFOSettingsType = class(TXMLNode, IXMLNFOSettingsType)
  protected
    { IXMLNFOSettingsType }
    function Get_WordWrapWidth: Integer;
    function Get_CenteringLength: Integer;
    function Get_MaxTitleLength: Integer;
    function Get_TrackListFormatLine: WideString;
    function Get_TrackListTotalsOneCD: WideString;
    function Get_TrackListTotalsMultiCD: WideString;
    procedure Set_WordWrapWidth(Value: Integer);
    procedure Set_CenteringLength(Value: Integer);
    procedure Set_MaxTitleLength(Value: Integer);
    procedure Set_TrackListFormatLine(Value: WideString);
    procedure Set_TrackListTotalsOneCD(Value: WideString);
    procedure Set_TrackListTotalsMultiCD(Value: WideString);
  end;

{ TXMLReleaseGenresType }

  TXMLReleaseGenresType = class(TXMLNodeCollection, IXMLReleaseGenresType)
  protected
    { IXMLReleaseGenresType }
    function Get_RelGenreData(Index: Integer): WideString;
    function Add(const RelGenreData: WideString): IXMLNode;
    function Insert(const Index: Integer; const RelGenreData: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLReleaseFormatsType }

  TXMLReleaseFormatsType = class(TXMLNodeCollection, IXMLReleaseFormatsType)
  protected
    { IXMLReleaseFormatsType }
    function Get_RelFMT(Index: Integer): WideString;
    function Add(const RelFMT: WideString): IXMLNode;
    function Insert(const Index: Integer; const RelFMT: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLOutputFormatsType }

  TXMLOutputFormatsType = class(TXMLNodeCollection, IXMLOutputFormatsType)
  protected
    { IXMLOutputFormatsType }
    function Get_OutFMT(Index: Integer): WideString;
    function Add(const OutFMT: WideString): IXMLNode;
    function Insert(const Index: Integer; const OutFMT: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ Global Functions }

function GetReleaseGroupDB(Doc: IXMLDocument): IXMLReleaseGroupDBType;
function LoadReleaseGroupDB(const FileName: WideString): IXMLReleaseGroupDBType;
function NewReleaseGroupDB: IXMLReleaseGroupDBType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetReleaseGroupDB(Doc: IXMLDocument): IXMLReleaseGroupDBType;
begin
  Result := Doc.GetDocBinding('ReleaseGroupDB', TXMLReleaseGroupDBType, TargetNamespace) as IXMLReleaseGroupDBType;
end;

function LoadReleaseGroupDB(const FileName: WideString): IXMLReleaseGroupDBType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ReleaseGroupDB', TXMLReleaseGroupDBType, TargetNamespace) as IXMLReleaseGroupDBType;
end;

function NewReleaseGroupDB: IXMLReleaseGroupDBType;
begin
  Result := NewXMLDocument.GetDocBinding('ReleaseGroupDB', TXMLReleaseGroupDBType, TargetNamespace) as IXMLReleaseGroupDBType;
end;

{ TXMLReleaseGroupDBType }

procedure TXMLReleaseGroupDBType.AfterConstruction;
begin
  RegisterChildNode('SceneGroup', TXMLSceneGroupType);
  ItemTag := 'SceneGroup';
  ItemInterface := IXMLSceneGroupType;
  inherited;
end;

function TXMLReleaseGroupDBType.Get_SceneGroup(Index: Integer): IXMLSceneGroupType;
begin
  Result := List[Index] as IXMLSceneGroupType;
end;

function TXMLReleaseGroupDBType.Add: IXMLSceneGroupType;
begin
  Result := AddItem(-1) as IXMLSceneGroupType;
end;

function TXMLReleaseGroupDBType.Insert(const Index: Integer): IXMLSceneGroupType;
begin
  Result := AddItem(Index) as IXMLSceneGroupType;
end;

{ TXMLSceneGroupType }

procedure TXMLSceneGroupType.AfterConstruction;
begin
  RegisterChildNode('ReleaseCommentMessages', TXMLReleaseCommentMessagesType);
  RegisterChildNode('ReleaseNoteMessages', TXMLReleaseNoteMessagesType);
  RegisterChildNode('NFOSettings', TXMLNFOSettingsType);
  RegisterChildNode('ReleaseGenres', TXMLReleaseGenresType);
  RegisterChildNode('ReleaseFormats', TXMLReleaseFormatsType);
  RegisterChildNode('OutputFormats', TXMLOutputFormatsType);
  inherited;
end;

function TXMLSceneGroupType.Get_ReleaseCommentMessages: IXMLReleaseCommentMessagesType;
begin
  Result := ChildNodes['ReleaseCommentMessages'] as IXMLReleaseCommentMessagesType;
end;

function TXMLSceneGroupType.Get_ReleaseNoteMessages: IXMLReleaseNoteMessagesType;
begin
  Result := ChildNodes['ReleaseNoteMessages'] as IXMLReleaseNoteMessagesType;
end;

function TXMLSceneGroupType.Get_NFOSettings: IXMLNFOSettingsType;
begin
  Result := ChildNodes['NFOSettings'] as IXMLNFOSettingsType;
end;

function TXMLSceneGroupType.Get_Name: WideString;
begin
  Result := ChildNodes['Name'].Text;
end;

procedure TXMLSceneGroupType.Set_Name(Value: WideString);
begin
  ChildNodes['Name'].NodeValue := Value;
end;

function TXMLSceneGroupType.Get_Abbreviation: WideString;
begin
  Result := ChildNodes['Abbreviation'].Text;
end;

procedure TXMLSceneGroupType.Set_Abbreviation(Value: WideString);
begin
  ChildNodes['Abbreviation'].NodeValue := Value;
end;

function TXMLSceneGroupType.Get_ReleaseGenres: IXMLReleaseGenresType;
begin
  Result := ChildNodes['ReleaseGenres'] as IXMLReleaseGenresType;
end;

function TXMLSceneGroupType.Get_ReleaseFormats: IXMLReleaseFormatsType;
begin
  Result := ChildNodes['ReleaseFormats'] as IXMLReleaseFormatsType;
end;

function TXMLSceneGroupType.Get_GroupSkill: Integer;
begin
  Result := ChildNodes['GroupSkill'].NodeValue;
end;

procedure TXMLSceneGroupType.Set_GroupSkill(Value: Integer);
begin
  ChildNodes['GroupSkill'].NodeValue := Value;
end;

function TXMLSceneGroupType.Get_OutputFormats: IXMLOutputFormatsType;
begin
  Result := ChildNodes['OutputFormats'] as IXMLOutputFormatsType;
end;

function TXMLSceneGroupType.Get_GroupComment: WideString;
begin
  Result := ChildNodes['GroupComment'].Text;
end;

procedure TXMLSceneGroupType.Set_GroupComment(Value: WideString);
begin
  ChildNodes['GroupComment'].NodeValue := Value;
end;

function TXMLSceneGroupType.Get_NFOTemplate: WideString;
begin
  Result := ChildNodes['NFOTemplate'].Text;
end;

procedure TXMLSceneGroupType.Set_NFOTemplate(Value: WideString);
begin
  ChildNodes['NFOTemplate'].NodeValue := Value;
end;

function TXMLSceneGroupType.Get_IncludeCatalogNo: Boolean;
begin
  Result := ChildNodes['IncludeCatalogNo'].NodeValue;
end;

procedure TXMLSceneGroupType.Set_IncludeCatalogNo(Value: Boolean);
begin
  ChildNodes['IncludeCatalogNo'].NodeValue := Value;
end;

{ TXMLReleaseCommentMessagesType }

procedure TXMLReleaseCommentMessagesType.AfterConstruction;
begin
  RegisterChildNode('MsgData', TXMLMsgDataType);
  ItemTag := 'MsgData';
  ItemInterface := IXMLMsgDataType;
  inherited;
end;

function TXMLReleaseCommentMessagesType.Get_MsgData(Index: Integer): IXMLMsgDataType;
begin
  Result := List[Index] as IXMLMsgDataType;
end;

function TXMLReleaseCommentMessagesType.Add: IXMLMsgDataType;
begin
  Result := AddItem(-1) as IXMLMsgDataType;
end;

function TXMLReleaseCommentMessagesType.Insert(const Index: Integer): IXMLMsgDataType;
begin
  Result := AddItem(Index) as IXMLMsgDataType;
end;

{ TXMLMsgDataType }

procedure TXMLMsgDataType.AfterConstruction;
begin
  ItemTag := 'RandomMsg';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLMsgDataType.Get_Id: WideString;
begin
  Result := AttributeNodes['id'].Text;
end;

procedure TXMLMsgDataType.Set_Id(Value: WideString);
begin
  SetAttribute('id', Value);
end;

function TXMLMsgDataType.Get_RandomMsg(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLMsgDataType.Add(const RandomMsg: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := RandomMsg;
end;

function TXMLMsgDataType.Insert(const Index: Integer; const RandomMsg: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := RandomMsg;
end;

{ TXMLReleaseNoteMessagesType }

procedure TXMLReleaseNoteMessagesType.AfterConstruction;
begin
  RegisterChildNode('MsgData', TXMLMsgDataType);
  ItemTag := 'MsgData';
  ItemInterface := IXMLMsgDataType;
  inherited;
end;

function TXMLReleaseNoteMessagesType.Get_MsgData(Index: Integer): IXMLMsgDataType;
begin
  Result := List[Index] as IXMLMsgDataType;
end;

function TXMLReleaseNoteMessagesType.Add: IXMLMsgDataType;
begin
  Result := AddItem(-1) as IXMLMsgDataType;
end;

function TXMLReleaseNoteMessagesType.Insert(const Index: Integer): IXMLMsgDataType;
begin
  Result := AddItem(Index) as IXMLMsgDataType;
end;

{ TXMLNFOSettingsType }

function TXMLNFOSettingsType.Get_WordWrapWidth: Integer;
begin
  Result := ChildNodes['WordWrapWidth'].NodeValue;
end;

procedure TXMLNFOSettingsType.Set_WordWrapWidth(Value: Integer);
begin
  ChildNodes['WordWrapWidth'].NodeValue := Value;
end;

function TXMLNFOSettingsType.Get_CenteringLength: Integer;
begin
  Result := ChildNodes['CenteringLength'].NodeValue;
end;

procedure TXMLNFOSettingsType.Set_CenteringLength(Value: Integer);
begin
  ChildNodes['CenteringLength'].NodeValue := Value;
end;

function TXMLNFOSettingsType.Get_MaxTitleLength: Integer;
begin
  Result := ChildNodes['MaxTitleLength'].NodeValue;
end;

procedure TXMLNFOSettingsType.Set_MaxTitleLength(Value: Integer);
begin
  ChildNodes['MaxTitleLength'].NodeValue := Value;
end;

function TXMLNFOSettingsType.Get_TrackListFormatLine: WideString;
begin
  Result := ChildNodes['TrackListFormatLine'].Text;
end;

procedure TXMLNFOSettingsType.Set_TrackListFormatLine(Value: WideString);
begin
  ChildNodes['TrackListFormatLine'].NodeValue := Value;
end;

function TXMLNFOSettingsType.Get_TrackListTotalsOneCD: WideString;
begin
  Result := ChildNodes['TrackListTotalsOneCD'].Text;
end;

procedure TXMLNFOSettingsType.Set_TrackListTotalsOneCD(Value: WideString);
begin
  ChildNodes['TrackListTotalsOneCD'].NodeValue := Value;
end;

function TXMLNFOSettingsType.Get_TrackListTotalsMultiCD: WideString;
begin
  Result := ChildNodes['TrackListTotalsMultiCD'].Text;
end;

procedure TXMLNFOSettingsType.Set_TrackListTotalsMultiCD(Value: WideString);
begin
  ChildNodes['TrackListTotalsMultiCD'].NodeValue := Value;
end;

{ TXMLReleaseGenresType }

procedure TXMLReleaseGenresType.AfterConstruction;
begin
  ItemTag := 'RelGenreData';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLReleaseGenresType.Get_RelGenreData(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLReleaseGenresType.Add(const RelGenreData: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := RelGenreData;
end;

function TXMLReleaseGenresType.Insert(const Index: Integer; const RelGenreData: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := RelGenreData;
end;

{ TXMLReleaseFormatsType }

procedure TXMLReleaseFormatsType.AfterConstruction;
begin
  ItemTag := 'RelFMT';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLReleaseFormatsType.Get_RelFMT(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLReleaseFormatsType.Add(const RelFMT: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := RelFMT;
end;

function TXMLReleaseFormatsType.Insert(const Index: Integer; const RelFMT: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := RelFMT;
end;

{ TXMLOutputFormatsType }

procedure TXMLOutputFormatsType.AfterConstruction;
begin
  ItemTag := 'OutFMT';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLOutputFormatsType.Get_OutFMT(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLOutputFormatsType.Add(const OutFMT: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := OutFMT;
end;

function TXMLOutputFormatsType.Insert(const Index: Integer; const OutFMT: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := OutFMT;
end;

end. 