unit FormBonus_posredniki;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, MipsComp, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;


type
  TfrmBonus_posredniki = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdPromet: TDBGrid;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    dsPosredniki: TDataSource;
    sqlPosredniki: TFDQuery;
    pnlGlava: TPanel;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    SkupniNoci: TEdit;
    Label3: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label8: TLabel;
    sql_osn: TFDQuery;
    SkupniZnesek: TMaskEdit;
    sqlPosrednikiPOSRED_ID: TFloatField;
    sqlPosrednikiNAZIV_POSRED: TStringField;
    sqlPosrednikiULICA_POSRED: TStringField;
    sqlPosrednikiPOSTA_POSRED: TStringField;
    sqlPosrednikiKRAJ_POSRED: TStringField;
    sqlPosrednikiDRZAVA_POSRED: TStringField;
    sqlPosrednikiSTATUS_POSRED: TStringField;
    sqlPosrednikiBONUS: TFloatField;
    sqlPosrednikiPRIJAVA_ID: TFloatField;
    sqlPosrednikiGOST_ID: TFloatField;
    sqlPosrednikiNAZIV: TStringField;
    sqlPosrednikiNAS_ULICA: TStringField;
    sqlPosrednikiNAS_POSTA: TStringField;
    sqlPosrednikiNAS_KRAJ: TStringField;
    sqlPosrednikiDRZAVA: TStringField;
    sqlPosrednikiSTATUS: TStringField;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdPrometEnter(Sender: TObject);
    procedure grdPrometKeyPress(Sender: TObject; var Key: Char);
    procedure sqlPosrednikiCalcFields(DataSet: TDataSet);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
    OdGostID : Double;
    procedure ObdelajBonus_posredniki;
  end;

var
  frmBonus_posredniki: TfrmBonus_posredniki;

implementation

uses
  DataObracun, OdjavaGlob, UnitKonvertSQL, Global_params, UnitListeREC, 
  FormQR_Bonus_posredniki;

{$R *.DFM}

procedure TfrmBonus_posredniki.ObdelajBonus_posredniki;
begin
  with dmObracun do begin
    edtSearch.Text := '';
    
    OdGostID := 0;
    edOdKred.Text := '';
    NazivOdKred.Text := '';

    sqlPosredniki.Close;

    SkupniNoci.Text := '0';
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);

    ShowModal;

  end;
end;

procedure TfrmBonus_posredniki.PostaviPregled(Sender: TObject);
var
  ZnesekSkup : Double;
  NociSkup : LongInt;

 { procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      sqlPosredniki.DisableControls;
      NociSkup := 0;
      ZnesekSkup := 0;
      sqlPosredniki.First;
      while not sqlPosredniki.Eof do begin

        NociSkup := NociSkup + sqlPosrednikiNOCITVE.AsInteger;
        ZnesekSkup := ZnesekSkup + sqlPosrednikiZNESEK.AsFloat;

        sqlPosredniki.Next;
      end;
      SkupniNoci.Text := IntToStr(NociSkup);
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      sqlPosredniki.First;
      sqlPosredniki.EnableControls;
    end;
  end; }

begin
  with dmObracun do begin
    sqlPosredniki.Close;

   { sqlPosredniki.SQL.Text := sql_osn.SQL.Text;

    if OdGostID<>0 then
      sqlPosredniki.SQL.Text := sqlPosredniki.SQL.Text +
                                ' where NAZIV_GOSTA Like '''+NazivOdKred.Text+'%'''+
                                ' group by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER '+
                                ' order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER '
    else
      sqlPosredniki.SQL.Text := sqlPosredniki.SQL.Text +
                                ' group by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER '+
                                ' order by NAZIV_GOSTA,NAZIV_TIPA,NAZIV_PARTNER ';

    {sqlPosredniki.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlPosredniki.paramByName('Dat_od').AsDateTime:=DatumOd;
    sqlPosredniki.paramByName('Dat_do').AsDateTime:=DatumDo;}
    sqlPosredniki.Open;

    {DolociZnesekSkupaj;}
  end;
end;

procedure TfrmBonus_posredniki.btnTiskajClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if QR_Bonus_posredniki = nil then begin
        QR_Bonus_posredniki:=TQR_Bonus_posredniki.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Bonus_posredniki');
        Prevedi_formo(19, QR_Bonus_posredniki);
      end;

      TiskajBonus_posredniki;
    finally
      QR_Bonus_posredniki.Free;
      QR_Bonus_posredniki:=Nil;
    end;
end;

procedure TfrmBonus_posredniki.grdPrometEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmBonus_posredniki.grdPrometKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlPosredniki.Locate('NAZIV_POSRED',Niz,[loPartialKey]);

  end;

begin
//  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð','ä','Ä','ö','Ö','ü','Ü'] then begin
  if Key <> #8 then begin
    edtSearch.Text := edtSearch.Text+Key;
    edtSearch.SelStart := Length(edtSearch.Text)+1;
    if not SearchSQL(edtSearch.Text) then
      edtSearch.Text := '';
    Key := #0;
  end
  else if Key = #8 then begin { Backspace }
    if edtSearch.Text<>'' then begin
      edtSearch.Text := '';
      Key := #0;
    end;
  end;
end;

procedure TfrmBonus_posredniki.sqlPosrednikiCalcFields(DataSet: TDataSet);
begin
 { if Recepcija_prm = 'HIT' then begin
    if sqlPosrednikiPROMET_H.AsFloat <> 0 then
      sqlPosrednikiProcPop.AsFloat := sqlPosrednikiPOPUST.AsFloat * 100 /
                                    (sqlPosrednikiPROMET_H.AsFloat)
    else
      sqlPosrednikiProcPop.AsFloat := 0;
  end
  else begin
    if sqlPosrednikiPROMET_H.AsFloat + sqlPosrednikiPROMET_D.AsFloat <> 0 then
      sqlPosrednikiProcPop.AsFloat := sqlPosrednikiPOPUST.AsFloat * 100 /
                                    (sqlPosrednikiPROMET_H.AsFloat + sqlPosrednikiPROMET_D.AsFloat)
    else
      sqlPosrednikiProcPop.AsFloat := 0;
  end;

  if sqlPosrednikiNOCITVE.AsInteger <> 0 then
    sqlPosrednikiPovpProm.AsFloat := (sqlPosrednikiPROMET_H.AsFloat + sqlPosrednikiPROMET_D.AsFloat - sqlPosrednikiPOPUST.AsFloat) /
                                   sqlPosrednikiNOCITVE.AsInteger
  else
    sqlPosrednikiPovpProm.AsFloat := 0;

  sqlPosrednikiNetoNocitve.AsFloat := sqlPosrednikiPROMET_H.AsFloat - sqlPosrednikiPOPUST.AsFloat;}
end;

procedure TfrmBonus_posredniki.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  st_gosta : double;
  drzava:integer;
  naziv,naslov,kraj,rojen,opomba,spol:string;
begin
  case Key of
    VK_F2     : if ListaVsehGostov(st_gosta,naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
                  OdGostID := st_gosta;
                  edOdKred.Text := FloatToStr(st_gosta);
                  NazivOdKred.Text := naziv;
                end;
    VK_BACK   : begin
                  OdGostID := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;
  end;
end;

end.
