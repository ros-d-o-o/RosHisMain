unit FormRezervAvans;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ComCtrls, ExtCtrls, Buttons, Db, Wwdatsrc, Grids, DBGrids, StdCtrls,
  Mask, MipsComp, Variants, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmAvans = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    btnPrenos: TSpeedButton;
    btnStorno: TSpeedButton;
    btnDobropis: TSpeedButton;
    sqlAvRacuni: TFDQuery;
    dsAvRacuni: TwwDataSource;
    sqlAvRacuniDOKUMENT_ID: TStringField;
    sqlAvRacuniDAT_RACUNA: TDateTimeField;
    sqlAvRacuniIME_GOSTA: TStringField;
    sqlAvRacuniNAZIV: TStringField;
    sqlAvRacuniZNESEK: TFloatField;
    sqlAvRacuniVREDNOST: TFloatField;
    sqlAvRacuniIZKORISCENO: TFloatField;
    sqlAvRacuniODPRTO: TFloatField;
    DBGrid1: TDBGrid;
    Panel3: TPanel;
    btnCancel: TBitBtn;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    StatusBar1: TStatusBar;
    sqlAvRacuniRACUN_ID: TFloatField;
    sqlAvRacuniRACUN_ZAP: TFloatField;
    sqlAvRacuniPOZICIJA: TFloatField;
    sqlAvRacuniVRSTA: TStringField;
    sqlAvRacuniSTATUS: TFloatField;
    btnIzpis: TSpeedButton;
    SkupniZnesek: TMaskEdit;
    SkupniIzkori: TMaskEdit;
    SkupniOdprto: TMaskEdit;
    sqlAvRacuniDAVCNASTEVILKA: TFloatField;
    procedure FormShow(Sender: TObject);
    procedure btnPrenosClick(Sender: TObject);
    procedure btnStornoClick(Sender: TObject);
    procedure btnDobropisClick(Sender: TObject);
    procedure btnIzpisClick(Sender: TObject);
  private
    { Private declarations }
    ZnesekSkup,IzkorSkup : Double;
    procedure DolociZnesekSkupaj;
    procedure IzisiRacun;
  public
    { Public declarations }
  end;

var
  frmAvans: TfrmAvans;

implementation

uses
  DataRezervacije, DataSQL, DataKronologija, UnitListeREC, FormIzpisAvRacuna, 
  DataPlacilaRez, Global_params, OdjavaGlob, FormPlacilaRez, UnitPrevod, 
  AppGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmAvans.DolociZnesekSkupaj;
begin
  ZnesekSkup := 0;
  IzkorSkup := 0;

  sqlAvRacuni.First;
  sqlAvRacuni.DisableControls;

  while not sqlAvRacuni.Eof do begin

    if sqlAvRacuniVRSTA.AsInteger = 1 then
      ZnesekSkup := ZnesekSkup + sqlAvRacuniZNESEK.AsFloat
    else
      IzkorSkup := IzkorSkup + (-sqlAvRacuniZNESEK.AsFloat);

    sqlAvRacuni.Next;
  end;

  SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
  SkupniIzkori.Text := FormatFloat('###,###,##0.00',IzkorSkup);
  SkupniOdprto.Text := FormatFloat('###,###,##0.00',ZnesekSkup-IzkorSkup);

  sqlAvRacuni.First;
  sqlAvRacuni.EnableControls;
end;

procedure TfrmAvans.FormShow(Sender: TObject);
begin
  sqlAvRacuni.Close;
  sqlAvRacuni.paramByName('Rezerv').AsInteger := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
  sqlAvRacuni.Open;

  DolociZnesekSkupaj;
end;

procedure TfrmAvans.btnPrenosClick(Sender: TObject);
var
  rezervacija,partner, Pogodba,Nosilec : Integer;
  Naziv, Tekst : string;
begin
  if (sqlAvRacuniVRSTA.AsInteger = 1) AND (sqlAvRacuniIZKORISCENO.AsFloat=0) then begin

    if ListaVsehRezervacij(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,rezervacija,partner,Pogodba,Nosilec,Naziv) then begin

      {if Prevedi_prm then
        Tekst := 'Lista odredba je prazna ! Ako nastavite, rezervacija èe biti pobrisana !'+#13+'Nastavi ?'
      else}
        Tekst := PrevedenTekst('Potrdi prenos akontacije ')+#13+#13+
                 PrevedenTekst('iz rezervacije št. ')+
                   IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+' - '+
                   dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString +#13+#13+
                 PrevedenTekst('v  rezervacijo št.')+IntToStr(rezervacija)+' - '+Naziv;

      if MessageDlg(Tekst,mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
        try
          dmSQL.Exec('update RACUNI_PLACILA set REZERVACIJA_ID='+IntToStr(rezervacija)+
                     ' where REZERVACIJA_ID='+IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                       ' and RACUN_ID='+IntToStr(sqlAvRacuniRACUN_ID.AsInteger)+
                       ' and RACUN_ZAP='+IntToStr(sqlAvRacuniRACUN_ZAP.AsInteger)+
                       ' and POZICIJA='+IntToStr(sqlAvRacuniPOZICIJA.AsInteger), 'dbRecepc');

          dmKronologija.VpisiKronologijo(dmGlaveRezervacij.tblGlaveRezervacijOBRAT_ID.AsInteger,AppGlob.Uporabnik,Now,
                           'PRENOS AKONTACIJE - REZ:'+
                           IntToStr(dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger)+
                           ' - '  +dmGlaveRezervacij.tblGlaveRezervacijNAZIV_OSEBA.AsString+' - ' +
                           FormatFloat('###,###,##0.00',sqlAvRacuniZNESEK.AsFloat) +
                           ' v - REZ:'+IntToStr(rezervacija));
        except
        end;

        sqlAvRacuni.Close;
        sqlAvRacuni.Open;

        DolociZnesekSkupaj;
      end;
    end;
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Prenos akontacije nije dozvoljen !')
    else
      SplosnaNapaka('Prenos akontacije ni dovoljen !');
  end;
end;


procedure TfrmAvans.IzisiRacun;
begin
  try
    if frmIzpisAvRacuna = nil then begin
      frmIzpisAvRacuna:=TfrmIzpisAvRacuna.create(self);
    end;

    frmIzpisAvRacuna.IzpisAvansnegaRacuna(sqlAvRacuniRACUN_ID.AsInteger,
                                          sqlAvRacuniRACUN_ZAP.AsInteger,
                                          dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger,
                                          dmGlaveRezervacij.tblGlaveRezervacijJEZIK_SK.AsInteger,
                                          false);

  finally
    frmIzpisAvRacuna.Free;
    frmIzpisAvRacuna:=Nil;
  end;
end;

procedure TfrmAvans.btnStornoClick(Sender: TObject);
var
  Tekst : string;
begin
  if (sqlAvRacuniVRSTA.AsInteger = 1) AND (sqlAvRacuniSTATUS.AsInteger = 1) AND
     (sqlAvRacuniIZKORISCENO.AsFloat=0) then begin

    if Prevedi_prm then
      Tekst := 'Potvrdi storno uplate'
    else
      Tekst := 'Storniranje tekoèega plaèila ?';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
      if dmPlacilaRez.sqlPlacila.Locate('RACUN_ID;RACUN_ZAP', VarArrayOf([sqlAvRacuniRACUN_ID.AsInteger,0]),[]) then begin

        if dmPlacilaRez.StornoPlacila then
          IzisiRacun;

      end
      else begin
        if Prevedi_prm then
          SplosnaNapaka('Greška kot storniranja !')
        else
          SplosnaNapaka('Napaka pri storniranju !');
      end;

      sqlAvRacuni.Close;
      sqlAvRacuni.Open;

      DolociZnesekSkupaj;
    end;
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Akontaciju veè obuhvaèa raèun. Storno nije dozvoljeno !')
    else
      SplosnaNapaka('Akontacija je obraèunana. Storniranje ni možno !');
  end;
end;

procedure TfrmAvans.btnDobropisClick(Sender: TObject);
begin
  if (sqlAvRacuniVRSTA.AsInteger = 1) AND (sqlAvRacuniDAVCNASTEVILKA.AsInteger = 0) AND (ZnesekSkup-IzkorSkup > 0) then begin

    with dmPlacilaRez do begin
      sqlPlacila.Insert;
      sqlPlacila['REZERVACIJA_ID'] := dmGlaveRezervacij.tblGlaveRezervacijREZERVACIJA_ID.AsInteger;
      if dmGlaveRezervacij.tblGlaveRezervacijPARTNER_ID.AsInteger<>0 then
        sqlPlacila['TIP_PLACILO_ID'] := AvansDZ_prm
      else
        sqlPlacila['TIP_PLACILO_ID'] := AvansDNZ_prm;
      {sqlPlacila['DEVIZNI_ZNESEK'] := -sqlAvRacuniZNESEK.AsFloat;}
      sqlPlacila['DEVIZNI_ZNESEK'] := -(ZnesekSkup-IzkorSkup);
      VezniRacunID := sqlAvRacuniRACUN_ID.AsInteger;

      frmPlacilaRez.DodajanjePlacila;

      sqlAvRacuni.Close;
      sqlAvRacuni.Open;

      DolociZnesekSkupaj;
    end;
  end;
end;

procedure TfrmAvans.btnIzpisClick(Sender: TObject);
var
  Tekst : string;
begin
  if (sqlAvRacuniVRSTA.AsInteger = 1) then begin
    if Prevedi_prm then
      Tekst := 'Potvrdi izpis raèuna'
    else
      Tekst := 'Potrdi ponovni izpis raèuna';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation, [mbYes, mbNo], 0) = mrYes then
      IzisiRacun;
  end;
end;

end.
