unit FormAnalizaSob;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, Db, Wwdbigrd, Wwdbgrid, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAnalizaSob = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditDatumOd: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj_S: TBitBtn;
    Label5: TLabel;
    edtDoSobe: TEdit;
    Label6: TLabel;
    edtOdSobe: TEdit;
    Label7: TLabel;
    rgOblika: TRadioGroup;
    pnlSkupaj: TPanel;
    Label11: TLabel;
    S_Gostov: TEdit;
    Label12: TLabel;
    S_Nocitev: TEdit;
    grdAnaliza: TwwDBGrid;
    sqlAnaliza: TFDQuery;
    dsAnaliza: TwwDataSource;
    sqlA_dnevi: TFDQuery;
    sqlA_sumar: TFDQuery;
    sqlAnalizaNazivStoritve: TStringField;
    sqlAnalizaZnesek: TFloatField;
    sqlA_sint: TFDQuery;
    sqlAnalizaPROSTOR_ID: TFloatField;
    sqlAnalizaDATUM: TDateTimeField;
    sqlAnalizaKAPACITETA_L: TFloatField;
    sqlAnalizaGOSTOV: TFloatField;
    sqlAnalizaNOCITEV: TFloatField;
    sqlAnalizaSTORITEV_ID: TFloatField;
    sqlAnalizaCENAB: TFloatField;
    sqlAnalizaCENA: TFloatField;
    sqlAnalizaDNI: TFloatField;
    Label8: TLabel;
    S_sob: TEdit;
    sqlAnalizaZased_sobe: TFloatField;
    sqlAnalizaZased_lezi: TFloatField;
    Label9: TLabel;
    ZasedS: TEdit;
    Label10: TLabel;
    ZasedL: TEdit;
    sqlA_sumarMS: TFDQuery;
    sqlA_dneviMS: TFDQuery;
    sqlA_sintMS: TFDQuery;
    sqlSUM: TFDQuery;
    sqlSUMPROSTOR_ID: TFloatField;
    sqlSUMDATUM: TDateTimeField;
    sqlSUMKAPACITETA_L: TFloatField;
    sqlSUMDNI: TFloatField;
    sqlSUMGOSTOV: TFloatField;
    sqlSUMNOCITEV: TFloatField;
    sqlSUMSTORITEV_ID: TFloatField;
    sqlSUMCENAB: TFloatField;
    sqlSUMCENA: TFloatField;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskaj_SClick(Sender: TObject);
    procedure grdAnalizaEnter(Sender: TObject);
    procedure sqlAnalizaCalcFields(DataSet: TDataSet);
    procedure BitBtn1Click(Sender: TObject);
  private
    { Private declarations }
    OdSobe,DoSobe : LongInt;
    TipProstora : LongInt;
    St_sob,St_lez, St_dni : LongInt;
    Zased_S,Zased_L : double;
  public
    { Public declarations }
    procedure ObdelajAnalizoSob;
  end;

var
  frmAnalizaSob: TfrmAnalizaSob;

implementation

uses
  DataStor_Cenik, DataSQL, UnitKonvertSQL, Global_params, DataObracun, AppGlob, 
  FormQR_AnalizaSob, AsciiStandard, OdjavaGlob, FormStylesRcp;

{$R *.DFM}

procedure TfrmAnalizaSob.ObdelajAnalizoSob;
var
  D : TDateTime;

  procedure PostaviSobe;
  begin
    with dmObracun do begin
      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MIN(PROSTOR_ID) as Od_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        OdSobe := dmSQL.SQL.FieldByName('Od_S').AsInteger
      else
        OdSobe := 0;

      dmSQL.Query(KonvertSQL.Prevedi_SQL(
                  'select MAX(PROSTOR_ID) as Do_S from PROSTOR '+
                  ' where VRSTA_PROSTORA=0 AND OBRAT_ID='+IntToStr(TekociObrat)), 'dbRecepc');
      if not dmSQL.Prazno then
        DoSobe := dmSQL.SQL.FieldByName('Do_S').AsInteger
      else
        DoSobe := 0;
    end;
  end;

begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);

    St_sob := 0;
    St_lez := 0;
    St_dni := 0;

    PostaviSobe;
    edtOdSobe.Text := IntToStr(OdSobe);
    edtDoSobe.Text := IntToStr(DoSobe);

    D := Date;
    EditDatumOd.Text := DateToStr(D);
    EditDatumDo.Text := DateToStr(D);
    ActiveControl := edtOdSobe;

    DatumOd := Int(D);
    DatumDo := Int(D);
    St_dni := Trunc(DatumDo - DatumOd) + 1;

    TipProstora := 1;
{    try
      dmSQL.Query('select Min(TIP_PROSTOR_ID) as Tip from inverti '+
                  'where inverti.prostor_id=0 '+
                   ' and inverti.OBRAT_ID = '+IntToStr(TekociObrat)+
                   ' and inverti.datum >= '+FormatSQLDate(DatumOd)+
                   ' and inverti.datum <= '+FormatSQLDate(DatumDo), 'dbRecepc');
      if not dmSQL.Prazno then
        TipProstora := dmSQL.SQL.FieldByName('TIP').AsInteger;
    except
    end; }

    rgOblika.ItemIndex := 2;

   { PostaviPregled(Self); }

    ShowModal;

  end;
end;

procedure TfrmAnalizaSob.PostaviPregled(Sender: TObject);

  procedure DolociSkupaj;
  var
    S_S,S_D,S_G,S_N : LongInt;
    Cur_D : TDateTime;
    Cur_S : LongInt;
    Params : array[0..5] of Variant;
  begin
    with dmObracun do begin
      St_sob := 0;
      St_lez := 0;
      St_dni := 0;
      S_S := 0;
      S_D := 0;
      S_G := 0;
      S_N := 0;

      try
        dmSQL.Query(KonvertSQL.Prevedi_SQL(
                    'select COUNT(1) CNT, sum(TIP_PROSTOR.ST_LEZISC) as LEZI from PROSTOR, TIP_PROSTOR '+
                    ' where PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID(+) '+
                      ' and PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA(+) '+
                      ' and PROSTOR.VRSTA_PROSTORA = 0 '+
                      ' and PROSTOR.OBRAT_ID =  '+IntToStr(TekociObrat)+
                      ' and PROSTOR.PROSTOR_ID >= '+IntToStr(OdSobe)+
                      ' and PROSTOR.PROSTOR_ID <= '+IntToStr(DoSobe)), 'dbRecepc');
        if not dmSQL.Prazno then
          St_sob := dmSQL.SQL.FieldByName('CNT').AsInteger;
          St_lez := dmSQL.SQL.FieldByName('LEZI').AsInteger;
      except
      end;

      St_dni := Trunc(DatumDo - DatumOd) + 1;

      Cur_D := 0;
      Cur_S := 0;

      if rgOblika.ItemIndex=1 then begin
        if MsSql then begin
          sqlSUM.SQL.Text := sqlA_sintMS.SQL.Text;
          sqlSUM.paramByName('Obrat').AsInteger:=TekociObrat;
          sqlSUM.paramByName('DatOd').AsDateTime:=DatumOd;
          sqlSUM.paramByName('DatDo').AsDateTime:=DatumDo;
          sqlSUM.paramByName('SobaOd').AsInteger:=OdSobe;
          sqlSUM.paramByName('SobaDo').AsInteger:=DoSobe;
        end
        else begin
          sqlSUM.SQL.Text := sqlA_sint.SQL.Text;
          sqlSUM.paramByName('Obrat').AsInteger:=TekociObrat;
          sqlSUM.ParamByName('Tec_prm').AsInteger := 3;
          sqlSUM.paramByName('DatOd').AsDateTime:=DatumOd;
          sqlSUM.paramByName('DatDo').AsDateTime:=DatumDo;
          sqlSUM.paramByName('SobaOd').AsInteger:=OdSobe;
          sqlSUM.paramByName('SobaDo').AsInteger:=DoSobe;
        end;

        sqlSUM.Open;
        while not sqlSUM.Eof do begin

          Inc(S_S);
          S_D := S_D + sqlSUMDNI.AsInteger;
          S_G := S_G + sqlSUMGOSTOV.AsInteger;
          S_N := S_N + sqlSUMNOCITEV.AsInteger;

          sqlSUM.Next;
        end;
      end
      else begin
        sqlAnaliza.DisableControls;
        sqlAnaliza.First;
        while not sqlAnaliza.Eof do begin

          if Cur_S<>sqlAnalizaPROSTOR_ID.AsInteger then begin
            Inc(S_S);
            Cur_S := sqlAnalizaPROSTOR_ID.AsInteger;
          end;

          if (rgOblika.ItemIndex=2) OR (Cur_D<>sqlAnalizaDATUM.AsDateTime) then begin
            S_D := S_D + sqlAnalizaDNI.AsInteger;
            Cur_D := sqlAnalizaDATUM.AsDateTime;
          end;

          S_G := S_G + sqlAnalizaGOSTOV.AsInteger;
          S_N := S_N + sqlAnalizaNOCITEV.AsInteger;

          sqlAnaliza.Next;
        end;
      end;

      Zased_S := S_D * 100 / (St_dni*St_sob);
      Zased_L := S_N * 100 / (St_dni*St_lez);


      S_sob.Text := IntToStr(S_S);
      S_Gostov.Text := IntToStr(S_G);
      S_Nocitev.Text := IntToStr(S_N);

      ZasedS.Text := IntToStr(Round(Zased_S));
      ZasedL.Text := IntToStr(Round(Zased_L));

      sqlAnaliza.EnableControls;
    end;
  end;


begin
  with dmObracun do begin

    sqlAnaliza.Close;
    sqlAnaliza.SQL.Clear;

    case rgOblika.ItemIndex of
      0 :  begin
             if MsSql then
               sqlAnaliza.SQL.Text := sqlA_dneviMS.SQL.Text
             else
               sqlAnaliza.SQL.Text := sqlA_dnevi.SQL.Text;
             sqlAnalizaDATUM.Visible := true;
             sqlAnalizaGOSTOV.Visible := false;
             sqlAnalizaSTORITEV_ID.Visible := true;
             sqlAnalizaNazivStoritve.Visible := true;
             sqlAnalizaZased_sobe.Visible := false;
             sqlAnalizaZased_lezi.Visible := false;

             Label11.Visible := false;
             S_Gostov.Visible := false;
           end;
      1 :  begin
             if MsSql then
               sqlAnaliza.SQL.Text := sqlA_sumarMS.SQL.Text
             else
               sqlAnaliza.SQL.Text := sqlA_sumar.SQL.Text;
             sqlAnalizaDATUM.Visible := false;
             sqlAnalizaGOSTOV.Visible := true;
             sqlAnalizaSTORITEV_ID.Visible := true;
             sqlAnalizaNazivStoritve.Visible := true;
             sqlAnalizaZased_sobe.Visible := true;
             sqlAnalizaZased_lezi.Visible := true;

             Label11.Visible := true;
             S_Gostov.Visible := true;
           end;
      else begin
             if MsSql then
               sqlAnaliza.SQL.Text := sqlA_sintMS.SQL.Text
             else
               sqlAnaliza.SQL.Text := sqlA_sint.SQL.Text;
             sqlAnalizaDATUM.Visible := false;
             sqlAnalizaGOSTOV.Visible := true;
             sqlAnalizaSTORITEV_ID.Visible := false;
             sqlAnalizaNazivStoritve.Visible := false;
             sqlAnalizaZased_sobe.Visible := true;
             sqlAnalizaZased_lezi.Visible := true;

             Label11.Visible := true;
             S_Gostov.Visible := true;
           end;
    end;

    sqlAnaliza.paramByName('Obrat').AsInteger:=TekociObrat;
    if not MsSql then
      sqlAnaliza.ParamByName('Tec_prm').AsInteger := 3;
    sqlAnaliza.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlAnaliza.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlAnaliza.paramByName('SobaOd').AsInteger:=OdSobe;
    sqlAnaliza.paramByName('SobaDo').AsInteger:=DoSobe;
    sqlAnaliza.Open;

    DolociSkupaj;
  end;
end;

procedure TfrmAnalizaSob.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    St_dni := Trunc(DatumDo - DatumOd) + 1;
  end;
end;

procedure TfrmAnalizaSob.grdAnalizaEnter(Sender: TObject);
begin
  with dmObracun do begin
    OdSobe := StrToInt(edtOdSobe.Text);
    DoSObe := StrToInt(edtDoSobe.Text);

    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    St_dni := Trunc(DatumDo - DatumOd) + 1;
  end;

  PostaviPregled(Self);
end;

procedure TfrmAnalizaSob.btnTiskaj_SClick(Sender: TObject);
begin
    try
      if QR_AnalizaSob = nil then begin
        QR_AnalizaSob:=TQR_AnalizaSob.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSob');
        Prevedi_formo(16, QR_AnalizaSob);
      end;

      TiskajAnalizoSob;
    finally
      QR_AnalizaSob.Free;
      QR_AnalizaSob:=Nil;
    end;
end;


procedure TfrmAnalizaSob.sqlAnalizaCalcFields(DataSet: TDataSet);
begin
  if sqlAnalizaSTORITEV_ID.AsInteger <> 0 then
    sqlAnalizaNazivStoritve.AsString := NazivStoritve(bivanje, sqlAnalizaSTORITEV_ID.AsInteger);


  sqlAnalizaZnesek.AsFloat := sqlAnalizaNOCITEV.AsFloat * sqlAnalizaCENA.AsFloat;

  sqlAnalizaZased_sobe.AsFloat := sqlAnalizaDNI.AsInteger * 100 / St_dni;
  sqlAnalizaZased_lezi.AsFloat := sqlAnalizaNOCITEV.AsInteger * 100 / (St_dni*sqlAnalizaKAPACITETA_L.AsInteger);
end;

procedure TfrmAnalizaSob.BitBtn1Click(Sender: TObject);
var
  ImeDat : string;
begin
  try

    if IzbiraPoti_prm then begin
      if dmObracun.PodajImeExcel(PotGosti_prm, 'ANALIZA_NOC_SOBE', ImeDat) then begin
        SaveToAscii(sqlAnaliza,ImeDat,true,true);
        SplosnoSporocilo('Postopek je zakljuèen');
      end;
    end
    else begin
      SaveToAscii(sqlAnaliza,PotGosti_prm+'ANALIZA_NOC_SOBE.CSV',true,true);
      SplosnoSporocilo('Postopek je zakljuèen');
    end;

  except
  end;
end;

end.
