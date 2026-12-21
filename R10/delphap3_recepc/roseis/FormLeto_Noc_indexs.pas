unit FormLeto_Noc_indexs;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, Db, 
  StdCtrls, DBCtrls, MipsComp, Mask, ExtCtrls, Grids, DBGrids, Buttons, 
  ComCtrls, Wwdatsrc, Wwquery, Wwdbspin, wwdbedit, Wwdotdot, Wwdbcomb, wwdblook, 
  wwdbdatetimepicker, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client, Vcl.Mask;

type
  TfrmStat_gosti = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdGosti: TDBGrid;
    pnlGlava: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    rgVrsta: TRadioGroup;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SteviloGostov: TMaskEdit;
    Label2: TLabel;
    rgStatus: TRadioGroup;
    sqlStatus_gosta: TFDQuery;
    dsStatus_gosta: TwwDataSource;
    cmbStatusGosta: TwwDBLookupCombo;
    edLeta: TEdit;
    sqlStatus_gostaSTATUS_GOSTA_ID: TStringField;
    sqlStatus_gostaNAZIV: TStringField;
    Label5: TLabel;
    Label6: TLabel;
    rgSporocila: TRadioGroup;
    Label8: TLabel;
    rgZadnjeBivanje: TRadioGroup;
    Edit1: TEdit;
    sqlGosti: TFDQuery;
    dsGosti: TDataSource;
    sqlGostiNAZIV: TStringField;
    sqlGostiNAS_ULICA: TStringField;
    sqlGostiNAS_POSTA: TStringField;
    sqlGostiNAS_KRAJ: TStringField;
    sqlGostiSPOL: TStringField;
    sqlGostiDAT_ROJSTVA: TDateTimeField;
    sqlGostiSPOROCILA: TStringField;
    sqlGostiOZNAKA: TStringField;
    sqlGostiNAZIV_1: TStringField;
    sqlGostiGOST_ID: TFloatField;
    sqlGostiBIVANJA: TFloatField;
    rgRojstniDan: TRadioGroup;
    rgBivanja: TRadioGroup;
    Label9: TLabel;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    edBivaOd: TEdit;
    edBivaDo: TEdit;
    Label13: TLabel;
    Panel1: TPanel;
    Label14: TLabel;
    edtSearch: TEdit;
    Label15: TLabel;
    sqlGostiDATUM_PRI: TDateTimeField;
    sqlGostiDATUM_ODH: TDateTimeField;
    edDatumBivaOd: TwwDBDateTimePicker;
    edDatumBivaDo: TwwDBDateTimePicker;
    cbDatum: TCheckBox;
    EditDatumBivaOd: TMaskEdit;
    Label18: TLabel;
    EditDatumBivaDo: TMaskEdit;
    procedure cmbStatusGostaChange(Sender: TObject);
    procedure cmbStatusGostaExit(Sender: TObject);
    procedure rgStatusExit(Sender: TObject);
    procedure rgZadnjeBivanjeExit(Sender: TObject);
    procedure grdGostiEnter(Sender: TObject);
    procedure sqlGostiFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edLetaChange(Sender: TObject);
    procedure rgRojstniDanExit(Sender: TObject);
    procedure rgBivanjaExit(Sender: TObject);
    procedure edBivaOdChange(Sender: TObject);
    procedure edBivaDoChange(Sender: TObject);
    procedure grdGostiKeyPress(Sender: TObject; var Key: Char);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdGostiTitleClick(Column: TColumn);
    procedure edDatumBivaOdExit(Sender: TObject);
    procedure edDatumBivaDoExit(Sender: TObject);
    procedure EditDatumBivaOdExit(Sender: TObject);
    procedure EditDatumBivaDoExit(Sender: TObject);
    procedure cbDatumClick(Sender: TObject);
  private
    { Private declarations }
    Stavek : string;
    DatumOd,DatumDo : TDateTime;
    DatumBivaOd,DatumBivaDo : TDateTime;
    StatusGosta : String;
    StevGostov,
    OmejitevLeta,BivaOd,BivaDo : LongInt;
    procedure PostaviPregled;
    function RojstniDanOK : boolean;
    function ZadnjeBivanjeOK : boolean;
    {function ObdobjeBivanjaOK : boolean;}
    function SteviloBivanjOK : boolean;
    procedure PostaviStavek(ID : Integer);
  public
    { Public declarations }
    procedure ObdelajStatistiko_gostov;
  end;

var
  frmStat_gosti: TfrmStat_gosti;

implementation

uses
  DataSQL, FormQR_Stat_Gosti, UnitKonvertSQL, AppGlob, FormDelamPozor;

{$R *.DFM}

procedure TfrmStat_gosti.ObdelajStatistiko_gostov;
begin
  edtSearch.Text := '';

  rgSporocila.ItemIndex := 1;

  rgZadnjeBivanje.ItemIndex := 1;
  OmejitevLeta := 3;
  edLeta.Text := IntToStr(OmejitevLeta);

  {rgDatum.ItemIndex := 0;}
  DatumBivaOd := Date;
  DatumBivaDo := Date;
  edDatumBivaOd.date := DatumBivaOd;
  edDatumBivaDo.date := DatumBivaDo;
  EditDatumBivaOd.Text := DateToStr(DatumBivaOd);
  EditDatumBivaDo.Text := DateToStr(DatumBivaDo);

  BivaOd := 0; BivaDo := 0;
  edBivaOd.Text := IntToStr(BivaOd);
  edBivaDo.Text := IntToStr(BivaDo);

  DatumOd := Date;
  DatumDo := Date;
  EditDatumOd.Text := DateToStr(DatumOd);
  EditDatumDo.Text := DateToStr(DatumDo);

  ActiveControl := rgVrsta;

  sqlStatus_gosta.Open;

  ShowModal;

  sqlStatus_gosta.Close;
  sqlGosti.Close;
end;

procedure TfrmStat_gosti.cmbStatusGostaChange(Sender: TObject);
begin
  StatusGosta := sqlStatus_gostaSTATUS_GOSTA_ID.AsString;
end;

procedure TfrmStat_gosti.cmbStatusGostaExit(Sender: TObject);
begin
  StatusGosta := sqlStatus_gostaSTATUS_GOSTA_ID.AsString;
end;

procedure TfrmStat_gosti.rgStatusExit(Sender: TObject);
begin
  if rgStatus.ItemIndex = 0 then begin
    cmbStatusGosta.Visible := false;
    Label1.Visible := false;
  end
  else begin
    cmbStatusGosta.Visible := true;
    Label1.Visible := true;
    ActiveControl := cmbStatusGosta;
  end;
end;

procedure TfrmStat_gosti.rgZadnjeBivanjeExit(Sender: TObject);
begin
  if rgZadnjeBivanje.ItemIndex = 0 then begin
    edLeta.Visible := false;
    Edit1.Visible := false;
    Label11.Visible := false;
  end
  else begin
    edLeta.Visible := true;
    Edit1.Visible := true;
    Label11.Visible := true;
    ActiveControl := edLeta;
  end
end;

procedure TfrmStat_gosti.rgRojstniDanExit(Sender: TObject);
begin
  if rgRojstniDan.ItemIndex = 0 then begin
    EditDatumOd.Visible := false;
    EditDatumDo.Visible := false;
    Label10.Visible := false;
    Label6.Visible := false;
  end
  else begin
    EditDatumOd.Visible := true;
    EditDatumDo.Visible := true;
    Label10.Visible := true;
    Label6.Visible := true;
    ActiveControl := EditDatumOd;
  end
end;

procedure TfrmStat_gosti.rgBivanjaExit(Sender: TObject);
begin
  if rgBivanja.ItemIndex = 0 then begin
    edBivaOd.Visible := false;
    edBivaDo.Visible := false;
    Label12.Visible := false;
    Label13.Visible := false;
  end
  else begin
    edBivaOd.Visible := true;
    edBivaDo.Visible := true;
    Label12.Visible := true;
    Label13.Visible := true;
    ActiveControl := edBivaOd;
  end
end;

function TfrmStat_gosti.RojstniDanOK : boolean;
var
  D,M,Y,
  D1,M1,Y1,
  D2,M2,Y2 : word;
begin
  Result := true;
  if rgRojstniDan.ItemIndex = 1 then begin

    try
      DecodeDate(sqlGostiDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(DatumOd, Y1,M1,D1);
      DecodeDate(DatumDo, Y2,M2,D2);

      if (M1=M2) AND (M1=M) then
        Result := (D >= D1) AND (D <= D2)

      else if (M >= M1) AND (M <= M2) then begin
        if M = M1 then
          Result := D >= D1
        else if M = M2 then
          Result := D <= D2
        else
          Result := true;
      end
      else
        Result := false;
    except
    end;

  end;
end;

{function TfrmStat_gosti.ObdobjeBivanjaOK : boolean;
var
  DB1,MB1,YB1,
  DB2,MB2,YB2,
  D1,M1,Y1,
  D2,M2,Y2 : word;

  function PrihodOK : boolean;
  begin
    Result := (MB1 < M2) OR
              ((MB1 = M2) AND (DB1 <= D2));
  end;

  function OdhodOK : boolean;
  begin
    Result := (MB2 > M1) OR
              ((MB2 = M1) AND (DB2 >= D1));
  end;

  function KontrolaDatumov(Datum_1,Datum_2 : TDateTime) : boolean;
  begin
    Result := true;
    try
      DecodeDate(Datum_1, YB1,MB1,DB1);
      DecodeDate(Datum_2, YB2,MB2,DB2);
      DecodeDate(DatumBivaOd, Y1,M1,D1);
      DecodeDate(DatumBivaDo, Y2,M2,D2);

      Result := PrihodOK AND OdhodOK;

    except
    end;
  end;

begin
  Result := true;

  if rgDatum.ItemIndex = 1 then begin
    Result := false;

    if sqlGostiBIVANJA.AsInteger = 1 then

      Result := KontrolaDatumov(sqlGostiDATUM_PRI.AsDateTime,
                                sqlGostiDATUM_ODH.AsDateTime)

    else begin
      dmSQL.Query('select trunc(DAT_PRI) as DATUM_PRI, DAT_ODH as DATUM_ODH from PRIJAVA ' +
                  'where DAT_ODH >='+FormatSQLDate(Date - (OmejitevLeta*365))+
                   ' and GOST_ID='+IntToStr(sqlGostiGOST_ID.AsInteger), 'dbRecepc');

      while (not dmSQL.SQL.EOF) AND (not Result) do begin

        Result := KontrolaDatumov(dmSQL.SQL.FieldByName('DATUM_PRI').AsDateTime,
                                  dmSQL.SQL.FieldByName('DATUM_ODH').AsDateTime);

        dmSQL.SQL.Next;
      end;

    end;
  end;
end;}

function TfrmStat_gosti.ZadnjeBivanjeOK : boolean;
begin
  Result := true;
  if rgZadnjeBivanje.ItemIndex = 1 then begin

    try
      if sqlGosti['DATUM_ODH'] <> Null then begin
        {Result := sqlGostiDATUM_ODH.AsDateTime >= (Date - (OmejitevLeta*365));}
        if sqlGostiDATUM_ODH.AsDateTime >= (Date - (OmejitevLeta*365)) then
          Result := true
        else
          Result := false;

        {if Result AND cbDatum.Checked then
          Result := ObdobjeBivanjaOK;}
      end
      else
        Result := false;

    except
    end;

  end;
end;

function TfrmStat_gosti.SteviloBivanjOK : boolean;
begin
  Result := true;
  if (rgBivanja.ItemIndex = 1) AND (BivaOd <> 0) AND (BivaDo <> 0) then begin

    try
      Result := (sqlGostiBIVANJA.AsInteger >= BivaOd) AND
                (sqlGostiBIVANJA.AsInteger <= BivaDo);
    except
    end;

  end;
end;

procedure TfrmStat_gosti.sqlGostiFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept := RojstniDanOK AND {ZadnjeBivanjeOK AND ObdobjeBivanjaOK AND} SteviloBivanjOK;
end;

procedure TfrmStat_gosti.PostaviStavek(ID : Integer);

  procedure SestaviOmejitevObdobja;
  var
    B_od,B_do : TDateTime;
    D,M,Leto,
    D1,M1,Y1,
    D2,M2,Y2 : word;
    I,PlusLeto : integer;
  begin
    DecodeDate(Date, Leto,M,D);
    DecodeDate(DatumBivaOd, Y1,M1,D1);
    DecodeDate(DatumBivaDo, Y2,M2,D2);

    if (DatumBivaOd>DatumBivaDo) OR (Y1<Y2) then
      PlusLeto := 1
    else
      PlusLeto := 0;

    Stavek := Stavek + ' and (';

    for I:=0 to OmejitevLeta do begin
      B_od := EncodeDate(Leto,M1,D1);
      B_do := EncodeDate(Leto+PlusLeto,M2,D2);

      if I>0 then
        Stavek := Stavek + ' OR ';

      Stavek := Stavek + '(PRIJAVA.DAT_ODH>'+FormatSQLDate(B_od)+
	                 ' and trunc(PRIJAVA.DAT_PRI)<='+FormatSQLDate(B_do) + ')';

      Dec(Leto);
    end;

    Stavek := Stavek + ')';
  end;


begin
  if (rgZadnjeBivanje.ItemIndex = 1) OR
     (rgBivanja.ItemIndex = 1) OR
     (cbDatum.Checked) {(rgDatum.ItemIndex = 1)} then begin

    Stavek := 'select GOST.GOST_ID, GOST.NAZIV, GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, ' +
                     'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, ' +
                     'DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV, ' +
                     'trunc(MAX(PRIJAVA.DAT_PRI)) as DATUM_PRI, ' +
                     'MAX(PRIJAVA.DAT_ODH) as DATUM_ODH, ' +
                     'COUNT(PRIJAVA.PRIJAVA_ID) as BIVANJA ' +
              'from GOST,DRZAVA,STATUS_GOSTA,PRIJAVA ' +
              'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) and ' +
                    'GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) and ' +
                    'GOST.GOST_ID = PRIJAVA.GOST_ID(+) and ' +
                    'PRIJAVA.PRIJAVLJEN <> '+#39+'S'+#39;

    if rgZadnjeBivanje.ItemIndex = 1 then
      Stavek := Stavek + ' and PRIJAVA.DAT_ODH>='+FormatSQLDate(Date - (OmejitevLeta*365));

    if cbDatum.Checked {rgDatum.ItemIndex = 1} then
      SestaviOmejitevObdobja;

    if rgVrsta.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'D'+#39
    else if rgVrsta.ItemIndex = 2 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'T'+#39;


    if rgStatus.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if rgSporocila.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPOROCILA = '+#39+'D'+#39;


    Stavek := Stavek + ' group by GOST.GOST_ID, GOST.NAZIV, ' +
                                 'GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, ' +
                                 'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, ' +
                                 'DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV ';
  end
  else begin

    Stavek := 'select GOST.GOST_ID, GOST.NAZIV, GOST.NAS_ULICA, GOST.NAS_POSTA, GOST.NAS_KRAJ, ' +
                     'GOST.SPOL, GOST.DAT_ROJSTVA, GOST.SPOROCILA, ' +
                     'DRZAVA.OZNAKA, STATUS_GOSTA.NAZIV, ' +
                     'GOST.DAT_ROJSTVA as DATUM_PRI, GOST.DAT_ROJSTVA as DATUM_ODH, GOST.INTERES as BIVANJA ' +
              'from GOST,DRZAVA,STATUS_GOSTA ' +
              'where GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID(+) ' +
               ' and GOST.STALNOST = STATUS_GOSTA.STATUS_GOSTA_ID(+) ';

    if rgVrsta.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'D'+#39
    else if rgVrsta.ItemIndex = 2 then
      Stavek := Stavek + ' and GOST.TIP_GOST = '+#39+'T'+#39;


    if rgStatus.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if rgSporocila.ItemIndex = 1 then
      Stavek := Stavek + ' and GOST.SPOROCILA = '+#39+'D'+#39;
  end;

  case ID of
    2 : Stavek := Stavek + ' order by GOST.NAS_POSTA';
    3 : Stavek := Stavek + ' order by GOST.NAS_KRAJ';
    4 : Stavek := Stavek + ' order by DRZAVA.OZNAKA';
    6 : Stavek := Stavek + ' order by GOST.DAT_ROJSTVA';
  else  Stavek := Stavek + ' order by GOST.NAZIV';
  end;

  Stavek := KonvertSQL.Prevedi_SQL(Stavek);
end;

procedure TfrmStat_gosti.PostaviPregled;

  procedure DolociStevGostov;
  begin
    StevGostov:= 0;
    sqlGosti.DisableControls;
    sqlGosti.First;
    while not sqlGosti.Eof do begin

      Inc(StevGostov);

      sqlGosti.Next;
    end;
    sqlGosti.First;
    sqlGosti.EnableControls;

    SteviloGostov.Text := IntToStr(StevGostov);
  end;

begin
  frmDelamPozor.PrikazDelam('  Pripravljam podatke   ');

  if (rgZadnjeBivanje.ItemIndex = 1) OR
     (rgBivanja.ItemIndex = 1) then begin
    if rgBivanja.ItemIndex = 1 then
      grdGosti.Columns[9].Width := 68
    else
      grdGosti.Columns[9].Width := 0;

  end
  else begin
    grdGosti.Columns[9].Width := 0;
  end;


  if (rgRojstniDan.ItemIndex = 1) OR
     {(rgZadnjeBivanje.ItemIndex = 1) OR}
     {(rgDatum.ItemIndex = 1) OR}
     ((rgBivanja.ItemIndex = 1) AND (BivaOd <> 0) AND (BivaDo <> 0)) then
    sqlGosti.Filtered := true
  else
    sqlGosti.Filtered := false;

  PostaviStavek(0);

  sqlGosti.Close;
  sqlGosti.SQL.Clear;
  sqlGosti.SQL.Add(Stavek);
  sqlGosti.Open;

  DolociStevGostov;

  frmDelamPozor.Close;
end;

procedure TfrmStat_gosti.grdGostiEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStat_gosti.EditDatumOdExit(Sender: TObject);
begin
  DatumOd := Int(StrToDate(EditDatumOd.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumDoExit(Sender: TObject);
begin
  DatumDo := Int(StrToDate(EditDatumDo.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumBivaOdExit(Sender: TObject);
begin
  DatumBivaOd := Int(StrToDate(EditDatumBivaOd.Text+'2000'));
end;

procedure TfrmStat_gosti.EditDatumBivaDoExit(Sender: TObject);
begin
  DatumBivaDo := Int(StrToDate(EditDatumBivaDo.Text+'2000'));
end;

procedure TfrmStat_gosti.edLetaChange(Sender: TObject);
begin
  try
    OmejitevLeta := StrToInt(edLeta.Text);
  except
    ActiveControl := edLeta;
  end;
end;

procedure TfrmStat_gosti.edBivaOdChange(Sender: TObject);
begin
  try
    BivaOd := StrToInt(edBivaOd.Text);
  except
    ActiveControl := edBivaOd;
  end;
end;

procedure TfrmStat_gosti.edBivaDoChange(Sender: TObject);
begin
  try
    BivaDo := StrToInt(edBivaDo.Text);
  except
    ActiveControl := edBivaDo;
  end;
end;

procedure TfrmStat_gosti.grdGostiKeyPress(Sender: TObject; var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    Result := sqlGosti.Locate('NAZIV',Niz,[loPartialKey]);

  end;

begin
  if Key in [' '..#126,'Š','š','Ž','ž','È','è','Æ','æ','Ð','ð'] then begin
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

procedure TfrmStat_gosti.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Stat_gosti = nil then begin
      QR_Stat_gosti:=TQR_Stat_gosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Stat_gosti');
    end;

    TiskajStatistikoGostov;
  finally
    QR_Stat_gosti.Free;
    QR_Stat_gosti:=Nil;
  end;
end;

procedure TfrmStat_gosti.grdGostiTitleClick(Column: TColumn);
begin
  if Column.Index in [0,2,3,4,6] then begin

    PostaviStavek(Column.Index);

    sqlGosti.Close;
    sqlGosti.SQL.Clear;
    sqlGosti.SQL.Add(Stavek);
    sqlGosti.Open;
  end;
end;

procedure TfrmStat_gosti.edDatumBivaOdExit(Sender: TObject);
begin
  DatumBivaOd := edDatumBivaOd.date;
end;

procedure TfrmStat_gosti.edDatumBivaDoExit(Sender: TObject);
begin
  DatumBivaDo := edDatumBivaDo.date;
end;

procedure TfrmStat_gosti.cbDatumClick(Sender: TObject);
begin
  if cbDatum.Checked then begin
    EditDatumBivaOd.Visible := true;
    EditDatumBivaDo.Visible := true;
    Label18.Visible := true;
    ActiveControl := EditDatumBivaOd;
  end
  else begin
    EditDatumBivaOd.Visible := false;
    EditDatumBivaDo.Visible := false;
    Label18.Visible := false;
  end
end;

end.
