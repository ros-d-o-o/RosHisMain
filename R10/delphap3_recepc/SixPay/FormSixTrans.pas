unit FormSixTrans;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,Service1,uServiceProvider,uSixPayment,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, TimLogic;

type
  TfrmSixTrans = class(TForm)
    lblZnesek: TLabel;
    btnClose: TButton;
    pnlButtons: TPanel;
    btnPricetek: TButton;
    btnSaldo: TButton;
    btnZakljuci: TButton;
    Memo1: TMemo;
    Timer1: TTimer;
    procedure btnCloseClick(Sender: TObject);
    procedure btnSaldoClick(Sender: TObject);
    procedure btnZakljuciClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    PrvicCreate:Boolean;
    PrvicConnect:Boolean;
    procedure sixnormal;
    procedure sixCDLLnormal;
  public
    { Public declarations }
    Tim:TTimController;
    vo:Integer; // vo=1 transakcija vo=2 setup
    TekoceSixPlacilo:TkkPlacilo;
    pKupecId:Integer;
    pZnesek:Currency;
    Procedure SetupInitRecord(var pData:TkkPlacilo);
    Function IzvediSetup(vo:integer=1):Boolean;
    Function SetupSix:Boolean;
    Function IzvediSixTransakcijo(const pTransType:string):Integer;
  end;

var
  frmSixTrans: TfrmSixTrans;

implementation

{$R *.dfm}

uses  Globals, Global_params, DataKronologija;

Procedure TfrmSixTrans.SetupInitRecord(var pData:TkkPlacilo);
begin
  InitPlacilo(pData);
end;

procedure TfrmSixTrans.btnCloseClick(Sender: TObject);
begin
self.Close;
end;

procedure TfrmSixTrans.btnSaldoClick(Sender: TObject);
var
 mojeplacilo:TkkPlacilo;
 dalje:Boolean;
 daljeCdll:Boolean;
      var conn: integer;
      var trx:integer;
begin
try
 SetupInitRecord(mojeplacilo);
 Timer1.Enabled:=False;
 mojeplacilo.TerminalId:=SixTerminalIdIP;
 mojeplacilo.PosId:=SixPosId;
 mojeplacilo.UserID:=SixUserId;

 if SixCdll  then Begin
     if (not Assigned(frmSixTrans.Tim)) or (frmSixTrans.tim=nil) then
       frmSixTrans.Tim := TTimController.Create(SixPosId, SixTerminalIdIP, 7784);

      if frmSixTrans.Tim.GetTerminalState(Conn, Trx) then  begin
         if (Trx = 2) and (Conn>=1) then
            DaljeCdll:=True;
    end;
    if DaljeCdll then Begin
      var res:string;
      If Tim.DailyClosing(res) then Begin
         mojeplacilo.odgok:=res;
         Dalje:=True;
      end
      else
         mojeplacilo.odgok:='Napaka !';
    end;
 end
 else
   Dalje:=IzvediObracun(mojeplacilo);

 if Dalje then
   memo1.Lines.Add(mojeplacilo.OdgOK)
 else
   memo1.Lines.Add(mojeplacilo.OdgFault);
finally

end;

end;

procedure TfrmSixTrans.btnZakljuciClick(Sender: TObject);
begin
btnSaldoClick(self);
end;

procedure TfrmSixTrans.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  ShowMessage('Izhod  !');
end;

procedure TfrmSixTrans.FormShow(Sender: TObject);
var
 pomstatus:string;
    var conn: integer;
    var trx:integer;
begin
memo1.Lines.clear;
if SIXCDLL then Begin
  if (not Assigned(frmSixTrans.Tim)) or (frmSixTrans.tim=nil) then Begin
     frmSixTrans.Tim := TTimController.Create(SixPosId, SixTerminalIdIP, 7784);
     if frmSixTrans.Tim.GetTerminalState(Conn, Trx) then  begin
       if (Trx = 2) and (Conn>=1) then
          pomstatus:='IDLE';
     end;
  End
  else begin
    if frmSixTrans.Tim.GetTerminalState(Conn, Trx) then  begin
       if (Trx = 2) and (Conn>=1) then
          pomstatus:='IDLE';
    end;
  end;
end
else
  pomstatus:=TransactionStatus(SixTerminalIdIP,SixPosId);
if pomstatus<>'IDLE' then begin
  ShowMessage('Napaka POS terminal !');
  memo1.Lines.Add('Napaka POS terminal !');
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'NAPAKA SIX POS terminal <> IDLE ! za: '+SixTerminalIdIP+' '+SixPosId);
  exit;
end;



if vo=1 then Begin
//  lysetup.Visible:=false;
//  LYtransakcije.Visible:=True;
  timer1.Enabled:=True;
End;
if vo=2 then Begin
//  lysetup.Visible:=True;
//  LYtransakcije.Visible:=false;
end;
end;

procedure TfrmSixTrans.sixCDLLnormal;
var
 ReqEma: SetSlipEmaRqTp;
 OdgEma:ResponseType;
 Dalje:Boolean;
 conn: integer;
 trx:integer;
 Rezultat:TTimResult;

Begin
Timer1.Enabled:=False;
if TekoceSixPlacilo.Znesek=0 then
  exit;
TekoceSixPlacilo.Kupec_id:=KredKartica_KupecID_prm; // za ziher da ne naredimo bedarije
TekoceSixPlacilo.OdgFault:='';
TekoceSixPlacilo.OdgOK:='';
TekoceSixPlacilo.OdgOKfull:='';

  if not Assigned(frmSixTrans.Tim) then Begin
    frmSixTrans.Tim := TTimController.Create(SixPosId, SixTerminalIdIP, 7784);
  End
  else begin
    if frmSixTrans.Tim.GetTerminalState(Conn, Trx) then  begin
    if (Trx = 2) and (Conn>=1) then
      Dalje:=True;
    end
    else begin
       ShowMessage('Napaka - POS terminal ni povezan');
       dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'Napaka SIXPAY POS terminal ni povezan R:'+TekoceSixPlacilo.Racun_id.ToString);
    end;
  end;

  if Dalje then Begin
    if TekoceSixPlacilo.TransType='Purchase' then Begin
//      Rezultat := frmSixTrans.Tim.Purchase(TekoceSixPlacilo.Znesek,'','');
      Rezultat := frmSixTrans.Tim.Purchase(TekoceSixPlacilo.Znesek,TekoceSixPlacilo.Racun_id.ToString,'');
//      Rezultat := frmSixTrans.Tim.Purchase(TekoceSixPlacilo.Znesek,'');

    end
    else if TekoceSixPlacilo.TransType='Reversal' then Begin
        Rezultat := frmSixTrans.Tim.Reversal(TekoceSixPlacilo.Znesek,'',TekoceSixPlacilo.transSeq);
    end
    else if TekoceSixPlacilo.TransType='Credit' then Begin
      Rezultat := Tim.Credit(TekoceSixPlacilo.Znesek);
    end
    else if TekoceSixPlacilo.TransType='Reservation' then Begin
      Rezultat := Tim.Reservation(TekoceSixPlacilo.Znesek);
    end
    else if TekoceSixPlacilo.TransType='PurchaseReservation' then Begin
      Rezultat := Tim.PurchaseReservation(TekoceSixPlacilo.Znesek,frmSixTrans.TekoceSixPlacilo.AcqTransRef);
    end
    else if TekoceSixPlacilo.TransType='AdjustReservation' then Begin
      Rezultat := Tim.AdjustReservation(TekoceSixPlacilo.Znesek,frmSixTrans.TekoceSixPlacilo.AcqTransRef);
    end
    else if TekoceSixPlacilo.TransType='CancelReservation' then Begin
      Rezultat := Tim.CancelReservation(frmSixTrans.TekoceSixPlacilo.AcqTransRef);
    end;
    if Rezultat.Success then begin
       TekoceSixPlacilo.Slip:=Rezultat.CustomerReceipt;
       TekoceSixPlacilo.OdgOK:=Rezultat.CustomerReceipt;
       TekoceSixPlacilo.OdgOKfull:=Rezultat.CustomerReceipt;
       TekoceSixPlacilo.transSeq:=Rezultat.TransSeq;
       TekoceSixPlacilo.AcqTransRef:=Rezultat.AcqRef;
       TekoceSixPlacilo.NazivKartice:=Rezultat.CardName;
       TekoceSixPlacilo.StKartice:=Rezultat.CardNumber;
       TekoceSixPlacilo.Kupec_id:=KredKartica_KupecID_prm;
       if TekoceSixPlacilo.TransType='Purchase' then Begin
         if Rezultat.Amount<>'' then Begin
           TekoceSixPlacilo.Znesek:=StrToCurr(Rezultat.Amount);
           TekoceSixPlacilo.Napitinina:=StrToCurr(Rezultat.Amount)-pZnesek;
         end;
         if Rezultat.TipAmount<>'' then
           TekoceSixPlacilo.Napitinina:=StrToCurr(Rezultat.TipAmount);
       end;
// slip_ema
  ReqEma:=SetSlipEmaRqTp.Create;
  ReqEma.STEVILKA_RACUNA:=TekoceSixPlacilo.Racun_id;
  ReqEma.POZICIJA_ID:=TekoceSixPlacilo.Pozicija_id;
  ReqEma.SLIP_PRINT:=TekoceSixPlacilo.OdgOK;
//  ReqEma.SLIP_PRINTS:=TekoceSixPlacilo.OdgOKfull;
  ReqEma.SLIP_PRINTS:=copy(TekoceSixPlacilo.OdgOKfull, 1,4000);
  ReqEma.STEVILKA_KARTICE:=TekoceSixPlacilo.StKartice;
  ReqEma.USPELO:='DA';
  if TekoceSixPlacilo.TransType='Credit' then
    ReqEma.AVTORIZACIJA:='SIS';
  if TekoceSixPlacilo.TransType='Purchase' then
    ReqEma.AVTORIZACIJA:='SIP';
  if TekoceSixPlacilo.TransType='CancelReservation' then
      ReqEma.STEVILKA_KARTICE:='CancelReservation'; //
  ReqEma.ACQTRANSREF:=TekoceSixPlacilo.AcqTransRef;  // novo 19.09.2022
  ReqEma.STTYPE:=TekoceSixPlacilo.TransType;  // novo 19.09.2022


  try
    if ((ReqEma.STEVILKA_KARTICE<>'') and (ReqEma.STEVILKA_RACUNA<>0)) or (TekoceSixPlacilo.AcqTransRef<>'') then begin
      OdgEma:=uServiceProvider.ClientSvc.Service.RcpsetSlipEma(ReqEma);
      if (OdgEma.fault<>'') or (TekoceSixPlacilo.OdgFault<>'') then Begin
       if (TekoceSixPlacilo.OdgFault<>'') then
         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'NAPAKA SIX IzvediTransakcijo setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString+
                                               ' TekoceSixPlacilo.odgfault: '+TekoceSixPlacilo.OdgFault);
       if (OdgEma.Fault<>'') then
         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                      'NAPAKA SIX IzvediTransakcijo setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString+
                                               ' OdgEma.OdgFault: '+OdgEma.fault);
      End
      else Begin
         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'SIX IzvediTransakcijo OK setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString);
      End;
    End;

  except
  end;
  self.Close;
// slip_ema

    end
    else Begin
       btnClose.visible:=true;
       btnClose.Enabled:=true;
       dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'NAPAKA SIX IzvediTransakcijo(TekoceSixPlacilo)'+TekoceSixPlacilo.OdgFault+
                                                                                 ' T:'+TekoceSixPlacilo.TerminalId+
                                                                                 ' PosId: '+TekoceSixPlacilo.PosId+
                                                                                 ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                                                                 ' R:'+TekoceSixPlacilo.Racun_id.ToString
                                                                                 );
       ShowMessage('NAPAKA SIX IzvediTransakcijo !'+Rezultat.StatusMessage);
       memo1.lines.Clear;
       memo1.Lines.Add('__________________________________________________');
       memo1.Lines.Add('Sporoèilo: '+Rezultat.StatusMessage);

    end;

  end;

// Marjan 19.05 ne vem èe je to nadlajevanje OK ali je že zgoraj enako ?
//if (TekoceSixPlacilo.OdgFault<>'') and (not TekoceSixPlacilo.OdgFault.contains('Stop - Cardholder')) then Begin
if (TekoceSixPlacilo.OdgFault<>'') and (not (TekoceSixPlacilo.odgfault.contains('Cardholder') and TekoceSixPlacilo.odgfault.contains('Stop')) ) then Begin
   btnClose.visible:=true;
//   dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
//                                  'Napaka SIX IzvediTransakcijo  T:'+SixTerminalIdIP+' R:'+TekoceSixPlacilo.Racun_id.ToString+' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.OdgFault);
   ShowMessage('NAPAKA SIX IzvediTransakcijo !'+TekoceSixPlacilo.OdgFault);
   memo1.lines.Clear;
   memo1.Lines.Add('---------------------');
   memo1.Lines.Add(TekoceSixPlacilo.OdgFault);
   memo1.Lines.Add('---------------------');
End;
End;

procedure TfrmSixTrans.sixnormal;
var
 ReqEma: SetSlipEmaRqTp;
 OdgEma:ResponseType;
Begin
Timer1.Enabled:=False;
if TekoceSixPlacilo.Znesek=0 then
  exit;
TekoceSixPlacilo.Kupec_id:=KredKartica_KupecID_prm; // za ziher da ne naredimo bedarije
TekoceSixPlacilo.OdgFault:='';
TekoceSixPlacilo.OdgOK:='';
TekoceSixPlacilo.OdgOKfull:='';

if IzvediTransakcijo(TekoceSixPlacilo) then Begin//android to ne bo delovalo ?! ker bo šla koda dalje // potrebujemo Dialog in timer ?
  ReqEma:=SetSlipEmaRqTp.Create;
  ReqEma.STEVILKA_RACUNA:=TekoceSixPlacilo.Racun_id;
  ReqEma.POZICIJA_ID:=TekoceSixPlacilo.Pozicija_id;
  ReqEma.SLIP_PRINT:=TekoceSixPlacilo.OdgOK;
//  ReqEma.SLIP_PRINTS:=TekoceSixPlacilo.OdgOKfull;
  ReqEma.SLIP_PRINTS:=copy(TekoceSixPlacilo.OdgOKfull, 1,4000);
  ReqEma.STEVILKA_KARTICE:=TekoceSixPlacilo.StKartice;
  ReqEma.USPELO:='DA';
  if TekoceSixPlacilo.TransType='Credit' then
    ReqEma.AVTORIZACIJA:='SIS';
  if TekoceSixPlacilo.TransType='Purchase' then
    ReqEma.AVTORIZACIJA:='SIP';
  if TekoceSixPlacilo.TransType='CancelReservation' then
      ReqEma.STEVILKA_KARTICE:='CancelReservation'; //
  ReqEma.ACQTRANSREF:=TekoceSixPlacilo.AcqTransRef;  // novo 19.09.2022
  ReqEma.STTYPE:=TekoceSixPlacilo.TransType;  // novo 19.09.2022


  try
    if ((ReqEma.STEVILKA_KARTICE<>'') and (ReqEma.STEVILKA_RACUNA<>0)) or (TekoceSixPlacilo.AcqTransRef<>'') then begin
      OdgEma:=uServiceProvider.ClientSvc.Service.RcpsetSlipEma(ReqEma);
      if (OdgEma.fault<>'') or (TekoceSixPlacilo.OdgFault<>'') then Begin
       if (TekoceSixPlacilo.OdgFault<>'') then
         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'NAPAKA SIX IzvediTransakcijo setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString+
                                               ' TekoceSixPlacilo.odgfault: '+TekoceSixPlacilo.OdgFault);
       if (OdgEma.Fault<>'') then
         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                      'NAPAKA SIX IzvediTransakcijo setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString+
                                               ' OdgEma.OdgFault: '+OdgEma.fault);
// Marjan 05.07.2023 tukaj disopose/create
        if TekoceSixPlacilo.OdgFault.contains('Failure') then
           IzvediSetup(2);
      End
      else Begin
//       if (TekoceSixPlacilo.NazivKartice<>'') or (TekoceSixPlacilo.AcqTransRef<>'') then
//          TekoceSixPlacilo.kupec_id:=9999;
//       else
//          TekoceSixPlacilo.kupec_id:=0;

         dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'SIX IzvediTransakcijo OK setSlipEma '+
                                               ' T:'+TekoceSixPlacilo.TerminalId+
                                               ' PosId: '+TekoceSixPlacilo.PosId+
                                               ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                               ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                               ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.NazivKartice+
                                               ' partner:'+TekoceSixPlacilo.Kupec_id.ToString);
      End;
    End;

  except
  end;
  self.Close;
end
else Begin
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                       'NAPAKA SIX IzvediTransakcijo(TekoceSixPlacilo)'+TekoceSixPlacilo.OdgFault+
                                                                                 ' T:'+TekoceSixPlacilo.TerminalId+
                                                                                 ' PosId: '+TekoceSixPlacilo.PosId+
                                                                                 ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                                                                 ' R:'+TekoceSixPlacilo.Racun_id.ToString
                                                                                 );
End;
//if (TekoceSixPlacilo.OdgFault<>'') and (not TekoceSixPlacilo.OdgFault.contains('Stop - Cardholder')) then Begin
if (TekoceSixPlacilo.OdgFault<>'') and (not (TekoceSixPlacilo.odgfault.contains('Cardholder') and TekoceSixPlacilo.odgfault.contains('Stop')) ) then Begin
   btnClose.visible:=true;
//   dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
//                                  'Napaka SIX IzvediTransakcijo  T:'+SixTerminalIdIP+' R:'+TekoceSixPlacilo.Racun_id.ToString+' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.OdgFault);
   ShowMessage('NAPAKA SIX IzvediTransakcijo !'+TekoceSixPlacilo.OdgFault);
   memo1.lines.Clear;
   memo1.Lines.Add('---------------------');
   memo1.Lines.Add(TekoceSixPlacilo.OdgFault);
   memo1.Lines.Add('---------------------');
End;
End;

procedure TfrmSixTrans.Timer1Timer(Sender: TObject);
var
 ReqEma: SetSlipEmaRqTp;
 OdgEma:ResponseType;
begin
  if not SixCdll then
     SixNormal
  else
    sixCDLLnormal;
end;

Function TfrmSixTrans.SetupSix:Boolean;
Begin
//lysetup.Visible:=True;
//LYtransakcije.Visible:=False;
self.Show;

End;

function TfrmSixTrans.IzvediSixTransakcijo(const pTransType: string): Integer;
var
 ReqEma: SetSlipEmaRqTp;
 OdgEma:ResponseType;
begin
Result:=0;
TekoceSixPlacilo.OdgFault:='';
TekoceSixPlacilo.OdgOKfull:='';
TekoceSixPlacilo.OdgOK:='';
lblZnesek.Caption:='Znesek: '+FormatFloat('#,###,##0.00',TekoceSixPlacilo.Znesek)+' Eur';
dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                  'SIX IzvediSixTransakcijo start  T:'+TekoceSixPlacilo.TerminalId+
                                                             ' PosId: '+TekoceSixPlacilo.PosId+
                                                             ' UserId: '+TekoceSixPlacilo.UserID.ToString+
                                                             ' R:'+TekoceSixPlacilo.Racun_id.ToString+
                                                             ' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.OdgFault
                                                             );
//if not frmSixTrans.IzvediSetup then
//   exit;
//result:=0;
//lblZnesek.Caption:='Znesek: '+CurrToStr(pZnesek);
//if not PrvicConnect then Begin
// if uSixPayment.IzvediActivate(TekoceSixPlacilo) then begin //TerminalConnect  - login
//    PrvicConnect:=true;
// end
// else Begin // pripraviterminal = login
//   memo1.Lines.Add(TekoceSixPlacilo.OdgFault);
//   dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
//                                  'NAPAKA SIX IzvediActivate  T:'+SixTerminalIdIP+' R:'+TekoceSixPlacilo.Racun_id.ToString+' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.OdgFault);
//   ShowMessage('NAPAKA SIX IzvediActivate !'+TekoceSixPlacilo.OdgFault);
//   PrvicConnect:=False;
//   if TekoceSixPlacilo.OdgFault.contains('Failure') then
//      IzvediSetup(2); // Marjan 05.07.2023
//   exit;
// End;
//End;
//
// na timer  damo IzvediTransakcijo
self.Showmodal;
//Result:=TekoceSixPlacilo.kupec_id;

if (TekoceSixPlacilo.transSeq<>'') or (TekoceSixPlacilo.AcqTransRef<>'') then
  Result:=1
else
  Result:=0;
end;

Function TfrmSixTrans.IzvediSetup(vo:integer=1):Boolean;
Begin
Result:=False;
memo1.Lines.Clear;
////TekoceSixPlacilo.TerminalId:=SixTerminalIdIP;
////TekoceSixPlacilo.PosId:=SixPosId;
////TekoceSixPlacilo.UserID:=TekocaOseba;
//// preveri ali je zaèetek in aktivacija
//if (not PrvicCreate  and not ((System.SysUtils.FileExists('six_'+SixPosId+'_'+DateTimeToStr(date)+'.txt'))))
//or (vo=2)
//then Begin // shranimo na disk dnevno kreiranje
//   if IzvediTerminalCreate(TekoceSixPlacilo) then Begin
//      PrvicCreate:=True;
//      memo1.Lines.add('TerminalCreate '+DateTimeToStr(now));
//      memo1.Lines.SaveToFile('six_'+SixPosId+'_'+DateTimeToStr(date)+'.txt');
//      if uSixPayment.IzvediTerminalConnect(TekoceSixPlacilo) then begin // connect
//        if uSixPayment.IzvediLogin(TekoceSixPlacilo) then begin //TerminalConnect  - login
//          if uSixPayment.IzvediActivate(TekoceSixPlacilo) then begin //TerminalConnect  - login
//             PrvicConnect:=true;
//             Result:=True;
//          end; // pripraviterminal = login
//        end; // pripraviterminal = login
//      end; //TerminalConnect
//   memo1.Lines.Add(TekoceSixPlacilo.OdgFault);
//   End
//   else Begin
//     memo1.Lines.Add(TekoceSixPlacilo.OdgFault);
//     dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
//                                    'NAPAKA SIX IzvediTerminalCreate T:'+SixTerminalIdIP+' R:'+TekoceSixPlacilo.Racun_id.ToString+' VRSTA: '+TekoceSixPlacilo.TransType+' '+TekoceSixPlacilo.OdgFault);
//     ShowMessage('NAPAKA SIX IzvediTerminalCreate !'+TekoceSixPlacilo.OdgFault);
//   End;
//End
//else
  Result:=True;
end;

end.
