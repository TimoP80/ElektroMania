unit ImageGeneratorApi;

interface

uses System.sysutils, System.classes,
  REST.Types, Vcl.StdCtrls, REST.Client,
  REST.Authenticator.OAuth, Data.Bind.Components, Data.Bind.ObjectScope,
  REST.Authenticator.Basic, REST.json, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, System.json, IniFiles;

var
  response: TJsonValue;

function GenerateImage(prompt: String; n: integer = 1; size: string = '1024x1024'): string;

implementation

function GenerateImage(prompt: String; n: integer = 1; size: string = '1024x1024'): string;
var
  therestrequest: TRESTRequest;
  therestclient: TRESTClient;
  therestresponse: TRESTResponse;
  str, finalresponse: string;
  authenticator: THTTPBasicAuthenticator;
  ini: TIniFile;
begin
  therestclient := TRESTClient.Create(nil);
  authenticator := THTTPBasicAuthenticator.Create(therestclient);
  ini := TIniFile.Create('c:\CodeProjects\ElektroMania\config.ini');
  try
    authenticator.Password := ini.ReadString('openai', 'apikey', '');
  finally
    ini.Free;
  end;

  therestrequest := TRESTRequest.Create(therestclient);
  therestrequest.Timeout := 90000;
  therestrequest.Client := therestclient;
  therestresponse  := TRESTResponse.Create(nil);
  therestclient.Authenticator := authenticator;
  therestclient.BaseURL := 'https://api.openai.com';
  therestrequest.Method := rmPOST;
  therestrequest.Resource := 'v1/images/generations';
  therestrequest.ClearBody;
  therestrequest.AddBody(TJson.jsonencode('{"prompt": "' + prompt + '", "n": ' + n.ToString + ', "size": "' + size + '"}'),
    ctAPPLICATION_JSON);
  therestrequest.response := therestresponse;

  therestrequest.Execute;
  if therestrequest.response.Status.Success = true then
  begin
    str := therestrequest.response.content;

    response := TJsonObject.ParseJSONValue(str);
    finalresponse := response.getvalue<string>('data[0].url');
    result := finalresponse;

  end else result:='Error: '+therestrequest.Response.Content;
end;

end.
