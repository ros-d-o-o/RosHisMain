unit FormStatusiGostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, wwdblook, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStatusiGostov = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdGosti: TwwDBGrid;
    dsStatusiG: TwwDataSource;
    sqlStatusiG: TFDQuery;
    Label3: TLabel;
    EditDatumOd: TMaskEdit;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    sqlStatusiGSTATUS: TStringField;
    sqlStatusiGIMEGOSTA: TStringField;
    sqlStatusiGOZNAKA: TStringField;
    sqlStatusiGOBLIKA: TStringField;
    sqlStatusiGSOBA: TFloatField;
    sqlStatusiGPRIHOD: TDateTimeField;
    sqlStatusiGODHOD: TDateTimeField;
    sqlStatusiGOBRAT_ID: TFloatField;
    sqlStatusiGOBRAT: TStringField;
    cbVsiObrati: TCheckBox;
    sqlSG_osnova: TFDQuery;
    Panel1: TPanel;
    Label7: TLabel;
    SkupniZnesek: TEdit;
    Label14: TLabel;
    edtSearch: TEdit;
    sqlStatusiGTIP_PK_ID: TFloatField;
    sqlStatusiGNAZIV: TStringField;
    sqlStatusiGPZ_STATUS: TStringField;
    sqlStatusiGGOST_ID: TFloatField;
    sqlSG_osnova_CRM: TFDQuery;
    SpeedButton5: TSpeedButton;
    cb_S_G: TCheckBox;
    BitBtn1: TBitBtn;
    rgStatus: TRadioGroup;
    Label20: TLabel;
    sqlStatus_gosta: TFDQuery;
    sqlStatus_gostaNAZIV: TStringField;
    sqlStatus_gostaSTATUS_GOSTA_ID: TStringField;
    sqlStatusiGSTATUS_GOSTA_ID: TStringField;
    Panel4: TPanel;
    rgIzbira: TRadioGroup;
    Label1: TLabel;
    cbPZ: TCheckBox;
    sqlStatusiGDAT_ROJSTVA: TDateTimeField;
    sqlStatusiGOPOMBA_R: TStringField;
    sqlStatusiGOPOMBA_G: TStringField;
    sqlStatusiGOPOMBA_Z: TStringField;
    sqlStatusiGDatum_roj: TDateField;
    edStatG: TEdit;
    Label5: TLabel;
    Label8: TLabel;
    cb_rd: TCheckBox;
    EditRdOd: TMaskEdit;
    EditRdDo: TMaskEdit;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbVsiObratiClick(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdGostiCalcTitleAttributes(Sender: TObject;
      AFieldName: String; AFont: TFont; ABrush: TBrush;
      var ATitleAlignment: TAlignment);
    procedure grdGostiTitleButtonClick(Sender: TObject;
      AFieldName: String);
    procedure grdGostiKeyPress(Sender: TObject; var Key: Char);
    procedure SpeedButton5Click(Sender: TObject);
    procedure grdGostiCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure BitBtn1Click(Sender: TObject);
    procedure rgStatusClick(Sender: TObject);
    procedure sqlStatusiGCalcFields(DataSet: TDataSet);
    procedure edStatGKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cb_rdClick(Sender: TObject);
    procedure sqlStatusiGFilterRecord(DataSet: TDataSet; var Accept: Boolean);
  private
    { Private declarations }
    NizStatusGosta : String;
  public
    { Public declarations }
    OrderBy : string;
    procedure ObdelajStatuseGostov;
  end;

var
  frmStatusiGostov: TfrmStatusiGostov;

implementation

uses
  DataListe, OdjavaGlob, UnitKonvertSQL, DataSQL, Global_params, AppGlob, 
  FormQR_StatusiGostov, FormOpombeCrmGost, AsciiStandard, UnitListeREC, FormStylesRcp;

{$R *.DFM}

procedure TfrmStatusiGostov.ObdelajStatuseGostov;
begin
  with dmListe do begin
    cbVsiObrati.Checked := true;

    if cbVsiObrati.Checked then
      EditObrat.Text := NazivObrata(OceObrat)
    else
      EditObrat.Text := NazivObrata(TekociObrat);

    edtSearch.Text := '';

    DatumOd := Date;
    DatumDo := Date+14;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    rgIzbira.ItemIndex := 0;

    NizStatusGosta := '';
    rgStatus.ItemIndex := 0;
    Label20.Visible := false;
    edStatG.Visible := false;
    Label5.Visible := false;

    cb_rd.Checked := false;
    EditRdOd.Visible := false;
    EditRdDo.Visible := false;
    Label8.Visible := false;
    EditRdOd.Text := DateToStr(DatumOd);
    EditRdDo.Text := DateToStr(DatumDo);



    sqlStatus_gosta.Open;

    SkupniZnesek.Text := FormatFloat('########0',0);

    //ActiveControl := EditDatumOd;

    cb_S_G.Visible := SAVA_Tocka_prm;
    SpeedButton5.Visible := SAVA_Tocka_prm;
    if SAVA_Tocka_prm then
      OrderBy := 'PZ_STATUS'
    else
      OrderBy := 'STATUS';

    PostaviPregled(Self);

//   if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    sqlStatusiG.Close;
  end;
end;

procedure TfrmStatusiGostov.PostaviPregled(Sender: TObject);
var
  GostiSkup : LongInt;
  OdObr,DoObr : LongInt;

  procedure DolociGosteSkupaj;
  begin
    with dmListe do begin
      sqlStatusiG.DisableControls;
      GostiSkup := 0;
      sqlStatusiG.First;
      while not sqlStatusiG.Eof do begin

        Inc(GostiSkup);

        sqlStatusiG.Next;
      end;
      SkupniZnesek.Text := FormatFloat('########0',GostiSkup);
      sqlStatusiG.First;
      sqlStatusiG.EnableControls;
    end;
  end;

begin
  with dmListe do begin
    sqlStatusiG.Close;

    if SAVA_Tocka_prm then begin
      sqlStatusiG.SQL.Text := sqlSG_osnova_CRM.SQL.Text;

      sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' where 0 = 0';

      if not cbVsiObrati.Checked then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBRAT_ID = ' + IntToStr(TekociObrat)
      else begin
        OdObr := Integer(SeznamObratov.Objects[0]);
        DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBRAT_ID BETWEEN ' + IntToStr(OdObr) +
                                                                        ' AND ' + IntToStr(DoObr);
      end;

      if rgIzbira.ItemIndex = 1 then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBLIKA = ' +#39+ 'Prijavljen' +#39
      else if rgIzbira.ItemIndex = 2 then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBLIKA = ' +#39+ 'Prihod' +#39;

      if (rgStatus.ItemIndex = 1) AND (NizStatusGosta <> '') then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and STATUS_GOSTA_ID in ('+NizStatusGosta+')';

      if (not cbPZ.Checked) and (not cb_S_G.Checked) then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and 0 <> 0 '
      else if not (cbPZ.Checked and cb_S_G.Checked) then begin
        if cbPZ.Checked then
          sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and PZ_STATUS is not null ';

        if cb_S_G.Checked then
          sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and STATUS is not null ';
      end;

//      if not cbPZ.Checked then
//        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and STATUS is not null ';
//
//      if not cb_S_G.Checked then
//        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and PZ_STATUS is not null ';

      sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' order by '+OrderBy+', IMEGOSTA, PRIHOD';

    end
    else begin
      sqlStatusiG.SQL.Text := sqlSG_osnova.SQL.Text;

      sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' where 0 = 0';

      if not cbVsiObrati.Checked then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBRAT_ID = ' + IntToStr(TekociObrat)
      else begin
        OdObr := Integer(SeznamObratov.Objects[0]);
        DoObr := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);

        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBRAT_ID BETWEEN ' + IntToStr(OdObr) +
                                                                        ' AND ' + IntToStr(DoObr);
      end;

      if rgIzbira.ItemIndex = 1 then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBLIKA = ' +#39+ 'Prijavljen' +#39
      else if rgIzbira.ItemIndex = 2 then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and OBLIKA = ' +#39+ 'Prihod' +#39;

      if (rgStatus.ItemIndex = 1) AND (NizStatusGosta <> '') then
        sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' and STATUS_GOSTA_ID in ('+NizStatusGosta+')';

      sqlStatusiG.SQL.Text := sqlStatusiG.SQL.Text + ' order by '+OrderBy+', IMEGOSTA, PRIHOD';
    end;

    sqlStatusiG.Filtered := false;
    filterRD := false;
    if cb_rd.Checked then begin
      sqlStatusiG.Filtered := true;
      filterRD := true;
    end;

    sqlStatusiG.paramByName('DatR_Od').AsDateTime:=DatumOd;
    sqlStatusiG.paramByName('DatR_Do').AsDateTime:=DatumDo;
    sqlStatusiG.paramByName('DatDanes').AsDateTime:=Date;
    sqlStatusiG.Open;

    sqlStatusiGPZ_STATUS.Visible := SAVA_Tocka_prm;

    DolociGosteSkupaj;
  end;
end;

procedure TfrmStatusiGostov.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmStatusiGostov.edStatGKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
var
  Sif,
  Naz,NizSif,NizNaz : string;
begin
  case Key of
    VK_F2     : if ListaStatusGostaMulti(Sif,Naz,NizSif,NizNaz) then begin
                  NizStatusGosta := NizSif;
                  edStatG.Text := NizNaz;
                end;
    VK_BACK   : begin
                  NizStatusGosta := '';
                  edStatG.Text := '';
                end;
  end;
end;

procedure TfrmStatusiGostov.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmStatusiGostov.FormCreate(Sender: TObject);
begin
//  if MsSQL then
//    sqlStatusiG.SQL.Text := sqlPredcasniMSSQL.SQL.Text;
end;

procedure TfrmStatusiGostov.cbVsiObratiClick(Sender: TObject);
begin
  with dmListe do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
  //ActiveControl := grdGosti;
end;

procedure TfrmStatusiGostov.btnTiskajClick(Sender: TObject);
begin
    try
      if QRStatusiGostov = nil then begin
        QRStatusiGostov:=TQRStatusiGostov.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRStatusiGostov');
        Prevedi_formo(16, QRStatusiGostov);
      end;

      TiskajStatuseGostov;
    finally
      QRStatusiGostov.Free;
      QRStatusiGostov:=Nil;
    end;
end;

procedure TfrmStatusiGostov.grdGostiCalcTitleAttributes(Sender: TObject;
  AFieldName: String; AFont: TFont; ABrush: TBrush;
  var ATitleAlignment: TAlignment);
begin
  if AFieldName=OrderBy then
    AFont.Style := [fsBold]
  else
    AFont.Style := [];
end;

procedure TfrmStatusiGostov.grdGostiTitleButtonClick(Sender: TObject;
  AFieldName: String);
var
  Id : String;
begin
//  if AFieldName='Stats_opis' then Exit;

  Id := sqlStatusiGIMEGOSTA.AsString;
  OrderBy := AFieldName;

  PostaviPregled(Self);
  sqlStatusiG.Locate('IMEGOSTA',Id,[loPartialKey]);
end;

procedure TfrmStatusiGostov.grdGostiKeyPress(Sender: TObject;
  var Key: Char);

  function SearchSQL(Niz:string):Boolean;
  begin
    Result := True;
    if Niz='' then Exit;

    {if IsNumber(Niz) then
      sqlAvansi.Locate('ZNESEK',StrToInt(Niz),[])
    else}
      Result := sqlStatusiG.Locate('IMEGOSTA',Niz,[loPartialKey]);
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

procedure TfrmStatusiGostov.SpeedButton5Click(Sender: TObject);
begin
  if SAVA_Tocka_prm AND (sqlStatusiGPZ_STATUS.AsString <> '') AND (sqlStatusiGGOST_ID.AsFloat <> 0) then
    try
      if frmOpombeCRMGost = nil then begin
         frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
         Prevedi_formo(11, frmOpombeCRMGost);
      end;

      frmOpombeCRMGost.PrikaziOpombeCRMGosta(sqlStatusiGGOST_ID.AsFloat, 1);
    finally
      frmOpombeCRMGost.Free;
      frmOpombeCRMGost:=Nil;
    end;
end;

procedure TfrmStatusiGostov.sqlStatusiGCalcFields(DataSet: TDataSet);
var
  D,M,Y,
  D1,M1,Y1,
  D2,M2,Y2 : word;
  OK : boolean;
begin
  DecodeDate(sqlStatusiGDAT_ROJSTVA.AsDateTime, Y,M,D);
  DecodeDate(dmListe.DatumOd, Y1,M1,D1);
  DecodeDate(dmListe.DatumDo, Y2,M2,D2);

  OK := false;
  if (M1=M2) AND (M1=M) then
    OK := (D >= D1) AND (D <= D2)

  else if (M >= M1) AND (M <= M2) then begin
    if M = M1 then
      OK := D >= D1
    else if M = M2 then
      OK := D <= D2
    else
      OK := true;
  end
  else
    OK := false;

  if OK then
    sqlStatusiGDatum_roj.AsDateTime := sqlStatusiGDAT_ROJSTVA.AsDateTime;

end;

procedure TfrmStatusiGostov.sqlStatusiGFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);

  function RojstniDanOK : boolean;
  var
    D,M,Y,
    D1,M1,Y1,
    D2,M2,Y2 : word;
  begin
    Result := true;

    try
      DecodeDate(sqlStatusiGDAT_ROJSTVA.AsDateTime, Y,M,D);
      DecodeDate(dmListe.DatumOd, Y1,M1,D1);
      DecodeDate(dmListe.DatumDo, Y2,M2,D2);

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


begin
  if dmListe.filterRD then
    Accept := RojstniDanOK;

end;

procedure TfrmStatusiGostov.grdGostiCalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if SAVA_Tocka_prm AND cb_S_G.Checked AND
     (sqlStatusiGPZ_STATUS.AsString <> '') AND (sqlStatusiGGOST_ID.AsFloat <> 0) then begin
    if (State <> [gdSelected]) AND (State <> [gdSelected,gdFocused]) then
      AFont.Color := clGreen;
    AFont.Style := [fsBold];
  end;
end;

procedure TfrmStatusiGostov.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmListe.PodajImeExcel(PotGosti_prm, 'STATUSI_GOSTOV', ImeDat) then begin
        SaveToAscii(sqlStatusiG,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlStatusiG,PotGosti_prm+'STATUSI_GOSTOV.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

procedure TfrmStatusiGostov.rgStatusClick(Sender: TObject);
begin
  if rgStatus.ItemIndex = 0 then begin
    Label20.Visible := false;
    edStatG.Visible := false;
    Label5.Visible := false;
  end
  else begin
    Label20.Visible := true;
    edStatG.Visible := true;
    Label5.Visible := true;
  end;
end;

procedure TfrmStatusiGostov.cb_rdClick(Sender: TObject);
begin
  EditRdOd.Visible := cb_rd.Checked;
  EditRdDo.Visible := cb_rd.Checked;
  Label8.Visible := cb_rd.Checked;
end;



end.
