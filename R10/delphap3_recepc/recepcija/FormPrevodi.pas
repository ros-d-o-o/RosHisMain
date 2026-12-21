unit FormPrevodi;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, ComCtrls, DBCtrls, StdCtrls, Grids, DBGrids, Db, Mask, wwdbedit, 
  Wwdotdot, Wwdbcomb, Buttons, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmPrevodi = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    JS: TLabel;
    grdKrit: TDBGrid;
    sqlPrevodi: TFDQuery;
    dsPrevodi: TDataSource;
    Label1: TLabel;
    cbJS: TDBLookupComboBox;
    sqlPrevodiJEZIKOVNA_SKUPINA: TFloatField;
    sqlPrevodiVRSTA_STORITVE: TFloatField;
    sqlPrevodiSTORITEV_ID: TFloatField;
    sqlPrevodiNAZIV: TStringField;
    sqlPrevodiNAZIV_REZ: TStringField;
    sqlPrevodiNaziv_Slo: TStringField;
    cbVrsta: TComboBox;
    sqlPrevodiURL: TStringField;
    sqlPrevodiOPIS: TBlobField;
    pnlOpis: TPanel;
    Memo1: TMemo;
    Panel1: TPanel;
    Panel2: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    pnlDestinac: TPanel;
    Label26: TLabel;
    cbDestinac: TComboBox;
    sqlPrevodiFIRMA: TStringField;
    sqlDest: TFDQuery;
    sqlPrevodiDestinacija: TStringField;
    sqlDest_ms: TFDQuery;
    procedure cbJSClick(Sender: TObject);
    procedure sqlPrevodiCalcFields(DataSet: TDataSet);
    procedure cbVrstaChange(Sender: TObject);
    procedure sqlPrevodiNewRecord(DataSet: TDataSet);
    procedure sqlPrevodiAfterPost(DataSet: TDataSet);
    procedure grdKritDblClick(Sender: TObject);
    procedure Memo1Enter(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure pnlOpisExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
  private
    { Private declarations }
    IzbranaDestinac : Integer;
    TekocaVrsta, TekocaJS : Integer;
    SeznamDestinac : TStringList;
    procedure ZapisiOpis;
    procedure KreirajSeznamDestinac;
  public
    { Public declarations }
    procedure Prikaz;
  end;

var
  frmPrevodi: TfrmPrevodi;

implementation

uses
  AppGlob, RecpGlob, Global_params, DataJezikovneSkupine, UnitListeREC, DataSQL, 
  DataStor_Cenik, FormPrevodiMemo;

{$R *.DFM}

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmPrevodi.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmPrevodi.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmPrevodi.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmPrevodi.KreirajSeznamDestinac;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

//  dmSQL.Query('select DESTINACIJA_ID, NAZIV from DESTINACIJE '+
//              ' order by DESTINACIJA_ID', 'dbRecepc');
  dmSQL.Query('select FIRMA, NAZIV from DESTINACIJE '+
              ' order by DESTINACIJA_ID', 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('FIRMA').AsInteger));
//                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TfrmPrevodi.Prikaz;
begin
  pnlOpis.Visible := false;
  cbVrsta.ItemIndex := 0;
  TekocaVrsta := 95;

  dmJS.tblJS.First;
//  TekocaJS := cbJS.KeyValue;

  if Recepcija_prm = 'BLED_GHT' then begin
    if pnlDestinac.Visible then begin
      IzbranaDestinac := 0;
      cbDestinac.ItemIndex := 0;
      sqlDest.Close;
      sqlDest.paramByName('Firma').AsInteger:=IzbranaDestinac;
      sqlDest.Open;
    end
    else begin
      IzbranaDestinac := RecpGlob.FirmaObrat;
      sqlDest.Close;
      sqlDest.paramByName('Firma').AsInteger:=IzbranaDestinac;
      sqlDest.Open;
    end;
  end
  else begin
    IzbranaDestinac := 0;
    sqlPrevodiDESTINACIJA.Visible := false;
  end;


  ActiveControl := cbVrsta;

  ShowModal;

  sqlPrevodi.Close;
  sqlDest.Close;
end;

procedure TfrmPrevodi.cbVrstaChange(Sender: TObject);
begin
//  TekocaVrsta := cbVrsta.ItemIndex + 95;

  case cbVrsta.ItemIndex of
    0 : TekocaVrsta := 95;
    1 : TekocaVrsta := 96;
    2 : TekocaVrsta := 97;
    3 : TekocaVrsta := 98;
    4 : TekocaVrsta := 99;
    5 : TekocaVrsta := 92;
    6 : TekocaVrsta := 3;
    7 : TekocaVrsta := 4;
    8 : TekocaVrsta := 5;
    9 : TekocaVrsta := 6;
    10: TekocaVrsta := 91;
    11: TekocaVrsta := 90;
    12: TekocaVrsta := 94;
    13: TekocaVrsta := 89;
    14: TekocaVrsta := 87;
    15: TekocaVrsta := 85;
    16: TekocaVrsta := 84;
    17: TekocaVrsta := 83;
    18: TekocaVrsta := 82;
  end;

  sqlPrevodi.Close;
  sqlPrevodi.paramByName('Vrsta').AsInteger:=TekocaVrsta;
  sqlPrevodi.paramByName('JS').AsInteger:=TekocaJS;
  sqlPrevodi.paramByName('Firma').AsInteger:=IzbranaDestinac;
  sqlPrevodi.Open;
end;

procedure TfrmPrevodi.cbJSClick(Sender: TObject);
begin
  TekocaJS := cbJS.KeyValue;

  sqlPrevodi.Close;
  sqlPrevodi.paramByName('Vrsta').AsInteger:=TekocaVrsta;
  sqlPrevodi.paramByName('JS').AsInteger:=TekocaJS;
  sqlPrevodi.paramByName('Firma').AsInteger:=IzbranaDestinac;
  sqlPrevodi.Open;
end;

procedure TfrmPrevodi.sqlPrevodiCalcFields(DataSet: TDataSet);

  procedure LabeleRacuna;
  begin
    case sqlPrevodiSTORITEV_ID.AsInteger of
      1 : sqlPrevodiNAZIV_SLO.AsString := 'št.:';
      2 : sqlPrevodiNAZIV_SLO.AsString := 'datum raèuna :';
      3 : sqlPrevodiNAZIV_SLO.AsString := 'datum prihoda :';
      4 : sqlPrevodiNAZIV_SLO.AsString := 'datum odhoda :';
      5 : sqlPrevodiNAZIV_SLO.AsString := 'gost :';
      6 : sqlPrevodiNAZIV_SLO.AsString := 'soba :';
      7 : sqlPrevodiNAZIV_SLO.AsString := 'Že plaèano';
      8 : sqlPrevodiNAZIV_SLO.AsString := 'Stari dolg';
      9 : sqlPrevodiNAZIV_SLO.AsString := 'Za plaèilo';
      10: sqlPrevodiNAZIV_SLO.AsString := 'Dolg raèuna';
      11: sqlPrevodiNAZIV_SLO.AsString := 'Popust :';
      12: sqlPrevodiNAZIV_SLO.AsString := 'Podpis';
      13: sqlPrevodiNAZIV_SLO.AsString := 'Blagajnik';
      14: sqlPrevodiNAZIV_SLO.AsString := 'gostov :';
      15: sqlPrevodiNAZIV_SLO.AsString := 'Skupaj';
      16: sqlPrevodiNAZIV_SLO.AsString := 'Skupaj storitve';

      17: sqlPrevodiNAZIV_SLO.AsString := 'Storitev';
      18: sqlPrevodiNAZIV_SLO.AsString := 'Rezerv.';
      19: sqlPrevodiNAZIV_SLO.AsString := 'Davek';
      20: sqlPrevodiNAZIV_SLO.AsString := 'Kolièina';
      21: sqlPrevodiNAZIV_SLO.AsString := 'Cena';
      22: sqlPrevodiNAZIV_SLO.AsString := 'Kolièina';
      23: sqlPrevodiNAZIV_SLO.AsString := 'Neto cena';
      24: sqlPrevodiNAZIV_SLO.AsString := 'Neto znesek';
      25: sqlPrevodiNAZIV_SLO.AsString := 'Popust';
      26: sqlPrevodiNAZIV_SLO.AsString := 'Osnova za davek';
      27: sqlPrevodiNAZIV_SLO.AsString := 'Stopnja';
      28: sqlPrevodiNAZIV_SLO.AsString := 'Davek';
      29: sqlPrevodiNAZIV_SLO.AsString := 'Znesek';
      30: sqlPrevodiNAZIV_SLO.AsString := 'Podpisnik';
      31: sqlPrevodiNAZIV_SLO.AsString := 'Plaèilo raèuna na TRR';
      32: sqlPrevodiNAZIV_SLO.AsString := 'Neto';
      33: sqlPrevodiNAZIV_SLO.AsString := 'Davek';
      34: sqlPrevodiNAZIV_SLO.AsString := 'Bruto';

      35: sqlPrevodiNAZIV_SLO.AsString := 'Provizija';
      36: sqlPrevodiNAZIV_SLO.AsString := 'DDV vkjuèen.';
      37: sqlPrevodiNAZIV_SLO.AsString := 'Prièakujemo vaš raèun.';
      38: sqlPrevodiNAZIV_SLO.AsString := 'Ne velja kot raèun';
      39: sqlPrevodiNAZIV_SLO.AsString := ' - mirovanje';

      40: sqlPrevodiNAZIV_SLO.AsString := 'Vrednost toèk na raèunu: ';
      41: sqlPrevodiNAZIV_SLO.AsString := 'Skupna vrednost toèk: ';
      42: sqlPrevodiNAZIV_SLO.AsString := 'Korišèenih toèk na raèunu: ';
      43: sqlPrevodiNAZIV_SLO.AsString := 'PZ gost: ';
      44: sqlPrevodiNAZIV_SLO.AsString := 'Nivo èlanstva: ';
      45: sqlPrevodiNAZIV_SLO.AsString := 'PZ opis glave';

    end;
  end;

  procedure Popusti;
  var
    proc:double;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivPopusta(0,sqlPrevodiSTORITEV_ID.AsInteger,proc);
  end;

  procedure Placila;
  begin
    dmsql.query('select TIP_PLACILO from PLACILO where TIP_PLACILO_ID='+inttostr(sqlPrevodiSTORITEV_ID.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.sql.fieldbyname('TIP_PLACILO').AsString;
  end;

  procedure DDV;
  begin
    dmsql.query('select NAZIV from TARIFA where TARIFA_ID='+inttostr(sqlPrevodiSTORITEV_ID.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;

  procedure TipiProstorov;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivTipaSobe(sqlPrevodiSTORITEV_ID.AsInteger);
  end;

  procedure Obrati;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivSTR_MEST(sqlPrevodiSTORITEV_ID.AsInteger);
  end;

  procedure KontaktObr;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivSTR_MEST(sqlPrevodiSTORITEV_ID.AsInteger);
  end;

// Igor 04.04.2014
  procedure OpombeObr;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivSTR_MEST(sqlPrevodiSTORITEV_ID.AsInteger);
  end;
// Igor 04.04.2014

  procedure Destinacije;
  begin
    dmsql.query('select NAZIV from DESTINACIJE where DESTINACIJA_ID='+inttostr(sqlPrevodiSTORITEV_ID.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;

  procedure Ponudbe;
  begin
    dmsql.query('select NAZIV from DESTINACIJE where DESTINACIJA_ID='+inttostr(sqlPrevodiSTORITEV_ID.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;

  procedure Storitve;
  begin
    sqlPrevodiNAZIV_SLO.AsString := NazivStoritve(sqlPrevodiVRSTA_STORITVE.AsInteger, sqlPrevodiSTORITEV_ID.AsInteger);
  end;

  procedure VrstaStoritve;
  begin
    case sqlPrevodiSTORITEV_ID.AsInteger of
      101 : sqlPrevodiNAZIV_SLO.AsString := 'Saldo';
      102 : sqlPrevodiNAZIV_SLO.AsString := 'Placano';
      103 : sqlPrevodiNAZIV_SLO.AsString := 'Dolg';
      else sqlPrevodiNAZIV_SLO.AsString := NazivVrsteStoritve(sqlPrevodiSTORITEV_ID.AsInteger);
    end;

  end;

  procedure SkupineStoritev;
  begin
    dmsql.query('select NAZIV from SKUPINE_STORITEV where SKUPINA_ID='+inttostr(sqlPrevodiSTORITEV_ID.AsInteger),'DBRECEPC');
    if not dmsql.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.sql.fieldbyname('NAZIV').AsString;
  end;

  procedure Ceniki;
  begin
    if sqlPrevodiSTORITEV_ID.AsInteger < MAX_POG_CENIK then
      dmSQL.Query('select KON_OSEBA as NAZIV from POGODBA where POGODBA_ID = '+IntToStr(sqlPrevodiSTORITEV_ID.AsInteger), 'dbRecepc')
    else
      dmSQL.Query('select NAZIV from VRSTA_CENIKA where CENIK_ID = '+IntToStr(sqlPrevodiSTORITEV_ID.AsInteger), 'dbRecepc');
    if not dmSQL.Prazno then
      sqlPrevodiNAZIV_SLO.AsString := dmSQL.SQL.FieldByName('NAZIV').AsString;
  end;

  procedure EmailTelo;
  begin
    case sqlPrevodiSTORITEV_ID.AsInteger of
      1 : sqlPrevodiNAZIV_SLO.AsString := EmailZadeva_prm;
      2 : sqlPrevodiNAZIV_SLO.AsString := EmailTelo1_prm;
      3 : sqlPrevodiNAZIV_SLO.AsString := EmailTelo2_prm;
      4 : sqlPrevodiNAZIV_SLO.AsString := EmailTelo3_prm;
    end;
  end;

  procedure EmailObvestilo;
  begin
    case sqlPrevodiSTORITEV_ID.AsInteger of
      1 : sqlPrevodiNAZIV_SLO.AsString := EmailObvestiloZadeva_prm;
      2 : sqlPrevodiNAZIV_SLO.AsString := EmailObvestiloTelo_prm;
    end;
  end;

begin
  case sqlPrevodiVRSTA_STORITVE.AsInteger of
    99 : LabeleRacuna;
    98 : Popusti;
    97 : Placila;
    96 : DDV;
    95 : TipiProstorov;
    94 : Obrati;
    92 : Ceniki;
    91 : VrstaStoritve;
    90 : EmailTelo;
    89 : SkupineStoritev;
//!!!    88 : Nazivi_koncertov;
//    88 : CRM_razred;
    87 : Destinacije;
//    86 : CRM_teskt_racuna;
    85 : KontaktObr;
// Igor 04.04.2014
    84 : OpombeObr;
// Igor 04.04.2014
    83 : EmailObvestilo;
    82 : Ponudbe;
    3  : Storitve;
    4  : Storitve;
    5  : Storitve;
    6  : Storitve;
  end;
end;

procedure TfrmPrevodi.sqlPrevodiNewRecord(DataSet: TDataSet);
begin
  sqlPrevodiJEZIKOVNA_SKUPINA.AsInteger := TekocaJS;
  sqlPrevodiVRSTA_STORITVE.AsInteger := TekocaVrsta;
  sqlPrevodiFIRMA.AsInteger := IzbranaDestinac;
end;

procedure TfrmPrevodi.sqlPrevodiAfterPost(DataSet: TDataSet);
var
  id : Integer;
begin
  id := sqlPrevodiSTORITEV_ID.AsInteger;
  sqlPrevodi.Close;
  sqlPrevodi.Open;
  sqlPrevodi.Locate('STORITEV_ID',id,[]);
end;


procedure TfrmPrevodi.ZapisiOpis;
{var
  t:TStream;
  s:TStringStream;}
begin
  sqlPrevodi.Database.StartTransaction;
  if sqlPrevodi.State = dsBrowse then
    sqlPrevodi.Edit;

  sqlPrevodiOPIS.AsString := frmPrevodiMemo.Memo1.Text;


{  t:=sqlPrevodi.CreateBlobStream(sqlPrevodiOPIS,bmReadWrite);
  s:=TStringStream.Create(memo1.lines.text);

  t.CopyFrom(s,s.Size);
  s.Free;  }

  sqlPrevodi.Post;
  sqlPrevodi.Database.Commit;
end;

procedure TfrmPrevodi.grdKritDblClick(Sender: TObject);
begin
  if grdKrit.SelectedField=nil then Exit;
  with grdKrit.SelectedField do
    if FieldName = 'OPIS' then begin

      frmPrevodiMemo.Memo1.Text := sqlPrevodiOPIS.AsString;
      if frmPrevodiMemo.ShowModal = mrOK then
        ZapisiOpis;


{      if not pnlOpis.Visible then begin
        pnlOpis.Visible := true;
        pnlOpis.Top := grdKrit.Top;
        pnlOpis.Left := cbJS.Left;
        pnlOpis.Width := 800;
        pnlOpis.Height := 400;
        ActiveControl := Memo1;
      end
      else
        pnlOpis.Visible := false;}

    end;
end;

procedure TfrmPrevodi.Memo1Enter(Sender: TObject);
begin
  Memo1.Text := sqlPrevodiOPIS.AsString;
end;

procedure TfrmPrevodi.btnOkClick(Sender: TObject);
begin
  pnlOpis.Visible := false;

  ZapisiOpis;
end;

procedure TfrmPrevodi.btnCancelClick(Sender: TObject);
begin
  pnlOpis.Visible := false;
end;

procedure TfrmPrevodi.pnlOpisExit(Sender: TObject);
begin
  pnlOpis.Visible := false;
end;

procedure TfrmPrevodi.FormCreate(Sender: TObject);
begin
  IzbranaDestinac := 0;
  pnlDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
  if pnlDestinac.Visible then begin
    KreirajSeznamDestinac;
    with cbDestinac do begin
      Items.Assign(SeznamDestinac);
      ItemIndex := 0;
    end;
  end;

  if MsSql then
    sqlDest.SQL.Text := sqlDest_ms.SQL.Text;
end;

procedure TfrmPrevodi.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);

  sqlPrevodi.Close;
  sqlPrevodi.paramByName('Vrsta').AsInteger:=TekocaVrsta;
  sqlPrevodi.paramByName('JS').AsInteger:=TekocaJS;
  sqlPrevodi.paramByName('Firma').AsInteger:=IzbranaDestinac;
  sqlPrevodi.Open;
end;

end.
