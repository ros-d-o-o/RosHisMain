unit FormImpulziDS;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmImpulziDS = class(TForm)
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
    Prijava_id : LongInt;
    ImeGosta : String;
    DatumOd,DatumDo : TDateTime;
    KolikoPTT,VredPTT : Double;
    procedure PrenesiInOznaciPTT(Impulz_ai : LongInt);
    procedure PobrisiInOdznaciPTT(Impulz_ai : LongInt);
    procedure PostaviVrednosti;
    procedure PrenesiPTT_Prijavi;
    function PobrisiPTT_Prijavi : boolean;
  public
    { Public declarations }
    Prijavljen : string;
    procedure ObdelajImpulze_Prijava(Soba,P_id : LongInt; Ime : string);
  end;

var
  frmImpulziDS: TfrmImpulziDS;

implementation

uses
  DataSQL, Globals, Global_params, DataStor_Cenik, DataKronologija, 
  UnitKonvertSQL, AppGlob, UnitListeREC, FormQR_ImpulziDS, DataCheckPTT, 
  UnitPrevod, RecpGlob;

{$R *.DFM}

procedure TfrmImpulziDS.ObdelajImpulze_Prijava(Soba,P_id : LongInt; Ime : string);
begin
  Prijava_id  := P_id;
  ImeGosta := Ime;

  if Soba<>0 then
    Telefon := dmCheckPTT.TelefonVSobi(Soba,TekociObrat)
  else
    Telefon := 0;
  EditTelefon.Text := IntToStr(Telefon);

  DatumOd := Date;
  DatumDo := Date+EncodeTime(23,59,59,999);
  {DatumDo := Now;}

  if P_id <> 0 then begin
    try
      dmSQL.Query('select DAT_PRI from PRIJAVA where OBRAT_ID='+
                   IntToStr(TekociObrat)+' and PRIJAVA_ID='+IntToStr(P_id), 'dbRecepc');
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

  ShowModal;
end;

procedure TfrmImpulziDS.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.PostaviPregled(Sender: TObject);
var
  Kabine_str, Stavek : string;
begin
  EditKol.Text := '';
  EditVred.Text := '';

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

  PostaviVrednosti;
end;

procedure TfrmImpulziDS.EditTelefonExit(Sender: TObject);
begin
  try
    Telefon := StrToInt(EditTelefon.Text);
    ActiveControl := grdImpulzi;

    PostaviPregled(Self);
  except
    ActiveControl := EditTelefon;
  end;
end;

procedure TfrmImpulziDS.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl = grdImpulzi then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmImpulziDS.PostaviVrednosti;
begin
  KolikoPTT := 0;
  VredPTT := 0;

  sqlImpulzi.DisableControls;
  sqlImpulzi.First;
  while not sqlImpulzi.Eof do begin

    KolikoPTT := KolikoPTT +  sqlImpulziIMPULZI.AsFloat;
    VredPTT   := VredPTT   +  sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;

    sqlImpulzi.Next;
  end;
  sqlImpulzi.EnableControls;

  EditKol.Text := FloatToStr(KolikoPTT);
  EditVred.Text := FormatFloat('###,###,##0.00',VredPTT);
end;

function NovaPozicija(P_ID : LongInt)  : Integer;
begin
  Result := 1;
  dmSQL.Query('select Max(PREMESTITEV_ID) as POZICIJA from PREMESTITEV'+
              ' where PRIJAVA_ID='+IntToStr(P_ID), 'DBRECEPC');

  if (not dmSQL.Prazno) AND
     (dmSQL.SQL.FieldByName('POZICIJA').AsInteger<>0) then
    Result := dmSQL.SQL.FieldByName('POZICIJA').AsInteger + 1;
end;

function VpisStoritveGostuOK(PrijavaID,ObratID,ObracStor,Vrsta,Storitev,CenikAI : LongInt;
                             Kolicina, ValutaId : LongInt; CenaStor : Double;
                             Racun,Izvor,Receptor : LongInt) : boolean;
var
  Pozicija : LongInt;
  Sedaj : TDateTime;
  CenaStorSIT_str,CenaStorVLT_str : string;
begin
  Result := false;

  try
    Sedaj := Now;
    if ValutaId=0 then
      ValutaId := VodilnaValuta_prm;

    if ValutaId=VodilnaValuta_prm then begin
      str(CenaStor:16:5,CenaStorSIT_str);
      str(0,CenaStorVLT_str);
    end
    else begin
      str(0,CenaStorSIT_str);
      str(CenaStor:16:5,CenaStorVLT_str);
    end;
    Pozicija := NovaPozicija(PrijavaID);

    dmSQL.Exec('insert into PREMESTITEV '+
               '(PRIJAVA_ID,PREMESTITEV_ID,OBRAT_ID,STATUS,PRIJAVLJEN,IZPIS_DANE,NAC_OBR_STORITEV,'+
                'DAT_ZAC,DAT_KON,VRSTA_PROSTORA,VRSTA_STORITVE,STORITEV_ID,CENIK_AI,'+
                'KOLICINA,VALUTA_ID,CENA_SIT,CENA_VLT,POGODBA_ID,OSEBA_ID,RECEPTOR_ID) '+
               'values ('+IntToStr(PrijavaID)+','+
                          IntToStr(Pozicija)+','+
                          IntToStr(ObratID)+','+
                          #39+'N'+#39+',' + #39+'D'+#39+',' + '0' +','+
                          IntToStr(ObracStor)+','+
                          FormatSQLDateTime(Sedaj)+','+
                          FormatSQLDateTime(Sedaj)+','+
                         '0' +','+
                          IntToStr(Vrsta)+','+
                          IntToStr(Storitev)+','+
                          IntToStr(CenikAI)+','+
                          IntToStr(Kolicina)+','+
                          IntToStr(ValutaId)+','+
                          CenaStorSIT_str+','+
                          CenaStorVLT_str+','+
                          IntToStr(Racun)+','+
                          IntToStr(Izvor)+','+
                          IntToStr(Receptor)+')', 'DBRECEPC');
    Result := true;
  except
  end;
end;



procedure TfrmImpulziDS.PrenesiPTT_Prijavi;
var
  Cenik_ai,ObracStor : LongInt;
begin
  with dmStor_Cenik do begin
    CenaStoritveNaDan(IND_CENIK,TekociObrat,Dodatne,SifraPTT_prm,VodilnaValuta_prm,DatumCenika, Cenik_ai);
    if Prijavljen = 'D' then
      ObracStor := NacObracZaPrijavo(Prijava_id)
    else
      ObracStor := 1;

    VpisStoritveGostuOK(Prijava_id,TekociObrat,ObracStor,
                        Dodatne,SifraPTT_prm,Cenik_ai,
                        sqlImpulziIMPULZI.AsInteger,
                        sqlImpulziVALUTA_ID.AsInteger,
                        sqlImpulziCENA.AsFloat,
                        IND_CENIK,TekociObrat,TekocaOseba);

    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                     'VPIS TELEFON GOSTU      - P:'+IntToStr(Prijava_id)+
                                            ' - '  +ImeGosta);
  end;
end;

function TfrmImpulziDS.PobrisiPTT_Prijavi : boolean;
var
  c_sit,kol : string;
begin
  Result := false;
  str(sqlImpulziCENA.AsFloat:16:5,c_sit);
  str(sqlImpulziIMPULZI.AsFloat:13:2,kol);

  with dmStor_Cenik do begin
    dmSQL.Exec(KonvertSQL.Prevedi_SQL(
               'delete PREMESTITEV '+
               ' where PRIJAVA_ID='+IntToStr(Prijava_id)+
                 ' and VRSTA_STORITVE='+IntToStr(Dodatne)+
                 ' and STORITEV_ID='+IntToStr(SifraPTT_prm)+
                 ' and CENA_SIT='+c_sit+
                 ' and VALUTA_ID='+IntToStr(VodilnaValuta_prm)+
                 ' and KOLICINA='+kol+
                 ' and DAT_ZAC >= '+FormatSQLDate(Date)+
                 ' and nvl(RACUN_ID_PLACILO,0) = 0'+
                 ' and PREMESTITEV_ID='+
                   '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                    ' where PRIJAVA_ID='+IntToStr(Prijava_id)+
                      ' and VRSTA_STORITVE='+IntToStr(Dodatne)+
                      ' and STORITEV_ID='+IntToStr(SifraPTT_prm)+
                      ' and CENA_SIT='+c_sit+
                      ' and VALUTA_ID='+IntToStr(VodilnaValuta_prm)+
                      ' and KOLICINA='+kol+
                      ' and DAT_ZAC >= '+FormatSQLDate(Date)+
                      ' and nvl(RACUN_ID_PLACILO,0) = 0)'), 'dbRecepc');
    if dmSQL.SQL.RowsAffected > 0 then
      Result := true;

    if Result then begin

      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BRISANJE TELEFON GOSTA  - P:'+IntToStr(Prijava_id)+
                                              ' - '  +ImeGosta);
    end;
  end;
end;

procedure TfrmImpulziDS.PrenesiInOznaciPTT(Impulz_ai : LongInt);
var
  Tekst : string;
begin
  if not (sqlImpulzi.Eof AND sqlImpulzi.Bof) then
    if sqlImpulziSTATUS.AsInteger = 0 then begin
      dmSQL.Exec('update IMPULZI set PRIJAVA_ID='+IntToStr(Prijava_id)+
                                  ', STATUS=1'+
                 ' where IMPULZI_AI='+IntToStr(Impulz_ai), 'dbRecepc');

      PrenesiPTT_Prijavi;

      PostaviPregled(Self);
      sqlImpulzi.Locate('IMPULZI_AI',Impulz_ai,[]);
      {PostaviVrednosti;}
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Klic je že oznaèen. Prenos ni mogoè!'
      else
        Tekst := 'Klic je že oznaèen. Prenos ni mogoè!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;
end;

procedure TfrmImpulziDS.PobrisiInOdznaciPTT(Impulz_ai : LongInt);
var
  Tekst : string;
begin
  if not (sqlImpulzi.Eof AND sqlImpulzi.Bof) then begin
    {if sqlImpulziPRIJAVA_ID.AsInteger = 0 then begin}
      if sqlImpulziSTATUS.AsInteger = 1 then begin
        if PobrisiPTT_Prijavi then begin
          dmSQL.Exec('update IMPULZI set PRIJAVA_ID=0'+
                                      ', STATUS=0'+
                     ' where IMPULZI_AI='+IntToStr(Impulz_ai), 'dbRecepc');


          PostaviPregled(Self);
          sqlImpulzi.Locate('IMPULZI_AI',Impulz_ai,[]);
          {PostaviVrednosti;}
        end
        else
          MessageDlg(PrevedenTekst('Klica ni možno pobrisati!'),mtError,[mbOk],0);
      end
      else
        MessageDlg(PrevedenTekst('Klic je odznaèen. Brisanje ni možno!'),mtError,[mbOk],0);
    {end
    else
      MessageDlg('Klic je prenešen gostu. Brisanje ni možno!',mtError,[mbOk],0);}
  end;
end;

procedure TfrmImpulziDS.grdImpulziKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  PobrisiInOdznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
                end;
    VK_RETURN : begin
                  Key := 0;
                  PrenesiInOznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
                end;
  end;
end;

procedure TfrmImpulziDS.btnKab_1Click(Sender: TObject);
begin
  Telefon := Kabina_1_prm;
  EditTelefon.Text := IntToStr(Kabina_1_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_2Click(Sender: TObject);
begin
  Telefon := Kabina_2_prm;
  EditTelefon.Text := IntToStr(Kabina_2_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_3Click(Sender: TObject);
begin
  Telefon := Kabina_3_prm;
  EditTelefon.Text := IntToStr(Kabina_3_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_4Click(Sender: TObject);
begin
  Telefon := Kabina_4_prm;
  EditTelefon.Text := IntToStr(Kabina_4_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_5Click(Sender: TObject);
begin
  Telefon := Kabina_5_prm;
  EditTelefon.Text := IntToStr(Kabina_5_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_6Click(Sender: TObject);
begin
  Telefon := Kabina_6_prm;
  EditTelefon.Text := IntToStr(Kabina_6_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_7Click(Sender: TObject);
begin
  Telefon := Kabina_7_prm;
  EditTelefon.Text := IntToStr(Kabina_7_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.btnKab_8Click(Sender: TObject);
begin
  Telefon := Kabina_8_prm;
  EditTelefon.Text := IntToStr(Kabina_8_prm);

  ActiveControl := grdImpulzi;
  PostaviPregled(Self);
end;

procedure TfrmImpulziDS.sqlImpulziCalcFields(DataSet: TDataSet);
begin
  if sqlImpulziSTATUS.AsInteger=1 then
    sqlImpulzi['OznakaStatus'] := 'OK'
  else
    sqlImpulzi['OznakaStatus'] := '';

  sqlImpulzi['Znesek'] := sqlImpulziIMPULZI.AsFloat * sqlImpulziCENA.AsFloat;
end;

procedure TfrmImpulziDS.FormCreate(Sender: TObject);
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

procedure TfrmImpulziDS.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_ImpulziDS = nil then begin
      QR_ImpulziDS:=TQR_ImpulziDS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ImpulziDS');
      Prevedi_formo(12, QR_ImpulziDS);
    end;

    TiskajImpulze;
  finally
    QR_ImpulziDS.Free;
    QR_ImpulziDS:=Nil;
  end;
end;

procedure TfrmImpulziDS.grdImpulziDblClick(Sender: TObject);
begin
  PrenesiInOznaciPTT(sqlImpulziIMPULZI_AI.AsInteger);
end;

end.
