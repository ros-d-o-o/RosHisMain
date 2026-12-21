unit FormPlahta;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  TeEngine, Series, TeeProcs, Chart, mxgraph, Grids, mxgrid, mxpivsrc,mxarrays,
  ExtCtrls, Buttons, DBGrids, StdCtrls, Mask;

type
  TfrmPlahta = class(TForm)
    dpPlacila: TDecisionPivot;
    grdPlacila: TDecisionGrid;
    pnlGlava: TPanel;
    Panel7: TPanel;
    btnNovaRez: TSpeedButton;
    btnListaRez: TSpeedButton;
    Panel1: TPanel;
    btnRefresh: TSpeedButton;
    btnNovaHitra: TSpeedButton;
    Label3: TLabel;
    Panel2: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    cbObrat: TComboBox;
    edDatumOd: TMaskEdit;
    edDatumDo: TMaskEdit;
    procedure grdPlacilaDecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    procedure grdPlacilaDecisionExamineCell(Sender: TObject; iCol, iRow,
      iSum: Integer; const ValueArray: TValueArray);
    procedure FormShow(Sender: TObject);
    procedure btnRefreshClick(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure btnNovaRezClick(Sender: TObject);
    procedure btnListaRezClick(Sender: TObject);
    procedure btnNovaHitraClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure edDatumOdExit(Sender: TObject);
    procedure edDatumDoExit(Sender: TObject);
  private
    { Private declarations }
    Col_indx,Row_indx : Integer;
    procedure RefreshPlahto;
    function DolociPodatkeIzCelice(var Datum : TDateTime; var TipProstora,Prostor : integer) : boolean;
  public
    { Public declarations }
    procedure PrikaziPodatkeOSobi(Datum:TDateTime;TipProstora,Prostor:Integer;const TipZasedenosti:string);
  end;

var
  frmPlahta: TfrmPlahta;
  stsobe : Integer;

implementation

uses DataPlahta, FormZaPrikaz, FormPogoji, UnitKonvertSQL,
  DataObdelavaPlahte, DataPlahtaOsnova, DataRezervacije,
  DialogRezervacije, RecpGlob, DataDolocila, FormRezervacije,
  DialogDolocila;

{$R *.DFM}


procedure TfrmPlahta.grdPlacilaDecisionDrawCell(Sender: TObject; Col,
  Row: Integer; var Value: String; var aFont: TFont; var aColor: TColor;
  AState: TGridDrawState; FDrawState: TDecisionDrawState);
{ 1 - nezasedeno
  2 - zasedeno
  3 - nepotrjena rezervacija
  4 - potrjena rezervacija }
var
  Datum : TDateTime;
begin
  if dsData in FDrawState then begin
    Datum := dmPlahta.dsPlahta.GetMemberAsVariant(0,Col);
    dmPlahta.DolociBarvoInNaziv(Datum,Value,aColor);

    label3.caption:='Sem v celici '+IntTostr(Col)+'/'+IntTostr(Row);
    Col_indx := Col;
    Row_indx := Row;
  end;
end;

procedure TfrmPlahta.grdPlacilaDecisionExamineCell(Sender: TObject; iCol,
  iRow, iSum: Integer; const ValueArray: TValueArray);
var
  I : Integer;
//  Spor : string;
  X,Y : SmallInt;
  Datum : TDateTime;
  Prostor : Integer;
  TipProstora : Integer;
  ProstorStr : string;
  TipZasedenosti : string;
  SubLevel : Integer;
begin
  X := ValPtr(ValueArray.List)^[0];
  Y := ValPtr(ValueArray.List)^[1];
  if (X<0) or (Y<0) then Exit;
  Datum := dmPlahta.dsPlahta.GetMemberAsVariant(0,X);
  ProstorStr := dmPlahta.dsPlahta.GetMemberAsVariant(1,Y);
  I := Pos('/',ProstorStr);
  Prostor := 0;
  TipProstora := 0;
  if I>0 then
    begin
      if I>3 then begin
        Prostor := StrToIntDef(Trim(System.Copy(ProstorStr,1,I-1)),0);
        TipProstora := StrToIntDef(Trim(System.Copy(ProstorStr,I+1,999)),0);
      end
      else begin
        Prostor := StrToIntDef(Trim(System.Copy(ProstorStr,I+1,5{999})),0);
        TipProstora := StrToIntDef(Trim(System.Copy(ProstorStr,1,I-1)),0);
      end;
    end;

  TipZasedenosti := dmPlahta.dsPlahta.GetDataAsVariant(Y,X,SubLevel);
  TipZasedenosti := Copy(Trim(TipZasedenosti),1,1);
(*
  Spor := '';
  for I:=0 to ValueArray.Count-1 do
    begin
      Spor := Spor+IntToStr(ValPtr(ValueArray.List)^[I]);
      if I<ValueArray.Count-1 then
        Spor := Spor+',';
    end;
  ShowMessage('Col='+IntToStr(iCol)+' Row='+IntToStr(iRow)+#13+
              'Sum='+IntToStr(iSum)+' VACount='+IntToStr(ValueArray.Count)+#13+
              '('+Spor+')'+#13+
              'X='+IntToStr(X)+' Y='+IntToStr(Y)+#13+
              dmPlahta.dsPlahta.GetMemberAsString(0,X)+'-'+
              dmPlahta.dsPlahta.GetMemberAsString(1,Y));
  ShowMessage('Datum='+FormatDateTime('dd.mm.yyyy',Datum)+#13+
              'Soba='+IntToStr(Prostor));
*)
  PrikaziPodatkeOSobi(Datum,TipProstora,Prostor,TipZasedenosti);
end;

procedure TfrmPlahta.PrikaziPodatkeOSobi(Datum:TDateTime;TipProstora,Prostor:Integer;const TipZasedenosti:string);
const
 SQL1 = 'SELECT PREMESTITEV.PRIJAVA_ID,'#13+
        '       GOST.NAZIV,'#13+
        '       DRZAVA.OZNAKA,'#13+
        '       PARTNER.NAZIV,'#13+
        '       PRIJAVA.DAT_PRI, PRIJAVA.DAT_ODH,'#13+
        '       STORITEV.NAZIV,'#13+
        '       PRIJAVA.ALI_ZASEDA_LEZ'#13+
        'FROM PREMESTITEV, PRIJAVA, GOST, DRZAVA, STORITEV, PARTNER'#13+
        'WHERE'#13+
        '  ( PREMESTITEV.OBRAT_ID =:Obrat ) AND'#13+
        '  ( PREMESTITEV.VRSTA_STORITVE = 3 ) AND'#13+
        '  ( PREMESTITEV.PRIJAVLJEN = ''D'' ) AND'#13+
        '  ( PREMESTITEV.STATUS = ''A'' ) AND'#13+
        '  ( PREMESTITEV.PROSTOR_ID =:Soba ) '#13+
        '  AND'#13+
        ' ( PREMESTITEV.OBRAT_ID = PRIJAVA.OBRAT_ID )'#13+
        '  AND'#13+
        ' ( PREMESTITEV.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID )'#13+
        '  AND'#13+
        ' ( PRIJAVA.GOST_ID = GOST.GOST_ID )'#13+
        '  AND'#13+
        ' ( GOST.DRZAVA_ID = DRZAVA.DRZAVA_ID )'#13+
        '  AND'#13+
        ' ( PRIJAVA.SKUPINA_ID = PARTNER.PARTNER_ID(+) )'#13+
        '  AND'#13+
        '  ( PREMESTITEV.STORITEV_ID = STORITEV.STORITEV_ID ) AND'#13+
        '  ( STORITEV.VRSTA_STORITVE = 3 ) ';

 SQL2 = 'SELECT Dol.REZERVACIJA_ID ,'#13+
        '       Dol.DOLOCILO_ID ,'#13+
        '       Dol.NAZIV_OSEBA,'#13+
        '       Sobe.NAZIV_OSEBA,'#13+
        '       Dol.DATUM_ZAC ,'#13+
        '       Dol.DATUM_KON ,'#13+
        '       Dol.STATUS'#13+
        'FROM REZERV_DOLOCILA Dol, REZERV_PROSTORI Sobe'#13+
        'WHERE'#13+
        '  ( Dol.REZERVACIJA_ID = Sobe.REZERVACIJA_ID )'#13+
        '  AND'#13+
        '  ( Dol.DOLOCILO_ID = Sobe.DOLOCILO_ID )'#13+
        '  AND'#13+
        '  ( Dol.OBRAT_ID = :Obrat )'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC >= :Datum1 ) AND ( Dol.DATUM_ZAC <= :Datum2 ) AND ( Dol.DATUM_KON > :Datum3 )'#13+
        '  AND'#13+
        '  ( Sobe.PROSTOR_ID = :Soba)';

 SQL3 = 'SELECT Dol.REZERVACIJA_ID ,'#13+
        '       Dol.DOLOCILO_ID ,'#13+
        '       Dol.NAZIV_OSEBA,'#13+
        '       Dol.DATUM_ZAC ,'#13+
        '       Dol.DATUM_KON ,'#13+
        '       Dol.STATUS,'#13+
        '       Dol.KOLIKO_SOB,'#13+
        '       Dol.KOLIKO_OSEB,'#13+
        '       Dol.KORISTI_OSEB,'#13+
        '       Dol.ALI_ZASEDA_LEZ'#13+
        'FROM REZERV_DOLOCILA Dol, REZERVACIJA Rez'#13+
        'WHERE'#13+
        '  ( Dol.REZERVACIJA_ID = Rez.REZERVACIJA_ID )'#13+
        '  AND'#13+
        '  ( Dol.OBRAT_ID = :Obrat )'#13+
        '  AND'#13+
        '  ( Dol.DATUM_ZAC >= :Datum1 ) AND ( Dol.DATUM_ZAC <= :Datum2 ) AND ( Dol.DATUM_KON > :Datum3 )'#13+
        '  AND'#13+
        '  ( Dol.KORISTI_OSEB < Dol.KOLIKO_OSEB)'#13+
        '  AND'#13+
        '  ( Dol.TIP_PROSTORA = :Tip)';

var
  Polje1 : array[0..1] of Variant;
  Polje2 : array[0..4] of Variant;
  Stavek : string;
begin
//  ShowMessage('Datum='+FormatDateTime('dd.mm.yyyy',Datum)+#13+
//              'Soba='+IntToStr(Prostor)+#13+
//              'Tip zasedenosti='+TipZasedenosti);
  if TipZasedenosti='1' then
     { prosta }
  else if TipZasedenosti='2' then
    begin
      Polje1[0] := frmPogoji.Obrat;
      Polje1[1] := Prostor;
      frmZaPrikaz.CheckOpcija := false;
      frmZaPrikaz.Prikaz(KonvertSQL.Prevedi_SQL(SQL1),'Gostje v sobi '+IntToStr(Prostor),
                         'Prijava;Ime gosta;Država;Skupina;Prohod;Odhod;Storitev;Ležišèe',Polje1);
    end
  else if (TipZasedenosti='3') or (TipZasedenosti='6') then { fizicno rezervirana/potrjena soba }
    begin
      Polje2[0] := frmPogoji.Obrat;
      Polje2[1] := Date;
      Polje2[2] := Datum;
      Polje2[3] := Datum;
      Polje2[4] := Prostor;
      frmZaPrikaz.CheckOpcija := false;
      frmZaPrikaz.Prikaz(SQL2,'Fizièna rezervacija sobe '+IntToStr(Prostor),
                         'Rezervacija;Doloèilo;Gost;Ime gosta;Prihod;Odhod;Status',Polje2);
    end
  else { virtualno rezervirana soba }
    begin
      if TipZasedenosti='5' then {potrjeno}
        Stavek := SQL3 + ' AND (Rez.STATUS='''+'P'+''')'
      else
        Stavek := SQL3 + ' AND (Rez.STATUS<>'''+'P'+''')';

      Polje2[0] := frmPogoji.Obrat;
      Polje2[1] := Date;
      Polje2[2] := Datum;
      Polje2[3] := Datum;
      Polje2[4] := TipProstora;
      frmZaPrikaz.CheckOpcija := false;
      frmZaPrikaz.Prikaz(Stavek,'Rezervacija tipa sobe '+IntToStr(TipProstora),
                         'Rezervacija;Doloèilo;Ime gosta;Prihod;Odhod;Status;Sob;Oseb;Koristi;Ležišèe',Polje2);
    end;

  {premestitev where soba_id=soba, vrsta_storitve=3, status=a, datum in dat_zacin dat_kon, }
  {dobim listo gostov v sobi ==> forma ki jih v gridu prikaže}
//   stsobe:=Prostor;
//   dlgGosti.show;
end;

procedure TfrmPlahta.FormShow(Sender: TObject);
begin
  dmPlahta.dqPlahta.close;
  dmPlahta.dqPlahta.open;

  grdPlacila.DefaultColWidth := 60{58};
  grdPlacila.DefaultRowHeight := 18;

  cbObrat.Items.Assign(frmPogoji.SeznamObratov);
  cbObrat.ItemIndex := frmPogoji.PozicijaObrata(frmPogoji.Obrat);
  {Obrat := SifraObrataIzPozicije(cbObrat.ItemIndex);}

  edDatumOd.Text := DateToStr(frmPogoji.DatumOd);
  edDatumDo.Text := DateToStr(frmPogoji.DatumDo);

  ActiveControl := grdPlacila;
end;

procedure TfrmPlahta.btnRefreshClick(Sender: TObject);
begin
  ActiveControl := grdPlacila;
  with frmPogoji,dmObdelavaPlahte do
    {if Izbira then}
      if dmPlahtaOsnova.OdpriTabelo then begin
        ObdelajPodatkeZaPlahto(1,Obrat,DatumOd,DatumDo,0);
        dmPlahta.dqPlahta.close;
        dmPlahta.dqPlahta.open;
        dmPlahtaOsnova.ZapriTabelo;
      end;
end;

procedure TfrmPlahta.SpeedButton1Click(Sender: TObject);
begin
  if dmPlahtaOsnova.OdpriTabelo then begin
    dmPlahta.dqPlahta.close;
    dmPlahta.dqPlahta.open;
    dmPlahtaOsnova.ZapriTabelo;
  end;
end;

procedure TfrmPlahta.RefreshPlahto;
var
  DatumOd,DatumDo : TDateTime;
  TipProstor : Integer;
begin
  DatumOd := dmDolocila.tblDolocilaDATUM_ZAC.AsDateTime;
  DatumDo := dmDolocila.tblDolocilaDATUM_KON.AsDateTime;
  TipProstor := dmDolocila.tblDolocilaTIP_PROSTORA.AsInteger;
  if dmPlahtaOsnova.OdpriTabelo then begin
    dmObdelavaPlahte.ObdelajPodatkeZaPlahto(1,RecpGlob.TekociObrat,DatumOd,DatumDo,TipProstor);
    dmPlahta.dqPlahta.close;
    dmPlahta.dqPlahta.open;
    dmPlahtaOsnova.ZapriTabelo;
  end;
end;

function TfrmPlahta.DolociPodatkeIzCelice(var Datum : TDateTime; var TipProstora,Prostor : integer) : boolean;
var
  I : integer;
  Ind_d,Ind_s : SmallInt;
  ProstorStr : string;
  ValueArray: TSmallIntArray;
begin
  Result := false;
  try
    ValueArray := TSmallIntArray.Create(0,0);
    if dmPlahta.dsPlahta.GetValueArray(Col_indx,Row_indx,ValueArray) then begin

      Ind_d := ValueArray.Items[0];
      Ind_s := ValueArray.Items[1];
      ValueArray.Free;

      if (Ind_d<0) OR (Ind_s<0) then
        Exit;

      Datum := dmPlahta.dsPlahta.GetMemberAsVariant(0,Ind_d);

      ProstorStr := dmPlahta.dsPlahta.GetMemberAsVariant(1,Ind_s);
      I := Pos('/',ProstorStr);
      Prostor := 0;
      TipProstora := 0;
      if I>0 then begin

        if I>3 then begin
          Prostor := StrToIntDef(Trim(System.Copy(ProstorStr,1,I-1)),0);
          TipProstora := StrToIntDef(Trim(System.Copy(ProstorStr,I+1,999)),0);
        end
        else begin
          Prostor := StrToIntDef(Trim(System.Copy(ProstorStr,I+1,5{999})),0);
          TipProstora := StrToIntDef(Trim(System.Copy(ProstorStr,1,I-1)),0);
        end;

        Result := true;
      end;
    end;
  except
  end;
end;


procedure TfrmPlahta.btnNovaRezClick(Sender: TObject);
var
  Datum : TDateTime;
  Tip,Soba : Integer;
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;

  if DolociPodatkeIzCelice(Datum,Tip,Soba) then
    with dmDolocila do begin
      JeDirekt := true;
      DatumZac_direkt := Datum;
      DatumKon_direkt := DatumZac_direkt + 1;
      TipProstor_direkt := Tip;
    end;

  if dlgRezervacije.Dodajanje then begin
    if not UporabiSQL then
      dmGlaveRezervacij.tblGlaveRezervacij.Refresh
    else
      dmGlaveRezervacij.RefreshSQL;

    RefreshPlahto;
  end;

  with dmDolocila do
    JeDirekt := false;


end;

procedure TfrmPlahta.btnNovaHitraClick(Sender: TObject);
var
  Datum : TDateTime;
  Tip,Soba : Integer;
begin
  with dmGlaveRezervacij do
    begin
      IzPogodbe := False;
      TekociObrat := RecpGlob.TekociObrat;
      TekociStatus := '';
    end;

  if DolociPodatkeIzCelice(Datum,Tip,Soba) then
    with dmDolocila do begin
      JeDirekt := true;
      DatumZac_direkt := Datum;
      DatumKon_direkt := DatumKon_direkt + 1;
      TipProstor_direkt := Tip;
    end;

  if dlgDolocila.HitraRezervacija then
    RefreshPlahto;

  with dmDolocila do
    JeDirekt := false;
end;

procedure TfrmPlahta.btnListaRezClick(Sender: TObject);
begin
  dmGlaveRezervacij.IzNapotnice := false;
  dmGlaveRezervacij.UpostevajOpcijo := False;
  dmGlaveRezervacij.TekociStatus := '';
  frmRezervacije.VnosRezervacij(RecpGlob.TekociObrat,True,True,1);
end;

procedure TfrmPlahta.cbObratChange(Sender: TObject);
begin
  frmPogoji.SetObrat(frmPogoji.SifraObrataIzPozicije(cbObrat.ItemIndex));
end;

procedure TfrmPlahta.edDatumOdExit(Sender: TObject);
begin
  frmPogoji.DatumOd := Int(StrToDate(edDatumOd.Text));
end;

procedure TfrmPlahta.edDatumDoExit(Sender: TObject);
begin
  frmPogoji.DatumDo := Int(StrToDate(edDatumDo.Text));
end;

end.
