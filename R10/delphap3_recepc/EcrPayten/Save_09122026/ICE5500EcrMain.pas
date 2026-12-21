unit ICE5500EcrMain;

interface

uses System.SysUtils, System.Classes, System.StrUtils, Vcl.forms, FormIceVcl, Ice5500Ecr,Global_params,Globals,Soap.XSBuiltIns,Data.FmtBcd, Datakronologija, DataOdjava;

procedure EcrVbazo(
  const Racun_id: Integer;
  const Pozicija_id: Integer;
  const slip_print: string;
  const TransType: string;
  const StKartice: string;
  const OdgFault: string;
  const Znesek: Currency;
  const TransTypeNaziv: string;
  const NazivKartice: string;
  const Kupec_id: Integer;
  const TerminalId: string;
  const PosId: string;
  const Slip_id: string;
  const RRNreferenca: string;
  const OdgOK: string
);

Function ECRtransakcija(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_Id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;
Function ECRtransakcijaECR(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;

Function ECRtransakcija262(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;


implementation

uses uEcrPaymentController, uEcrPaymentDlgVcl, uEcrConsts;

Function ECRtransakcija262(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;
var
  Res: TEcrPaymentResult;
  Success: Boolean;
  TransType: TEcrTransType;
  pomKupec_Id:Integer; // preveri zakaj ?
  pomSlipId:string;// preveri zakaj ?
Begin
  TransType := TEcrTransType(StrToIntDef(pTransType, 1));
  Success := ShowEcrPaymentVcl(
    nil,
    EcrPay_IP_prm,
    EcrPay_port_prm,
    TransType,
    pZnesek,
    pReferenca,
    Res,
    '00',
    '00', // SourceID
    '00'  // CashierID
  );
  if Success and (res.OutputAmount<>0) then
  begin
    Result:=True;
    TipKart :=res.PosResponse.CompanyName; // preveri ali je tukaj mastercard ali compynname
    StSlipa :=res.PosResponse.TransactionNumber;
    If  res.TipAmount<>0 then
      Napitnina:=res.TipAmount
    else
      Napitnina:=res.OutputAmount-pZnesek;
    if Napitnina<0.03 then
       Napitnina:=0;
    EcrVbazo(
      pRacunId,
      pPozicija_id,
      res.SlipData,
      pTransType,
      res.PosResponse.CardNumber,
      res.ErrorMsg,
      pZnesek,
      pTransType,
      res.PosResponse.CompanyName,
      pomKupec_Id,
      '00',
      '00',
      res.PosResponse.TransactionNumber,
      res.PosResponse.RRN,
      res.PosResponse.ResponseCode);

      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,'ECR OK'+
                                ' R:'+pRacunId.ToString+
                                ' ZNESEK: '+pZnesek.ToString+
                                ' ZNESEK POS: '+res.OutputAmount.ToString+
                                ' Napitnina: '+res.TipAmount.ToString()+
                                ' REF output: '+res.PosResponse.TransactionNumber+
                                ' REF input: '+pReferenca+
                                ' VRSTA TRANSAKCIJE: '+pTransType+
                                ' IP: '+EcrPay_IP_prm+
                                ' Slip: '+res.SlipData);
  end
  else
  begin
    Result:=false;
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,'Napaka ECR '+
                                ' R:'+pRacunId.ToString+
                                ' ZNESEK: '+pZnesek.ToString+
                                ' REF.: '+pReferenca+
                                ' VRSTA TRANSAKCIJE: '+pTransType+
                                ' IP: '+EcrPay_IP_prm+
                                ' Fault: '+res.ErrorMsg);
  end;

End;

Function ECRtransakcija(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;
Begin
  if not EcrPay262_prm then
    Result := ECRtransakcijaECR(pTransType,pZnesek,pRacunId,pPozicija_id,pReferenca,pNapitnina,
                                TipKart, StSlipa,RRnReferenca,Napitnina)
  else
    Result := ECRtransakcija262(pTransType,pZnesek,pRacunId,pPozicija_id,pReferenca,pNapitnina,
                                TipKart, StSlipa,RRnReferenca,Napitnina);

End;

Function ECRtransakcijaECR(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;
Begin
  if FrmIceVcl=nil then
    Application.CreateForm(TFrmIceVcl, FrmIceVcl);
  try
  InitPodatki(FrmIceVcl.pPlacilo);
  FrmIceVcl.pPlacilo.Napitnina:=pNapitnina;
  FrmIceVcl.IPADDR:=EcrPay_IP_prm;
  FrmIceVcl.PORT:=EcrPay_port_prm;
  FrmIceVcl.pPlacilo.Znesek:=pZnesek;
  FrmIceVcl.pPlacilo.pIpadress:=EcrPay_ip_prm;
  FrmIceVcl.pPlacilo.pPort:=EcrPay_port_prm;
//  FrmIceVcl.DEBUG:=EcrDebug;
  if EcrPay_print_prm then
     FrmIceVcl.pPlacilo.tiskanje:='1'
  else
     FrmIceVcl.pPlacilo.tiskanje:='0';
  FrmIceVcl.pPlacilo.Znesek:=pZnesek;
  FrmIceVcl.pPlacilo.ValutaId:='978';
  FrmIceVcl.pPlacilo.TerminalId:=EcrPay_terminal_prm;
  FrmIceVcl.pPlacilo.CashierID:='00';
  FrmIceVcl.pPlacilo.Racun_Id:=pRacunId;
  FrmIceVcl.pPlacilo.rrnmesto:=EcrPay_Rrnmesto_prm;

  FrmIceVcl.pPlacilo.Pozicija_id:=pPozicija_id;
  if EcrPay_ZABA_prm then
     FrmIceVcl.pPlacilo.RRNreferenca:=pReferenca
  else
    FrmIceVcl.pPlacilo.slip_id:=pReferenca;
  FrmIceVcl.pPlacilo.TransType:=pTransType;
  if FrmIceVcl.pPlacilo.TransType = '01' then
    FrmIceVcl.pPlacilo.TransTypeNaziv:='PLAČILO';
  if FrmIceVcl.pPlacilo.TransType = '05' then
    FrmIceVcl.pPlacilo.TransTypeNaziv:='REFUND';
  if FrmIceVcl.pPlacilo.TransType = '10' then
    FrmIceVcl.pPlacilo.TransTypeNaziv:='STORNO';
  FrmIceVcl.pPlacilo.c_fs:=28;
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,'ECR start '+
                                ' R:'+FrmIceVcl.pPlacilo.Racun_id.ToString+
                                ' ZNESEK: '+FrmIceVcl.pPlacilo.Znesek.ToString+
                                ' VRSTA: '+FrmIceVcl.pPlacilo.TransType+' '+FrmIceVcl.pPlacilo.TransTypeNaziv+
                                ' Referenca: '+pReferenca+
                                ' Auth code: '+FrmIceVcl.pPlacilo.authorization+
                                ' T: '+FrmIceVcl.pPlacilo.TerminalId+
                                ' IP: '+FrmIceVcl.IPADDR+
                                ' Port: '+FrmIceVcl.PORT.toString
 );
  if  FrmIceVcl.UniEcr(FrmIceVcl.pPlacilo) then
  begin
    Result:=True;
    FrmIceVcl.castimer.Enabled := False;
    FrmIceVcl.delo.caption := 'TRANSAKCIJA USPEŠNA' + #13 + FrmIceVcl.pPlacilo.status;
    FrmIceVcl.prekin.caption := 'Tip kartice: ' + FrmIceVcl.pPlacilo.NazivKartice;
    Sleep(1000);

    TipKart := FrmIceVcl.pPlacilo.NazivKartice;
    //        edZnesek.Text:=FrmIceVcl.pPlacilo.ZnesekPos.ToString;  // za testiranje storno moramo poslati znesek z napitnino !
    parsajslip(FrmIceVcl.pPlacilo); // zapiŠi v SLIP_EMA
    StSlipa := FrmIceVcl.pPlacilo.slip_id;
    RRnReferenca:=FrmIceVcl.pPlacilo.RRNreferenca;
    Napitnina := FrmIceVcl.pPlacilo.Napitnina;
    EcrPayZadnjePotrdilo:=FrmIceVcl.pPlacilo.slip_id;  // za storno zadnje potebujemo št. slipa !
    EcrVbazo(
      FrmIceVcl.pPlacilo.Racun_id,
      FrmIceVcl.pPlacilo.Pozicija_id,
      FrmIceVcl.pPlacilo.slip_print,
      FrmIceVcl.pPlacilo.TransType,
      FrmIceVcl.pPlacilo.StKartice,
      FrmIceVcl.pPlacilo.OdgFault,
      FrmIceVcl.pPlacilo.Znesek,
      FrmIceVcl.pPlacilo.TransTypeNaziv,
      FrmIceVcl.pPlacilo.NazivKartice,
      FrmIceVcl.pPlacilo.Kupec_id,
      FrmIceVcl.pPlacilo.TerminalId,
      FrmIceVcl.pPlacilo.PosId,
      FrmIceVcl.pPlacilo.Slip_id,
      FrmIceVcl.pPlacilo.RRNreferenca,
      FrmIceVcl.pPlacilo.OdgOK
    );
  end
  else
  begin
    Result:=False;
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                                'Napaka ECR '+
                                ' R:'+FrmIceVcl.pPlacilo.Racun_id.ToString+
                                ' ZNESEK: '+FrmIceVcl.pPlacilo.Znesek.ToString+
                                ' VRSTA: '+FrmIceVcl.pPlacilo.TransType+' '+FrmIceVcl.pPlacilo.TransTypeNaziv+
                                ' '+FrmIceVcl.pPlacilo.NazivKartice+
                                ' Auth code: '+FrmIceVcl.pPlacilo.authorization+
                                ' Referenca: '+pReferenca+
                                ' T: '+FrmIceVcl.pPlacilo.TerminalId+
                                ' PosId: '+FrmIceVcl.pPlacilo.PosId+
                                ' Fault: '+FrmIceVcl.pPlacilo.OdgFault);
    FrmIceVcl.castimer.Enabled := False;
    FrmIceVcl.delo.caption := 'TRANSAKCIJA NEUSPEŠNA' + #13 + FrmIceVcl.status;
    // Clipboard.AsText := 'TRANSAKCIJA NEUSPEŠNA' + #13 + FrmIceVcl.status;
    FrmIceVcl.prekin.caption := 'Tip kartice: ' + FrmIceVcl.pPlacilo.NazivKartice;
    //      FrmIceVcl.Refresh;
    // MessageBeep(MB_ICONASTERISK);
    Sleep(1000);
  end;
  finally
    try
      if FrmIceVcl <> nil then BEGIN
      FrmIceVcl.Free;
      FrmIceVcl:=nil;
      END;
    except
      on e: Exception do
      begin
        raise Exception.Create('Napaka pri brisanju objektov...');
      end;
    end;
  end;

End;


procedure EcrVbazo(
  const Racun_id: Integer;
  const Pozicija_id: Integer;
  const slip_print: string;
  const TransType: string;
  const StKartice: string;
  const OdgFault: string;
  const Znesek: Currency;
  const TransTypeNaziv: string;
  const NazivKartice: string;
  const Kupec_id: Integer;
  const TerminalId: string;
  const PosId: string;
  const Slip_id: string;
  const RRNreferenca: string;
  const OdgOK: string
);
var
  pomZnes: Currency;
  pomZnesS: String;
begin
  EcrPayResult := True;
  if EcrPayResult then
  begin
    try
      dmOdjava.SQLEMA.Params.ParamByName('STEVILKA_RACUNA').AsInteger := Racun_id;
      dmOdjava.SQLEMA.Params.ParamByName('POZICIJA_ID').AsInteger := Pozicija_id;
      dmOdjava.SQLEMA.Params.ParamByName('PROJEKT_ID').AsInteger := 2;
      dmOdjava.SQLEMA.Params.ParamByName('SLIP_PRINT').AsString := slip_print;
      dmOdjava.SQLEMA.Params.ParamByName('SLIP_PRINTS').AsString := slip_print;
      dmOdjava.SQLEMA.Params.ParamByName('AVTORIZACIJA').AsString := TransType;
      dmOdjava.SQLEMA.Params.ParamByName('DATUM_TRANSAKCIJE').AsDateTime := Now;
      dmOdjava.SQLEMA.Params.ParamByName('STRM_ID').AsInteger := TekociObrat;

      if StKartice.Length > 0 then
        dmOdjava.SQLEMA.Params.ParamByName('STEVILKA_KARTICE').AsString := StKartice
      else
        dmOdjava.SQLEMA.Params.ParamByName('STEVILKA_KARTICE').AsString := '0';

      dmOdjava.SQLEMA.Params.ParamByName('USPELO').AsString := 'DA';
    finally
      try
        dmOdjava.SQLEMA.ExecSQL;
      except
        on e: Exception do
        begin
          // if ICE_Log_prm then
          //   ZapisiV_LOG_ICE('Napaka zapisa slipa'+Pad(DateTimeToStr(Now),22)+' '+FormatFloat('###,###,##0.00',Znesek),'ERR - slip:'+stslipa);
          // Showmessage('NAPAKA zapisa slipa:' + e.message );
        end;
      end;
    end;

    try
      if (OdgFault <> '') then
      begin
        dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now,
          'Napaka ECR ' +
          ' R:' + Racun_id.ToString +
          ' ZNESEK: ' + Znesek.ToString +
          ' VRSTA: ' + TransType + ' ' + TransTypeNaziv +
          ' ' + NazivKartice +
          ' partner:' + Kupec_id.ToString +
          ' T: ' + TerminalId +
          ' PosId: ' + PosId +
          ' Fault: ' + OdgFault);

        if (dmOdjava.SQLEMA.RowsAffected = 0) then
          dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now,
            'Napaka ECR SLIP_EMA ' +
            ' R:' + Racun_id.ToString +
            ' ZNESEK: ' + Znesek.ToString +
            ' VRSTA: ' + TransType + ' ' + TransTypeNaziv +
            ' ' + NazivKartice +
            ' partner:' + Kupec_id.ToString +
            ' T: ' + TerminalId +
            ' PosId: ' + PosId);
      end
      else
      begin
        dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now,
          'ECR OK ' +
          ' R:' + Racun_id.ToString +
          ' ZNESEK: ' + Znesek.ToString +
          ' VRSTA: ' + TransType + ' ' + NazivKartice +
          ' partner:' + Kupec_id.ToString +
          ' T:' + TerminalId +
          ' PosId: ' + PosId +
          ' TransSeq: ' + Slip_id +
          ' RRN: ' + RRNreferenca +
          ' Odg.: ' + OdgOK);
      end;
    except
    end;
  end;
end;


end.
