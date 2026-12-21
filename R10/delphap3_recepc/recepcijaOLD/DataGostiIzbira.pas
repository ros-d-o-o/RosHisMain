unit DataGostiIzbira;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Wwquery, wwidlg, Wwtable, wwDialog;

type
  TdmGostiIzbira = class(TDataModule)
    ListaGostov: TwwLookupDialog;
    tblGostiIzbira: TwwTable;
    tblGostiIzbiraGOST_ID: TFloatField;
    tblGostiIzbiraTIP_GOST: TStringField;
    tblGostiIzbiraSTALNOST: TStringField;
    tblGostiIzbiraNAZIV: TStringField;
    tblGostiIzbiraSPOL: TStringField;
    tblGostiIzbiraDAT_ROJSTVA: TDateTimeField;
    tblGostiIzbiraEMSO: TStringField;
    tblGostiIzbiraNAS_ULICA: TStringField;
    tblGostiIzbiraNAS_POSTA: TStringField;
    tblGostiIzbiraNAS_KRAJ: TStringField;
    tblGostiIzbiraOBCINA_ID: TFloatField;
    tblGostiIzbiraDRZAVA_ID: TFloatField;
    tblGostiIzbiraPODJETJE: TStringField;
    tblGostiIzbiraPOKLIC_ID: TStringField;
    tblGostiIzbiraDEJAVNOST_ID: TStringField;
    tblGostiIzbiraSTOPNJA_IZOB: TFloatField;
    tblGostiIzbiraSTAN: TFloatField;
    tblGostiIzbiraTIP_OS_DOK: TStringField;
    tblGostiIzbiraID_OS_DOK: TStringField;
    tblGostiIzbiraIZD_OS_DOK: TStringField;
    tblGostiIzbiraDAT_IZD_OS_DOK: TDateTimeField;
    tblGostiIzbiraDAT_VELJ_OS_DOK: TDateTimeField;
    tblGostiIzbiraSPOROCILA: TStringField;
    tblGostiIzbiraINTERES: TFloatField;
    tblGostiIzbiraOPOMBA: TStringField;
    tblGostiIzbiraSTEVILO_BIVANJ: TFloatField;
    tblGostiIzbiraTEL: TStringField;
    tblGostiIzbiraFAX: TStringField;
    tblGostiIzbiraEMAIL: TStringField;
    tblGostiIzbiraStatusGosta: TStringField;
    tblGostiIzbiraSPOROCILA_PREK: TStringField;
    procedure dmGostiIzbiraCreate(Sender: TObject);
    procedure ListaGostovUserButton1Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure ListaGostovUserButton2Click(Sender: TObject;
      LookupTable: TDataSet);
    procedure tblGostiIzbiraCalcFields(DataSet: TDataSet);
    procedure ListaGostovInitDialog(Dialog: TwwLookupDlg);
  private
    { Private declarations }
  public
    { Public declarations }
    function IzbiraGosta(var Gost:double):Boolean;
    procedure PrikazVsebineGosta(Gost : double);
  end;

var
  dmGostiIzbira: TdmGostiIzbira;

implementation

uses
  DialogGosti, DataGosti, UnitListeREC, Globals, DialogDodatneStoritve, 
  Global_params, UnitPrevod;

{$R *.DFM}

function TdmGostiIzbira.IzbiraGosta(var Gost:double):Boolean;
begin
  tblGostiIzbira.Refresh;

  Result := ListaGostov.Execute AND (tblGostiIzbiraGOST_ID.Value <> 0);
  if Result then
    Gost := tblGostiIzbiraGOST_ID.Value;

end;

procedure TdmGostiIzbira.dmGostiIzbiraCreate(Sender: TObject);
begin
  {if (Recepcija_prm <> 'HIT') AND (Recepcija_prm <> 'CATEZ') then
    tblGostiIzbira.Open; {HIT !!!}
end;

procedure TdmGostiIzbira.ListaGostovUserButton1Click(Sender: TObject;
  LookupTable: TDataSet);
var Gost : String;
begin
  { novi gost}
 { dlgGosti.PriimekInImeGosta:=Trim(podatki1.text);
  dlgGosti.PriimekGosta:=Trim(Edit1.text);
  dlgGosti.ImeGosta:=Trim(Edit2.text); }
  dlgGosti.IzPrijave := false;
  if dlgGosti.dodajanje then begin
    Gost := dmGosti.tblGostiNAZIV.AsString;
    tblGostiIzbira.Refresh;
    tblGostiIzbira.wwFindKey([Gost]);
  end;
end;

procedure TdmGostiIzbira.ListaGostovUserButton2Click(Sender: TObject;
  LookupTable: TDataSet);
var GostID : double;
    Gost : String;
begin
  { spreminjanje gost}
  GostID := tblGostiIzbiraGOST_ID.Value;
  dmGosti.aktivengost:=GostID;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;
  dlgGosti.IzPrijave := false;
  if dlgGosti.spreminjanje then begin
    Gost := dmGosti.tblGostiNAZIV.AsString;
    tblGostiIzbira.Refresh;
    tblGostiIzbira.wwFindKey([Gost]);
  end;
end;

procedure TdmGostiIzbira.tblGostiIzbiraCalcFields(DataSet: TDataSet);
var
  Naz : string;
begin
  if tblGostiIzbiraSTALNOST.AsInteger > 1 then begin
    Naz := NazivStatusGosta(tblGostiIzbiraSTALNOST.AsInteger);
    if Naz<>'Otrok' then
      tblGostiIzbira['StatusGosta'] := Naz;
  end;
end;

procedure TdmGostiIzbira.PrikazVsebineGosta(Gost : double);
var Obrat_save,Obrat:integer;
    st_gosta : double;
begin
  try
    if DlgDodatneStoritve = nil then begin
       DlgDodatneStoritve:=TDlgDodatneStoritve.create(self);
       Prevedi_formo(11, DlgDodatneStoritve);
    end;

    Obrat_save := TekociObrat;
    if Recepcija_prm='HIT' then
      Obrat := TekociObrat
    else
      Obrat := 0;
    st_gosta := Gost;
    if ListaPrijavGosta(Obrat,st_gosta,Tekocaprijava,TekociObrat) then begin
      {TekocaValuta:=VodilnaValuta_prm;
      DatumCenika  := DatumAktualnegaCenika(TekociObrat);}
      DlgDodatneStoritve.IzpisDodatnih:=False;
      DlgDodatneStoritve.Showmodal;
    end;
    TekociObrat := Obrat_save;

  finally
    DlgDodatneStoritve.Free;
    DlgDodatneStoritve:=Nil;
  end;
end;


procedure TdmGostiIzbira.ListaGostovInitDialog(Dialog: TwwLookupDlg);
begin
  Dialog.Caption := PrevedenTekst('Pregled gostov');
end;

end.
