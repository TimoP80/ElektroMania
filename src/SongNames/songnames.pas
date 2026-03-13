
{****************************************************************************}
{                                                                            }
{                              XML Data Binding                              }
{                                                                            }
{         Generated on: 13.9.2007 23:27:10                                   }
{       Generated from: C:\CodeProjects\SuperstarDJ\data\XML\songnames.xml   }
{   Settings stored in: C:\CodeProjects\SuperstarDJ\data\XML\songnames.xdb   }
{                                                                            }
{****************************************************************************}

unit songnames;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLSongNamesType = interface;
  IXMLSongNameGroupType = interface;
  IXMLSongNameGroupTypeList = interface;

{ IXMLSongNamesType }

  IXMLSongNamesType = interface(IXMLNodeCollection)
    ['{0F36997E-2A5A-4963-8243-0D7F58C80F15}']
    { Property Accessors }
    function Get_SongNameGroup(Index: Integer): IXMLSongNameGroupType;
    { Methods & Properties }
    function Add: IXMLSongNameGroupType;
    function Insert(const Index: Integer): IXMLSongNameGroupType;
    property SongNameGroup[Index: Integer]: IXMLSongNameGroupType read Get_SongNameGroup; default;
  end;

{ IXMLSongNameGroupType }

  IXMLSongNameGroupType = interface(IXMLNodeCollection)
    ['{41516D4C-482C-4D73-A5D8-406F85A8F155}']
    { Property Accessors }
    function Get_Genre: WideString;
    function Get_Name(Index: Integer): WideString;
    procedure Set_Genre(Value: WideString);
    { Methods & Properties }
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
    property Genre: WideString read Get_Genre write Set_Genre;
    property Name[Index: Integer]: WideString read Get_Name; default;
  end;

{ IXMLSongNameGroupTypeList }

  IXMLSongNameGroupTypeList = interface(IXMLNodeCollection)
    ['{9590EA7D-1F82-4081-AE6F-A4604E762980}']
    { Methods & Properties }
    function Add: IXMLSongNameGroupType;
    function Insert(const Index: Integer): IXMLSongNameGroupType;
    function Get_Item(Index: Integer): IXMLSongNameGroupType;
    property Items[Index: Integer]: IXMLSongNameGroupType read Get_Item; default;
  end;

{ Forward Decls }

  TXMLSongNamesType = class;
  TXMLSongNameGroupType = class;
  TXMLSongNameGroupTypeList = class;

{ TXMLSongNamesType }

  TXMLSongNamesType = class(TXMLNodeCollection, IXMLSongNamesType)
  protected
    { IXMLSongNamesType }
    function Get_SongNameGroup(Index: Integer): IXMLSongNameGroupType;
    function Add: IXMLSongNameGroupType;
    function Insert(const Index: Integer): IXMLSongNameGroupType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongNameGroupType }

  TXMLSongNameGroupType = class(TXMLNodeCollection, IXMLSongNameGroupType)
  protected
    { IXMLSongNameGroupType }
    function Get_Genre: WideString;
    function Get_Name(Index: Integer): WideString;
    procedure Set_Genre(Value: WideString);
    function Add(const Name: WideString): IXMLNode;
    function Insert(const Index: Integer; const Name: WideString): IXMLNode;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSongNameGroupTypeList }

  TXMLSongNameGroupTypeList = class(TXMLNodeCollection, IXMLSongNameGroupTypeList)
  protected
    { IXMLSongNameGroupTypeList }
    function Add: IXMLSongNameGroupType;
    function Insert(const Index: Integer): IXMLSongNameGroupType;
    function Get_Item(Index: Integer): IXMLSongNameGroupType;
  end;

{ Global Functions }

function GetSongNames(Doc: IXMLDocument): IXMLSongNamesType;
function LoadSongNames(const FileName: WideString): IXMLSongNamesType;
function NewSongNames: IXMLSongNamesType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetSongNames(Doc: IXMLDocument): IXMLSongNamesType;
begin
  Result := Doc.GetDocBinding('SongNames', TXMLSongNamesType, TargetNamespace) as IXMLSongNamesType;
end;

function LoadSongNames(const FileName: WideString): IXMLSongNamesType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('SongNames', TXMLSongNamesType, TargetNamespace) as IXMLSongNamesType;
end;

function NewSongNames: IXMLSongNamesType;
begin
  Result := NewXMLDocument.GetDocBinding('SongNames', TXMLSongNamesType, TargetNamespace) as IXMLSongNamesType;
end;

{ TXMLSongNamesType }

procedure TXMLSongNamesType.AfterConstruction;
begin
  RegisterChildNode('SongNameGroup', TXMLSongNameGroupType);
  ItemTag := 'SongNameGroup';
  ItemInterface := IXMLSongNameGroupType;
  inherited;
end;

function TXMLSongNamesType.Get_SongNameGroup(Index: Integer): IXMLSongNameGroupType;
begin
  Result := List[Index] as IXMLSongNameGroupType;
end;

function TXMLSongNamesType.Add: IXMLSongNameGroupType;
begin
  Result := AddItem(-1) as IXMLSongNameGroupType;
end;

function TXMLSongNamesType.Insert(const Index: Integer): IXMLSongNameGroupType;
begin
  Result := AddItem(Index) as IXMLSongNameGroupType;
end;

{ TXMLSongNameGroupType }

procedure TXMLSongNameGroupType.AfterConstruction;
begin
  ItemTag := 'name';
  ItemInterface := IXMLNode;
  inherited;
end;

function TXMLSongNameGroupType.Get_Genre: WideString;
begin
  Result := AttributeNodes['genre'].Text;
end;

procedure TXMLSongNameGroupType.Set_Genre(Value: WideString);
begin
  SetAttribute('genre', Value);
end;

function TXMLSongNameGroupType.Get_Name(Index: Integer): WideString;
begin
  Result := List[Index].Text;
end;

function TXMLSongNameGroupType.Add(const Name: WideString): IXMLNode;
begin
  Result := AddItem(-1);
  Result.NodeValue := Name;
end;

function TXMLSongNameGroupType.Insert(const Index: Integer; const Name: WideString): IXMLNode;
begin
  Result := AddItem(Index);
  Result.NodeValue := Name;
end;

{ TXMLSongNameGroupTypeList }

function TXMLSongNameGroupTypeList.Add: IXMLSongNameGroupType;
begin
  Result := AddItem(-1) as IXMLSongNameGroupType;
end;

function TXMLSongNameGroupTypeList.Insert(const Index: Integer): IXMLSongNameGroupType;
begin
  Result := AddItem(Index) as IXMLSongNameGroupType;
end;
function TXMLSongNameGroupTypeList.Get_Item(Index: Integer): IXMLSongNameGroupType;
begin
  Result := List[Index] as IXMLSongNameGroupType;
end;

end. 