program QRRTMConsDataApp;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  {fastmm4,}System.SysUtils, QRRTMComp, classes, fmQuickrpt, fmQRCtrls, windows, data.DB, DBClient, controls;


procedure SplitQuoted( source, token : string; dest : TStrings );
var
   k : integer;
   tc : char;
   tstr : string;
   inquotes : boolean;
begin
   dest.Clear;
   tc := token[1];
   inquotes := false;
   k := 1;
   tstr := '';
   while k <= length(source) do
   begin
        if source[k] = '"' then inquotes := not inquotes
        else if (source[k] = tc)  and not inquotes then
        begin
            tstr := trim(tstr);
            if tstr <> '' then
                dest.Add( tstr );
            tstr := '';
        end
        else
           tstr := tstr + source[k];
        inc(k);
   end;
   if trim(tstr) <> '' then
       dest.add( tstr );
end;

procedure Split(Delimiter: Char; Str: string; ListOfStrings: TStrings) ;
begin
   ListOfStrings.Clear;
   ListOfStrings.Delimiter       := Delimiter;
   ListOfStrings.StrictDelimiter := True;
   ListOfStrings.DelimitedText   := Str;
end;

procedure LoadDataset( CDSp : TClientDataset);
var
     n : integer;
     bits : TStringlist;
     csvdata : TStringlist;
begin
    csvdata := TStringlist.Create;
    bits := TStringlist.Create;
 try
    csvdata.LoadFromFile('custbycountry.csv');
    CDSp.FieldDefs.Clear;
    CDSp.FieldDefs.Add('Company',ftString,40);
    CDSp.FieldDefs.Add('City',ftString,40);
    CDSp.FieldDefs.Add('Addr1',ftString,40);
    CDSp.FieldDefs.Add('Country',ftString,40);
    CDSp.FieldDefs.Add('Contact',ftString,40);
    CDSp.CreateDataSet;
    for n := 0 to csvdata.Count-1 do
    begin
         //splitQuoted(csvdata[n],',',bits);
         split(',',csvdata[n],bits);
         if bits.Count<5 then continue;
         CDSp.append;
         CDSp.FieldByName('Company').AsString := bits[0];
         CDSp.FieldByName('City').AsString := bits[1];
         CDSp.FieldByName('Addr1').AsString := bits[2];
         CDSp.FieldByName('Country').AsString := bits[3];
         CDSp.FieldByName('Contact').AsString := bits[4];
         CDSp.Post;
    end;
 finally
   bits.Free;
   csvdata.Free;
 end;
end;

{$define ERRTRACE}
{$ifdef ERRTRACE}
function errFilename : string;
begin
   result := formatdatetime('E-hh-mm-ss', now) + '.txt';
end;
{$endif}

procedure ExecuteProgram;
var
{$ifdef ERRTRACE}
   tracelog : tstringlist;
{$endif}
   qrMod : TQRRTModule;
   CDS1 : TClientDataset;
   OutputStream : THandleStream;
   strsize : int64;
begin
{$ifdef ERRTRACE}
  tracelog := tstringlist.Create;
{$endif}
  CDS1 := TClientDataset.Create(nil);
  CDS1.Name := 'CDS1';
  OutputStream := THandleStream.Create(GetStdHandle(STD_OUTPUT_HANDLE));
  qrMod := TQRRTModule.Create(nil);
  try
     try
        LoadDataset(CDS1);
        CDS1.Open;
     except
        on E : Exception do begin
{$ifdef ERRTRACE}
          tracelog.Add(E.message);
          tracelog.SaveToFile(errFilename);
{$endif}
          ExitCode := 1;
          WriteLn('<html><body>Load dataset failed</body></html>');
          exit;
        end;
     end;
     qrmod.DesignFile := 'custgrouprep.dfm';
     qrmod.Dataset := CDS1;
     qrmod.UseContentHeader := true;// for cgi-bin apps

     try
       qrmod.LoadDesign;
     except
        on E : Exception do begin
{$ifdef ERRTRACE}
          tracelog.Add(E.message);
          tracelog.SaveToFile(errFilename);
{$endif}
          ExitCode := 1;
          WriteLn('<html><body>Load failed</body></html>');
          exit;
        end;
     end;
     try
        qrmod.ExecuteDesign;
     except
        on E : Exception do begin
{$ifdef ERRTRACE}
          tracelog.Add(E.message);
          tracelog.SaveToFile(errFilename);
{$endif}
          ExitCode := 1;
          WriteLn('<html><body>Exec failed failed</body></html>');
          exit;
        end;
     end;

     strsize := qrmod.QRRTQuickrep.HTMLStream.Size;
     qrmod.QRRTQuickrep.HTMLStream.Position := 0;
     OutputStream.CopyFrom(qrmod.QRRTQuickrep.HTMLStream, strsize);
   finally
     qrmod.free;
     CDS1.Free;
     OutputStream.Free;
{$ifdef ERRTRACE}
     tracelog.Free;
{$endif}
   end;
end;

begin
  try
    ExecuteProgram;
  except
    on E: Exception do
      Writeln(E.ClassName, ': ', E.Message);
  end;
end.
