
{*******************************************************************************}
{                                                                               }
{                               XML Data Binding                                }
{                                                                               }
{         Generated on: 8.12.2007 2:38:14                                       }
{       Generated from: C:\CodeProjects\ElektroMania\data\XML\ArtistRoles.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\XML\ArtistRoles.xdb   }
{                                                                               }
{*******************************************************************************}

unit ArtistRoles;

interface

uses xmldom, XMLDoc, XMLIntf;

type

{ Forward Decls }

  IXMLArtistRoleListType = interface;
  IXMLRoleType = interface;
  IXMLSkillBonusesType = interface;
  IXMLBonusType = interface;

{ IXMLArtistRoleListType }

  IXMLArtistRoleListType = interface(IXMLNodeCollection)
    ['{C9AC760E-2444-4A4D-B245-A434F0B16613}']
    { Property Accessors }
    function Get_Role(Index: Integer): IXMLRoleType;
    { Methods & Properties }
    function Add: IXMLRoleType;
    function Insert(const Index: Integer): IXMLRoleType;
    property Role[Index: Integer]: IXMLRoleType read Get_Role; default;
  end;

{ IXMLRoleType }

  IXMLRoleType = interface(IXMLNode)
    ['{202B5217-93F1-41C4-A24C-1E2422569CC2}']
    { Property Accessors }
    function Get_Name: WideString;
    function Get_Description: WideString;
    function Get_SkillBonuses: IXMLSkillBonusesType;
    procedure Set_Name(Value: WideString);
    procedure Set_Description(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
    property Description: WideString read Get_Description write Set_Description;
    property SkillBonuses: IXMLSkillBonusesType read Get_SkillBonuses;
  end;

{ IXMLSkillBonusesType }

  IXMLSkillBonusesType = interface(IXMLNodeCollection)
    ['{766D5666-5439-4D25-9044-68225A66EB39}']
    { Property Accessors }
    function Get_Bonus(Index: Integer): IXMLBonusType;
    { Methods & Properties }
    function Add: IXMLBonusType;
    function Insert(const Index: Integer): IXMLBonusType;
    property Bonus[Index: Integer]: IXMLBonusType read Get_Bonus; default;
  end;

{ IXMLBonusType }

  IXMLBonusType = interface(IXMLNode)
    ['{1E9B0A10-F59C-472D-B164-1C2570FD5284}']
    { Property Accessors }
    function Get_Operation: WideString;
    function Get_Skill: WideString;
    procedure Set_Operation(Value: WideString);
    procedure Set_Skill(Value: WideString);
    { Methods & Properties }
    property Operation: WideString read Get_Operation write Set_Operation;
    property Skill: WideString read Get_Skill write Set_Skill;
  end;

{ Forward Decls }

  TXMLArtistRoleListType = class;
  TXMLRoleType = class;
  TXMLSkillBonusesType = class;
  TXMLBonusType = class;

{ TXMLArtistRoleListType }

  TXMLArtistRoleListType = class(TXMLNodeCollection, IXMLArtistRoleListType)
  protected
    { IXMLArtistRoleListType }
    function Get_Role(Index: Integer): IXMLRoleType;
    function Add: IXMLRoleType;
    function Insert(const Index: Integer): IXMLRoleType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLRoleType }

  TXMLRoleType = class(TXMLNode, IXMLRoleType)
  protected
    { IXMLRoleType }
    function Get_Name: WideString;
    function Get_Description: WideString;
    function Get_SkillBonuses: IXMLSkillBonusesType;
    procedure Set_Name(Value: WideString);
    procedure Set_Description(Value: WideString);
  public
    procedure AfterConstruction; override;
  end;

{ TXMLSkillBonusesType }

  TXMLSkillBonusesType = class(TXMLNodeCollection, IXMLSkillBonusesType)
  protected
    { IXMLSkillBonusesType }
    function Get_Bonus(Index: Integer): IXMLBonusType;
    function Add: IXMLBonusType;
    function Insert(const Index: Integer): IXMLBonusType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLBonusType }

  TXMLBonusType = class(TXMLNode, IXMLBonusType)
  protected
    { IXMLBonusType }
    function Get_Operation: WideString;
    function Get_Skill: WideString;
    procedure Set_Operation(Value: WideString);
    procedure Set_Skill(Value: WideString);
  end;

{ Global Functions }

function GetArtistRoleList(Doc: IXMLDocument): IXMLArtistRoleListType;
function LoadArtistRoleList(const FileName: WideString): IXMLArtistRoleListType;
function NewArtistRoleList: IXMLArtistRoleListType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetArtistRoleList(Doc: IXMLDocument): IXMLArtistRoleListType;
begin
  Result := Doc.GetDocBinding('ArtistRoleList', TXMLArtistRoleListType, TargetNamespace) as IXMLArtistRoleListType;
end;

function LoadArtistRoleList(const FileName: WideString): IXMLArtistRoleListType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('ArtistRoleList', TXMLArtistRoleListType, TargetNamespace) as IXMLArtistRoleListType;
end;

function NewArtistRoleList: IXMLArtistRoleListType;
begin
  Result := NewXMLDocument.GetDocBinding('ArtistRoleList', TXMLArtistRoleListType, TargetNamespace) as IXMLArtistRoleListType;
end;

{ TXMLArtistRoleListType }

procedure TXMLArtistRoleListType.AfterConstruction;
begin
  RegisterChildNode('Role', TXMLRoleType);
  ItemTag := 'Role';
  ItemInterface := IXMLRoleType;
  inherited;
end;

function TXMLArtistRoleListType.Get_Role(Index: Integer): IXMLRoleType;
begin
  Result := List[Index] as IXMLRoleType;
end;

function TXMLArtistRoleListType.Add: IXMLRoleType;
begin
  Result := AddItem(-1) as IXMLRoleType;
end;

function TXMLArtistRoleListType.Insert(const Index: Integer): IXMLRoleType;
begin
  Result := AddItem(Index) as IXMLRoleType;
end;

{ TXMLRoleType }

procedure TXMLRoleType.AfterConstruction;
begin
  RegisterChildNode('SkillBonuses', TXMLSkillBonusesType);
  inherited;
end;

function TXMLRoleType.Get_Name: WideString;
begin
  Result := ChildNodes['name'].Text;
end;

procedure TXMLRoleType.Set_Name(Value: WideString);
begin
  ChildNodes['name'].NodeValue := Value;
end;

function TXMLRoleType.Get_Description: WideString;
begin
  Result := ChildNodes['description'].Text;
end;

procedure TXMLRoleType.Set_Description(Value: WideString);
begin
  ChildNodes['description'].NodeValue := Value;
end;

function TXMLRoleType.Get_SkillBonuses: IXMLSkillBonusesType;
begin
  Result := ChildNodes['SkillBonuses'] as IXMLSkillBonusesType;
end;

{ TXMLSkillBonusesType }

procedure TXMLSkillBonusesType.AfterConstruction;
begin
  RegisterChildNode('Bonus', TXMLBonusType);
  ItemTag := 'Bonus';
  ItemInterface := IXMLBonusType;
  inherited;
end;

function TXMLSkillBonusesType.Get_Bonus(Index: Integer): IXMLBonusType;
begin
  Result := List[Index] as IXMLBonusType;
end;

function TXMLSkillBonusesType.Add: IXMLBonusType;
begin
  Result := AddItem(-1) as IXMLBonusType;
end;

function TXMLSkillBonusesType.Insert(const Index: Integer): IXMLBonusType;
begin
  Result := AddItem(Index) as IXMLBonusType;
end;

{ TXMLBonusType }

function TXMLBonusType.Get_Operation: WideString;
begin
  Result := AttributeNodes['operation'].Text;
end;

procedure TXMLBonusType.Set_Operation(Value: WideString);
begin
  SetAttribute('operation', Value);
end;

function TXMLBonusType.Get_Skill: WideString;
begin
  Result := AttributeNodes['skill'].Text;
end;

procedure TXMLBonusType.Set_Skill(Value: WideString);
begin
  SetAttribute('skill', Value);
end;

end. 