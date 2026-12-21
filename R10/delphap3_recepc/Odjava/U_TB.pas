unit U_TB;

interface
uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, Dialogs,System.Variants, System.Classes, Soap.XSBuiltIns, Service1,uServiceProvider, Data.FmtBcd,
  DataOdjava,FormPlacila;

var
    ws:Service1Soap;


function tb_RezervirajBon(ID,P_ID : Integer; var DocNumber: string): boolean;
function tb_RezervirajBon21(ID,P_ID : Integer; var DocNumber: string): boolean;
function tb_Bon21vse(VO,ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; DocNumber1:string; var DocNumber: string): boolean;
function tb_RezervirajDonorBon(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber: string): boolean;

function tb_DepositBon(DocNumber1:string; var DocNumber: string): boolean;
function tb_DepositDonorBon(pemso, pime, ppriimek: string; pznesek: currency;
                            DocNumber1:string; var DocNumber: string): boolean;

function tb_StornoBon(ID,P_ID : Integer; IdNO : string; DocNumber: string): boolean;
function tb_StornoBon21(ID,P_ID : Integer; IdNO : string; DocNumber: string): boolean;


implementation

uses DataKronologija, RecpGlob, Appglob;


function tb_Bon21vse(VO,ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; DocNumber1:string; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  ArrayPlacnikov21: ArrayOfBon21RefundDetailsType;
  wsPlacnik21: Bon21RefundDetailsType;
  rosref:String;
  napake:string;
  i:integer;
  FiskalNumber:String;
begin
  result := true;

//  DocNumber := 'R1'+IntToStr(Random(100));
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';


  try
   SetLength(ArrayPlacnikov,0); // za dummy parameter

   if pemso<>'' then
     SetLength(ArrayPlacnikov21,2) // donator 2 zapisa
   else
     SetLength(ArrayPlacnikov21,1); // korisnik 1 zapis

  if pemso<>'' then Begin // podatki za donator
    wsPlacnik21:=Bon21RefundDetailsType.Create;
    wsPlacnik21.FirstName:=pime;
    wsPlacnik21.LastName:=ppriimek;
    wsPlacnik21.Emso:=pemso;
    wsPlacnik21.IsDonor:=True;
    wsPlacnik21.Id:=2;
    wsPlacnik21.RecipientId:='1';
    wsPlacnik21.Amount:=TXSdecimal.Create;
    wsPlacnik21.Amount.AsBcd:=pznesek;
    ArrayPlacnikov21[0]:=wsPlacnik21;
  end;

  if VO=3 then begin
    wsPlacnik21:=Bon21RefundDetailsType.Create;
    wsPlacnik21.FirstName:=frmPlacila.sqlGost.FieldByName('ime').AsString;
    wsPlacnik21.LastName:=frmPlacila.sqlGost.FieldByName('priimek').AsString;
    wsPlacnik21.Emso:=frmPlacila.sqlGost.FieldByName('emso').AsString;
    wsPlacnik21.IsDonor:=false;
    wsPlacnik21.Id:=1;
    wsPlacnik21.ServiceDate:=TXSdate.create;

    if (dmOdjava.sqlAkontacija.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsPlacnik21.ServiceDate.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsPlacnik21.ServiceDate.AsDate:=dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime;

    wsPlacnik21.Amount:=TXSdecimal.Create;
    if pemso<>'' then
      wsPlacnik21.Amount.AsBcd:=0
    else
      wsPlacnik21.Amount.AsBcd:=dmOdjava.sqlAkontacija.FieldByName('Znesek').AsBCD;
  end
  else begin
    wsPlacnik21:=Bon21RefundDetailsType.Create;
    wsPlacnik21.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
    wsPlacnik21.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
    wsPlacnik21.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
    wsPlacnik21.IsDonor:=false;
    wsPlacnik21.Id:=1;
    wsPlacnik21.ServiceDate:=TXSdate.create;

    if (dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsPlacnik21.ServiceDate.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsPlacnik21.ServiceDate.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime;
    wsPlacnik21.Amount:=TXSdecimal.Create;
    if pemso<>'' then
      wsPlacnik21.Amount.AsBcd:=0
    else
      wsPlacnik21.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsBCD;
  end;

  if Length(ArrayPlacnikov21)>1 then
    ArrayPlacnikov21[1]:=wsPlacnik21
  else
    ArrayPlacnikov21[0]:=wsPlacnik21;

  if VO=1 then // VALIDATE
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21DocumentValidate(
      AppGlob.Uporabnik,
      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
      true, // rezervacija je True
      ArrayPlacnikov,
      ArrayPlacnikov21,
      '',
      '',
      rosref);
  if VO=2 then // RESERVATION
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21DocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
      true, // rezervacija je True
      ArrayPlacnikov,
      ArrayPlacnikov21,
      '',
      '',
      rosref);

  if VO=3 then begin // DEPOSIT
    FiskalNumber := IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
              '-' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger) +
              '-' + dmOdjava.tblRacuniDOKUMENT_ID.AsString;

    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21DocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.sqlAkontacija.FieldByName('IdNO').AsString,
      false, // rezervacija je True
      ArrayPlacnikov,
      ArrayPlacnikov21,
      FiskalNumber,
      DocNumber1,
      rosref);
  end;

//    wsPlacnik:=RefundDetailsType.Create;
//    SetLength(ArrayPlacnikov,1);
//    wsPlacnik.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
//    wsPlacnik.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
//    wsplacnik.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
//    wsplacnik.IsDonor:=false;
//    wsplacnik.AccommodationFrom:=TXSdate.create;
//    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime; // datum prijave od
//    wsplacnik.AccommodationTo:=TXSdate.create;
//    wsplacnik.AccommodationTo.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime; //datum odjave do
//    wsplacnik.Amount:=TXSdecimal.Create;
//    wsplacnik.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
//    ArrayPlacnikov[0]:=wsplacnik;
//    odgovorWS:=GetService1Soap.HisTbDocumentDeposit(
//      AppGlob.Uporabnik,
//      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
//      true, // rezervacija je True
//      ArrayPlacnikov,
//      '',
//      '',
//      rosref);

    if odgovorWS.fault='' then  Begin// èe ni splošna napaka
      DocNumber:=odgovorWS.data1;
       for i:=low(odgovorWS.strings) to  High(odgovorWS.strings) do Begin   // tukaj so napake z 0, opozorila pa z 1
          if odgovorWS.strings[i].Contains('_0') then // neka napaka
             napake:=napake+' / '+odgovorWS.strings[i];
       End;
       if napake<>'' then Begin
          Result := false;
          // vpiši kornologijo
       End;
    End
    else begin
      Result := false;
    end;
    if not result  then begin
      ShowMessage('Napaka: '+odgovorWS.fault+' '+napake);
      if ID=0 then // prijava
        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsCurrency) +
                       ' ' + odgovorWS.fault+' '+napake)
      else        // racun
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB RAÈUNA - R:'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsCurrency) +
                       ' ' + odgovorWS.fault+' '+napake);
    end;
  finally
    wsPlacnik.Free;
  end;
end;


function tb_RezervirajBon21(ID,P_ID : Integer; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  ArrayPlacnikov21: ArrayOfBon21RefundDetailsType;
  wsPlacnik21: Bon21RefundDetailsType;
  rosref:String;
  napake:string;
  i:integer;
begin
  result := true;

//  DocNumber := 'R1'+IntToStr(Random(100));
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';
  try
    SetLength(ArrayPlacnikov,0); // za dummy parameter

wsPlacnik21:=Bon21RefundDetailsType.Create;
SetLength(ArrayPlacnikov,0); // dummy parameter za novo metodo
SetLength(ArrayPlacnikov21,1); // pravi parameter ki vsebuje podatke
wsPlacnik21.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
wsPlacnik21.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
wsPlacnik21.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
wsPlacnik21.IsDonor:=false;
wsPlacnik21.Id:=1;
wsPlacnik21.ServiceDate:=TXSdate.create;
wsPlacnik21.ServiceDate.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime;
wsPlacnik21.Amount:=TXSdecimal.Create;
wsPlacnik21.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsBCD;
ArrayPlacnikov21[0]:=wsPlacnik21;

    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21DocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
      true, // rezervacija je True
      ArrayPlacnikov,
      ArrayPlacnikov21,
      '',
      '',
      rosref);

//    wsPlacnik:=RefundDetailsType.Create;
//    SetLength(ArrayPlacnikov,1);
//    wsPlacnik.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
//    wsPlacnik.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
//    wsplacnik.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
//    wsplacnik.IsDonor:=false;
//    wsplacnik.AccommodationFrom:=TXSdate.create;
//    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime; // datum prijave od
//    wsplacnik.AccommodationTo:=TXSdate.create;
//    wsplacnik.AccommodationTo.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime; //datum odjave do
//    wsplacnik.Amount:=TXSdecimal.Create;
//    wsplacnik.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
//    ArrayPlacnikov[0]:=wsplacnik;
//    odgovorWS:=GetService1Soap.HisTbDocumentDeposit(
//      AppGlob.Uporabnik,
//      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
//      true, // rezervacija je True
//      ArrayPlacnikov,
//      '',
//      '',
//      rosref);

    if odgovorWS.fault='' then  Begin// èe ni splošna napaka
      DocNumber:=odgovorWS.data1;
       for i:=low(odgovorWS.strings) to  High(odgovorWS.strings) do Begin   // tukaj so napake z 0, opozorila pa z 1
          if odgovorWS.strings[i].Contains('_0') then // neka napaka
             napake:=napake+' / '+odgovorWS.strings[i];
       End;
       if napake<>'' then Begin
          Result := false;
          // vpiši kornologijo
       End;
    End
    else begin
      Result := false;
    end;
    if not result  then begin
      ShowMessage('Napaka: '+odgovorWS.fault+' '+napake);
      if ID=0 then // prijava
        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsCurrency) +
                       ' ' + odgovorWS.fault+' '+napake)
      else        // racun
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB RAÈUNA - R:'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek21').AsCurrency) +
                       ' ' + odgovorWS.fault+' '+napake);
    end;
  finally
    wsPlacnik.Free;
  end;
end;


function tb_RezervirajBon(ID,P_ID : Integer; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  rosref:String;
begin
  result := true;

//  DocNumber := 'R1'+IntToStr(Random(100));
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';
  try
    wsPlacnik:=RefundDetailsType.Create;
    SetLength(ArrayPlacnikov,1);
    wsPlacnik.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
    wsPlacnik.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
    wsplacnik.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
    wsplacnik.IsDonor:=false;
    wsplacnik.AccommodationFrom:=TXSdate.create;
    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime; // datum prijave od
    wsplacnik.AccommodationTo:=TXSdate.create;
    if (dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsplacnik.AccommodationTo.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsplacnik.AccommodationTo.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime; //datum odjave do
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
    ArrayPlacnikov[0]:=wsplacnik;
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTbDocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
      true, // rezervacija je True
      ArrayPlacnikov,
      '',
      '',
      rosref);

    if odgovorWS.fault='' then  // èe ni splošna napaka
      DocNumber:=odgovorWS.data1
    else begin
      Result := false;
      ShowMessage('Napaka: '+odgovorWS.fault);
      if ID=0 then // prijava
        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsCurrency) +
                       ' ' + odgovorWS.fault)
      else        // racun
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA TB RAÈUNA - R:'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsCurrency) +
                       ' ' + odgovorWS.fault);
    end;
  finally
    wsPlacnik.Free;
  end;
end;


function tb_RezervirajDonorBon(ID,P_ID : Integer; pemso, pime, ppriimek: string; pznesek: currency; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  rosref:String;
  FiskalNumber:String;
begin
  result := true;

//  DocNumber := 'R2'+IntToStr(Random(100));
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';
  try

    wsPlacnik:=RefundDetailsType.Create;
    SetLength(ArrayPlacnikov,2);
  // nosilec na katerega knjižimo bon
    wsPlacnik.Id:=1; // dodatno !!
    wsPlacnik.FirstName:=dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString;
    wsPlacnik.LastName:=dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString;
    wsplacnik.Emso:=dmOdjava.dsGostiTB.DataSet.FieldByName('emso').AsString;
    wsplacnik.IsDonor:=false;
    wsplacnik.AccommodationFrom:=TXSdate.create;
    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime; // datum prijave od
    wsplacnik.AccommodationTo:=TXSdate.create;
    if (dmOdjava.dsGostiTB.DataSet.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsplacnik.AccommodationTo.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsplacnik.AccommodationTo.AsDate:=dmOdjava.dsGostiTB.DataSet.FieldByName('DatDo').AsDateTime; //datum odjave do
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=0;
//    wsplacnik.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
    ArrayPlacnikov[0]:=wsplacnik;
  // donor - tisti ki podarja bon

    wsPlacnik:=RefundDetailsType.Create;
    wsPlacnik.FirstName:=pime;
    wsPlacnik.LastName:=ppriimek;
    wsplacnik.Emso:=pemso;
    wsplacnik.IsDonor:=true;
    wsPlacnik.Id:=2;
    wsPlacnik.RecipientId:='1';
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=pznesek;
    ArrayPlacnikov[1]:=wsplacnik;

    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTbDocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.dsGostiTB.DataSet.FieldByName('IdNO').AsString,
      true, // deposit je False
      ArrayPlacnikov,
      '',
      '',
      rosref);

    if odgovorWS.fault='' then  // èe ni splošna napaka
      DocNumber:=odgovorWS.data1
    else begin
      Result := false;
      ShowMessage('Napaka: '+odgovorWS.fault);
      if ID=0 then // prijava
        dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA DONOR TB PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       ' - '+pime +' '+
                             ppriimek +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsCurrency) +
                       ' ' + odgovorWS.fault)
      else        // racun
        dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                       'REZERVACIJA DONOR TB RAÈUNA - R:'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                       ' - '+dmOdjava.dsGostiTB.DataSet.FieldByName('ime').AsString +' '+
                             dmOdjava.dsGostiTB.DataSet.FieldByName('priimek').AsString +' '+
                       ' - '+pime +' '+
                             ppriimek +' '+
                       FormatFloat('###,###,##0.00',dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsCurrency) +
                       ' ' + odgovorWS.fault);
    end;
  finally
    wsPlacnik.Free;
  end;
end;

function tb_DepositBon(DocNumber1:string; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  rosref:String;
  FiskalNumber:String;
begin
  result := true;

//  DocNumber := 'D1';
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';

  FiskalNumber := IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
            '-' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger) +
            '-' + dmOdjava.tblRacuniDOKUMENT_ID.AsString;

  try
    wsPlacnik:=RefundDetailsType.Create;
    SetLength(ArrayPlacnikov,1);
    wsPlacnik.FirstName:=frmPlacila.sqlGost.FieldByName('ime').AsString;
    wsPlacnik.LastName:=frmPlacila.sqlGost.FieldByName('priimek').AsString;
    wsplacnik.Emso:=frmPlacila.sqlGost.FieldByName('emso').AsString;
    wsplacnik.IsDonor:=false;
    wsplacnik.AccommodationFrom:=TXSdate.create;
    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.sqlAkontacija.FieldByName('DatOd').AsDateTime; // datum prijave od
    wsplacnik.AccommodationTo:=TXSdate.create;
    if (dmOdjava.sqlAkontacija.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsplacnik.AccommodationTo.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsplacnik.AccommodationTo.AsDate:=dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime; //datum odjave do
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=dmOdjava.sqlAkontacija.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
    ArrayPlacnikov[0]:=wsplacnik;
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTbDocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.sqlAkontacija.FieldByName('IdNO').AsString,
      false, // deposti je False
      ArrayPlacnikov,
      FiskalNumber,
      DocNumber1,
      rosref);

    if odgovorWS.fault='' then  // èe ni splošna napaka
      DocNumber:=odgovorWS.data1
    else begin
      Result := false;
      ShowMessage('Napaka: '+odgovorWS.fault);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                     'DEPOSIT TB RAÈUNA - R:'+
                     IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                     ' - '+frmPlacila.sqlGost.FieldByName('ime').AsString +' '+
                           frmPlacila.sqlGost.FieldByName('priimek').AsString +' '+
                     FormatFloat('###,###,##0.00',dmOdjava.sqlAkontacija.FieldByName('Znesek').AsCurrency) +
                     ' ' + odgovorWS.fault);
    end;
  finally
    wsPlacnik.Free;
  end;
end;


function tb_DepositDonorBon(pemso, pime, ppriimek: string; pznesek: currency;
                            DocNumber1:string; var DocNumber: string): boolean;
var
  odgovorWS: ResponseType;
  ArrayPlacnikov: ArrayOfRefundDetailsType;
  wsPlacnik: RefundDetailsType;
  rosref:String;
  FiskalNumber:String;
begin
  result := true;

//  DocNumber := 'D2';
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';

  FiskalNumber := IntToStr(dmOdjava.tblRacuniF_POSLOVNI_PROSTOR_ID.AsInteger) +
            '-' + IntToStr(dmOdjava.tblRacuniF_POS_ID.AsInteger) +
            '-' + dmOdjava.tblRacuniDOKUMENT_ID.AsString;

  try
    wsPlacnik:=RefundDetailsType.Create;
    SetLength(ArrayPlacnikov,2);
  // nosilec na katerega knjižimo bon
    wsPlacnik.Id:=1; // dodatno !!
    wsPlacnik.FirstName:=frmPlacila.sqlGost.FieldByName('ime').AsString;
    wsPlacnik.LastName:=frmPlacila.sqlGost.FieldByName('priimek').AsString;
    wsplacnik.Emso:=frmPlacila.sqlGost.FieldByName('emso').AsString;
    wsplacnik.IsDonor:=false;
    wsplacnik.AccommodationFrom:=TXSdate.create;
    wsplacnik.AccommodationFrom.AsDate:=dmOdjava.sqlAkontacija.FieldByName('DatOd').AsDateTime; // datum prijave od
    wsplacnik.AccommodationTo:=TXSdate.create;
    if (dmOdjava.sqlAkontacija.FieldByName('DatOd').AsDateTime < EncodeDate(2022,6,30)) and
       (dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime > EncodeDate(2022,6,30)) then
      wsplacnik.AccommodationTo.AsDate:=EncodeDate(2022,6,30) //datum odjave do
    else
      wsplacnik.AccommodationTo.AsDate:=dmOdjava.sqlAkontacija.FieldByName('DatDo').AsDateTime; //datum odjave do
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=0;
//    wsplacnik.Amount.AsBcd:=dmOdjava.dsGostiTB.DataSet.FieldByName('Znesek').AsBCD; // editiran znesek korišèenja !
    ArrayPlacnikov[0]:=wsplacnik;
  // donor - tisti ki podarja bon

    wsPlacnik:=RefundDetailsType.Create;
    wsPlacnik.FirstName:=pime;
    wsPlacnik.LastName:=ppriimek;
    wsplacnik.Emso:=pemso;
    wsplacnik.IsDonor:=true;
    wsPlacnik.Id:=2;
    wsPlacnik.RecipientId:='1';
    wsplacnik.Amount:=TXSdecimal.Create;
    wsplacnik.Amount.AsBcd:=pznesek;
    ArrayPlacnikov[1]:=wsplacnik;

    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTbDocumentDeposit(
      AppGlob.Uporabnik,
      dmOdjava.sqlAkontacija.FieldByName('IdNO').AsString,
      false, // deposit je False
      ArrayPlacnikov,
      FiskalNumber,
      DocNumber1,
      rosref);

    if odgovorWS.fault='' then  // èe ni splošna napaka
      DocNumber:=odgovorWS.data1
    else begin
      Result := false;
      ShowMessage('Napaka: '+odgovorWS.fault);
      dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                     'DEPOSIT DONOR TB RAÈUNA - R:'+
                     IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                     ' - '+pime +' '+
                           ppriimek +' '+
                     FormatFloat('###,###,##0.00',pznesek) +
                     ' ' + odgovorWS.fault);
    end;
  finally
    wsPlacnik.Free;
  end;
end;


function tb_StornoBon(ID,P_ID : Integer; IdNO : string; DocNumber: string): boolean;
var
  stpodatki:NF_StornoRefDocument;
  odgovorWS: ResponseType;
  rosref:String;
begin
  result := true;
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';
  try

    stpodatki:=NF_StornoRefDocument.Create;
    stpodatki.DocumentNumber:=DocNumber;
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTbDocumentStorno(AppGlob.Uporabnik,IdNO,stpodatki,rosref);
    if odgovorWS<>Nil then Begin
      if odgovorWS.fault='' then  // èe ni splošna napaka
        DocNumber:=odgovorWS.data1
      else begin
        Result := false;
        ShowMessage('Napaka: '+odgovorWS.fault);
        if ID=0 then // prijava
          dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'STORNO TB PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+DocNumber +
                       ' ' + odgovorWS.fault)
        else        // racun
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                         'STORNO TB RAÈUNA - R:'+
                         IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                         ' - '+DocNumber +
                         ' ' + odgovorWS.fault);
      end;
    End;
  finally
  end;
end;

function tb_StornoBon21(ID,P_ID : Integer; IdNO : string; DocNumber: string): boolean;
var
  stpodatki:NF_StornoRefDocument;
  odgovorWS: ResponseType;
  rosref:String;
begin
  result := true;
//  Exit;

  rosref:='';//'nekaj kar bomo iskali v Cache';
  try

    stpodatki:=NF_StornoRefDocument.Create;
    stpodatki.DocumentNumber:=DocNumber;
    odgovorWS:=uServiceProvider.ClientSvc.Service.HisTb21DocumentStorno(AppGlob.Uporabnik,IdNO,stpodatki,rosref);
    if odgovorWS<>Nil then Begin
      if odgovorWS.fault='' then  // èe ni splošna napaka
        DocNumber:=odgovorWS.data1
      else begin
        Result := false;
        ShowMessage('Napaka: '+odgovorWS.fault);
        if ID=0 then // prijava
          dmKronologija.VpisiKronologijo(RecpGlob.TekociObrat,AppGlob.Uporabnik,Now,
                       'STORNO TB21 PRIJAVA - P:'+
                       IntToStr(P_ID)+
                       ' - '+DocNumber +
                       ' ' + odgovorWS.fault)
        else        // racun
          dmKronologija.VpisiKronologijo(dmOdjava.TekociObrat,AppGlob.Uporabnik,Now,
                         'STORNO TB21 RAÈUNA - R:'+
                         IntToStr(dmOdjava.tblRacuniRACUN_ID.AsInteger)+'/'+
                         IntToStr(dmOdjava.tblRacuniRACUN_ZAP.AsInteger)+
                         ' - '+DocNumber +
                         ' ' + odgovorWS.fault);
      end;
    End;
  finally
  end;
end;

end.
