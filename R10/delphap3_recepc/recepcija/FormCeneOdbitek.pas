unit FormCeneOdbitek;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ComCtrls, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, Db;

type
  TfrmCeneOdbitek = class(TForm)
    Panel2: TPanel;
    btnBrisanje: TSpeedButton;
    btnValuta: TSpeedButton;
    Panel1: TPanel;
    Label7: TLabel;
    lblObrat: TLabel;
    Label8: TLabel;
    lblDatum: TLabel;
    Label1: TLabel;
    lblVrstaS: TLabel;
    Label3: TLabel;
    lblNazivS: TLabel;
    grdCenik: TDBGrid;
    StatusBar1: TStatusBar;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnBrisanjeClick(Sender: TObject);
    procedure btnValutaClick(Sender: TObject);
  private
    { Private declarations }
    FVrsta,FSifra : LongInt;
    procedure PripraviGlavo;
  public
    { Public declarations }
    procedure Prikaz(Vrs,Sif:LongInt);
  end;

var
  frmCeneOdbitek: TfrmCeneOdbitek;

implementation

uses
  DataCenikOdbitek, DataStor_Cenik, RecpGlob, AppGlob, FormValute, DataValute;

{$R *.DFM}

procedure TfrmCeneOdbitek.Prikaz(Vrs,Sif:LongInt);
begin
  FVrsta := Vrs;
  FSifra := Sif;

  with dmCenikOdbitek do begin
    sqlCeneOdbitek.Close;
    sqlCeneOdbitek.paramByName('Obrat').AsInteger:=dmCenikOdbitek.TekociObrat;
    sqlCeneOdbitek.paramByName('Datum').AsDateTime:=dmCenikOdbitek.TekociDatum;
    sqlCeneOdbitek.paramByName('Vrsta').AsInteger:=FVrsta;
    sqlCeneOdbitek.paramByName('Sifra').AsInteger:=FSifra;
    sqlCeneOdbitek.Open;
  end;

  PripraviGlavo;

  ShowModal;

  with dmCenikOdbitek do begin
    if sqlCeneOdbitek.State=dsEdit then
      sqlCeneOdbitek.Post
    else if sqlCeneOdbitek.State=dsInsert then
      sqlCeneOdbitek.Cancel;
  end;
end;

procedure TfrmCeneOdbitek.PripraviGlavo;
begin
  lblObrat.Caption := NazivObrata(dmCenikOdbitek.TekociObrat);

  lblDatum.Caption := FormatDateTime('dd.mm.yyyy',dmCenikOdbitek.TekociDatum);
  lblDatum.Caption := lblDatum.Caption + '     --->';

  lblVrstaS.Caption := NazivVrsteStoritve(FVrsta);
  lblNazivS.Caption := NazivStoritve(FVrsta,FSifra);
end;

procedure TfrmCeneOdbitek.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
  VK_ESCAPE:
    begin
      ModalResult := mrCancel;
      Key := 0;
    end;
  VK_INSERT:
    begin
      btnValutaClick(Sender);
      Key := 0;
    end;
  VK_DELETE:
    begin
      btnBrisanjeClick(Sender);
      Key := 0;
    end;
  VK_RETURN:
    begin
      dmCenikOdbitek.sqlCeneOdbitek.Edit;
      Key := 0;
    end;
  end;

end;

procedure TfrmCeneOdbitek.btnBrisanjeClick(Sender: TObject);
begin
  if not (dmCenikOdbitek.sqlCeneOdbitek.EOF AND dmCenikOdbitek.sqlCeneOdbitek.BOF) then
    SplosnoBrisanje(dmCenikOdbitek.sqlCeneOdbitek,'Brisem tekoèo ceno ?');
end;

procedure TfrmCeneOdbitek.btnValutaClick(Sender: TObject);
var
  Valuta : integer;
begin
  if frmValute.Izbira then begin
    Valuta := dmValute.tblValuteVALUTA_ID.AsInteger;
    {if ValutaZeObstaja(Valuta) then
      SplosnaNapaka('Ta valuta je že uporabljena !')

    else}
      with dmCenikOdbitek do begin
        sqlCeneOdbitek.Insert;
        sqlCeneOdbitek['OBRAT_ID'] := TekociObrat;
        sqlCeneOdbitek['DAT_VELJ_OD'] := TekociDatum;
        sqlCeneOdbitek['VRSTA_STORITVE'] := FVrsta;
        sqlCeneOdbitek['STORITEV_ID'] := FSifra;
        sqlCeneOdbitek['VALUTA_ID'] := Valuta;
        sqlCeneOdbitek['CENA1'] := 0;
        sqlCeneOdbitek['CENA2'] := 0;
        sqlCeneOdbitek.Post;
        dmCenikOdbitek.sqlCeneOdbitek.Close;
        dmCenikOdbitek.sqlCeneOdbitek.Open;
        dmCenikOdbitek.sqlCeneOdbitek.Locate('VALUTA_ID',Valuta,[]);
        grdCenik.SelectedField := sqlCeneOdbitek.FieldByName('CENA1');
        sqlCeneOdbitek.Edit;
      end;
  end;
end;

end.
