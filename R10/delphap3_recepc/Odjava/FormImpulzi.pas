unit FormImpulzi;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmImpulzi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
    BitBtn2: TBitBtn;
    Label2: TLabel;
    EditTelefon: TEdit;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    EditUraOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    EditUraDo: TMaskEdit;
    sqlImpulzi: TFDQuery;
    dmImpulzi: TDataSource;
    grdImpulzi: TDBGrid;
    sqlImpulziIMPULZI_AI: TFloatField;
    sqlImpulziSOBA_ID: TFloatField;
    sqlImpulziTELEFON_ID: TFloatField;
    sqlImpulziKLICNA_ID: TStringField;
    sqlImpulziDATUM_KLICA: TDateTimeField;
    sqlImpulziIMPULZI: TFloatField;
    sqlImpulziURA_TRAJANJE: TDateTimeField;
    sqlImpulziURA_KONEC: TDateTimeField;
    sqlImpulziCENA: TFloatField;
    sqlImpulziSTATUS: TFloatField;
    sqlImpulziDATUM_ZAPISA: TDateTimeField;
    sqlImpulziPRIJAVA_ID: TFloatField;
    sqlImpulziRACUN_ID: TFloatField;
    sqlImpulziRACUN_ZAP: TFloatField;
    btnKab_1: TSpeedButton;
    btnKab_3: TSpeedButton;
    btnKab_4: TSpeedButton;
    btnKab_2: TSpeedButton;
    sqlImpulziOznakaStatus: TStringField;
    Label1: TLabel;
    EditKol: TEdit;
    Label5: TLabel;
    EditVred: TEdit;
    sqlImpulziZnesek: TFloatField;
    btnTiskaj: TBitBtn;
    btnKab_5: TSpeedButton;
    btnKab_6: TSpeedButton;
    btnKab_7: TSpeedButton;
    btnKab_8: TSpeedButton;
    sqlImpulziVALUTA_ID: TFloatField;
    procedure EditDatumOdExit(Sender: TObject);
    procedure PostaviPregled(Sender: TObject);
    procedure EditTelefonExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdImpulziKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnKab_1Click(Sender: TObject);
    procedure btnKab_2Click(Sender: TObject);
    procedure btnKab_3Click(Sender: TObject);
    procedure btnKab_4Click(Sender: TObject);
    procedure btnKab_5Click(Sender: TObject);
    procedure btnKab_6Click(Sender: TObject);
    procedure btnKab_7Click(Sender: TObject);
    procedure btnKab_8Click(Sender: TObject);
    procedure sqlImpulziCalcFields(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdImpulziDblClick(Sender: TObject);
  private
    { Private declarations }
    Telefon : LongInt;
    Racun_id,Racun_zap : LongInt;
    DatumOd,DatumDo : TDateTime;
    procedure PrenesiInOznaciPTT(Impulz_ai : LongInt);
    procedure PobrisiInOdznaciPTT(Impulz_ai : LongInt);
    procedure PostaviVrednosti;
    procedure PrenesiPTT_Racun;
    function PobrisiPTT_Racun : boolean;
  public
    { Public declarations }
    procedure ObdelajImpulze(Soba,P_id,R_id,R_zap : LongInt);
  end;

var
  frmImpulzi: TfrmImpulzi;

implementation

uses
  DataSQL, OdjavaGlob, DataOdjava, Global_params, DataStor_Cenik, DataCheckPTT, 
  DataKronologija, FormQR_Impulzi, UnitKonvertSQL, AppGlob, RecpGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmImpulzi.ObdelajImpulze(Soba,P_id,R_id,R_zap : LongInt);
begin
  Racun_id  := R_id;
  Racun_zap := R_zap;

  if Soba<>0 then
    Telefon := dmCheckPTT.TelefonVSobi(Soba,dmOdjava.TekociObrat)
  else
    Telefon := 0;
  EditTelefon.Text := IntToStr(Telefon);

  DatumOd := Date;
  DatumDo := Date+EncodeTime(23,59,59,999);
  {DatumDo := Now;}

  if P_id <> 0 then begin
    try
      dmSQL.Query('select DAT_PRI from PRIJAVA where OBRAT_ID='+
                   IntToStr(dmOdjava.TekociObrat)+' and PRIJAVA_ID='+IntToStr(P_id), 'dbRecepc');
      if not dmSQL.Prazno then
        DatumOd := Int(dmSQL.SQL.FieldByName('DAT_PRI').AsDateTime);
    except
    end;
  end;

  EditDatumOd.Text := DateToStr(DatumOd);
  EditUraOd.Text := TimeToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);
  EditUraDo.Text := TimeToStr(DatumDo);

  ActiveControl := EditTelefon;

  PostaviPregled(Self);
  PostaviVrednosti;

  ShowModal;
end;

procedure TfrmImpulzi.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  PostaviPregled(Self);
end;

procedure TfrmImpulzi.PostaviPregled(Sender: TObject);
var
  Kabine_str, Stavek : string;
begin
  {  ZnesekSkup := 0;
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);}

  sqlImpulzi.Close;
  if VsiTelefoni_prm then begin

    Stavek := 'select IMPULZI_AI, SOBA_ID, TELEFON_ID, KLICNA_ID, DATUM_KLICA, IMPULZI, '+
                     'URA_TRAJANJE, URA_KONEC, CENA, STATUS, DATUM_ZAPISA, '+
                     'PRIJAVA_ID, RACUN_ID, RACUN_ZAP, '+
                     'nvl(VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+') as VALUTA_ID '+
              'from IMPULZI '+
              'where TELEFON_ID='+IntToStr(Telefon)+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' order by IMPULZI_AI';

  end
  else begin
    Kabine_str := '0';
    if Kabina_1_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_1_prm);
    if Kabina_2_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_2_prm);
    if Kabina_3_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_3_prm);
    if Kabina_4_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_4_prm);
    if Kabina_5_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_5_prm);
    if Kabina_6_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_6_prm);
    if Kabina_7_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_7_prm);
    if Kabina_8_prm <> 0 then
      Kabine_str := Kabine_str + ','+IntToStr(Kabina_8_prm);

    Stavek := 'select IMPULZI_AI, SOBA_ID, TELEFON_ID, KLICNA_ID, DATUM_KLICA, IMPULZI, '+
                     'URA_TRAJANJE, URA_KONEC, CENA, STATUS, DATUM_ZAPISA, '+
                     'PRIJAVA_ID, RACUN_ID, RACUN_ZAP, '+
                     'nvl(VALUTA_ID,'+IntToStr(VodilnaValuta_prm)+') as VALUTA_ID '+
              'from IMPULZI '+
              'where TELEFON_ID='+IntToStr(Telefon)+
               ' and (SOBA_ID<>0 OR TELEFON_ID in ('+Kabine_str+'))'+
               ' and DATUM_KLICA>='+FormatSQLDateTime(DatumOd)+
               ' and DATUM_KLICA<='+FormatSQLDateTime(DatumDo);

    if RecpGlob.KontrolaFirma_prm then
      Stavek := Stavek + ' and nvl(FIRMA,'+IntToStr(RecpGlob.FirmaObrat)+') = '+ IntToStr(RecpGlob.FirmaObrat);

    Stavek := Stavek + ' order by IMPULZI_AI';
  end;

  sqlImpulzi.SQL.Text := KonvertSQL.Prevedi_SQL(Stavek);
  {sqlImpulzi.Close;
  sqlImpulzi.ParamByName('Tel').AsInteger := Telefon;
  sqlImpulzi.ParamByName('OdDat').AsDateTime := DatumOd;
  sqlImpulzi.ParamByName('DoDat').AsDateTime := DatumDo;}

  sqlImpulzi.Open;
  sqlImpulzi.Last;

    {SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);}
end;

procedure TfrmImpulzi.EditTelefonExit(Sender: TObject);
begin
  try
    Telefon := StrToInt(EditTelefon.Text);
    ActiveControl := grdImpulzi;

    PostaviPregled(Self);
  except
    ActiveControl := EditTelefon;
  end;
end;

procedure TfrmImpulzi.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl = grdImpulzi then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmImpulzi.PostaviVrednosti;
begin
  with dmOdjava do begin
    EditKol.Text := FloatToStr(KolikoPTT);
    EditVred.Text := FormatFloat('###,###,##0.00',VredPTT);
  end;
end;

procedure TfrmImpulzi.PrenesiPTT_Racun;
var
  Pozic : Integer;
  c_sit,c_vlt,kol,proc : string;
  Tarifa : integer;
  Cena_SIT,Cena_VLT,Procent : Double;
  R_id,R_zap : LongInt;
begin
  with dmOdjava,dmStor_Cenik do begin
    PodajTarifoInProcentStoritve(Dodatne,SifraPTT_prm, Tarifa, Procent);


    if sqlImpulziVALUTA_ID.AsInteger<>VodilnaValuta_prm then begin
      Cena_SIT := Tolarska_Cena(sqlImpulziCENA.AsFloat,sqlImpulziVALUTA_ID.AsInteger);
      Cena_VLT := sqlImpulziCENA.AsFloat;
    end
    else begin
      Cena_SIT := sqlImpulziCENA.AsFloat;
      Cena_VLT := 0;
    end;

    str(Cena_SIT:16:5,c_sit);
    str(Cena_VLT:16:5,c_vlt);
    str(sqlImpulziIMPULZI.AsFloat:13:2,kol);
    str(Procent:13:2,proc);

    Pozic := NovaPozicija(Racun_id,Racun_zap);

    dmSQL.Exec('insert into RACUN_STORITVE '+
               '(RACUN_ID,RACUN_ZAP,POZICIJA,VRSTA_STORITVE,STORITEV_ID,CENA_SIT,CENA_VLT,KOLICINA,VALUTA_ID,OBRAT_ID,STR_MESTO_ID,STATUS,TARIFA_ID,DAVEK_PROC) '+
               'values ('+IntToStr(Racun_id)+','+
                          IntToStr(Racun_zap)+','+
                          IntToStr(Pozic)+','+
                          IntToStr(Dodatne)+','+
                          IntToStr(SifraPTT_prm)+','+
                          c_sit+','+c_vlt+','+
                          kol+','+
                          IntToStr(sqlImpulziVALUTA_ID.AsInteger)+','+
                          IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                          IntToStr(tblRacuniOBRAT_ID.AsInteger)+','+
                          '99'+','+
                          IntToStr(Tarifa)+','+
                          proc+')', 'dbRecepc');
                          {IntToStr(tblRacuniSTATUS.AsInteger)+')', 'dbRecepc');}

    if tblRacuniSTATUS.AsInteger = 4 then begin  {mirovanja}
      R_id  := Racun_id;
      R_zap := Racun_zap;
    end
    else begin
      R_id  := 0;
      R_zap := 0;
    end;

    VpisiStoritevPrijavi(Dodatne,SifraPTT_prm,0,
                         sqlImpulziIMPULZI.AsFloat, Cena_SIT,
                         R_id,R_zap, tblRacuniOBRAT_ID.AsInteger);

    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                     'VPIS TELEFON V RAÈUN    - R:'+
                     IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                     IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                     ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                     ' - '  +ImeGosta_1);
  end;
end;

function TfrmImpulzi.PobrisiPTT_Racun : boolean;
var
  Cena_SIT,Cena_VLT : Double;
  c_sit,c_vlt,kol : string;
begin
  Result := false;

  if sqlImpulziVALUTA_ID.AsInteger<>VodilnaValuta_prm then begin
    Cena_SIT := Tolarska_Cena(sqlImpulziCENA.AsFloat,sqlImpulziVALUTA_ID.AsInteger);
    Cena_VLT := sqlImpulziCENA.AsFloat;
  end
  else begin
    Cena_SIT := sqlImpulziCENA.AsFloat;
    Cena_VLT := 0;
  end;

  str(Cena_SIT:16:5,c_sit);
  str(Cena_VLT:16:5,c_vlt);
  str(sqlImpulziIMPULZI.AsFloat:13:2,kol);

  with dmOdjava,dmStor_Cenik do begin
    dmSQL.Exec('delete RACUN_STORITVE '+
               ' where RACUN_ID='+IntToStr(Racun_id)+
                 ' and RACUN_ZAP='+IntToStr(Racun_zap)+
                 ' and VRSTA_STORITVE='+IntToStr(Dodatne)+
                 ' and STORITEV_ID='+IntToStr(SifraPTT_prm)+
                 ' and CENA_SIT='+c_sit+
                 ' and CENA_VLT='+c_vlt+
                 ' and VALUTA_ID='+IntToStr(sqlImpulziVALUTA_ID.AsInteger)+
                 ' and STATUS=99'+
                 ' and KOLICINA='+kol+
                 ' and POZICIJA='+
                   '(select Max(POZICIJA) from RACUN_STORITVE '+
                    ' where RACUN_ID='+IntToStr(Racun_id)+
                      ' and RACUN_ZAP='+IntToStr(Racun_zap)+
                      ' and VRSTA_STORITVE='+IntToStr(Dodatne)+
                      ' and STORITEV_ID='+IntToStr(SifraPTT_prm)+
                      ' and CENA_SIT='+c_sit+
                      ' and CENA_VLT='+c_vlt+
                      ' and VALUTA_ID='+IntToStr(sqlImpulziVALUTA_ID.AsInteger)+
                      ' and STATUS=99'+
                      ' and KOLICINA='+kol+')', 'dbRecepc');
    if dmSQL.SQL.RowsAffected > 0 then
      Result := true;

    if Result then begin
      BrisiStoritevPrijave(tblRacuni['PRIJAVA_ID'], Dodatne, SifraPTT_prm,
                           sqlImpulziIMPULZI.AsFloat, Cena_SIT);

      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BRISANJE TELEFON-RAÈUN  - R:'+
                       IntToStr(tblRacuniRACUN_ID.AsInteger)+'/'+
                       IntToStr(tblRacuniRACUN_ZAP.AsInteger)+
                       ' - P:'+IntToStr(tblRacuniPRIJAVA_ID.AsInteger)+
                       ' - '  +ImeGosta_1);
    end;
  end;
end;

procedure TfrmImpulzi.PrenesiInOznaciPTT(Impulz_ai : LongInt);
begin
  if not (sqlImpulzi.Eof AND sqlImpulzi.Bof) then
    if sqlImpulziSTATUS.AsInteger = 0 then begin
      dmSQL.Exec('update IMPULZI set RACUN_ID='+IntToStr(Racun_id)+
                                  ', RACUN_ZAP='+IntToStr(Racun_zap)+
                                 { ', PRIJAVA_ID='+IntToStr(dmOdjava.tblRacuniPRIJAVA_ID.AsInteger)+  }
                                  ', STATUS=1'+
                 ' where IMPULZI_AI='+IntToStr(Impulz_ai), 'dbRecepc');

      dmOdjava.KolikoPTT := dmOdjava.KolikoPTT + sqlImpulziIMPULZI.AsFloat;
      dmOdjava.VredPTT := dmOdjava.VredPTT +
                            (sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat);
      PrenesiPTT_Racun;

      PostaviPregled(Self);
      sqlImpulzi.Locate('IMPULZI_AI',Impulz_ai,[]);
      PostaviVrednosti;
    end
    else
      SplosnaNapaka('Klic je že oznaèen. Prenos ni mogoè!');
end;

procedure TfrmImpulzi.PobrisiInOdznaciPTT(Impulz_ai : LongInt);
begin
  if not (sqlImpulzi.Eof AND sqlImpulzi.Bof) then begin
    if sqlImpulziPRIJAVA_ID.AsInteger = 0 then begin
      if sqlImpulziSTATUS.AsInteger = 1 then begin
        if PobrisiPTT_Racun then begin
          dmSQL.Exec('update IMPULZI set RACUN_ID=0'+
                                      ', RACUN_ZAP=0'+
                                    {  ', PRIJAVA_ID=0'+  }
                                      ', STATUS=0'+
                     ' where IMPULZI_AI='+IntToStr(Impulz_ai), 'dbRecepc');

          dmOdjava.KolikoPTT := dmOdjava.KolikoPTT - sqlImpulziIMPULZI.AsFloat;
          dmOdjava.VredPTT := dmOdjava.VredPTT -
                                (sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat);

          PostaviPregled(Self);
          sqlImpulzi.Locate('IMPULZI_AI',Impulz_ai,[]);
          PostaviVrednosti;
        end
        else
          SplosnaNapaka('Klica ni možno pobrisati!');
      end
      else
        SplosnaNapaka('Klic je odznaèen. Brisanje ni možno!');
    end
    else
      SplosnaNapaka('Klic je prenešen gostu. Brisanje ni možno!');
  end;
end;

procedure TfrmImpulzi.grdImpulziKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : if not ReadOnly then begin
                  Key := 0;
                  PobrisiInOdznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
                end;
    VK_RETURN : if not ReadOnly then begin
                  Key := 0;
                  PrenesiInOznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
                end;
  end;
end;

procedure TfrmImpulzi.btnKab_1Click(Sender: TObject);
begin
  Telefon := Kabina_1_prm;
  EditTelefon.Text := IntToStr(Kabina_1_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_2Click(Sender: TObject);
begin
  Telefon := Kabina_2_prm;
  EditTelefon.Text := IntToStr(Kabina_2_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_3Click(Sender: TObject);
begin
  Telefon := Kabina_3_prm;
  EditTelefon.Text := IntToStr(Kabina_3_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_4Click(Sender: TObject);
begin
  Telefon := Kabina_4_prm;
  EditTelefon.Text := IntToStr(Kabina_4_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_5Click(Sender: TObject);
begin
  Telefon := Kabina_5_prm;
  EditTelefon.Text := IntToStr(Kabina_5_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_6Click(Sender: TObject);
begin
  Telefon := Kabina_6_prm;
  EditTelefon.Text := IntToStr(Kabina_6_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_7Click(Sender: TObject);
begin
  Telefon := Kabina_7_prm;
  EditTelefon.Text := IntToStr(Kabina_7_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.btnKab_8Click(Sender: TObject);
begin
  Telefon := Kabina_8_prm;
  EditTelefon.Text := IntToStr(Kabina_8_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulzi.sqlImpulziCalcFields(DataSet: TDataSet);
begin
  if sqlImpulziSTATUS.AsInteger=1 then
    sqlImpulzi['OznakaStatus'] := 'OK'
  else
    sqlImpulzi['OznakaStatus'] := '';

  sqlImpulzi['Znesek'] := sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;
end;

procedure TfrmImpulzi.FormCreate(Sender: TObject);
begin
  btnKab_1.Visible := Kabina_1_prm <> 0;
  btnKab_1.Enabled := Kabina_1_prm <> 0;
  btnKab_2.Visible := Kabina_2_prm <> 0;
  btnKab_2.Enabled := Kabina_2_prm <> 0;
  btnKab_3.Visible := Kabina_3_prm <> 0;
  btnKab_3.Enabled := Kabina_3_prm <> 0;
  btnKab_4.Visible := Kabina_4_prm <> 0;
  btnKab_4.Enabled := Kabina_4_prm <> 0;
  btnKab_5.Visible := Kabina_5_prm <> 0;
  btnKab_5.Enabled := Kabina_5_prm <> 0;
  btnKab_6.Visible := Kabina_6_prm <> 0;
  btnKab_6.Enabled := Kabina_6_prm <> 0;
  btnKab_7.Visible := Kabina_7_prm <> 0;
  btnKab_7.Enabled := Kabina_7_prm <> 0;
  btnKab_8.Visible := Kabina_8_prm <> 0;
  btnKab_8.Enabled := Kabina_8_prm <> 0;

  if (btnKab_1.Visible) AND (Kabina_1_N_prm<>'') then
    btnKab_1.Caption := Kabina_1_N_prm;
  if (btnKab_2.Visible) AND (Kabina_2_N_prm<>'') then
    btnKab_2.Caption := Kabina_2_N_prm;
  if (btnKab_3.Visible) AND (Kabina_3_N_prm<>'') then
    btnKab_3.Caption := Kabina_3_N_prm;
  if (btnKab_4.Visible) AND (Kabina_4_N_prm<>'') then
    btnKab_4.Caption := Kabina_4_N_prm;
  if (btnKab_5.Visible) AND (Kabina_5_N_prm<>'') then
    btnKab_5.Caption := Kabina_5_N_prm;
  if (btnKab_6.Visible) AND (Kabina_6_N_prm<>'') then
    btnKab_6.Caption := Kabina_6_N_prm;
  if (btnKab_7.Visible) AND (Kabina_7_N_prm<>'') then
    btnKab_7.Caption := Kabina_7_N_prm;
  if (btnKab_8.Visible) AND (Kabina_8_N_prm<>'') then
    btnKab_8.Caption := Kabina_8_N_prm;
end;

procedure TfrmImpulzi.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Impulzi = nil then begin
      QR_Impulzi:=TQR_Impulzi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Impulzi');
      Prevedi_formo(12, QR_Impulzi);
    end;

    TiskajImpulze;
  finally
    QR_Impulzi.Free;
    QR_Impulzi:=Nil;
  end;
end;

procedure TfrmImpulzi.grdImpulziDblClick(Sender: TObject);
begin
  if not ReadOnly then
    PrenesiInOznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
end;

end.
