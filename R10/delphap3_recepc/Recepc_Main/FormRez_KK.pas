unit FormRez_KK;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FormEmpty, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinsCore,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver;

type
  TfrmRez_KK = class(TfrmEmpty)
    Panel1: TPanel;
    btnDodajanjePlacila: TButton;
    btnSpreminjanjePlacila: TButton;
    btnBrisanjePlacila: TButton;
    sqlRez_KK: TFDQuery;
    dsRez_KK: TDataSource;
    sqlRez_KKRACUN_ID: TFloatField;
    sqlRez_KKRACUN_ZAP: TFloatField;
    sqlRez_KKREZERVACIJA_ID: TFloatField;
    sqlRez_KKZNESEK: TFloatField;
    sqlRez_KKDATUM_UPDATE: TDateTimeField;
    sqlRez_KKDATUM_PLAC: TDateTimeField;
    sqlRez_KKSTEVILKA: TStringField;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    sqlOsn: TFDQuery;
    pnlGlava: TPanel;
    sqlRez_KKPOZICIJA: TFloatField;
    sqlRez_KKTIP_PLACILO_ID: TFloatField;
    sqlRez_KKPARTNER_ID: TFloatField;
    sqlRez_KKNETO_ZNESEK: TFloatField;
    sqlRez_KKDEVIZNI_ZNESEK: TFloatField;
    sqlRez_KKDEVIZNI_NETO_ZNESEK: TFloatField;
    sqlRez_KKPROVIZIJA: TFloatField;
    sqlRez_KKSTATUS: TFloatField;
    sqlRez_KKOBRAT_ID: TFloatField;
    sqlRez_KKOSEBA_ID: TFloatField;
    sqlRez_KKVALUTA_ID: TFloatField;
    sqlRez_KKTECAJ: TFloatField;
    sqlRez_KKNazivPartner: TStringField;
    sqlRez_KKNazivPlacila: TStringField;
    cxGrid1DBTableView1RACUN_ID: TcxGridDBColumn;
    cxGrid1DBTableView1RACUN_ZAP: TcxGridDBColumn;
    cxGrid1DBTableView1POZICIJA: TcxGridDBColumn;
    cxGrid1DBTableView1REZERVACIJA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TIP_PLACILO_ID: TcxGridDBColumn;
    cxGrid1DBTableView1NazivPlacila: TcxGridDBColumn;
    cxGrid1DBTableView1PARTNER_ID: TcxGridDBColumn;
    cxGrid1DBTableView1NazivPartner: TcxGridDBColumn;
    cxGrid1DBTableView1STEVILKA: TcxGridDBColumn;
    cxGrid1DBTableView1ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1NETO_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DEVIZNI_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DEVIZNI_NETO_ZNESEK: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_UPDATE: TcxGridDBColumn;
    cxGrid1DBTableView1DATUM_PLAC: TcxGridDBColumn;
    cxGrid1DBTableView1PROVIZIJA: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1OBRAT_ID: TcxGridDBColumn;
    cxGrid1DBTableView1OSEBA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1VALUTA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1TECAJ: TcxGridDBColumn;
    sqlRez_KKSTEVILKA_RACUNA_EMA: TFloatField;
    sqlRez_KKACQTRANSREF: TStringField;
    sqlRez_KKPRIJAVA_ID: TFloatField;
    sqlRez_KKVRSTA_REZKK: TFloatField;
    sqlRez_KKVrsta_rezKK_opis: TStringField;
    cxGrid1DBTableView1PRIJAVA_ID: TcxGridDBColumn;
    cxGrid1DBTableView1VRSTA_REZKK: TcxGridDBColumn;
    cxGrid1DBTableView1Vrsta_rezKK_opis: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnDodajanjePlacilaClick(Sender: TObject);
    procedure btnBrisanjePlacilaClick(Sender: TObject);
    procedure btnSpreminjanjePlacilaClick(Sender: TObject);
    procedure sqlRez_KKCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    function NovaPozicijaPlacila(ID,Zap:Integer):Integer;
  public
    { Public declarations }
    kk_Prijava_id : integer;
    kk_Prijave : string
  end;

var
  frmRez_KK: TfrmRez_KK;

implementation

{$R *.dfm}

uses FormDodajRez_KK, DataSQL, RecpGlob, Appglob, UnitListeREC, Global_params,
  UnitPrevod, DataKronologija;


function TfrmRez_KK.NovaPozicijaPlacila(ID,Zap:Integer):Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(POZICIJA) as POZICIJA from RACUNI_PLACILA'+
              ' where RACUN_ID='+IntToStr(ID)+
                ' and RACUN_ZAP='+IntToStr(Zap), 'dbRecepc');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

procedure TfrmRez_KK.sqlRez_KKCalcFields(DataSet: TDataSet);
begin
  if sqlRez_KK['PARTNER_ID'] <> NULL then
    sqlRez_KK['NazivPartner'] := NazivPartnerja(sqlRez_KK['PARTNER_ID']);


  if sqlRez_KK['TIP_PLACILO_ID'] <> NULL then begin
    dmSQL.Query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+IntToStr(sqlRez_KK['TIP_PLACILO_ID']), 'dbRecepc');
    if not dmSQL.Prazno then
      sqlRez_KK['NazivPlacila'] := dmSQL.SQL.FieldByName('TIP_PLACILO').AsString;
  end;

  if sqlRez_KKVRSTA_REZKK.AsInteger = 1 then
    sqlRez_KKVrsta_rezKK_opis.AsString := 'Dodatna'
  else
    sqlRez_KKVrsta_rezKK_opis.AsString := 'Nastanitev';
end;

procedure TfrmRez_KK.btnBrisanjePlacilaClick(Sender: TObject);
var
  St_Slipa_int : integer;
  OK : boolean;
begin
  OK := false;

  if (frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger=0) OR (frmRez_KK.sqlRez_KKRACUN_ID.AsInteger <> 0) then begin
    MessageDlg(PrevedenTekst('Operacija ni dovoljena! Plaèilo je že zajeto v raèunu!'),mtError,[mbOk],0);
    Exit;
  end;

  if Obdelaj_SixPay_prm and
     (MessageDlg(PrevedenTekst('Potrdi preklic rezervacije sredstev kreditne kartice?'), mtWarning,[mbYes,mbNo],0)=mrYes) then begin

    St_Slipa_int := frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger+frmRez_KK.sqlRez_KKPOZICIJA.AsInteger;
//    St_Slipa_int := frmRez_KK.sqlRez_KKREZERVACIJA_ID.AsInteger+frmRez_KK.sqlRez_KKPOZICIJA.AsInteger;
//      St_Slipa := IntToStr(St_Slipa_int);
      OK := CancelRez_Kreditno_Kartico_SixPay( frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger,
//                                               frmRez_KK.sqlRez_KKREZERVACIJA_ID.AsInteger,
                                               St_Slipa_int,
                                               frmRez_KK.sqlRez_KKZNESEK.AsFloat, VodilnaValuta_prm,
                                               frmRez_KK.sqlRez_KKOSEBA_ID.AsInteger,
                                               frmRez_KK.sqlRez_KKACQTRANSREF.AsString);


    if OK then begin
      dmKronologija.VpisiKronologijo(TekociObrat,AppGlob.Uporabnik,Now,
                     'STORNIRANJE REZERVACIJE KARTIÈNEGA PLAÈILA   '+
                     ' - P:'+IntToStr(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger)+
                     ' - '  +NazivGostaIzPrijave(frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger) + ' - ' +
  //                   tblRacuni_placNazivPlacila.Value+' '+
                     FormatFloat('###,###,##0.00',frmRez_KK.sqlRez_KKZNESEK.AsFloat));

      sqlRez_KK.Delete;
    end;
  end;
end;

procedure TfrmRez_KK.btnDodajanjePlacilaClick(Sender: TObject);
begin
  sqlRez_KK.Insert;
  sqlRez_KKRACUN_ID.AsInteger := 0;
  sqlRez_KKRACUN_ZAP.AsInteger := 0;
  sqlRez_KKPOZICIJA.AsInteger := NovaPozicijaPlacila(0,0);
  sqlRez_KKPRIJAVA_ID.AsInteger := kk_Prijava_id;
//  sqlRez_KKREZERVACIJA_ID.AsInteger := -kk_Prijava_id;
  sqlRez_KKVRSTA_REZKK.AsInteger := 0;
  sqlRez_KKTIP_PLACILO_ID.AsInteger := 6;
  sqlRez_KKPARTNER_ID.AsInteger := 0;

  sqlRez_KKZNESEK.AsFloat := 0;
  sqlRez_KKNETO_ZNESEK.AsFloat := 0;
  sqlRez_KKDEVIZNI_ZNESEK.AsFloat := 0;
  sqlRez_KKDEVIZNI_NETO_ZNESEK.AsFloat := 0;

  sqlRez_KKDATUM_UPDATE.AsDateTime := Now; //Date + 0.5;
  sqlRez_KKDATUM_PLAC.AsDateTime := 0;

  sqlRez_KKPROVIZIJA.AsInteger := 0;
  sqlRez_KKSTATUS.AsInteger := 0;
  sqlRez_KKOBRAT_ID.AsInteger := RecpGlob.TekociObrat;
  sqlRez_KKOSEBA_ID.AsInteger := AppGlob.Uporabnik;
  sqlRez_KKVALUTA_ID.AsInteger := 978;
  sqlRez_KKTECAJ.AsInteger := 1;

  dmSQL.Query('select VRSTA_REZKK from RACUNI_PLACILA'+
              ' where PRIJAVA_ID='+IntToStr(kk_Prijava_id)+
                ' and RACUN_ID=0 and STATUS<>3 and TIP_PLACILO_ID = 6', 'dbRecepc');
  if (not dmSQL.Prazno) {AND (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0)} then begin
    if dmSQL.SQL.FieldByName('VRSTA_REZKK').AsInteger = 0 then
      sqlRez_KKVRSTA_REZKK.AsInteger := 1;
  end;


  if frmDodajRez_KK.DodajanjePlacila then begin
//    sqlRez_KK.Close;
//    sqlRez_KK.Open;
  end;
end;

procedure TfrmRez_KK.btnSpreminjanjePlacilaClick(Sender: TObject);
begin
  sqlRez_KK.Edit;

  if (frmRez_KK.sqlRez_KKPRIJAVA_ID.AsInteger=0) OR (frmRez_KK.sqlRez_KKRACUN_ID.AsInteger <> 0) then begin
    MessageDlg(PrevedenTekst('Operacija ni dovoljena! Plaèilo je že zajeto v raèunu!'),mtError,[mbOk],0);
    Exit;
  end;

  if frmDodajRez_KK.SpreminjanjePlacila then begin
//    sqlRez_KK.Close;
//    sqlRez_KK.Open;
  end;

end;

procedure TfrmRez_KK.cxGrid1DBTableView1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  btnCancelClick(Self);
                end;
  end;
end;

procedure TfrmRez_KK.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  sqlRez_KK.Close;
end;

procedure TfrmRez_KK.FormShow(Sender: TObject);
var
  Stavek : string;
begin
  sqlRez_KK.Close;

//  Stavek := sqlOsn.SQL.Text + ' where RP.REZERVACIJA_ID   in ('+kk_Prijave+')' +
//                                ' and RP.TIP_PLACILO_ID = 6';
  Stavek := sqlOsn.SQL.Text + ' where RP.PRIJAVA_ID in ('+kk_Prijave+')' +
                                ' and RP.STATUS <> 3 '+
                                ' and RP.TIP_PLACILO_ID = 6';    // Kreditna k. POS   _prm !!!!!


  sqlRez_KK.SQL.Text := Stavek;

  sqlRez_KK.Open;

  cxGrid1.SetFocus;
end;

end.
