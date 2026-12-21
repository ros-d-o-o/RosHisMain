unit FormDodajPartner;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, Wwdotdot, Wwdbcomb, Mask, DB, wwdbedit,
  DBCtrls;


type
  TfrmDodajPartner = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    ScrollBox1: TScrollBox;
    wwDBEdit1: TwwDBEdit;
    wwDBEdit2: TwwDBEdit;
    wwDBEdit3: TwwDBEdit;
    wwDBEdit4: TwwDBEdit;
    wwDBEdit5: TwwDBEdit;
    wwDBEdit6: TwwDBEdit;
    wwDBEdit7: TwwDBEdit;
    wwDBEdit8: TwwDBEdit;
    wwDBEdit9: TwwDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    pnlGlava: TPanel;
    wwDBComboBox1: TwwDBComboBox;
    Label11: TLabel;
    wwDBEdit10: TwwDBEdit;
    Label13: TLabel;
    DRZAVA: TEdit;
    wwDBEdit11: TwwDBEdit;
    Label12: TLabel;
    wwDBEdit12: TwwDBEdit;
    Label14: TLabel;
    wwDBEdit13: TwwDBEdit;
    DBMemo1: TDBMemo;
    cbTipddv: TwwDBComboBox;
    Label30: TLabel;
    wwDBEdit14: TwwDBEdit;
    Label15: TLabel;
    wwDBEdit15: TwwDBEdit;
    procedure wwDBEdit2Exit(Sender: TObject);
    procedure wwDBEdit5Exit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure wwDBEdit11Exit(Sender: TObject);
    procedure wwDBEdit10Exit(Sender: TObject);
    procedure wwDBEdit14Enter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    function VstaviPartnerja(Obrat,Oseba : LongInt; var Partner : LongInt) : boolean;
    function VsebinaVstaviPartnerja(Obrat,Oseba : LongInt; var Partner : LongInt) : boolean;
  end;

var
  frmDodajPartner: TfrmDodajPartner;

implementation

uses DataSQL, Global_params, UnitListeREC, DataPartner, DataKronologija,
  AppGlob, UnitPrevod;

{$R *.DFM}

function NovaSifra:Integer;
begin
  Result := 0;
  dmSQL.Query('select Max(PARTNER_ID) as POZICIJA from PARTNER where PARTNER_ID<1000000', 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;


function TfrmDodajPartner.VstaviPartnerja(Obrat,Oseba : LongInt; var Partner : LongInt) : boolean;
var
  pozor : boolean;
begin
  with dmPartner do begin
    Partner := 0;
    PartnerObstaja(Partner,pozor);
    Result := false;
    pnlGlava.Caption := 'Vnos podatkov o novem partnerju';

    wstblPartner.Insert;
    {wstblPartner['PARTNER_ID'] := NovaSifra;}
    wstblPartner['TIP_PARTNER'] := TipKreditor_prm-1;
    wstblPartner['TIP_DAVCNEGA_ZAV'] := 1;
    wstblPartner['DAT_PP'] := Date;
    DRZAVA.Text := '';
    ActiveControl := wwDBEdit2;

    if ShowModal = mrOK then begin
      wstblPartner['PARTNER_ID'] := NovaSifra;
      wstblPartner.Post;
      Partner := wstblPartnerPARTNER_ID.AsInteger;
      AktivenPart := Partner;
      wstblPartner.Close;
      wstblPartner.Open;
      Result := true;
      dmKronologija.VpisiKronologijo(Obrat,Oseba,now,'VPIS PARTNERJA        -PAR:'+
                                     IntToStr(wstblPartnerPARTNER_ID.AsInteger)+' -'+wstblPartnerNAZIV.AsString);
    end
    else
      wstblPartner.Cancel;
  end;
end;

function TfrmDodajPartner.VsebinaVstaviPartnerja(Obrat,Oseba : LongInt; var Partner : LongInt) : boolean;
var
  Novi,pozor : boolean;
begin
  Result := false;

  with dmPartner do begin


    if PartnerObstaja(Partner,pozor) then  begin
      pnlGlava.Caption := 'Spreminjanje podatkov o partnerju';
      wstblPartner.Edit;
      ActiveControl := wwDBEdit2;
    end
    else begin
      pnlGlava.Caption := 'Vnos podatkov o novem partnerju';
      wstblPartner.Insert;
      {wstblPartner['PARTNER_ID'] := NovaSifra;}
      wstblPartner['TIP_PARTNER'] := TipKreditor_prm-1;
      wstblPartner['TIP_DAVCNEGA_ZAV'] := 1;
      DRZAVA.Text := '';
      ActiveControl := wwDBEdit2;
    end;

    if ShowModal = mrOK then begin
      if wstblPartner.State = dsInsert then begin
        wstblPartner['PARTNER_ID'] := NovaSifra;
        Novi := true;
      end
      else
        Novi := false;

      wstblPartner.Post;
      Partner := wstblPartnerPARTNER_ID.AsInteger;
      AktivenPart := Partner;
      wstblPartner.Close;
      wstblPartner.Open;
      Result := true;
      if Novi then
        dmKronologija.VpisiKronologijo(Obrat,Oseba,now,'VPIS PARTNERJA         -PAR:'+
                                       IntToStr(wstblPartnerPARTNER_ID.AsInteger)+' -'+wstblPartnerNAZIV.AsString)
      else
        dmKronologija.VpisiKronologijo(Obrat,Oseba,now,'SPREMINJANJE PARTNERJA -PAR:'+
                                       IntToStr(wstblPartnerPARTNER_ID.AsInteger)+' -'+wstblPartnerNAZIV.AsString);

    end
    else
      wstblPartner.Cancel;
  end;
end;


procedure TfrmDodajPartner.wwDBEdit2Exit(Sender: TObject);
begin
  with dmPartner do begin
    if wstblPartnerNAZIV.AsString <> '' then begin
      if wstblPartnerNAZIVMEMO.AsString = '' then
        wstblPartner['NAZIVMEMO'] := wstblPartnerNAZIV.AsString;
    end
    else
      ActiveControl := wwDBEdit2;
  end;
end;

procedure TfrmDodajPartner.wwDBEdit5Exit(Sender: TObject);
begin
  with dmPartner do
    if (wstblPartnerPOSTA_ID.AsString <> '') AND IsNumber(wstblPartnerPOSTA_ID.AsString) then begin
      dmSQL.Query('select NAZIVPOSTA from POSTA'+
                  ' where POSTA_ID='+#39+wstblPartnerPOSTA_ID.AsString+#39, 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString<>'') then
        wstblPartner['NAZIVPOSTA'] := dmSQL.SQL.FieldByName('NAZIVPOSTA').AsString;
    end;
end;

procedure TfrmDodajPartner.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if (Key = #13) AND (ActiveControl <> DBMemo1) then begin           { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmDodajPartner.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sifra : integer;
  Sif,Naz : String;
begin
  with dmPartner do
    case Key of
      VK_F2     : if ActiveControl = wwDBEdit5 then begin
                    if ListaPost(Sif,Naz) then begin
                      wstblPartner['POSTA_ID'] := Sif;
                      wstblPartner['NAZIVPOSTA'] := Naz;
                    end;
                  end
                  else if ActiveControl = wwDBEdit11 then begin
                    if ListaDrzav(Sifra,Naz) then begin
                      wstblPartner['DRZAVA_ID'] := Sifra;
                      DRZAVA.Text := Naz;
                    end;
                  end;
    end;
end;

procedure TfrmDodajPartner.wwDBEdit11Exit(Sender: TObject);
begin
  with dmPartner do
    if wstblPartnerDRZAVA_ID.AsInteger <> 0 then begin
      dmSQL.Query('select NAZIV from DRZAVA'+
                  ' where DRZAVA_ID='+IntToStr(wstblPartnerDRZAVA_ID.AsInteger), 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NAZIV').AsString<>'') then
        DRZAVA.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
    end;
end;

procedure TfrmDodajPartner.wwDBEdit10Exit(Sender: TObject);
begin
  with dmPartner do
    if (wstblPartnerDAVCNAST.AsString <> '') and (wstblPartnerDAVCNAST.AsString <> '*') then begin

      if wstblPartnerPARTNER_ID.AsInteger <> 0 then
        dmSQL.Query('select PARTNER_ID, NAZIV from PARTNER '+
                     'where DAVCNAST = '+#39+ wstblPartnerDAVCNAST.AsString +#39+
                      ' and PARTNER_ID <> '+IntToStr(wstblPartnerPARTNER_ID.AsInteger), 'dbRecepc')
      else
        dmSQL.Query('select PARTNER_ID, NAZIV from PARTNER '+
                     'where DAVCNAST = '+#39+ wstblPartnerDAVCNAST.AsString +#39, 'dbRecepc');

      if (not dmSQL.Prazno) AND
         (dmSQL.SQL.FieldByName('NAZIV').AsString<>'') then begin
        if MessageDlg( PrevedenTekst('Partner s podano davèno številko že obstaja!  ')+
                     dmSQL.SQL.FieldByName('PARTNER_ID').AsString + ' - '+
                     dmSQL.SQL.FieldByName('NAZIV').AsString +'.   NADALJUJEM?    ', mtError , [ mbYes, mbNo ] , 0 ) <> mrYes then
          ActiveControl := wwDBEdit14;
      end;
    end;
end;

procedure TfrmDodajPartner.wwDBEdit14Enter(Sender: TObject);
begin
  IF (dmPartner.wstblPartnerDAVCNAST.asstring='') AND
     ((dmPartner.wstblPartnerDRZAVA_ID.AsInteger=1) or (dmPartner.wstblPartnerDRZAVA_ID.AsInteger=705)) then
     dmPartner.wstblPartnerDAVCNAST.asstring:='SI'+dmPartner.wstblPartnerDAVCNASTEVILKA.asstring;
end;

end.
