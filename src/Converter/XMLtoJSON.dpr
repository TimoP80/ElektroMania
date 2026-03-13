program XMLtoJSON;

{$APPTYPE CONSOLE}

uses
  Xml.XMLDom,
  Xml.XMLDoc,
  xml.XMLIntf,
  Xml.omnixmldom,

  System.SysUtils,
  System.IOUtils,
  XMLToJSONConverter in 'XMLToJSONConverter.pas';

var
  XMLDoc: TXMLDocument;
  JSONString: string;
  InputFile, OutputFile: string;

begin
  try
    if ParamCount <> 2 then
    begin
      Writeln('Usage: XMLtoJSON <InputFile.xml> <OutputFile.json>');
      Exit;
    end;

    InputFile := ParamStr(1);
    OutputFile := ParamStr(2);

    if not TFile.Exists(InputFile) then
    begin
      Writeln('Error: Input file not found - ' + InputFile);
      Exit;
    end;

    // Load an XML file from the specified path
    XMLDoc := TXMLDocument.Create(nil);
    try
      try
        XMLDoc.DOMVendor := GetDOMVendor('Omni XML');
        XMLDoc.LoadFromFile(InputFile);
        XMLDoc.Active := True;
      except
        on E: Exception do
        begin
          Writeln('Error loading XML file: ' + E.Message);
          Exit;
        end;
      end;

      if not XMLDoc.Active then
      begin
        Writeln('Error: XML document not active after loading - ' + InputFile);
        Exit;
      end;

      // Convert XML to JSON
      try
        JSONString := TXMLToJSON.ConvertDocument(XMLDoc);
      except
        on E: Exception do
        begin
          Writeln('Error during conversion: ' + E.Message);
          Exit;
        end;
      end;

      // Save the JSON to a file
      TFile.WriteAllText(OutputFile, JSONString);

      Writeln('Successfully converted ' + InputFile + ' to ' + OutputFile);

      // Free the JSON string implicitly, but since it's a string, no need

    finally
      XMLDoc.Free;
    end;

  except
    on E: Exception do
      begin
      writeln('Error attempting to convert '+inputfile+' to '+outputfile);
      Writeln(E.ClassName, ': ', E.Message);
      end;
  end;
end.