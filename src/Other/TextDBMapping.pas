
{*********************************************************************************}
{                                                                                 }
{                                XML Data Binding                                 }
{                                                                                 }
{         Generated on: 7.12.2007 15:18:05                                        }
{       Generated from: C:\CodeProjects\ElektroMania\data\XML\TextDBMapping.xml   }
{   Settings stored in: C:\CodeProjects\ElektroMania\data\XML\TextDBMapping.xdb   }
{                                                                                 }
{*********************************************************************************}

unit TextDBMapping;

interface

uses Xml.xmldom, Xml.XMLDoc, Xml.XMLIntf;

type

{ Forward Decls }

  IXMLTextDBMappingType = interface;
  IXMLMapFileType = interface;

{ IXMLTextDBMappingType }

  IXMLTextDBMappingType = interface(IXMLNodeCollection)
    ['{D43F9734-A0B8-4A53-B511-3E5A8C9FF5D8}']
    { Property Accessors }
    function Get_MapFile(Index: Integer): IXMLMapFileType;
    { Methods & Properties }
    function Add: IXMLMapFileType;
    function Insert(const Index: Integer): IXMLMapFileType;
    property MapFile[Index: Integer]: IXMLMapFileType read Get_MapFile; default;
  end;

{ IXMLMapFileType }

  IXMLMapFileType = interface(IXMLNode)
    ['{49006CAA-BA4D-4981-8BCB-C646728B059A}']
    { Property Accessors }
    function Get_Name: WideString;
    procedure Set_Name(Value: WideString);
    { Methods & Properties }
    property Name: WideString read Get_Name write Set_Name;
  end;

{ Forward Decls }

  TXMLTextDBMappingType = class;
  TXMLMapFileType = class;

{ TXMLTextDBMappingType }

  TXMLTextDBMappingType = class(TXMLNodeCollection, IXMLTextDBMappingType)
  protected
    { IXMLTextDBMappingType }
    function Get_MapFile(Index: Integer): IXMLMapFileType;
    function Add: IXMLMapFileType;
    function Insert(const Index: Integer): IXMLMapFileType;
  public
    procedure AfterConstruction; override;
  end;

{ TXMLMapFileType }

  TXMLMapFileType = class(TXMLNode, IXMLMapFileType)
  protected
    { IXMLMapFileType }
    function Get_Name: WideString;
    procedure Set_Name(Value: WideString);
  end;

{ Global Functions }

function GetTextDBMapping(Doc: IXMLDocument): IXMLTextDBMappingType;
function LoadTextDBMapping(const FileName: WideString): IXMLTextDBMappingType;
function NewTextDBMapping: IXMLTextDBMappingType;

const
  TargetNamespace = '';

implementation

{ Global Functions }

function GetTextDBMapping(Doc: IXMLDocument): IXMLTextDBMappingType;
begin
  Result := Doc.GetDocBinding('TextDBMapping', TXMLTextDBMappingType, TargetNamespace) as IXMLTextDBMappingType;
end;

function LoadTextDBMapping(const FileName: WideString): IXMLTextDBMappingType;
begin
  Result := LoadXMLDocument(FileName).GetDocBinding('TextDBMapping', TXMLTextDBMappingType, TargetNamespace) as IXMLTextDBMappingType;
end;

function NewTextDBMapping: IXMLTextDBMappingType;
begin
  Result := NewXMLDocument.GetDocBinding('TextDBMapping', TXMLTextDBMappingType, TargetNamespace) as IXMLTextDBMappingType;
end;

{ TXMLTextDBMappingType }

procedure TXMLTextDBMappingType.AfterConstruction;
begin
  RegisterChildNode('MapFile', TXMLMapFileType);
  ItemTag := 'MapFile';
  ItemInterface := IXMLMapFileType;
  inherited;
end;

function TXMLTextDBMappingType.Get_MapFile(Index: Integer): IXMLMapFileType;
begin
  Result := List[Index] as IXMLMapFileType;
end;

function TXMLTextDBMappingType.Add: IXMLMapFileType;
begin
  Result := AddItem(-1) as IXMLMapFileType;
end;

function TXMLTextDBMappingType.Insert(const Index: Integer): IXMLMapFileType;
begin
  Result := AddItem(Index) as IXMLMapFileType;
end;

{ TXMLMapFileType }

function TXMLMapFileType.Get_Name: WideString;
begin
  Result := AttributeNodes['name'].Text;
end;

procedure TXMLMapFileType.Set_Name(Value: WideString);
begin
  SetAttribute('name', Value);
end;

end. 