unit FormProm_kreditor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmProm_kreditor = class(TForm)
    StatusBar1: TStatusBar;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    pnlGlava: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    sqlProm_kred: TFDQuery;
    sqlProm_kredRACUN_ID: TFloatField;
    sqlProm_kredPARTNER_ID: TFloatField;
    sqlProm_kredNAZIV: TStringField;
    sqlProm_kredBRUTO: TFloatField;
    sqlProm_kredNETO: TFloatField;
    edOdKred: TEdit;
    Label3: TLabel;
    NazivOdKred: TEdit;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label2: TLabel;
    SkupPromet: TMaskEdit;
    SkupPopust: TMaskEdit;
    SkupGostov: TEdit;
    SkupNocitev: TEdit;
    Label8: TLabel;
    //sgrdProm_kred: TAlignedStringGrid;
    Label9: TLabel;
    rgOblika: TRadioGroup;
    sqlProm_kredProc_pop: TFloatField;
    sqlProm_kredPovp_prom: TFloatField;
    SkupProcPop: TMaskEdit;
    SkupPovpProm: TMaskEdit;
    Label15: TLabel;
    rgDrzava: TRadioGroup;
    Label16: TLabel;
    cmbDrzava: TwwDBLookupCombo;
    sqlDrzava: TFDQuery;
    sqlDrzavaNAZIV: TStringField;
    sqlDrzavaOZNAKA: TStringField;
    sqlDrzavaDRZAVA_ID: TFloatField;
    sqlDrzavaPRIVZET_JEZIK_SK: TFloatField;
    sqlDrzavaVALUTA_ID: TFloatField;
    sqlDrzavaDRZAVA_ID_SURS: TFloatField;
    sqlDrzavaNAZIV_SURS: TStringField;
    sqlDrzavaTITULA_M: TStringField;
    sqlDrzavaTITULA_Z: TStringField;
    sqlDrzavaNAGOVOR_M: TStringField;
    sqlDrzavaNAGOVOR_Z: TStringField;
    sqlDrzavaNARODNOST: TStringField;
    Label10: TLabel;
    cbVsiObrati: TCheckBox;
    BitBtn1: TBitBtn;
    sqlProm_kredOpomba: TStringField;
    BitBtn2: TBitBtn;
    sqlProm_kredPOPUST: TFloatField;
    sqlProm_kredN_PROM_H: TFloatField;
    sqlProm_kredPROM_H: TFloatField;
    sqlProm_kredPROM_D: TFloatField;
    sqlProm_kredPROM_TT: TFloatField;
    sqlProm_kredGOSTOV: TFloatField;
    sqlProm_kredNOCITEV: TFloatField;
    Label26: TLabel;
    cbDestinac: TComboBox;
    cbObrat: TComboBox;
    sgrdProm_kred: TStringGrid;
    Panel4: TPanel;
    procedure sqlProm_kredCalcFields(DataSet: TDataSet);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure sgrdProm_kredGetAlignment(Sender: TObject; Col, Row: Integer;
      State: TGridDrawState; var Alignment: TAlignment);
    procedure sgrdProm_kredEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure rgDrzavaClick(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure BitBtn2Click(Sender: TObject);
    procedure cbDestinacChange(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
  private
    { Private declarations }
    SeznamDestinac, SeznamObratov_plahta : TStringList;
    IzbranaDestinac,IzbraniObrat : Integer;

    OdKreditor,DoKreditor : LongInt;
    S_Gostov,S_Nocitev : LongInt;
    S_Promet,S_Popust,S_ProcPop,S_PovpProm,
    S_H,S_D,S_TT : Double;
    Drzava : Integer;

    procedure PostaviPregled;
    procedure InitGrid;
    procedure KreirajSeznamDestinac;
    procedure KreirajSeznamObratov_plahta;
  public
    { Public declarations }
    ID_oper : byte;
    OdObrat,DoObrat : LongInt;
    procedure ObdelajPrometKreditorjev(ID : byte);
  end;

var
  frmProm_kreditor: TfrmProm_kreditor;

implementation

uses
  DataObracun, DataSQL, UnitListeREC, FormQR_Prom_kreditor, UnitKonvertSQL, 
  Global_params, AsciiStandard, OdjavaGlob, UnitPrevod, AppGlob, RecpGlob, FormStylesRcp;

{$R *.DFM}

function PozicijaObrata(Obrat:Integer):Integer;
var
  I : integer;
begin
  Result := -1;
  for I:=0 to frmProm_kreditor.SeznamObratov_plahta.Count-1 do
    if Integer(frmProm_kreditor.SeznamObratov_plahta.Objects[I])=Obrat then
      begin
        Result := I;
        Exit;
      end;
end;

function SifraObrataIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmProm_kreditor.SeznamObratov_plahta.Count) then
    Pozicija := 0;
  if frmProm_kreditor.SeznamObratov_plahta.Count=0 then
    Result := 0
  else
    Result := Integer(frmProm_kreditor.SeznamObratov_plahta.Objects[Pozicija]);
end;

function SifraDestinacIzPozicije(Pozicija:Integer):Integer;
begin
  if (Pozicija<0) or (Pozicija>=frmProm_kreditor.SeznamDestinac.Count) then
    Pozicija := 0;
  if frmProm_kreditor.SeznamDestinac.Count=0 then
    Result := 0
  else
    Result := Integer(frmProm_kreditor.SeznamDestinac.Objects[Pozicija]);
end;

procedure TfrmProm_kreditor.KreirajSeznamDestinac;
var
  Stavek : string;
begin
  if Assigned(SeznamDestinac) then
    SeznamDestinac.free;

  SeznamDestinac := TStringList.Create;
  SeznamDestinac.Clear;

  if Prevedi_prm then
    SeznamDestinac.AddObject('Sve destinacije', Pointer(0))
  else
    SeznamDestinac.AddObject('Vse destinacije', Pointer(0));

  Stavek := 'select DESTINACIJA_ID, NAZIV from DESTINACIJE ';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' where DESTINACIJA_ID in ('+NaborDestinacija_prm+')';
  Stavek := Stavek + ' order by DESTINACIJA_ID';
  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamDestinac.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                              Pointer(dmSQL.SQL.FieldByName('DESTINACIJA_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;


procedure TfrmProm_kreditor.KreirajSeznamObratov_plahta;
var
  Stavek : string;
begin
  if Assigned(SeznamObratov_plahta) then
    SeznamObratov_plahta.free;

  SeznamObratov_plahta := TStringList.Create;
  SeznamObratov_plahta.Clear;

  if Prevedi_prm then
    SeznamObratov_plahta.AddObject('Svi obrati', Pointer(0))
  else
    SeznamObratov_plahta.AddObject('Vsi obrati', Pointer(0));

  Stavek := 'select SM.STR_MESTO_ID, SM.NAZIV '+
               ' from DESTINACIJE D, STR_MESTO SM '+
              ' where SM.STR_MESTO_ID between D.STRM_ID_OD and D.STRM_ID_DO '+
                ' and SM.TIP_STR_MESTO = 14 '+
                ' and (D.DESTINACIJA_ID = '+IntToStr(IzbranaDestinac)+
                     ' or 0 = '+IntToStr(IzbranaDestinac)+')';
  if NaborDestinacija_prm<>'' then
    Stavek := Stavek + ' and D.DESTINACIJA_ID in ('+NaborDestinacija_prm+')';

  if Recepcija_prm = 'KRKA_ZDR' then
    Stavek := Stavek + ' order by SM.STR_MESTO_ID'
  else
    Stavek := Stavek + ' order by D.DESTINACIJA_ID,SM.STR_MESTO_ID';

  dmSQL.Query(Stavek, 'dbRecepc');

  while not dmSQL.SQL.EOF do
    begin
      SeznamObratov_plahta.AddObject(dmSQL.SQL.FieldByName('NAZIV').AsString,
                                     Pointer(dmSQL.SQL.FieldByName('STR_MESTO_ID').AsInteger));
      dmSQL.SQL.Next;
    end;
end;

procedure TfrmProm_kreditor.InitGrid;
begin
  (*
  if rgOblika.ItemIndex = 0 then begin
    sgrdProm_kred.ColCount := 7;
    sgrdProm_kred.ColWidths[0] := 10;
    sgrdProm_kred.ColWidths[1] := 65;
    sgrdProm_kred.ColWidths[2] := 250;
    sgrdProm_kred.ColWidths[3] := 65;
    sgrdProm_kred.ColWidths[4] := 65;
    sgrdProm_kred.ColWidths[5] := 110;
    sgrdProm_kred.ColWidths[6] := 110;
    {sgrdProm_kred.ColWidths[7] := 65;}
    sgrdProm_kred.Cells[1,0] := 'Šifra';
    sgrdProm_kred.Cells[2,0] := 'Naziv kreditorja';
    sgrdProm_kred.Cells[3,0] := 'Gostov';
    sgrdProm_kred.Cells[4,0] := 'Noèitev';
    sgrdProm_kred.Cells[5,0] := 'Bruto znesek';
    sgrdProm_kred.Cells[6,0] := 'Neto znesek';
    {sgrdProm_kred.Cells[7,0] := 'Raèun';}

    sgrdProm_kred.RowCount := 2;
    sgrdProm_kred.Cells[1,1] := '';
    sgrdProm_kred.Cells[2,1] := '';
    sgrdProm_kred.Cells[3,1] := '';
    sgrdProm_kred.Cells[4,1] := '';
    sgrdProm_kred.Cells[5,1] := '';
    sgrdProm_kred.Cells[6,1] := '';
    {sgrdProm_kred.Cells[7,1] := '';}
  end
  else begin
    sgrdProm_kred.ColCount := 14;
    sgrdProm_kred.ColWidths[0] := 10;
    sgrdProm_kred.ColWidths[1] := 50;
    sgrdProm_kred.ColWidths[2] := 220;
    sgrdProm_kred.ColWidths[3] := 50;
    sgrdProm_kred.ColWidths[4] := 50;
    sgrdProm_kred.ColWidths[5] := 80;
    sgrdProm_kred.ColWidths[6] := 80;
    sgrdProm_kred.ColWidths[7] := 80;
    sgrdProm_kred.ColWidths[8] := 80;
    sgrdProm_kred.ColWidths[9] := 80;
    sgrdProm_kred.ColWidths[10]:= 50;
    sgrdProm_kred.ColWidths[11]:= 80;
    sgrdProm_kred.ColWidths[12]:= 80;
    sgrdProm_kred.ColWidths[13] := 50;
    sgrdProm_kred.Cells[1,0] := 'Šifra';
    sgrdProm_kred.Cells[2,0] := 'Naziv kreditorja';
    sgrdProm_kred.Cells[3,0] := 'Gostov';
    sgrdProm_kred.Cells[4,0] := 'Noèitev';
    sgrdProm_kred.Cells[5,0] := 'Hotelske stor.';
    sgrdProm_kred.Cells[6,0] := 'Dodatne stor.';
    sgrdProm_kred.Cells[7,0] := 'Dajatve';
    sgrdProm_kred.Cells[8,0] := 'Popust';
    sgrdProm_kred.Cells[9,0] := 'Zn. raèunov';
    sgrdProm_kred.Cells[10,0] := '% popusta';
    sgrdProm_kred.Cells[11,0]:= 'Povp. promet';
    sgrdProm_kred.Cells[12,0]:= 'Neto znesek';
    sgrdProm_kred.Cells[13,0]:= 'Raèun';

    sgrdProm_kred.RowCount := 2;
    sgrdProm_kred.Cells[1,1] := '';
    sgrdProm_kred.Cells[2,1] := '';
    sgrdProm_kred.Cells[3,1] := '';
    sgrdProm_kred.Cells[4,1] := '';
    sgrdProm_kred.Cells[5,1] := '';
    sgrdProm_kred.Cells[6,1] := '';
    sgrdProm_kred.Cells[7,1] := '';
    sgrdProm_kred.Cells[8,1] := '';
    sgrdProm_kred.Cells[9,1] := '';
    sgrdProm_kred.Cells[10,1]:= '';
    sgrdProm_kred.Cells[11,1]:= '';
    sgrdProm_kred.Cells[12,1]:= '';
    sgrdProm_kred.Cells[13,1]:= '';
  end; *)


  sgrdProm_kred.ColCount := 15;
  sgrdProm_kred.ColWidths[0] := 10;
  sgrdProm_kred.ColWidths[1] := 50;
  sgrdProm_kred.ColWidths[2] := 220;
  sgrdProm_kred.ColWidths[3] := 50;
  sgrdProm_kred.ColWidths[4] := 50;
  sgrdProm_kred.ColWidths[5] := 80;
  sgrdProm_kred.ColWidths[6] := 80;
  sgrdProm_kred.ColWidths[7] := 60;
  sgrdProm_kred.ColWidths[8] := 80;
  sgrdProm_kred.ColWidths[9] := 80;
  sgrdProm_kred.ColWidths[10]:= 80;
  sgrdProm_kred.ColWidths[11]:= 80;
  sgrdProm_kred.ColWidths[12]:= 80;
  sgrdProm_kred.ColWidths[13] := 50;
  sgrdProm_kred.Cells[1,0] := PrevedenTekst('Šifra');
  sgrdProm_kred.Cells[2,0] := PrevedenTekst('Naziv kreditorja');
  sgrdProm_kred.Cells[3,0] := PrevedenTekst('Gostov');
  sgrdProm_kred.Cells[4,0] := PrevedenTekst('Noèitev');
  sgrdProm_kred.Cells[5,0] := PrevedenTekst('Promet');
  sgrdProm_kred.Cells[6,0] := PrevedenTekst('Popust');
  sgrdProm_kred.Cells[7,0] := PrevedenTekst('% popusta');
  sgrdProm_kred.Cells[8,0] := PrevedenTekst('Povp. promet');
  sgrdProm_kred.Cells[9,0] := PrevedenTekst('Hotelske stor.');
  sgrdProm_kred.Cells[10,0]:= PrevedenTekst('Dodatne stor.');
  sgrdProm_kred.Cells[11,0]:= PrevedenTekst('Dajatve');
  sgrdProm_kred.Cells[12,0]:= PrevedenTekst('Neto noèitve');
  {sgrdProm_kred.Cells[12,0]:= PrevedenTekst('Neto promet');}
  sgrdProm_kred.Cells[13,0]:= PrevedenTekst('Raèun');

  sgrdProm_kred.RowCount := 2;
  sgrdProm_kred.Cells[1,1] := '';
  sgrdProm_kred.Cells[2,1] := '';
  sgrdProm_kred.Cells[3,1] := '';
  sgrdProm_kred.Cells[4,1] := '';
  sgrdProm_kred.Cells[5,1] := '';
  sgrdProm_kred.Cells[6,1] := '';
  sgrdProm_kred.Cells[7,1] := '';
  sgrdProm_kred.Cells[8,1] := '';
  sgrdProm_kred.Cells[9,1] := '';
  sgrdProm_kred.Cells[10,1]:= '';
  sgrdProm_kred.Cells[11,1]:= '';
  sgrdProm_kred.Cells[12,1]:= '';
  sgrdProm_kred.Cells[13,1]:= '';
  sgrdProm_kred.Cells[14,1]:= '';

  if rgOblika.ItemIndex = 0 then begin
    sgrdProm_kred.Cells[13,0]:= PrevedenTekst('Opomba');
    sgrdProm_kred.ColWidths[13] := 350;
    sgrdProm_kred.ColCount := 14;
  end
  else begin
    sgrdProm_kred.Cells[13,0]:= PrevedenTekst('Raèun');
    sgrdProm_kred.Cells[14,0]:= PrevedenTekst('Opomba');
    sgrdProm_kred.ColWidths[13] := 50;
    sgrdProm_kred.ColWidths[14] := 350;
    sgrdProm_kred.ColCount := 15;
  end;
end;

procedure TfrmProm_kreditor.ObdelajPrometKreditorjev(ID : byte);
var
  D : TDateTime;

  procedure InitOdDoKreditor;
  begin
    OdKreditor := 0;
    DoKreditor := 0;
    edOdKred.Text := '';
    edDoKred.Text := '';
    NazivOdKred.Text := '';
    NazivDoKred.Text := '';

   { try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Min(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        OdKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edOdKred.Text := IntToStr(OdKreditor);
        NazivOdKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;

    try
      dmSQL.Query('select PARTNER_ID,NAZIV from PARTNER where PARTNER_ID = ' +
                  '(select Max(PARTNER_ID) from PARTNER where TIP_PARTNER<10)', 'dbRecepc');
      if not dmSQL.Prazno then begin
        DoKreditor := dmSQL.SQL.FieldByName('PARTNER_ID').AsInteger;
        edDoKred.Text := IntToStr(DoKreditor);
        NazivDoKred.Text := dmSQL.SQL.FieldByName('NAZIV').AsString;
      end;
    except
    end;  }
  end;

  procedure InitOdDoObrat;
  begin
    OdObrat:=0;
    DoObrat:=999999999;

    with dmObracun do
      try
        OdObrat := Integer(SeznamObratov.Objects[0]);
        DoObrat := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
      except
      end;
  end;

begin
  with dmObracun do begin

    IzbranaDestinac := 0;
    cbDestinac.Visible := RecpGlob.KontrolaPogOce_prm AND (Destinacija_prm=0);
    Label26.Visible := cbDestinac.Visible;
    if cbDestinac.Visible then begin
      KreirajSeznamDestinac;
      with cbDestinac do begin
        Items.Assign(SeznamDestinac);
        ItemIndex := 0;
      end;
    end;

    with cbObrat do begin
      if cbDestinac.Visible then begin
        KreirajSeznamObratov_plahta;
        DropDownCount := 45;
        Items.Assign(SeznamObratov_plahta);
        cbObrat.ItemIndex := 0;
        IzbraniObrat := 0;
        cbVsiObrati.Checked := IzbraniObrat = 0;
      end
      else begin
        SeznamObratov_plahta := SeznamObratov;
        Items.Assign(SeznamObratov_plahta);
        cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
        IzbraniObrat := TekociObrat;
      end;
    end;

    if VecObratov_prm then begin
      if cbDestinac.Visible then
        cbVsiObrati.Visible := false
      else begin
        cbVsiObrati.Visible := true;
        cbVsiObrati.Checked := true;
      end;
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
    end;
    if not cbObrat.Visible then
      cbObrat.Style := csSimple;

    ID_oper := ID;

    if ID_oper=1 then
      Panel4.Caption := PrevedenTekst('PROMET KREDITORJEV - PO PLAÈNIKIH')
    else
      Panel4.Caption := PrevedenTekst('PROMET KREDITORJEV - PO SKUPINAH');

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);

    InitOdDoKreditor;
    InitOdDoObrat;

    rgDrzava.ItemIndex := 0;
    cmbDrzava.Visible := false;
    Label16.Visible := false;
    sqlDrzava.Open;

    rgOblika.ItemIndex := 0;
    InitGrid;


    SkupGostov.Text := '';
    SkupNocitev.Text := '';
    SkupPromet.Text := '';
    SkupPopust.Text := '';
    SkupProcPop.Text := '';
    SkupPovpProm.Text := '';

    ActiveControl := EditDatumOd;

    ShowModal;

    sqlProm_kred.Close;
  end;
end;

procedure TfrmProm_kreditor.PostaviPregled;
var
  Stavek, S_osn : string;
  OdK,DoK : LongInt;
  CurrKred : LongInt;
  Row : LOngInt;

 { procedure DolociSkupneVrednosti;
  begin
    S_Gostov := 0;
    S_Nocitev := 0;
    S_Bruto := 0;
    S_Neto := 0;

    sqlProm_kred.DisableControls;
    sqlProm_kred.First;
    while not sqlProm_kred.Eof do begin

      S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
      S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;
      S_Bruto   := S_Bruto   + sqlProm_kredBRUTO.AsFloat;
      S_Neto    := S_Neto    + sqlProm_kredNETO.AsFloat;

      sqlProm_kred.Next;
    end;
    sqlProm_kred.First;
    sqlProm_kred.EnableControls;

    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);
    SkupBruto.Text := FormatFloat('###,###,##0.00',S_Bruto);
    SkupNeto.Text := FormatFloat('###,###,##0.00',S_Neto);
  end;  }

  procedure ObdelajCurrKred;
  var
    K_Gostov,K_Nocitev : LongInt;
    K_Bruto,K_Neto : Double;
    K_H,K_NH,K_D,K_TT,K_pop,
    K_Proc_pop,K_Povp_prom : Double;
    Opomba : string;
  begin
    K_Gostov := 0;
    K_Nocitev := 0;
    K_Bruto := 0;
    K_Neto := 0;

    K_H := 0;
    K_NH := 0;
    K_D := 0;
    K_TT := 0;
    K_pop := 0;

    Opomba := '';

    Inc(Row);
    sgrdProm_kred.RowCount := Row + 1;

    sgrdProm_kred.Cells[1,Row] := IntToStr(sqlProm_kredPARTNER_ID.AsInteger);
    sgrdProm_kred.Cells[2,Row] := sqlProm_kredNAZIV.AsString;

    while (not sqlProm_kred.Eof) AND
          (CurrKred = sqlProm_kredPARTNER_ID.AsInteger) do begin

      K_Gostov  := K_Gostov  + sqlProm_kredGostov.AsInteger;
      K_Nocitev := K_Nocitev + sqlProm_kredNocitev.AsInteger;
      K_Bruto   := K_Bruto   + sqlProm_kredBRUTO.AsFloat;
      K_Neto    := K_Neto    + sqlProm_kredNETO.AsFloat;

      K_H   := K_H   + sqlProm_kredProm_H.AsFloat;
      K_D   := K_D   + sqlProm_kredProm_D.AsFloat;
      K_TT  := K_TT  + sqlProm_kredProm_TT.AsFloat;
      K_pop := K_pop + sqlProm_kredPopust.AsFloat;
      K_NH  := K_NH  + sqlProm_kredN_Prom_H.AsFloat;

      S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
      S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;

      S_Promet := S_Promet + sqlProm_kredBRUTO.AsFloat;
      S_Popust := S_Popust + sqlProm_kredPopust.AsFloat;
      S_H   := S_H   + sqlProm_kredProm_H.AsFloat;
      S_D   := S_D   + sqlProm_kredProm_D.AsFloat;
      S_TT  := S_TT  + sqlProm_kredProm_TT.AsFloat;

      if (Opomba='') AND (sqlProm_kredOPOMBA.AsString<>'') then
        Opomba := sqlProm_kredOPOMBA.AsString;

      sqlProm_kred.Next;
    end;

    sgrdProm_kred.Cells[3,Row] := IntToStr(K_Gostov);
    sgrdProm_kred.Cells[4,Row] := IntToStr(K_Nocitev);
 //   sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',K_Bruto);
 //   sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',K_Neto);


    if Recepcija_prm = 'HIT' then begin
      if K_H <> 0 then
        K_Proc_pop := K_pop * 100 / (K_H)
      else
        K_Proc_pop := 0;
    end
    else begin
      if K_H + K_D <> 0 then
        K_Proc_pop := K_pop * 100 / (K_H + K_D)
      else
        K_Proc_pop := 0;
    end;

    if K_Nocitev <> 0 then
      K_Povp_prom := (K_H + K_D - K_pop) / K_Nocitev
    else
      K_Povp_prom := 0;


    sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',K_Bruto);
    sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',K_pop);
    sgrdProm_kred.Cells[7,Row] := FormatFloat('###,###,##0.00',K_Proc_pop);
    sgrdProm_kred.Cells[8,Row] := FormatFloat('###,###,##0.00',K_Povp_prom);
    sgrdProm_kred.Cells[9,Row] := FormatFloat('###,###,##0.00',K_H);
    sgrdProm_kred.Cells[10,Row] := FormatFloat('###,###,##0.00',K_D);
    sgrdProm_kred.Cells[11,Row] := FormatFloat('###,###,##0.00',K_TT);
    sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',K_NH);
    {sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',K_H-K_pop);}
    {sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',K_Neto);}
    sgrdProm_kred.Cells[13,Row] := Opomba;
  end;

  procedure PostaviVrstico;
  begin
    Inc(Row);
    sgrdProm_kred.RowCount := Row + 1;

    sgrdProm_kred.Cells[1,Row] := IntToStr(sqlProm_kredPARTNER_ID.AsInteger);
    sgrdProm_kred.Cells[2,Row] := sqlProm_kredNAZIV.AsString;
    sgrdProm_kred.Cells[3,Row] := IntToStr(sqlProm_kredGostov.AsInteger);
    sgrdProm_kred.Cells[4,Row] := IntToStr(sqlProm_kredNocitev.AsInteger);

    sgrdProm_kred.Cells[5,Row] := FormatFloat('###,###,##0.00',sqlProm_kredBRUTO.AsFloat);
    sgrdProm_kred.Cells[6,Row] := FormatFloat('###,###,##0.00',sqlProm_kredPopust.AsFloat);
    sgrdProm_kred.Cells[7,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProc_pop.AsFloat);
    sgrdProm_kred.Cells[8,Row] := FormatFloat('###,###,##0.00',sqlProm_kredPovp_prom.AsFloat);
    sgrdProm_kred.Cells[9,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_H.AsFloat);
    sgrdProm_kred.Cells[10,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_D.AsFloat);
    sgrdProm_kred.Cells[11,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_TT.AsFloat);
    sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',sqlProm_kredN_Prom_H.AsFloat);
    {sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',sqlProm_kredProm_H.AsFloat-sqlProm_kredPopust.AsFloat);}
    {sgrdProm_kred.Cells[12,Row] := FormatFloat('###,###,##0.00',sqlProm_kredNETO.AsFloat);}
    sgrdProm_kred.Cells[13,Row] := IntToStr(sqlProm_kredRACUN_ID.AsInteger);
    sgrdProm_kred.Cells[14,Row] := sqlProm_kredOPOMBA.AsString;

    S_Gostov  := S_Gostov  + sqlProm_kredGostov.AsInteger;
    S_Nocitev := S_Nocitev + sqlProm_kredNocitev.AsInteger;

    S_Promet := S_Promet + sqlProm_kredBRUTO.AsFloat;
    S_Popust := S_Popust + sqlProm_kredPopust.AsFloat;
    S_H   := S_H   + sqlProm_kredProm_H.AsFloat;
    S_D   := S_D   + sqlProm_kredProm_D.AsFloat;
    S_TT  := S_TT  + sqlProm_kredProm_TT.AsFloat;
  end;

  procedure PostaviGrid;
  begin
    S_Gostov := 0;
    S_Nocitev := 0;

    S_Promet := 0;
    S_Popust := 0;
    S_ProcPop := 0;
    S_PovpProm := 0;
    S_H := 0;
    S_D := 0;
    S_TT := 0;

    Row := 0;

    InitGrid;


    sqlProm_kred.DisableControls;
    sqlProm_kred.First;
    while not sqlProm_kred.Eof do begin

      if rgOblika.ItemIndex = 0 then begin
        CurrKred := sqlProm_kredPARTNER_ID.AsInteger;
        ObdelajCurrKred;
      end
      else begin
        PostaviVrstico;
        sqlProm_kred.Next;
      end;
    end;

    sqlProm_kred.First;
    sqlProm_kred.EnableControls;

    SkupGostov.Text := IntToStr(S_Gostov);
    SkupNocitev.Text := IntToStr(S_Nocitev);

    SkupPromet.Text := FormatFloat('###,###,##0.00',S_Promet);
    SkupPopust.Text := FormatFloat('###,###,##0.00',S_Popust);

    if S_H + S_D <> 0 then
      S_ProcPop := S_Popust * 100 / (S_H + S_D)
    else
      S_ProcPop := 0;

    if S_Nocitev <> 0 then
      S_PovpProm := (S_H + S_D - S_Popust) / S_Nocitev
    else
      S_PovpProm := 0;

    SkupProcPop.Text := FormatFloat('###,###,##0.00',S_ProcPop);
    SkupPovpProm.Text := FormatFloat('###,###,##0.00',S_PovpProm);
  end;

begin
  with dmObracun do begin

    if cbVsiObrati.Checked then begin
      if cbDestinac.Visible then
        OdObrat := Integer(SeznamObratov_plahta.Objects[1])
      else
        OdObrat := Integer(SeznamObratov_plahta.Objects[0]);
      DoObrat := Integer(SeznamObratov_plahta.Objects[SeznamObratov_plahta.Count-1]);
    end
    else begin
      OdObrat := IzbraniObrat;
      DoObrat := IzbraniObrat;
    end;

    if (OdKreditor<>0) OR (DoKreditor<>0) then begin
      if (OdKreditor<>0) then
        OdK := OdKreditor
      else
        OdK := DoKreditor;
      if (DoKreditor<>0) then
        DoK := DoKreditor
      else
        DoK := OdKreditor;
    end
    else begin
      OdK := 1;
      DoK := 99999999;
    end;


    if MsSQL then begin
      if ID_oper = 1 then
        S_osn := ' R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID, '+
                 ' CAST (sum(G.GOSTI) as FLOAT) as Gostov, '+
                 ' sum(R.BRUTO) as Bruto, '+
                 ' sum(R.NETO) as Neto, '+
                 ' sum(S.NOCITVE) as Nocitev, '+
                 ' sum(S.PROMET_H) as Prom_H, '+
                 ' sum(S.PROMET_D) as Prom_D, '+
                 ' sum(S.PROMET_TT) as Prom_TT, '+
                 ' sum(S.POPUST) as Popust, '+
                 ' sum(S.N_Prom_H) as N_Prom_H '+
                 ' from  '+
                     '(select RACUNI_PLACILA.RACUN_ID, '+
                             'RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID, '+
                             'sum(RACUNI_PLACILA.ZNESEK) as Bruto, '+
                             'sum(RACUNI_PLACILA.NETO_ZNESEK) as Neto '+
                      'from RACUNI_PLACILA,PARTNER '+
                      'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID and '+
                           ' PARTNER.TIP_PARTNER <> :KK and '+
                           ' RACUNI_PLACILA.PARTNER_ID >= :OdKred and '+
                           ' RACUNI_PLACILA.PARTNER_ID <= :DoKred and '+
                           ' RACUNI_PLACILA.DATUM_PLAC >= :OdDatum and '+
                           ' RACUNI_PLACILA.DATUM_PLAC <= :DoDatum and '+
                           ' RACUNI_PLACILA.OBRAT_ID >= :OdObr and '+
                           ' RACUNI_PLACILA.OBRAT_ID <= :DoObr and '+
                           ' RACUNI_PLACILA.STATUS <> 3 '+
                      'group by RACUNI_PLACILA.RACUN_ID, '+
                              ' RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID) R '+
                     ' LEFT OUTER JOIN '+
                     '(select RACUNI.RACUN_ID, count(distinct RACUNI.PRIJAVA_ID) + '+
                                             ' count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti '+
                      'from   RACUNI  LEFT OUTER JOIN RACUN_PRIJAVE ON RACUNI.RACUN_ID=RACUN_PRIJAVE.RACUN_ID '+
		      ' where RACUNI.STATUS <> 3 '+
                        ' and RACUNI.PRIJAVA_ID > 0 '+
                        ' and RACUNI.HOTEL_PROST = 0 '+
                        ' and ISNULL (RACUN_PRIJAVE.STATUS, 0) <> 3 '+
                      'group by RACUNI.RACUN_ID) G ON R.RACUN_ID = G.RACUN_ID '+
                     ' LEFT OUTER JOIN '+
                     '(select RACUN_STORITVE.RACUN_ID, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN KOLICINA ELSE 0 END ) as NOCITVE, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN KOLICINA * CENA_SIT ELSE 0 END) as PROMET_H, '+
                             'sum ( CASE WHEN VRSTA_STORITVE > 4 THEN KOLICINA * CENA_SIT ELSE 0 END ) as PROMET_D, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 4 THEN KOLICINA * CENA_SIT ELSE 0 END) as PROMET_TT, '+
                             'sum (VREDNOST_POPUSTA) as POPUST, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN (((KOLICINA * CENA_SIT) - VREDNOST_POPUSTA) * 100 / (100 + DAVEK_PROC) ) ELSE 0 END ) as N_PROM_H '+
                      'from RACUN_STORITVE '+
                      'where RACUN_STORITVE.STATUS <> 3 '+
                      'group by RACUN_STORITVE.RACUN_ID) S ON R.RACUN_ID = S.RACUN_ID '
      else
        S_osn := ' R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID, '+
                 ' CAST (sum(G.GOSTI) as FLOAT) as Gostov, '+
                 ' sum(R.BRUTO) as Bruto, '+
                 ' sum(R.NETO) as Neto, '+
                 ' sum(S.NOCITVE) as Nocitev, '+
                 ' sum(S.PROMET_H) as Prom_H, '+
                 ' sum(S.PROMET_D) as Prom_D, '+
                 ' sum(S.PROMET_TT) as Prom_TT, '+
                 ' sum(S.POPUST) as Popust, '+
                 ' sum(S.N_Prom_H) as N_Prom_H '+
                 ' from  '+
                     '(select RACUNI.RACUN_ID, '+
                             'RACUNI.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID, '+
                             'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Bruto, '+
                             'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Neto '+
                      'from RACUNI,PARTNER '+
                      'where RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID and '+
                           ' PARTNER.TIP_PARTNER <> :KK and '+
                           ' RACUNI.SKUPINA_ID >= :OdKred and '+
                           ' RACUNI.SKUPINA_ID <= :DoKred and '+
                           ' RACUNI.DATUM_RACUNA >= :OdDatum and '+
                           ' RACUNI.DATUM_RACUNA <= :DoDatum and '+
                           ' RACUNI.OBRAT_ID >= :OdObr and '+
                           ' RACUNI.OBRAT_ID <= :DoObr and '+
                           ' RACUNI.STATUS <> 3 '+
                      'group by RACUNI.RACUN_ID, '+
                              ' RACUNI.SKUPINA_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID) R '+
                     ' LEFT OUTER JOIN '+
                     '(select RACUNI.RACUN_ID, count(distinct RACUNI.PRIJAVA_ID) + '+
                                             ' count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti '+
                      'from   RACUNI  LEFT OUTER JOIN RACUN_PRIJAVE ON RACUNI.RACUN_ID=RACUN_PRIJAVE.RACUN_ID '+
		      ' where RACUNI.STATUS <> 3 '+
                        ' and RACUNI.PRIJAVA_ID > 0 '+
                        ' and RACUNI.HOTEL_PROST = 0 '+
                        ' and ISNULL (RACUN_PRIJAVE.STATUS, 0) <> 3 '+
                      'group by RACUNI.RACUN_ID) G ON R.RACUN_ID = G.RACUN_ID '+
                     ' LEFT OUTER JOIN '+
                     '(select RACUN_STORITVE.RACUN_ID, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN KOLICINA ELSE 0 END ) as NOCITVE, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN KOLICINA * CENA_SIT ELSE 0 END) as PROMET_H, '+
                             'sum ( CASE WHEN VRSTA_STORITVE > 4 THEN KOLICINA * CENA_SIT ELSE 0 END ) as PROMET_D, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 4 THEN KOLICINA * CENA_SIT ELSE 0 END) as PROMET_TT, '+
                             'sum (VREDNOST_POPUSTA) as POPUST, '+
                             'sum ( CASE VRSTA_STORITVE WHEN 3 THEN (((KOLICINA * CENA_SIT) - VREDNOST_POPUSTA) * 100 / (100 + DAVEK_PROC) ) ELSE 0 END ) as N_PROM_H '+
                      'from RACUN_STORITVE '+
                      'where RACUN_STORITVE.STATUS <> 3 '+
                      'group by RACUN_STORITVE.RACUN_ID) S ON R.RACUN_ID = S.RACUN_ID ';

      if rgOblika.ItemIndex = 0 then begin
        Stavek := 'select min(R.RACUN_ID) as RACUN_ID, '+ S_osn;

        if rgDrzava.ItemIndex = 1 then
          Stavek := Stavek + ' WHERE ISNULL (R.DRZAVA_ID,1) = '+IntToStr(Drzava) +
                             ' group by R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID '
        else
          Stavek := Stavek + ' group by R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID ';
      end
      else begin
        Stavek := 'select R.RACUN_ID, '+ S_osn;

        if rgDrzava.ItemIndex = 1 then
          Stavek := Stavek + ' WHERE ISNULL (R.DRZAVA_ID,1) = '+IntToStr(Drzava) +
                             ' group by R.RACUN_ID,R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID '
        else
          Stavek := Stavek + ' group by R.RACUN_ID,R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID ';
      end;


    end
    else begin
      if ID_oper = 1 then
        S_osn := ' R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID, '+
                 ' sum(case when R.NOCITVE<>0 then G.GOSTI else 0 end) as Gostov, '+
                 ' sum(R.BRUTO) as Bruto, '+
                 ' sum(R.NETO) as Neto, '+
                 ' sum(R.NOCITVE) as Nocitev, '+
                 ' sum(R.PROMET_H) as Prom_H, '+
                 ' sum(R.PROMET_D) as Prom_D, '+
                 ' sum(R.PROMET_TT) as Prom_TT, '+
                 ' sum(R.POPUST) as Popust, '+
                 ' sum(R.N_Prom_H) as N_Prom_H '+
                 ' from  ('+
                   ' SELECT r.racun_id, '+
                   '        r.partner_id, '+
                   '        r.naziv, r.drzava_id, '+
                   '        SUM (r.bruto) AS bruto, '+
                   '        SUM (r.neto) AS neto, '+
                   '        SUM (s.nocitve) AS nocitve, SUM (s.promet_h) AS promet_h, '+
                   '        SUM (s.promet_d) AS promet_d, SUM (s.promet_tt) AS promet_tt, '+
                   '        SUM (s.popust) AS popust, SUM (s.n_prom_h) AS n_prom_h '+
                   ' from '+
                     '(select RACUNI_PLACILA.RACUN_ID, '+
                             'RACUNI_PLACILA.RACUN_ZAP, '+
                             'RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID, '+
                             'sum(RACUNI_PLACILA.ZNESEK) as Bruto, '+
                             'sum(RACUNI_PLACILA.NETO_ZNESEK) as Neto '+
                      'from RACUNI_PLACILA,PARTNER '+
                      'where RACUNI_PLACILA.PARTNER_ID = PARTNER.PARTNER_ID(+) and '+
                           ' PARTNER.TIP_PARTNER <> :KK and '+
                           ' RACUNI_PLACILA.PARTNER_ID >= :OdKred and '+
                           ' RACUNI_PLACILA.PARTNER_ID <= :DoKred and '+
                           ' RACUNI_PLACILA.DATUM_PLAC >= :OdDatum and '+
                           ' RACUNI_PLACILA.DATUM_PLAC <= :DoDatum and '+
                           ' RACUNI_PLACILA.OBRAT_ID >= :OdObr and '+
                           ' RACUNI_PLACILA.OBRAT_ID <= :DoObr and '+
                           ' RACUNI_PLACILA.STATUS <> 3 '+
                      'group by RACUNI_PLACILA.RACUN_ID, RACUNI_PLACILA.RACUN_ZAP, '+
                              ' RACUNI_PLACILA.PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID) R, '+
                     '(select RACUN_STORITVE.RACUN_ID, '+
                             'RACUN_STORITVE.RACUN_ZAP, '+
                             'sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve, '+
                             'sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as Promet_H, '+
                             'sum(decode(sign(VRSTA_STORITVE-4),1,KOLICINA*CENA_SIT,0)) as Promet_D, '+
                             'sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as Promet_TT, '+
                             'sum(VREDNOST_POPUSTA) as Popust, '+
                             'sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VREDNOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H '+
                      'from RACUN_STORITVE '+
                      'where RACUN_STORITVE.STATUS <> 3 '+
                      'group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S '+
                  ' WHERE r.racun_id = s.racun_id(+) and r.racun_zap = s.racun_zap(+) '+
                  ' GROUP BY r.racun_id, r.partner_id, r.naziv, r.drzava_id '+
		  ') r, '+
                  '(select RACUNI.RACUN_ID, count(distinct RACUNI.PRIJAVA_ID) + '+
                                          ' count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti '+
                   'from RACUNI,RACUN_PRIJAVE '+
                   'where RACUNI.STATUS <> 3 '+
                    ' and RACUNI.PRIJAVA_ID > 0 '+
                    ' and RACUNI.HOTEL_PROST = 0 '+
                    ' and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) '+
                    ' and nvl(RACUN_PRIJAVE.STATUS,0) <> 3 '+
                   'group by RACUNI.RACUN_ID) G '+

                 ' where R.RACUN_ID = G.RACUN_ID(+) '
{  NOVI
SELECT   r.racun_id, r.partner_id, r.naziv, r.drzava_id,
         SUM (g.gosti) AS gostov, SUM (r.bruto) AS bruto, SUM (r.neto) AS neto,
         SUM (r.nocitve) AS nocitev, SUM (r.promet_h) AS prom_h,
         SUM (r.promet_d) AS prom_d, SUM (r.promet_tt) AS prom_tt,
         SUM (r.popust) AS popust, SUM (r.n_prom_h) AS n_prom_h,
		 SUM (r.bruto) - ( SUM (r.promet_h) + SUM (r.promet_d) + SUM (r.promet_tt) - SUM (r.popust) ) AS RAZLIKA
    FROM (
	      SELECT   r.racun_id,
	               r.partner_id,
                   r.naziv, r.drzava_id,
                   SUM (r.bruto) AS bruto,
                   SUM (r.neto) AS neto,
                   SUM (s.nocitve) AS nocitve, SUM (s.promet_h) AS promet_h,
                   SUM (s.promet_d) AS promet_d, SUM (s.promet_tt) AS promet_tt,
                   SUM (s.popust) AS popust, SUM (s.n_prom_h) AS n_prom_h
	      from (
	      SELECT   racuni_placila.racun_id,
		           racuni_placila.racun_zap,
	               racuni_placila.partner_id,
                   partner.naziv, partner.drzava_id,
                   SUM (racuni_placila.znesek) AS bruto,
                   SUM (racuni_placila.neto_znesek) AS neto
              FROM racuni_placila, partner
             WHERE racuni_placila.partner_id = partner.partner_id(+)
               AND partner.tip_partner <> 4
               AND racuni_placila.partner_id >= 2809
               AND racuni_placila.partner_id <= 2809
               AND racuni_placila.datum_plac >= '01jan12'
               AND racuni_placila.datum_plac <= '01jan13'
--               AND racuni_placila.obrat_id >= 1001011
--               AND racuni_placila.obrat_id <= 2006016
               AND racuni_placila.status <> 3
          GROUP BY racuni_placila.racun_id,racuni_placila.racun_zap,
                   racuni_placila.partner_id,
                   partner.naziv,
                   partner.drzava_id) r,
         (SELECT   racun_storitve.racun_id,
		           racun_storitve.racun_zap,
                   SUM (DECODE (vrsta_storitve, 3, kolicina, 0)) AS nocitve,
                   SUM (DECODE (vrsta_storitve, 3, kolicina * cena_sit, 0)
                       ) AS promet_h,
                   SUM (DECODE (SIGN (vrsta_storitve - 4),
                                1, kolicina * cena_sit,
                                0
                               )
                       ) AS promet_d,
                   SUM (DECODE (vrsta_storitve, 4, kolicina * cena_sit, 0)
                       ) AS promet_tt,
                   SUM (vrednost_popusta) AS popust,
                   SUM (DECODE (vrsta_storitve,
                                3, (  (  (kolicina * cena_sit)
                                       - vrednost_popusta
                                      )
                                    * 100
                                    / (100 + davek_proc)
                                 ),
                                0
                               )
                       ) AS n_prom_h
              FROM racun_storitve
             WHERE racun_storitve.status <> 3
          GROUP BY racun_storitve.racun_id,racun_storitve.racun_zap) s
          WHERE r.racun_id = s.racun_id(+)
            AND r.racun_zap = s.racun_zap(+)
          GROUP BY r.racun_id, r.partner_id, r.naziv, r.drzava_id
		 ) r,
         (SELECT   racuni.racun_id,
                     COUNT (DISTINCT racuni.prijava_id)
                   + COUNT (DISTINCT racun_prijave.prijava_id) AS gosti
              FROM racuni, racun_prijave
             WHERE racuni.status <> 3
               AND racuni.prijava_id > 0
               AND racuni.hotel_prost = 0
               AND racuni.racun_id = racun_prijave.racun_id(+)
               AND NVL (racun_prijave.status, 0) <> 3
          GROUP BY racuni.racun_id) g
   WHERE r.racun_id = g.racun_id(+)
--     AND r.racun_id = s.racun_id(+)
--     AND r.racun_zap = s.racun_zap(+)
GROUP BY r.racun_id, r.partner_id, r.naziv, r.drzava_id
ORDER BY r.partner_id


----
SELECT   r.racun_id, r.partner_id, r.naziv, r.drzava_id,
         SUM (g.gosti) AS gostov, SUM (r.bruto) AS bruto, SUM (r.neto) AS neto,
         SUM (s.nocitve) AS nocitev, SUM (s.promet_h) AS prom_h,
         SUM (s.promet_d) AS prom_d, SUM (s.promet_tt) AS prom_tt,
         SUM (s.popust) AS popust, SUM (s.n_prom_h) AS n_prom_h,
		 SUM (r.bruto) - ( SUM (s.promet_h) + SUM (s.promet_d) + SUM (s.promet_tt) - SUM (s.popust) ) AS RAZLIKA
    FROM (SELECT   racuni_placila.racun_id,
		           racuni_placila.racun_zap,
	               racuni_placila.partner_id,
                   partner.naziv, partner.drzava_id,
                   SUM (racuni_placila.znesek) AS bruto,
                   SUM (racuni_placila.neto_znesek) AS neto
              FROM racuni_placila, partner
             WHERE racuni_placila.partner_id = partner.partner_id(+)
               AND partner.tip_partner <> 4
               AND racuni_placila.partner_id >= 100027
               AND racuni_placila.partner_id <= 100027
               AND racuni_placila.datum_plac >= '01jan12'
               AND racuni_placila.datum_plac <= '01jan13'
               AND racuni_placila.obrat_id >= 1001011
               AND racuni_placila.obrat_id <= 2006016
               AND racuni_placila.status <> 3
          GROUP BY racuni_placila.racun_id,racuni_placila.racun_zap,
                   racuni_placila.partner_id,
                   partner.naziv,
                   partner.drzava_id) r,
         (SELECT   racuni.racun_id,
                     COUNT (DISTINCT racuni.prijava_id)
                   + COUNT (DISTINCT racun_prijave.prijava_id) AS gosti
              FROM racuni, racun_prijave
             WHERE racuni.status <> 3
               AND racuni.prijava_id > 0
               AND racuni.hotel_prost = 0
               AND racuni.racun_id = racun_prijave.racun_id(+)
               AND NVL (racun_prijave.status, 0) <> 3
          GROUP BY racuni.racun_id) g,
         (SELECT   racun_storitve.racun_id,
		           racun_storitve.racun_zap,
                   SUM (DECODE (vrsta_storitve, 3, kolicina, 0)) AS nocitve,
                   SUM (DECODE (vrsta_storitve, 3, kolicina * cena_sit, 0)
                       ) AS promet_h,
                   SUM (DECODE (SIGN (vrsta_storitve - 4),
                                1, kolicina * cena_sit,
                                0
                               )
                       ) AS promet_d,
                   SUM (DECODE (vrsta_storitve, 4, kolicina * cena_sit, 0)
                       ) AS promet_tt,
                   SUM (vrednost_popusta) AS popust,
                   SUM (DECODE (vrsta_storitve,
                                3, (  (  (kolicina * cena_sit)
                                       - vrednost_popusta
                                      )
                                    * 100
                                    / (100 + davek_proc)
                                 ),
                                0
                               )
                       ) AS n_prom_h
              FROM racun_storitve
             WHERE racun_storitve.status <> 3
          GROUP BY racun_storitve.racun_id,racun_storitve.racun_zap) s
   WHERE r.racun_id = g.racun_id(+)
     AND r.racun_id = s.racun_id(+)
     AND r.racun_zap = s.racun_zap(+)
GROUP BY r.racun_id, r.partner_id, r.naziv, r.drzava_id
ORDER BY r.partner_id
}

      else
        S_osn := ' R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID, '+
                 ' sum(case when S.NOCITVE<>0 then G.GOSTI else 0 end) as Gostov, '+
                 ' sum(R.BRUTO) as Bruto, '+
                 ' sum(R.NETO) as Neto, '+
                 ' sum(S.NOCITVE) as Nocitev, '+
                 ' sum(S.PROMET_H) as Prom_H, '+
                 ' sum(S.PROMET_D) as Prom_D, '+
                 ' sum(S.PROMET_TT) as Prom_TT, '+
                 ' sum(S.POPUST) as Popust, '+
                 ' sum(S.N_Prom_H) as N_Prom_H '+
                 ' from  '+
                     '(select RACUNI.RACUN_ID, '+
                             'RACUNI.RACUN_ZAP, '+
                             'RACUNI.SKUPINA_ID as PARTNER_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID, '+
                             'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Bruto, '+
                             'sum(RACUNI.ZNESEK_RACUNA-RACUNI.DOLG_RACUNA) as Neto '+
                      'from RACUNI,PARTNER '+
                      'where RACUNI.SKUPINA_ID = PARTNER.PARTNER_ID(+) and '+
                           ' PARTNER.TIP_PARTNER <> :KK and '+
                           ' RACUNI.SKUPINA_ID >= :OdKred and '+
                           ' RACUNI.SKUPINA_ID <= :DoKred and '+
                           ' RACUNI.DATUM_RACUNA >= :OdDatum and '+
                           ' RACUNI.DATUM_RACUNA <= :DoDatum and '+
                           ' RACUNI.OBRAT_ID >= :OdObr and '+
                           ' RACUNI.OBRAT_ID <= :DoObr and '+
                           ' RACUNI.STATUS <> 3 '+
                      'group by RACUNI.RACUN_ID, RACUNI.RACUN_ZAP, '+
                              ' RACUNI.SKUPINA_ID, PARTNER.NAZIV, PARTNER.DRZAVA_ID) R, '+
                     '(select RACUNI.RACUN_ID, count(distinct RACUNI.PRIJAVA_ID) + '+
                                             ' count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti '+
                      'from RACUNI,RACUN_PRIJAVE '+
                      'where RACUNI.STATUS <> 3 '+
                       ' and RACUNI.PRIJAVA_ID > 0 '+
                       ' and RACUNI.HOTEL_PROST = 0 '+
                       ' and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) '+
                       ' and nvl(RACUN_PRIJAVE.STATUS,0) <> 3 '+
                      'group by RACUNI.RACUN_ID) G, '+
                     '(select RACUN_STORITVE.RACUN_ID, '+
                             'RACUN_STORITVE.RACUN_ZAP, '+
                             'sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve, '+
                             'sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as Promet_H, '+
                             'sum(decode(sign(VRSTA_STORITVE-4),1,KOLICINA*CENA_SIT,0)) as Promet_D, '+
                             'sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as Promet_TT, '+
                             'sum(VREDNOST_POPUSTA) as Popust, '+
                             'sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VREDNOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H '+
                      'from RACUN_STORITVE '+
                      'where RACUN_STORITVE.STATUS <> 3 '+
                      'group by RACUN_STORITVE.RACUN_ID,RACUN_STORITVE.RACUN_ZAP) S '+
                 ' where R.RACUN_ID = G.RACUN_ID(+) AND '+
                        'R.RACUN_ID = S.RACUN_ID(+) AND '+
                        'R.RACUN_ZAP = S.RACUN_ZAP(+) ';


      if rgOblika.ItemIndex = 0 then begin
        Stavek := 'select min(R.RACUN_ID) as RACUN_ID, '+ S_osn;

        if rgDrzava.ItemIndex = 1 then
          Stavek := Stavek + ' and nvl(R.DRZAVA_ID,1) = '+IntToStr(Drzava) +
                             ' group by R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID '
        else
          Stavek := Stavek + ' group by R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID ';
      end
      else begin
        Stavek := 'select R.RACUN_ID, '+ S_osn;

        if rgDrzava.ItemIndex = 1 then
          Stavek := Stavek + ' and nvl(R.DRZAVA_ID,1) = '+IntToStr(Drzava) +
                             ' group by R.RACUN_ID,R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID '
        else
          Stavek := Stavek + ' group by R.RACUN_ID,R.PARTNER_ID, R.NAZIV, R.DRZAVA_ID '+
                             ' order by R.PARTNER_ID ';
      end;


    end;



    sqlProm_kred.Close;
    sqlProm_kred.SQL.Text := Stavek;
    sqlProm_kred.ParamByName('OdKred').AsInteger := OdK;
    sqlProm_kred.ParamByName('DoKred').AsInteger := DoK;
    sqlProm_kred.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlProm_kred.ParamByName('DoDatum').AsDateTime := DatumDo+1;
    sqlProm_kred.ParamByName('OdObr').AsInteger := OdObrat;
    sqlProm_kred.ParamByName('DoObr').AsInteger := DoObrat;
    sqlProm_kred.ParamByName('KK').AsInteger := TipKreditor_prm;
    sqlProm_kred.Prepare;
    sqlProm_kred.Open;
  end;

  PostaviGrid;
  {DolociSkupneVrednosti;}
end;

procedure TfrmProm_kreditor.sqlProm_kredCalcFields(DataSet: TDataSet);

  function SteviloGostov(Racun : LongInt) : LongInt;
  begin
    Result := 0;
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select count(distinct RACUNI.PRIJAVA_ID) + ' +
                         'count(distinct RACUN_PRIJAVE.PRIJAVA_ID) as Gosti ' +
                    'from RACUNI,RACUN_PRIJAVE ' +
                   'where RACUNI.RACUN_ID = ' + IntToStr(Racun) +
                    ' and RACUNI.STATUS <> 3 ' +
                    ' and RACUNI.PRIJAVA_ID > 0 ' +
                    ' and RACUNI.HOTEL_PROST = 0 ' +
                    ' and RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) ' +
                    ' and nvl(RACUN_PRIJAVE.STATUS,0) <> 3'), 'dbRecepc');

      if not dmSQL.Prazno then
        Result := dmSQL.SQL.FieldByName('Gosti').AsInteger;
    except
    end;
  end;

  procedure DolociVrednostiPrometa(Racun : LongInt);
  begin
    try
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select sum(decode(VRSTA_STORITVE,3,KOLICINA,0)) as Nocitve, '+
                         'sum(decode(VRSTA_STORITVE,3,KOLICINA*CENA_SIT,0)) as Promet_H, '+
                         'sum(decode(sign(VRSTA_STORITVE-4),1,KOLICINA*CENA_SIT,0)) as Promet_D, '+
                         'sum(decode(VRSTA_STORITVE,4,KOLICINA*CENA_SIT,0)) as Promet_TT, '+
	                 'sum(VREDNOST_POPUSTA) as Popust, '+
                         'sum(decode(VRSTA_STORITVE,3,(((KOLICINA*CENA_SIT)-VREDNOST_POPUSTA) * 100 / (100+DAVEK_PROC) ),0)) as N_Prom_H '+
                    'from RACUN_STORITVE ' +
                   'where RACUN_STORITVE.RACUN_ID = ' + IntToStr(Racun) +
                    ' and RACUN_STORITVE.STATUS <> 3 '), 'dbRecepc');

      if not dmSQL.Prazno then
        sqlProm_kred['Nocitev'] := dmSQL.SQL.FieldByName('Nocitve').AsInteger;
        sqlProm_kred['Prom_H'] := dmSQL.SQL.FieldByName('Promet_H').AsInteger;
        sqlProm_kred['N_Prom_H'] := dmSQL.SQL.FieldByName('N_Prom_H').AsInteger;
        sqlProm_kred['Prom_D'] := dmSQL.SQL.FieldByName('Promet_D').AsInteger;
        sqlProm_kred['Prom_TT'] := dmSQL.SQL.FieldByName('Promet_TT').AsInteger;
        sqlProm_kred['Popust'] := dmSQL.SQL.FieldByName('Popust').AsInteger;

        if Recepcija_prm = 'HIT' then begin
          if sqlProm_kredProm_H.AsFloat <> 0 then
            sqlProm_kred['Proc_pop'] := sqlProm_kredPopust.AsFloat * 100 /
                                        (sqlProm_kredProm_H.AsFloat)
          else
            sqlProm_kred['Proc_pop'] := 0;
        end
        else begin
          if sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat <> 0 then
            sqlProm_kred['Proc_pop'] := sqlProm_kredPopust.AsFloat * 100 /
                                        (sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat)
          else
            sqlProm_kred['Proc_pop'] := 0;
        end;

        if sqlProm_kredNocitev.AsInteger <> 0 then
          sqlProm_kred['Povp_prom'] := (sqlProm_kredProm_H.AsFloat +
                                        sqlProm_kredProm_D.AsFloat -
                                        sqlProm_kredPopust.AsFloat) / sqlProm_kredNocitev.AsInteger
        else
          sqlProm_kred['Povp_prom'] := 0;
    except
    end;
  end;

begin
  if Recepcija_prm = 'HIT' then begin
    if sqlProm_kredProm_H.AsFloat <> 0 then
      sqlProm_kred['Proc_pop'] := sqlProm_kredPopust.AsFloat * 100 /
                                  (sqlProm_kredProm_H.AsFloat)
    else
      sqlProm_kred['Proc_pop'] := 0;
  end
  else begin
    if sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat <> 0 then
      sqlProm_kred['Proc_pop'] := sqlProm_kredPopust.AsFloat * 100 /
                                  (sqlProm_kredProm_H.AsFloat + sqlProm_kredProm_D.AsFloat)
    else
      sqlProm_kred['Proc_pop'] := 0;
  end;

  if sqlProm_kredNocitev.AsInteger <> 0 then
    sqlProm_kred['Povp_prom'] := (sqlProm_kredProm_H.AsFloat +
                                  sqlProm_kredProm_D.AsFloat -
                                  sqlProm_kredPopust.AsFloat) / sqlProm_kredNocitev.AsInteger
  else
    sqlProm_kred['Povp_prom'] := 0;


{
  sqlProm_kred['Gostov'] := SteviloGostov(sqlProm_kredRACUN_ID.AsInteger);

  DolociVrednostiPrometa(sqlProm_kredRACUN_ID.AsInteger);    }

  try
    dmSQL.Query(KonvertSQL.Prevedi_SQL(
                'select POGODBA.OPOMBE || POGODBA.OPOMBA2 as OPOMBA '+
                  'from RACUNI, PRIJAVA, REZERVACIJA, POGODBA '+
                 'where REZERVACIJA.POGODBA_ID = POGODBA.POGODBA_ID '+
                  ' and PRIJAVA.REZERVACIJA_ID = REZERVACIJA.REZERVACIJA_ID '+
                  ' and RACUNI.PRIJAVA_ID = PRIJAVA.PRIJAVA_ID '+
                  ' and RACUNI.OBRAT_ID = PRIJAVA.OBRAT_ID '+
                  ' and RACUNI.RACUN_ID = '+ IntToStr(sqlProm_kredRACUN_ID.AsInteger) +
                  ' and RACUNI.STATUS <> 3 '), 'dbRecepc');

    if not dmSQL.Prazno then
      sqlProm_kredOPOMBA.AsString := dmSQL.SQL.FieldByName('OPOMBA').AsString;

  except
  end;
end;

procedure TfrmProm_kreditor.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmProm_kreditor.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmProm_kreditor.edOdKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  OdKreditor := SifK;
                  edOdKred.Text := IntToStr(SifK);
                  NazivOdKred.Text := NazK;
                end;
    VK_BACK   : begin
                  OdKreditor := 0;
                  edOdKred.Text := '';
                  NazivOdKred.Text := '';
                end;  
  end;
end;

procedure TfrmProm_kreditor.edDoKredKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  SifK : LongInt;
  NazK : string;
begin
  case Key of
    VK_F2     : if ListaPartnerjev(SifK,NazK) then begin
                  DoKreditor := SifK;
                  edDoKred.Text := IntToStr(SifK);
                  NazivDoKred.Text := NazK;
                end;
    VK_BACK   : begin
                  DoKreditor := 0;
                  edDoKred.Text := '';
                  NazivDoKred.Text := '';
                end;
  end;
end;

procedure TfrmProm_kreditor.sgrdProm_kredGetAlignment(Sender: TObject; Col,
  Row: Integer; State: TGridDrawState; var Alignment: TAlignment);
begin
  if (Row > 0) AND ((Col >= 5) AND (Col <= 12)) then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;

procedure TfrmProm_kreditor.sgrdProm_kredEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmProm_kreditor.btnTiskajClick(Sender: TObject);
begin
  try
    if QR_Prom_kreditor = nil then begin
      QR_Prom_kreditor:=TQR_Prom_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prom_kreditor');
      Prevedi_formo(19, QR_Prom_kreditor);
    end;

    TiskajPrometKreditorjev(rgOblika.ItemIndex,1);
  finally
    QR_Prom_kreditor.Free;
    QR_Prom_kreditor:=Nil;
  end;
end;

procedure TfrmProm_kreditor.BitBtn2Click(Sender: TObject);
begin
  try
    if QR_Prom_kreditor = nil then begin
      QR_Prom_kreditor:=TQR_Prom_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prom_kreditor');
      Prevedi_formo(19, QR_Prom_kreditor);
    end;

    TiskajPrometKreditorjev(rgOblika.ItemIndex,2);
  finally
    QR_Prom_kreditor.Free;
    QR_Prom_kreditor:=Nil;
  end;
end;

{----------- st. gostov po drzavah ----------

select sum(Gosti) as Gosti, Oznaka
from
(select count(distinct RACUNI.PRIJAVA_ID) as Gosti,
		DRZAVA.OZNAKA
from RACUNI,PRIJAVA,GOST,DRZAVA
where RACUNI.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and
	  RACUNI.OBRAT_ID=PRIJAVA.OBRAT_ID and
	  PRIJAVA.GOST_ID=GOST.GOST_ID and
	  GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID and
	  RACUNI.STATUS <> 3 and
	  RACUNI.PRIJAVA_ID > 0 and
	  RACUNI.HOTEL_PROST = 0 and
	  RACUNI.RACUN_ID = 264
group by DRZAVA.OZNAKA
union all
select count(RACUN_PRIJAVE.PRIJAVA_ID) as Gosti,
	   DRZAVA.OZNAKA
from RACUN_PRIJAVE,RACUNI,PRIJAVA,GOST,DRZAVA
where GOST.DRZAVA_ID=DRZAVA.DRZAVA_ID and
      GOST.GOST_ID=PRIJAVA.GOST_ID and
      RACUN_PRIJAVE.PRIJAVA_ID=PRIJAVA.PRIJAVA_ID and
      PRIJAVA.OBRAT_ID=RACUNI.OBRAT_ID and
      nvl(RACUN_PRIJAVE.STATUS,0) <> 3 and
	  RACUNI.RACUN_ID = RACUN_PRIJAVE.RACUN_ID(+) and
	  RACUNI.STATUS <> 3 and
	  RACUNI.PRIJAVA_ID > 0 and
	  RACUNI.HOTEL_PROST = 0 and
	  RACUNI.RACUN_ID = 264
group by DRZAVA.OZNAKA)
group by Oznaka
--------------------------------------------}

procedure TfrmProm_kreditor.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    cmbDrzava.Visible := false;
    Label16.Visible := false;
  end
  else begin
    cmbDrzava.Visible := true;
    Label16.Visible := true;
    ActiveControl := cmbDrzava;
  end;
end;

procedure TfrmProm_kreditor.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

procedure TfrmProm_kreditor.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try
    sqlProm_kredRACUN_ID.Visible := rgOblika.ItemIndex <> 0;

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'KREDITORJI', ImeDat) then begin
        SaveToAscii(sqlProm_kred,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlProm_kred ,PotGosti_prm+'KREDITORJI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmProm_kreditor.cbDestinacChange(Sender: TObject);
begin
  IzbranaDestinac := SifraDestinacIzPozicije(cbDestinac.ItemIndex);
  KreirajSeznamObratov_plahta;
  cbObrat.Items.Assign(SeznamObratov_plahta);

  cbObrat.ItemIndex := 0;
  cbObratChange(Self);
end;

procedure TfrmProm_kreditor.cbObratChange(Sender: TObject);
begin
  IzbraniObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  if cbDestinac.Visible then
    cbVsiObrati.Checked := IzbraniObrat = 0;
end;

end.
