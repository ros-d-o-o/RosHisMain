unit FormListaPrispeli;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, Mask, StdCtrls, Grids, DBGrids, Buttons, ExtCtrls, ComCtrls, 
  MipsComp, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmListaPrispeli = class(TForm)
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
    edOdKred: TEdit;
    Label3: TLabel;
    NazivOdKred: TEdit;
    Label7: TLabel;
    edDoKred: TEdit;
    NazivDoKred: TEdit;
    Label2: TLabel;
    SkupajGostov: TEdit;
    Label8: TLabel;
    grdPrispeli: TDBGrid;
    btnTiskajBC: TBitBtn;
    Label9: TLabel;
    sqlPrispeli_osn: TFDQuery;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    SkupajSob: TEdit;
    Label11: TLabel;
    cbPoSkupinah: TCheckBox;
    cbNewPage: TCheckBox;
    BitBtn1: TBitBtn;
    Label12: TLabel;
    SkupajNoci: TEdit;
    sqlTip_gost: TFDQuery;
    sqlTip_gostNAZIV: TStringField;
    sqlTip_gostTIP_GOST_ID: TFloatField;
    sqlTip_gostNAC_OBR_STORITEV: TFloatField;
    sqlTip_gostVRSTA_CENIK: TFloatField;
    sqlTip_gostPREOBLACENJE: TFloatField;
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
    sqlTip_prog: TFDQuery;
    sqlTip_progNAZIV: TStringField;
    sqlTip_progTIP_PROGRAM_ID: TFloatField;
    sqlTip_progSTORITEV_ID_ZDR: TFloatField;
    sqlTip_progOPROSCEN: TStringField;
    sqlStatus_gosta: TFDQuery;
    sqlStatus_gostaNAZIV: TStringField;
    sqlStatus_gostaSTATUS_GOSTA_ID: TStringField;
    Label19: TLabel;
    rgStatus: TRadioGroup;
    Label20: TLabel;
    cmbStatusGosta: TwwDBLookupCombo;
    Label13: TLabel;
    rgTip_Gost: TRadioGroup;
    Label14: TLabel;
    cmbTip_gost: TwwDBLookupCombo;
    Label15: TLabel;
    rgTip_Prog: TRadioGroup;
    Label18: TLabel;
    cmbTip_prog: TwwDBLookupCombo;
    Label16: TLabel;
    rgDrzava: TRadioGroup;
    Label17: TLabel;
    cmbDrzava: TwwDBLookupCombo;
    Panel1: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    cbObrat: TComboBox;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edDoKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdPrispeliEnter(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnTiskajBCClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure rgStatusClick(Sender: TObject);
    procedure rgTip_GostClick(Sender: TObject);
    procedure rgTip_ProgClick(Sender: TObject);
    procedure rgDrzavaClick(Sender: TObject);
    procedure cmbStatusGostaChange(Sender: TObject);
    procedure cmbTip_gostChange(Sender: TObject);
    procedure cmbTip_progChange(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
  private
    { Private declarations }
    StatusGosta : String;
    Tip_gost,Tip_prog,Drzava : Integer;
    OdKreditor,DoKreditor : LongInt;

    procedure PostaviPregled;
  public
    { Public declarations }
    IzbraniObrat : integer;
    procedure ObdelajListoPrispelih;
  end;

var
  frmListaPrispeli: TfrmListaPrispeli;

implementation

uses
  DataSQL, UnitListeREC, UnitKonvertSQL, DataListe, Global_params, 
  FormQR_ListaPrispeli, AppGlob, AsciiStandard, OdjavaGlob, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmListaPrispeli.ObdelajListoPrispelih;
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

begin
  with dmListe do begin
    SeznamPoTipih := TStringList.Create;
    SeznamPoTipih.Clear;

    with cbObrat do begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
      IzbraniObrat := TekociObrat;
    end;

    cbObrat.Enabled := VecObratov_prm;
    if not cbObrat.Enabled then
      cbObrat.Style := csSimple;

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);

    DatumOd := Int(D);
    DatumDo := Int(D);


    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    if VezaniObrati_prm then
      cbVsiVezaniObratiClick(Self);


    StatusGosta := '0';
    Tip_gost := 0;
    Tip_prog := 0;
    Drzava := 0;

    rgStatus.ItemIndex := 0;
    cmbStatusGosta.Visible := false;
    Label20.Visible := false;
    sqlStatus_gosta.Open;

    rgTip_Gost.ItemIndex := 0;
    cmbTip_gost.Visible := false;
    Label14.Visible := false;
    sqlTip_gost.Open;

    rgTip_Prog.ItemIndex := 0;
    cmbTip_prog.Visible := false;
    Label18.Visible := false;
    sqlTip_prog.Open;

    rgDrzava.ItemIndex := 0;
    cmbDrzava.Visible := false;
    Label17.Visible := false;
    sqlDrzava.Open;


    cbNewPage.Checked := Recepcija_prm = 'LARIX';

    InitOdDoKreditor;

    SkupajGostov.Text := '';
    SkupajSob.Text := '';
    SkupajNoci.Text := '';

    //ActiveControl := EditDatumOd;

//    if not btnCancel.Enabled then
//      Show
//    else
      ShowModal;

    sqlPrispeli.Close;

    SeznamPoTipih.Free;
  end;
end;

procedure TfrmListaPrispeli.PostaviPregled;
var
  OdK,DoK : LongInt;
  Stavek : string;

  procedure DolociSkupneVrednosti;
  var
    Index,S,G,N : Integer;
    SkupGostov,SkupSob,SkupNoci,CurSoba : Integer;
  begin
    with dmListe do begin
      sqlPrispeli.DisableControls;

      SeznamPoTipih.Clear;
      SeznamPoTipih.Sorted := True;

      SkupGostov := 0;
      SkupSob := 0;
      SkupNoci := 0;
      CurSoba := 0;

      sqlPrispeli.First;
      while not sqlPrispeli.Eof do begin

        if SeznamPoTipih.Find(sqlPrispeliTIP_PROSTOR_ID.AsString, Index) then begin
          S := Integer(SeznamPoTipih.Objects[Index]) div 10000000;
          G := (Integer(SeznamPoTipih.Objects[Index]) div 10000) mod 1000;
          N := Integer(SeznamPoTipih.Objects[Index]) mod 10000;
          SeznamPoTipih.Delete(Index);

          if CurSoba<>sqlPrispeliPROSTOR_ID.AsInteger then
            Inc(S);
          Inc(G);
          N := N + (Trunc(sqlPrispeliDAT_ODH.AsDateTime) - Trunc(sqlPrispeliDAT_PRI.AsDateTime));
          SeznamPoTipih.AddObject(sqlPrispeliTIP_PROSTOR_ID.AsString,
                                  Pointer(S*10000000 + G*10000 + N));
        end
        else begin
          N := (Trunc(sqlPrispeliDAT_ODH.AsDateTime) - Trunc(sqlPrispeliDAT_PRI.AsDateTime));
          SeznamPoTipih.AddObject(sqlPrispeliTIP_PROSTOR_ID.AsString,
                                  Pointer(10010000 + N));
        end;

        Inc(SkupGostov);
        SkupNoci := SkupNoci + (Trunc(sqlPrispeliDAT_ODH.AsDateTime) - Trunc(sqlPrispeliDAT_PRI.AsDateTime));
        if CurSoba<>sqlPrispeliPROSTOR_ID.AsInteger then begin
          CurSoba := sqlPrispeliPROSTOR_ID.AsInteger;
          Inc(SkupSob);
        end;

        sqlPrispeli.Next;
      end;
      {sqlPrispeli.First;}
      sqlPrispeli.EnableControls;

      SkupajNoci.Text := IntToStr(SkupNoci);
      SkupajGostov.Text := IntToStr(SkupGostov);
      SkupajSob.Text := IntToStr(SkupSob);
    end;
  end;

begin
  with dmListe do begin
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
      OdK := 0;
      DoK := 2147483647;
    end;

    sqlPrispeli.SQL.Text := sqlPrispeli_osn.SQL.Text;

    if rgStatus.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if rgTip_Gost.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND PRIJAVA.TIP_GOST_ID = ' + IntToStr(Tip_gost);

    if rgTip_Prog.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND PRIJAVA.TIP_PROGRAM_ID = ' + IntToStr(Tip_prog);

    if rgDrzava.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND GOST.DRZAVA_ID = ' + IntToStr(Drzava);

    sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text + ' ORDER BY PREMESTITEV.PROSTOR_ID';

    Stavek := sqlPrispeli.SQL.Text;
    sqlPrispeli.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

    sqlPrispeli.Close;
    sqlPrispeli.ParamByName('Obrat').AsInteger := IzbraniObrat;
    sqlPrispeli.ParamByName('VValuta').AsInteger := VodilnaValuta_prm;
    sqlPrispeli.ParamByName('OdKred').AsInteger := OdK;
    sqlPrispeli.ParamByName('DoKred').AsInteger := DoK;
    sqlPrispeli.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlPrispeli.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    sqlPrispeli.Prepare;
    sqlPrispeli.Open;

    DolociSkupneVrednosti;


    sqlPrispeli.SQL.Text := sqlPrispeli_osn.SQL.Text;

    if rgStatus.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND GOST.STALNOST = ' +#39+ StatusGosta +#39;

    if rgTip_Gost.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND PRIJAVA.TIP_GOST_ID = ' + IntToStr(Tip_gost);

    if rgTip_Prog.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND PRIJAVA.TIP_PROGRAM_ID = ' + IntToStr(Tip_prog);

    if rgDrzava.ItemIndex = 1 then
      sqlPrispeli.sql.Text := sqlPrispeli.sql.Text + ' AND GOST.DRZAVA_ID = ' + IntToStr(Drzava);

    if MsSQL then begin
      if cbPoSkupinah.Checked then
        sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                  ' ORDER BY ISNULL(PRIJAVA.SKUPINA_ID,0),PRIJAVA.REZERVACIJA_ID,'
      else
        sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                  ' ORDER BY ';
    end
    else begin
      if cbPoSkupinah.Checked then
        sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                  ' ORDER BY NVL(PRIJAVA.SKUPINA_ID,0),PRIJAVA.REZERVACIJA_ID,'
      else
        sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                  ' ORDER BY ';
    end;

    case rgOblika.ItemIndex of
      1 :  sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                'PRIJAVA.PRIJAVA_ID';
      else sqlPrispeli.SQL.Text := sqlPrispeli.SQL.Text +
                'PREMESTITEV.PROSTOR_ID,PRIJAVA.PRIJAVA_ID';
    end;

    Stavek := sqlPrispeli.SQL.Text;
    sqlPrispeli.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

    sqlPrispeli.Close;
    sqlPrispeli.ParamByName('Obrat').AsInteger := IzbraniObrat;
    sqlPrispeli.ParamByName('OdKred').AsInteger := OdK;
    sqlPrispeli.ParamByName('DoKred').AsInteger := DoK;
    sqlPrispeli.ParamByName('OdDatum').AsDateTime := DatumOd;
    sqlPrispeli.ParamByName('DoDatum').AsDateTime:= DatumDo+1;
    sqlPrispeli.Prepare;
    sqlPrispeli.Open;
  end;

  {DolociSkupneVrednosti;}
end;

procedure TfrmListaPrispeli.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmListaPrispeli.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmListaPrispeli.edOdKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmListaPrispeli.edDoKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmListaPrispeli.grdPrispeliEnter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmListaPrispeli.btnTiskajClick(Sender: TObject);
begin
  try
    if QRListaPrispeli = nil then begin
      QRListaPrispeli:=TQRListaPrispeli.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListaPrispeli');
      Prevedi_formo(16, QRListaPrispeli);
    end;

    TiskajListoPrispelih(1);
  finally
    QRListaPrispeli.Free;
    QRListaPrispeli:=Nil;
  end;
end;

procedure TfrmListaPrispeli.btnTiskajBCClick(Sender: TObject);
begin
  try
    if QRListaPrispeli = nil then begin
      QRListaPrispeli:=TQRListaPrispeli.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListaPrispeli');
      Prevedi_formo(16, QRListaPrispeli);
    end;

    TiskajListoPrispelih(2);
  finally
    QRListaPrispeli.Free;
    QRListaPrispeli:=Nil;
  end;
end;

procedure TfrmListaPrispeli.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'PRISPELI_GOSTI', ImeDat) then begin
        SaveToAscii(dmListe.sqlPrispeli,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(dmListe.sqlPrispeli,PotGosti_prm+'PRISPELI_GOSTI.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmListaPrispeli.rgStatusClick(Sender: TObject);
begin
  if rgStatus.ItemIndex = 0 then begin
    cmbStatusGosta.Visible := false;
    Label20.Visible := false;
  end
  else begin
    cmbStatusGosta.Visible := true;
    Label20.Visible := true;
  end;
end;

procedure TfrmListaPrispeli.rgTip_GostClick(Sender: TObject);
begin
  if rgTip_Gost.ItemIndex = 0 then begin
    cmbTip_gost.Visible := false;
    Label14.Visible := false;
  end
  else begin
    cmbTip_gost.Visible := true;
    Label14.Visible := true;
    //ActiveControl := cmbTip_gost;
  end;
end;

procedure TfrmListaPrispeli.rgTip_ProgClick(Sender: TObject);
begin
  if rgTip_Prog.ItemIndex = 0 then begin
    cmbTip_Prog.Visible := false;
    Label18.Visible := false;
  end
  else begin
    cmbTip_Prog.Visible := true;
    Label18.Visible := true;
    //ActiveControl := cmbTip_Prog;
  end;
end;

procedure TfrmListaPrispeli.rgDrzavaClick(Sender: TObject);
begin
  if rgDrzava.ItemIndex = 0 then begin
    cmbDrzava.Visible := false;
    Label17.Visible := false;
  end
  else begin
    cmbDrzava.Visible := true;
    Label17.Visible := true;
    //ActiveControl := cmbDrzava;
  end;
end;

procedure TfrmListaPrispeli.cmbStatusGostaChange(Sender: TObject);
begin
  StatusGosta := sqlStatus_gostaSTATUS_GOSTA_ID.AsString;
end;

procedure TfrmListaPrispeli.cmbTip_gostChange(Sender: TObject);
begin
  Tip_gost := sqlTip_gostTIP_GOST_ID.AsInteger;
end;

procedure TfrmListaPrispeli.cmbTip_progChange(Sender: TObject);
begin
  Tip_prog := sqlTip_progTIP_PROGRAM_ID.AsInteger;
end;

procedure TfrmListaPrispeli.cbObratChange(Sender: TObject);
begin
  try
    with dmListe do begin
      IzbraniObrat := dmListe.SifraObrataIzPozicije(cbObrat.ItemIndex);

    end;

    cbVsiVezaniObratiClick(Self);
//    PostaviPregled(Self);
  except
  end;

end;

procedure TfrmListaPrispeli.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(IzbraniObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled;
end;

procedure TfrmListaPrispeli.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

end.
