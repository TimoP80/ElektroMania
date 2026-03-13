unit GPTApiLibrary;

interface

uses System.sysutils, System.classes,
  REST.Types, Vcl.StdCtrls, REST.Client,
  REST.Authenticator.OAuth, Data.Bind.Components, Data.Bind.ObjectScope,
  REST.Authenticator.Basic, REST.json, IdBaseComponent, IdComponent,
  IdTCPConnection, IdTCPClient, System.json;

var
  response: TJsonValue;

function QueryGPT3ApiCompletion(prompt: String;
  temperature: string = '1.0'; striplinebreaks: boolean=true; maxtokens: string = '1024'): string;

implementation


function QueryGPT3ApiCompletion(prompt: String;
  temperature: string = '1.0'; striplinebreaks: boolean=true; maxtokens: string = '1024'): string;
var
  therestrequest: TRESTRequest;
  therestclient: TRESTClient;
  therestresponse: TRESTResponse;
  str, finalresponse: string;
  authenticator: THTTPBasicAuthenticator;
begin
  therestclient := TRESTClient.Create(nil);
   authenticator := THTTPBasicAuthenticator.Create(therestclient);
  authenticator.Password := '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';

 therestrequest := TRESTRequest.Create(therestclient);
   therestrequest.Timeout := 90000;
  therestrequest.Client := therestclient;
    therestresponse  := TRESTResponse.Create(nil);
  therestclient.Authenticator := authenticator;
  therestclient.BaseURL := 'https://api.openai.com';
  therestrequest.Method := rmPOST;
  therestrequest.Resource := 'v1/chat/completions';
  therestrequest.ClearBody;
  therestrequest.AddBody(TJson.jsonencode('{"model": "gpt-4o-mini", "messages": [{"role": "user", "content": "'+prompt+'"}], "max_tokens": 1024, "temperature": ' + temperature + ', "top_p": 1}'),
    ctAPPLICATION_JSON);
  therestrequest.response := therestresponse;

  therestrequest.Execute;
  if therestrequest.response.Status.Success = true then
  begin
    str := therestrequest.response.content;

    response := TJsonObject.ParseJSONValue(str);
   // showmessage('Response: '+str);
    finalresponse := response.getvalue<string>('choices[0].message.content');
    finalresponse := StringReplace(finalresponse, #13, #10, [rfReplaceAll]);
    finalresponse := StringReplace(finalresponse, #10, #13#10, [rfReplaceAll]);
    if striplinebreaks=true then finalresponse := StringReplace(finalresponse, #13#10, '', [rfReplaceAll]);
    result := finalresponse;
    // test := response.getvalue<string>('choices[0].text');

  end else result:='Error: '+therestrequest.Response.Content;
end;

end.
