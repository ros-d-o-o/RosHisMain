unit uMetraClient;

interface
uses
  System.SysUtils, System.Types, System.StrUtils, System.UITypes, System.Classes, System.Variants,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,
  IdHTTP, Xml.xmldom, Xml.XMLIntf, Xml.XMLDoc,System.character;

var
  IdHTTP1: TIdHTTP;
    function SendReceiveHTTP( const buffer,purl : String ; ptag:string='result' ) : Tstringlist;
    Function CodeItemIssue(const purl,ppos,puser,pitem,pKartica:string;pdatod,pdatdo:tdatetime;puserdata:string='';pparam:string=''):string;
//    function CodeGetCard(const ppos,pdevice,pissuecount,puserdata:string; ptimeout:string='5000'): String;
//    function ProgramirajKartico:Boolean;
    Function ObdelajKarticoHEXDEC(const pKartica:string;DecToHexKonv:Boolean):String;
//    function CodeExit(const pKartica,pUserdata,pUrl:string;pAllow,pDeny:Boolean):Boolean;
//    function CodeOccupation(const pUserdata,pUrl:string):String;
    Function TicketErase(const pKartica,pUserdata,pUrl:string):Boolean;
//    Function CardInfo(const pKartica,pUserdata,pUrl:string):Boolean;
    Function BrisiPisiKartico(const purl,ppos,puser,pitem,pKartica,pUserData:string;pdatod,pdatdo:tdatetime):string;
//    Function beriKartico(const purl,ppos,pdevice,pissuecount,puserdata:string; ptimeout:string='5000'): String;


implementation

uses Globals;

function SendReceiveHTTP( const buffer, purl : String; ptag:string='result' ) : Tstringlist;
var
  ss, x : TStringStream;
  Xml: IXMLDocument;
  LNodeElement, LNode, LNode2, lNode3,lNode4: IXMLNode;
  strxml: string;
  I,j,k,z: Integer;
//  pAreaCodePravilen:Boolean;
begin
  if IdHTTP1=nil then
     IdHTTP1:=TIdHTTP.Create;

  Result:=Tstringlist.create;
//  pAreaCodePravilen:=False;
  x := TStringStream.Create( buffer );
  ss := TStringStream.Create( '' );
  try
  try
    try
      IdHTTP1.Post( purl, x, ss );
      strxml := ss.DataString;
      xml:=TXMLDocument.Create(nil);
// begin marjan
      xml.LoadFromXML(strxml);
      LNodeElement := Xml.ChildNodes.FindNode('package');
      if LNodeElement<>Nil then Begin
        for I := 0 to LNodeElement.ChildNodes.Count - 1 do
        begin
          LNode := LNodeElement.ChildNodes.Get(I);
          if LNode.NodeName='parameters' then begin //
            for j := 0 to LNode.ChildNodes.Count - 1 do begin
              lnode2:= LNode.ChildNodes.Get(J);
              if (LNode2.NodeName='result') and (LNode2.NodeName=ptag) then
                 Result.Add(LNode2.Text);
              if (LNode2.NodeName='card') and (LNode2.NodeName=ptag) then
                 Result.Add(LNode2.Text);
              if (LNode2.NodeName='events') and (LNode2.NodeName=ptag)  then Begin  // event da je nekdo vstopil v bazen ref: CardInfo01
                 for k := 0 to LNode2.ChildNodes.Count - 1 do begin
                   LNode3 := LNode2.ChildNodes.Get(K);
                   if LNode3.NodeName='event' then begin
                     for z := 0 to LNode3.ChildNodes.Count - 1 do begin
                       lnode4 := LNode3.ChildNodes.Get(Z);
                       if (LNode4.NodeName='code') and (LNode4.Text='10') then Begin
                         Result.Add('Aktivna');
                         exit;
                       End;
                     end;
                   end;
                 end;
              End;
              if (LNode2.NodeName='accesscontrol') and (Globals.METRAAREACODE<>'') and (LNode2.NodeName=ptag) then Begin    // ref: CodeOccupation
                 for k := 0 to LNode2.ChildNodes.Count - 1 do begin
                   LNode3 := LNode2.ChildNodes.Get(K);
                   if LNode3.NodeName='area' then begin
//                     for z := 0 to LNode3.ChildNodes.Count - 1 do begin
//                       lnode4 := LNode3.ChildNodes.Get(Z);
////                       if (LNode4.NodeName='code') and (LNode4.Text=METRAAREACODE) then
//                       if (LNode4.NodeName='code') and dmGisOrder.NajdiAreas(LNode4.Text) then
//                          pAreaCodePravilen:=true;
//                       if (LNode4.NodeName='description') and pAreaCodePravilen then
//                          dmGisOrder.tblAreasDescription.AsString:=LNode4.Text;
//                       if (LNode4.NodeName='capacity') and pAreaCodePravilen then
//                          dmGisOrder.tblAreasCapacity.AsString:=LNode4.Text;
//                       if (LNode4.NodeName='enter') and pAreaCodePravilen then
//                          dmGisOrder.tblAreasEnter.AsString:=LNode4.Text;
//                       if (LNode4.NodeName='exit') and pAreaCodePravilen then
//                          dmGisOrder.tblAreasExit.AsString:=LNode4.Text;
//                       if (LNode4.NodeName='occupancy') and pAreaCodePravilen then
//                          dmGisOrder.tblAreasOccupancy.AsString:=LNode4.Text;
//                       if (LNode4.NodeName='occupancypercent') and pAreaCodePravilen then begin
//                          dmGisOrder.tblAreasOccupancyPercent.AsString:=LNode4.Text;
//                          pAreaCodePravilen:=False;
//                          dmGisOrder.tblAreas.Post;
////                          exit;
//                       end;
//                     end;
                   end;
                 end;
              End;
            end;
          end;
        end;
      End;
//  EndMarjan
    finally
      ss.Free;
    end;
  finally
    x.Free;
  end;
  except
    Result.Add('Napaka');
    try
     if ss<>nil then
      ss.Free;
     if x<>nil then
      x.Free;
    except
    end;
    exit;
  end;
end;


Function TicketErase(const pKartica,pUserdata,pUrl:string):Boolean;
var
  package, header, parameters : IXMLNode;
  xmld : IXMLDocument;
  mojerror:string;
begin
  xmld := NewXMLDocument;
  xmld.Options := xmld.Options + [ doNodeAutoIndent ];
  xmld.Encoding := 'UTF-8';
  xmld.StandAlone := 'yes';

  package := xmld.AddChild( 'package' );

  header := package.AddChild( 'header' );
  header.AddChild( 'name' ).NodeValue := 'TicketsErase';
  header.AddChild( 'version' ).NodeValue := '1.0';

  parameters := package.AddChild( 'parameters' );
  parameters.AddChild( 'card' ).NodeValue := pKartica;

  if pUserdata <> '' then package.AddChild( 'userdata' ).NodeValue := pUserdata;
//  result:=frmMetraBeriKartico.SendReceiveHTTP(xmld.XML.Text,pUrl).Text='0';
  mojerror:= StringReplace(SendReceiveHTTP(xmld.XML.Text,pUrl).Text,#$D#$A,'',[rfReplaceAll]);
  result := mojerror='0';
//  if not result then
//    dmGisOrder.VpisiKronologijo('Napaka BAZEN METRA  Brisanje kartice ni uspešno '+MetraNapaka(mojerror));
//  Result := xmld.XML.Text;
end;

function CodeItemIssue(const purl,ppos,puser,pitem,pKartica:string;pdatod,pdatdo:tdatetime;puserdata:string='';pparam:string=''):string;
var
  package, header, parameters : IXMLNode;
  xmld : IXMLDocument;
  mode : String;
  DatumPrazen:Tdatetime;
begin
  DatumPrazen:=date-1;
  xmld := NewXMLDocument;
  xmld.Options := xmld.Options + [ doNodeAutoIndent ]; // to je opcija
  xmld.Encoding := 'UTF-8';
  xmld.StandAlone := 'yes';

  package := xmld.AddChild( 'package' );

  header := package.AddChild( 'header' );
  header.AddChild( 'name' ).NodeValue := 'ItemIssue';
  header.AddChild( 'version' ).NodeValue := '1.0';

  parameters := package.AddChild( 'parameters' );
  if ppos <> '' then parameters.AddChild( 'pos' ).NodeValue := ppos;
  if puser <> '' then parameters.AddChild( 'user' ).NodeValue := puser;
  parameters.AddChild( 'item' ).NodeValue := pitem;
  parameters.AddChild( 'card' ).NodeValue := pKartica;
  if pdatod > DatumPrazen then parameters.AddChild( 'datetimefrom' ).NodeValue := FormatDateTime( 'yyyy"-"mm"-"dd"T"hh":"nn":"ss', pdatod );
  if pdatdo > DatumPrazen then parameters.AddChild( 'datetimeto' ).NodeValue := FormatDateTime( 'yyyy"-"mm"-"dd"T"hh":"nn":"ss', pdatdo );
  if pparam <> '' then parameters.AddChild( 'param' ).NodeValue := pparam;

  mode := '';
//  if Edit33.Text <> '' then
//    begin
//      mode := 'WristbandIssuer';
//      parameters.AddChild( 'issuedevice' ).NodeValue := Edit33.Text;
//    end;
//  if mode <> '' then parameters.AddChild( 'mode' ).NodeValue := mode;
//
  if puserdata <> '' then package.AddChild( 'userdata' ).NodeValue := puserdata;

  Result := xmld.XML.Text;
end;

function BrisiPisiKartico(const purl, ppos, puser,
  pitem,pKartica,pUserData: string; pdatod, pdatdo: tdatetime): string;
var
  mojItem:String;
  mojError:String;
  mojaKartica:string;

begin
  Result:='';
  if not METRACITALEC then // moramo obdelat rezultat
    mojaKartica:=pKartica;// to je samo èe nimamo Metra èitalca !!!
//    mojaKartica:=ObdelajKarticoHEXDEC(pKartica,METRAHEXTODEC);// to je samo èe nimamo Metra èitalca !!!
//  TicketErase(mojaKartica,pUserData,purl); // Igor Š. za Sava ne brišemo
//  if not TicketErase(mojaKartica,pUserData,purl) then
//    dmGisOrder.VpisiKronologijo('Napaka BAZEN METRA  Brisanje kartice ni uspešno ');
  mojitem:=CodeItemIssue(purl, ppos, puser,pitem,mojaKartica,pdatod, pdatdo,pUserData);
  mojError:=SendReceiveHTTP(mojitem,purl).Text;
//  if METRALOG then Begin
//    MemoLog.Lines.Clear;
//    MemoLog.Lines.add(mojitem);
//    MemoLog.Lines.SaveToFile(WinSubDir+'Metralog'+random(100000).tostring+'.txt');
//  End;

// debug za shranit xml
  mojError:=StringReplace(mojError,#$D#$A,'',[rfReplaceAll]);
  if mojError<>'0' then Begin
//    dmGisOrder.VpisiKronologijo('Napaka BAZEN METRA beriKartico: '+MetraNapaka(mojError));
    Result:=mojError;
  End
  else
    Result:='OK';
end;

Function ObdelajKarticoHEXDEC(const pKartica:string;DecToHexKonv:Boolean):String;
var
  StHex:string;
  StDec:Int64;
Begin
 StDEC:=0;
 Result:=pKartica;
 if DecToHexKonv then Begin
     // 1276868621 DEC => 4C1B780D HEX
//     StDec:=StrToInt64(Result);
     StHex:=IntToHex(StDEC,0);
     Result :=StHex.PadLeft(8, '0');
 End;
 if DecToHexKonv OR
    (Length(Result) = 8) OR
    ((Length(Result) = 14) AND (Copy(Result,9,6)='000000')) then
   Result := '0009000000000000004D00000000' + Copy(Result,1,8)
 else
   Result := '0009000000000000000000' + Result;
End;

Function CardInfo(const pKartica,pUserdata,pUrl:string):Boolean;
var
  package, header, parameters : IXMLNode;
  xmld : IXMLDocument;
  pomrez:string;
begin
  xmld := NewXMLDocument;
  xmld.Options := xmld.Options + [ doNodeAutoIndent ];
  xmld.Encoding := 'UTF-8';
  xmld.StandAlone := 'yes';

  package := xmld.AddChild( 'package' );

  header := package.AddChild( 'header' );
  header.AddChild( 'name' ).NodeValue := 'CardInfo01';
  header.AddChild( 'version' ).NodeValue := '1.2';

  parameters := package.AddChild( 'parameters' );
  parameters.AddChild( 'card' ).NodeValue := pKartica;
  if pUserdata <> '' then package.AddChild( 'userdata' ).NodeValue := pUserdata;
  pomrez:=SendReceiveHTTP(xmld.XML.Text,pUrl,'events').Text;
  pomrez:=StringReplace(pomrez,#$D#$A,'',[rfReplaceAll]);
  if (pomrez='Aktivna') or (pomrez='Napaka') then
     Result:=True
  else Begin
     Result:=False;
//     dmGisOrder.VpisiKronologijo('Napaka BAZEN METRA Cardinfo01: '+MetraNapaka(pomrez));
  End;

//  if xmld.XML.Text.Contains('code') then
//    result:=
//  xmld.XML.Text so podatki o korišèenju ... result pa je ?
//  Result := xmld.XML.Text;
end;


end.
