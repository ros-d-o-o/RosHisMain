unit FormMiniBar;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Mask, StdCtrls, Buttons, ExtCtrls, ComCtrls, Grids, DBGrids, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMiniBar = class(TForm)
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
    sqlMiniBar: TFDQuery;
    dmMiniBar: TDataSource;
    grdImpulzi: TDBGrid;
    Label1: TLabel;
    EditKol: TEdit;
    Label5: TLabel;
    EditVred: TEdit;
    btnTiskaj: TBitBtn;
    sqlMiniBarOBRAT_ID: TFloatField;
    sqlMiniBarPROSTOR_ID: TFloatField;
    sqlMiniBarDATUM: TDateTimeField;
    sqlMiniBarVRSTA_STORITVE: TFloatField;
    sqlMiniBarSTORITEV_ID: TFloatField;
    sqlMiniBarKOLICINA: TFloatField;
    sqlMiniBarOSEBA_ID: TFloatField;
    sqlMiniBarPRIJAVA_ID: TFloatField;
    sqlMiniBarNAZIV: TStringField;
    sqlMiniBarCENA: TFloatField;
    sqlMiniBarCENIK_AI: TFloatField;
    sqlMiniBarVrednost: TFloatField;
    sqlMiniBarOznakaStatus: TStringField;
    sqlMiniBarSTATUS: TFloatField;
    sqlMiniBarMINIBAR_ID: TFloatField;
    procedure EditDatumOdExit(Sender: TObject);
    procedure PostaviPregled(Sender: TObject);
    procedure EditTelefonExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure grdImpulziKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sqlMiniBarCalcFields(DataSet: TDataSet);
    procedure grdImpulziDblClick(Sender: TObject);
  private
    { Private declarations }
    Soba : LongInt;
    Prijava_id : LongInt;
    ImeGosta : String;
    DatumOd,DatumDo : TDateTime;
    KolikoPTT,VredPTT : Double;
    procedure PrenesiInOznaciMB(ID : LongInt);
    procedure PobrisiInOdznaciMB(ID : LongInt);
    procedure PostaviVrednosti;
    procedure PrenesiMB_Prijavi;
    function PobrisiMB_Prijavi : boolean;
  public
    { Public declarations }
    Prijavljen : string;
    procedure ObdelajMiniBar(S_id,P_id : LongInt; Ime : string);
  end;

var
  frmMiniBar: TfrmMiniBar;

implementation

uses
  DataSQL, Globals, Global_params, DataStor_Cenik, DataKronologija, 
  UnitKonvertSQL, AppGlob, UnitListeREC, UnitPrevod, RecpGlob;

{$R *.DFM}

procedure TfrmMiniBar.ObdelajMiniBar(S_id,P_id : LongInt; Ime : string);
begin
  Prijava_id  := P_id;
  ImeGosta := Ime;

  Soba := S_id;
  EditTelefon.Text := IntToStr(Soba);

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

procedure TfrmMiniBar.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text)) +
             Frac(StrToTime(EditUraOd.Text));
  DatumDo := Int(StrToDate(EditDatumDo.Text)) +
             Frac(StrToTime(EditUraDo.Text));

  PostaviPregled(Self);
end;

procedure TfrmMiniBar.PostaviPregled(Sender: TObject);
begin
  EditKol.Text := '';
  EditVred.Text := '';

  sqlMiniBar.Close;
  sqlMiniBar.ParamByName('Obrat').AsInteger := TekociObrat;
  sqlMiniBar.ParamByName('Soba').AsInteger := Soba;
  sqlMiniBar.ParamByName('OdDat').AsDateTime := DatumOd;
  sqlMiniBar.ParamByName('DoDat').AsDateTime := DatumDo;
  sqlMiniBar.ParamByName('Val').AsInteger := VodilnaValuta_prm;
  sqlMiniBar.ParamByName('Pog').AsInteger := 999999;
  sqlMiniBar.ParamByName('Danes').AsDateTime := Date;

  sqlMiniBar.Open;
  sqlMiniBar.Last;

  PostaviVrednosti;
end;

procedure TfrmMiniBar.EditTelefonExit(Sender: TObject);
begin
  try
    Soba := StrToInt(EditTelefon.Text);
    ActiveControl := grdImpulzi;

    PostaviPregled(Self);
  except
    ActiveControl := EditTelefon;
  end;
end;

procedure TfrmMiniBar.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if ActiveControl = grdImpulzi then
    Exit;

  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

procedure TfrmMiniBar.PostaviVrednosti;
begin
  KolikoPTT := 0;
  VredPTT := 0;

  sqlMiniBar.DisableControls;
  sqlMiniBar.First;
  while not sqlMiniBar.Eof do begin

    KolikoPTT := KolikoPTT +  sqlMiniBarKOLICINA.AsFloat;
    VredPTT   := VredPTT   +  sqlMiniBarKOLICINA.AsFloat * sqlMiniBarCENA.AsFloat;

    sqlMiniBar.Next;
  end;
  sqlMiniBar.EnableControls;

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
  Pozicija, SM : LongInt;
  Sedaj : TDateTime;
  CenaStorSIT_str,CenaStorVLT_str : string;
begin
  Result := false;

  try
    Sedaj := Now;
    if ValutaId=0 then
      ValutaId := VodilnaValuta_prm;

    if ValutaId=VodilnaValuta_prm then begin
      str(CenaStor:13:2,CenaStorSIT_str);
      str(0,CenaStorVLT_str);
    end
    else begin
      str(0,CenaStorSIT_str);
      str(CenaStor:13:2,CenaStorVLT_str);
    end;
    Pozicija := NovaPozicija(PrijavaID);

    PostaviStrMestoStoritve(ObratID,Vrsta,Storitev, SM);
    if SM<>0 then
      Izvor := SM;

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



procedure TfrmMiniBar.PrenesiMB_Prijavi;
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
                        sqlMiniBarVRSTA_STORITVE.AsInteger,sqlMiniBarSTORITEV_ID.AsInteger,Cenik_ai,
                        sqlMiniBarKOLICINA.AsInteger,
                        VodilnaValuta_prm,
                        sqlMiniBarCENA.AsFloat,
                        IND_CENIK,TekociObrat,TekocaOseba);

    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                     'VPIS MINIBAR GOSTU      - P:'+IntToStr(Prijava_id)+
                                            ' - '  +ImeGosta);
  end;
end;

function TfrmMiniBar.PobrisiMB_Prijavi : boolean;
var
  c_sit,kol : string;
begin
  Result := false;
  str(sqlMiniBarCENA.AsFloat:13:2,c_sit);
  str(sqlMiniBarKOLICINA.AsFloat:13:2,kol);

  with dmStor_Cenik do begin
    dmSQL.Exec(KonvertSQL.Prevedi_SQL(
               'delete PREMESTITEV '+
               ' where PRIJAVA_ID='+IntToStr(Prijava_id)+
                 ' and VRSTA_STORITVE='+IntToStr(sqlMiniBarVRSTA_STORITVE.AsInteger)+
                 ' and STORITEV_ID='+IntToStr(sqlMiniBarSTORITEV_ID.AsInteger)+
                 ' and CENA_SIT='+c_sit+
                 ' and VALUTA_ID='+IntToStr(VodilnaValuta_prm)+
                 ' and KOLICINA='+kol+
                 ' and DAT_ZAC >= '+FormatSQLDate(Date)+
                 ' and nvl(RACUN_ID_PLACILO,0) = 0'+
                 ' and PREMESTITEV_ID='+
                   '(select Max(PREMESTITEV_ID) from PREMESTITEV '+
                    ' where PRIJAVA_ID='+IntToStr(Prijava_id)+
                      ' and VRSTA_STORITVE='+IntToStr(sqlMiniBarVRSTA_STORITVE.AsInteger)+
                      ' and STORITEV_ID='+IntToStr(sqlMiniBarSTORITEV_ID.AsInteger)+
                      ' and CENA_SIT='+c_sit+
                      ' and VALUTA_ID='+IntToStr(VodilnaValuta_prm)+
                      ' and KOLICINA='+kol+
                      ' and DAT_ZAC >= '+FormatSQLDate(Date)+
                      ' and nvl(RACUN_ID_PLACILO,0) = 0)'), 'dbRecepc');
    if dmSQL.SQL.RowsAffected > 0 then
      Result := true;

    if Result then begin

      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,Now,
                       'BRISANJE MINIBAR GOSTA  - P:'+IntToStr(Prijava_id)+
                                              ' - '  +ImeGosta);
    end;
  end;
end;

procedure TfrmMiniBar.PrenesiInOznaciMB(ID : LongInt);
var
  Tekst : string;
begin
  if not (sqlMiniBar.Eof AND sqlMiniBar.Bof) then
    if sqlMiniBarPRIJAVA_ID.AsInteger = 0 then begin
      dmSQL.Exec('update MINIBAR set PRIJAVA_ID='+IntToStr(Prijava_id)+
                                  ', STATUS=1'+
                 ' where MINIBAR_ID='+IntToStr(ID), 'dbRecepc');

      PrenesiMB_Prijavi;

      PostaviPregled(Self);
      sqlMiniBar.Locate('MINIBAR_ID',ID,[]);
      {PostaviVrednosti;}
    end
    else begin
      if Prevedi_prm then
        Tekst := 'Zapis je že oznaèen. Prenos ni mogoè!'
      else
        Tekst := 'Zapis je že oznaèen. Prenos ni mogoè!';
      MessageDlg(PrevedenTekst(Tekst),mtError,[mbOk],0);
    end;
end;

procedure TfrmMiniBar.PobrisiInOdznaciMB(ID : LongInt);
begin
  if not (sqlMiniBar.Eof AND sqlMiniBar.Bof) then begin
    {if sqlMiniBarPRIJAVA_ID.AsInteger = 0 then begin}
      if sqlMiniBarSTATUS.AsInteger = 1 then begin
        if PobrisiMB_Prijavi then begin
          dmSQL.Exec('update MINIBAR set PRIJAVA_ID=0'+
                                      ', STATUS=0'+
                     ' where MINIBAR_ID='+IntToStr(ID), 'dbRecepc');


          PostaviPregled(Self);
          sqlMiniBar.Locate('MINIBAR_ID',ID,[]);
          {PostaviVrednosti;}
        end
        else
          MessageDlg(PrevedenTekst('Zapis ni možno pobrisati!'),mtError,[mbOk],0);
      end
      else
        MessageDlg(PrevedenTekst('Zapis je odznaèen. Brisanje ni možno!'),mtError,[mbOk],0);
    {end
    else
      MessageDlg('Klic je prenešen gostu. Brisanje ni možno!',mtError,[mbOk],0);}
  end;
end;

procedure TfrmMiniBar.grdImpulziKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case Key of
    VK_Escape : begin
                  Key := 0;
                  Close;
                end;
    VK_Delete : begin
                  Key := 0;
                  PobrisiInOdznaciMB(sqlMiniBarMINIBAR_ID.AsInteger);
                end;
    VK_RETURN : begin
                  Key := 0;
                  PrenesiInOznaciMB(sqlMiniBarMINIBAR_ID.AsInteger);
                end;
  end;
end;

procedure TfrmMiniBar.sqlMiniBarCalcFields(DataSet: TDataSet);
begin
  if sqlMiniBarSTATUS.AsInteger=1 then
    sqlMiniBar['OznakaStatus'] := 'OK'
  else
    sqlMiniBar['OznakaStatus'] := '';

  sqlMiniBar['Vrednost'] := sqlMiniBarKOLICINA.AsFloat * sqlMiniBarCENA.AsFloat;
end;

procedure TfrmMiniBar.grdImpulziDblClick(Sender: TObject);
begin
  PrenesiInOznaciMB(sqlMiniBarMINIBAR_ID.AsInteger);
end;

end.
