unit XMLToJSONConverter;

interface

uses
  Xml.XMLDom, System.JSON, Xml.XMLDoc, Xml.XMLIntf;

type
  TXMLToJSON = class
  private
    class function ConvertNode(const Node: IXMLNode): TJSONValue;
  public
    class function ConvertDocument(const XMLDoc: IXMLDocument): string;
  end;

implementation

uses
  System.SysUtils, System.Variants;

class function TXMLToJSON.ConvertDocument(const XMLDoc: IXMLDocument): string;
var
  RootNode: IXMLNode;
  JSONValue: TJSONValue;
begin
  RootNode := XMLDoc.DocumentElement;
  if RootNode = nil then
    Exit('{}');
  JSONValue := ConvertNode(RootNode);
  if JSONValue <> nil then
  begin
    try
      Result := JSONValue.ToJSON;
    finally
      JSONValue.Free; // Free after getting the string
    end;
  end
  else
    Result := '{}';
end;

class function TXMLToJSON.ConvertNode(const Node: IXMLNode): TJSONValue;
var
  JSONObject: TJSONObject;
  JSONArray: TJSONArray;
  AttributeNode, ChildNode: IXMLNode;
  ChildJSON, OldValue: TJSONValue;
  OldPair: TJSONPair;
  NodeName: string;
  i: Integer;
  isSimpleTextNode: Boolean;
begin
  if Node = nil then
    Exit(nil);

  // Determine if this node should be represented as a simple string
  isSimpleTextNode := ((Node.AttributeNodes = nil) or (Node.AttributeNodes.Count = 0)) and
    (Node.ChildNodes.Count = 1) and (Node.ChildNodes[0] <> nil) and (Node.ChildNodes[0].NodeType = ntText);

  isSimpleTextNode := isSimpleTextNode or
    (((Node.AttributeNodes = nil) or (Node.AttributeNodes.Count = 0)) and
    (not Node.HasChildNodes) and (Node.Text <> ''));

  if isSimpleTextNode then
  begin
    Result := TJSONString.Create(Node.Text);
    Exit;
  end;

  // For all other cases, create a TJSONObject.
  JSONObject := TJSONObject.Create;
  Result := JSONObject;

  try
    // Process Attributes
    if (Node.AttributeNodes <> nil) then
      for i := 0 to Node.AttributeNodes.Count - 1 do
      begin
        AttributeNode := Node.AttributeNodes[i];
        if AttributeNode <> nil then
          JSONObject.AddPair('@' + AttributeNode.NodeName, TJSONString.Create(VarToStr(AttributeNode.NodeValue)));
      end;

    // Process Child Nodes
    if Node.HasChildNodes then
      for i := 0 to Node.ChildNodes.Count - 1 do
      begin
        ChildNode := Node.ChildNodes[i];
        if ChildNode = nil then
          Continue;
        NodeName := ChildNode.NodeName;

        if ChildNode.NodeType = ntText then
        begin
          if Trim(VarToStr(ChildNode.NodeValue)) <> '' then
            JSONObject.AddPair('#text', TJSONString.Create(VarToStr(ChildNode.NodeValue)));
        end
        else if ChildNode.NodeType = ntElement then
        begin
          if NodeName = '' then
            Continue; // Skip elements without names
          ChildJSON := ConvertNode(ChildNode);

          if ChildJSON <> nil then
          begin
            if JSONObject.GetValue(NodeName) <> nil then
            begin
              if JSONObject.GetValue(NodeName) is TJSONArray then
                (JSONObject.GetValue(NodeName) as TJSONArray).AddElement(ChildJSON)
              else
              begin
                OldPair := JSONObject.RemovePair(NodeName);
                if OldPair <> nil then
                begin
                  OldValue := OldPair.JsonValue;
                  OldPair.JsonValue := nil; // Detach value from pair
                  OldPair.Free;

                  JSONArray := TJSONArray.Create;
                  JSONArray.AddElement(OldValue); // Add original value
                  JSONArray.AddElement(ChildJSON); // Add new value
                  JSONObject.AddPair(NodeName, JSONArray);
                end
                else
                begin
                  // If RemovePair returns nil, add as new pair
                  JSONObject.AddPair(NodeName, ChildJSON);
                end;
              end;
            end
            else
              JSONObject.AddPair(NodeName, ChildJSON);
          end;
          end;
        end;
      end;
  except
    JSONObject.Free;
    raise;
  end;
end;

end.

