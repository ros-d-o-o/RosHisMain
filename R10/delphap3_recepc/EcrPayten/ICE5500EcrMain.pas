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

var
  GLastSaleEndpoint: string = '';
  GLastSaleTransNo: string = '';
  GLastSaleRRN: string = '';
  GLastSaleSlip: string = '';

function TryParseEcrTransType(const ACode: string; out ATransType: TEcrTransType): Boolean;
var
  CodeInt: Integer;
begin
  Result := TryStrToInt(Trim(ACode), CodeInt);
  if not Result then
    Exit;

  case CodeInt of
    00: ATransType := ettInit;
    01: ATransType := ettSale;
    02: ATransType := ettPreAuth;
    03: ATransType := ettCashAdv;
    04: ATransType := ettPreAuthCompl;
    05: ATransType := ettRefund;
    06: ATransType := ettOfflineSale;
    07: ATransType := ettSaleCash;
    08: ATransType := ettPayServices;
    09: ATransType := ettBalance;
    10: ATransType := ettVoid;
    11: ATransType := ettCancelPrev;
    12: ATransType := ettVoidAuth;
    20: ATransType := ettSaleInstall;
    30: ATransType := ettSettlement;
    97: ATransType := ettPrintData;
  else
    Result := False;
  end;
end;

Function ECRtransakcija262(pTransType:string;pZnesek:Currency;pRacunId,pPozicija_id:Integer;pReferenca:string;pNapitnina:Currency;
                        var TipKart, StSlipa,RRnReferenca: String; var Napitnina:Currency):Boolean;
var
  Res: TEcrPaymentResult;
  Success: Boolean;
  TransType: TEcrTransType;
  pomKupec_Id: Integer;
  Endpoint: string;
  ErrMsg: string;
  IsValidResponse: Boolean;
Begin
  // Vedno poèisti vse izhodne in globalne vrednosti pred zaèetkom nove transakcije
  Result := False;
  EcrPayResult := False;
  TipKart := '';
  StSlipa := '';
  RRnReferenca := '';
  Napitnina := 0;
  pomKupec_Id := 0;
  Res := Default(TEcrPaymentResult);

  if not TryParseEcrTransType(pTransType, TransType) then
  begin
    dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now, 'Napaka ECR ' +
                                ' R:' + pRacunId.ToString +
                                ' ZNESEK: ' + pZnesek.ToString +
                                ' REF.: ' + pReferenca +
                                ' VRSTA TRANSAKCIJE: ' + pTransType +
                                ' IP: ' + EcrPay_IP_prm +
                                ' Fault: Neveljavna vrsta transakcije (' + pTransType + ')');
    Exit;
  end;

  try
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

    ErrMsg := Res.ErrorMsg;
    IsValidResponse := Success and Assigned(Res.PosResponse) and (Res.OutputAmount <> 0);

    if IsValidResponse and (TransType = ettSale) then
    begin
      if (pZnesek > 0) and (Res.OutputAmount + 0.005 < pZnesek) then
      begin
        IsValidResponse := False;
        ErrMsg := Format('Neujemanje zneska POS (prièakovano %.2f, prejeto %.2f)', [pZnesek, Res.OutputAmount]);
      end
      else
      begin
        Endpoint := EcrPay_IP_prm + ':' + IntToStr(EcrPay_port_prm);
        if (Endpoint = GLastSaleEndpoint) and
           (Res.PosResponse.TransactionNumber <> '') and
           (Res.PosResponse.TransactionNumber = GLastSaleTransNo) and
           (Res.PosResponse.RRN = GLastSaleRRN) and
           (Res.SlipData <> '') and
           (Res.SlipData = GLastSaleSlip) then
        begin
          IsValidResponse := False;
          ErrMsg := 'Zavrnjen podvojen odgovor prejšnje transakcije POS (TransNo=' +
                    Res.PosResponse.TransactionNumber + ', RRN=' + Res.PosResponse.RRN + ')';
        end;
      end;
    end;

    if IsValidResponse then
    begin
      Result := True;
      TipKart := Res.PosResponse.CompanyName; // preveri ali je tukaj mastercard ali companyname
      StSlipa := Res.PosResponse.TransactionNumber;
      RRnReferenca := Res.PosResponse.RRN;
      EcrPayZadnjePotrdilo := Res.PosResponse.TransactionNumber; // za storno zadnje potrebujemo št. slipa

      if Res.TipAmount <> 0 then
        Napitnina := Res.TipAmount
      else
        Napitnina := Res.OutputAmount - pZnesek;
      if Napitnina < 0.03 then
        Napitnina := 0;

      if TransType = ettSale then
      begin
        GLastSaleEndpoint := EcrPay_IP_prm + ':' + IntToStr(EcrPay_port_prm);
        GLastSaleTransNo := Res.PosResponse.TransactionNumber;
        GLastSaleRRN := Res.PosResponse.RRN;
        GLastSaleSlip := Res.SlipData;
      end;

      EcrVbazo(
        pRacunId,
        pPozicija_id,
        Res.SlipData,
        pTransType,
        Res.PosResponse.CardNumber,
        Res.ErrorMsg,
        pZnesek,
        pTransType,
        Res.PosResponse.CompanyName,
        pomKupec_Id,
        '00',
        '00',
        Res.PosResponse.TransactionNumber,
        Res.PosResponse.RRN,
        Res.PosResponse.ResponseCode);

      dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now, 'ECR OK' +
                                ' R:' + pRacunId.ToString +
                                ' ZNESEK: ' + pZnesek.ToString +
                                ' ZNESEK POS: ' + Res.OutputAmount.ToString +
                                ' Napitnina: ' + Res.TipAmount.ToString() +
                                ' REF output: ' + Res.PosResponse.TransactionNumber +
                                ' REF input: ' + pReferenca +
                                ' VRSTA TRANSAKCIJE: ' + pTransType +
                                ' IP: ' + EcrPay_IP_prm +
                                ' Slip: ' + Res.SlipData);
    end
    else
    begin
      Result := False;
      EcrPayResult := False;
      if (ErrMsg = '') and Success and (not Assigned(Res.PosResponse)) then
        ErrMsg := 'Manjka PosResponse v odgovoru POS';
      dmKronologija.VpisiKronologijo(TekociObrat, TekocaOseba, Now, 'Napaka ECR ' +
                                ' R:' + pRacunId.ToString +
                                ' ZNESEK: ' + pZnesek.ToString +
                                ' REF.: ' + pReferenca +
                                ' VRSTA TRANSAKCIJE: ' + pTransType +
                                ' IP: ' + EcrPay_IP_prm +
                                ' Fault: ' + ErrMsg);
    end;
  finally
    FreeAndNil(Res.PosResponse);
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
  Result := False;
  EcrPayResult := False;
  TipKart := '';
  StSlipa := '';
  RRnReferenca := '';
  Napitnina := 0;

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
    FrmIceVcl.pPlacilo.TransTypeNaziv:='PLAÈILO';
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
    EcrPayResult:=False;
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
      dmOdjava.SQLEMA.ExecSQL;
    except
      on e: Exception do
      begin
        // if ICE_Log_prm then
        //   ZapisiV_LOG_ICE('Napaka zapisa slipa'+Pad(DateTimeToStr(Now),22)+' '+FormatFloat('###,###,##0.00',Znesek),'ERR - slip:'+stslipa);
        // Showmessage('NAPAKA zapisa slipa:' + e.message );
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