unit FormIztrzek;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, cxButtons;

type
  TfrmIztrzek = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    EditObrat: TEdit;
    EditDatumDo: TMaskEdit;
    EditUraOd: TMaskEdit;
    EditDatumOd: TMaskEdit;
    EditUraDo: TMaskEdit;
    pnlGumbi: TPanel;
    btnTiskaj: TButton;
    ScrollBox1: TScrollBox;
    SkupniZnesek: TMaskEdit;
    Label7: TLabel;
    Label8: TLabel;
    rgIztrzek: TRadioGroup;
    grdPlacila: TDBGrid;
    grdPlacila_rec: TDBGrid;
    btnTiskZbirnik: TButton;
    btnPlacStor: TButton;
    btnTiskajR: TButton;
    btnTiskajD: TButton;
    BitBtn1: TButton;
    Panel4: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    SqlIztrzek_rec_osn: TFDQuery;
    btnCancel: TButton;
    Button1: TButton;
    Button2: TButton;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    {procedure sgrdIztrzekGetAlignment(Sender: TObject; Col, Row: Longint;
      State: TGridDrawState; var Alignment: TAlignment);}
    procedure btnTiskajClick(Sender: TObject);
    procedure rgIztrzekExit(Sender: TObject);
    procedure btnTiskZbirnikClick(Sender: TObject);
    procedure btnPlacStorClick(Sender: TObject);
    procedure btnTiskajRClick(Sender: TObject);
    procedure btnTiskajDClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
    ID_oper : byte;
    function DolociDatumUroObracuna(ID : byte; Datum : TDateTime; var DanUra : TDateTime) : boolean;
  public
    { Public declarations }
    procedure ObdelajIztrzekRecepcije(ID : byte);
  end;

var
  frmIztrzek: TfrmIztrzek;

implementation

uses
  DataObracun, FormIzpisIztrzka, OdjavaGlob, FormQR_IztrzekReceptorjev, 
  FormQR_ZbirnikRac, FormQR_PlacaneStor, Global_params, UnitKonvertSQL, DataSQL, 
  AppGlob, UnitListeREC, StrFunc, FormStylesRcp, FormSixTrans;

{$R *.DFM}

function TfrmIztrzek.DolociDatumUroObracuna(ID : byte; Datum : TDateTime; var DanUra : TDateTime) : boolean;
begin
  Result := false;
  with dmObracun do begin
    dmSQL.Query('select DATUM_URA_OD, DATUM_URA_DO, DATUM from OBRACUN'+
                ' where OBRAT_ID='+IntToStr(TekociObrat)+
                  ' and DATUM='+FormatSQLDate(Datum), 'dbRecepc');

    if (not dmSQL.Prazno) AND
       (dmSQL.SQL.FieldByName('DATUM').AsDateTime=Datum) then begin
      Result := true;
      if ID=1 then
        DanUra := dmSQL.SQL.FieldByName('DATUM_URA_OD').AsDateTime
      else
        DanUra := dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime;
    end;
  end;
end;

procedure TfrmIztrzek.ObdelajIztrzekRecepcije(ID : byte);
var
  D1,T1,D2,T2 : TDateTime;
begin
  with dmObracun do begin
    ID_oper := ID;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObrati.Checked := VezaniObrati_prm;
    if cbVsiVezaniObrati.Checked then
      cbVsiVezaniObratiClick(Self);


    dmSQL.Query('select DATUM,DATUM_URA_OD,DATUM_URA_DO from OBRACUN '+
                'where OBRAT_ID = '+IntToStr(TekociObrat)+
                 ' and DATUM = (select Max(DATUM) from OBRACUN '+
                                'where OBRAT_ID='+IntToStr(TekociObrat)+')', 'dbRecepc');

    if (not dmSQL.Prazno) then begin
      D1 := Int(dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
      T1 := Frac(dmSQL.SQL.FieldByName('DATUM_URA_DO').AsDateTime);
    end
    else begin
      D1 := Date;
      T1 := EncodeTime(5,0,0,0);
    end;
    D2 := Date;
    T2 := Time + EncodeTime(0,1,0,0);
    EditDatumOd.Text := DateToStr(D1);
    EditUraOd.Text := TimeToStr(T1);
    EditDatumDo.Text := DateToStr(D2);
    EditUraDo.Text := TimeToStr(T2);


    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Int(D2) + Frac(T2);

    FormActivate(Self);

    rgIztrzek.ItemIndex := 0;
    grdPlacila.Visible := true;
    grdPlacila_rec.Visible := false;

    PostaviPregled(Self);

    ShowModal;

  end;
end;

procedure TfrmIztrzek.PostaviPregled(Sender: TObject);
var
  Row,CurTip : LongInt;
  CurZnesek,ZnesekSkup : Double;
  Stavek : string;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      SqlIztrzek.DisableControls;
      ZnesekSkup := 0;
      SqlIztrzek.First;
      while not SqlIztrzek.Eof do begin

        if SqlIztrzekTIP.AsInteger <> 1 then
          ZnesekSkup := ZnesekSkup + SqlIztrzekZNESEK.AsFloat;

        SqlIztrzek.Next;
      end;
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      SqlIztrzek.EnableControls;
    end;
  end;

  procedure DolociZnesekSkupaj_rec;
  begin
    with dmObracun do begin
      SqlIztrzek_rec.DisableControls;
      ZnesekSkup := 0;
      SqlIztrzek_rec.First;
      while not SqlIztrzek_rec.Eof do begin

        ZnesekSkup := ZnesekSkup + SqlIztrzek_recZNESEK.AsFloat;

        SqlIztrzek_rec.Next;
      end;
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      SqlIztrzek_rec.EnableControls;
    end;
  end;

  function FilterPlacil_Str : string;
  begin
    Result := '';

    if OmejitevPlacilIztrzek_prm AND (OmejitevPlacil_prm <> '') then
      Result := ' RACUNI_PLACILA.TIP_PLACILO_ID in (' + OmejitevPlacil_prm + ') AND ';
  end;

  function OmejitevPlacilBD_str : string;
  begin
    if OmejitevPlacilBD_prm <> '' then
      Result := ' and (P.TIP <> 1 OR (P.TIP=1 and P.TIP_PLACILO_ID not in ('+OmejitevPlacilBD_prm+') )) '
    else
      Result := '';
  end;

begin
  with dmObracun do begin
    ZnesekSkup := 0;
    SkupniZnesek.Text := FormatFloat('###,###,##0.00',0);


    if rgIztrzek.ItemIndex = 0 then begin
      grdPlacila.Visible := true;
      grdPlacila_rec.Visible := false;
    end
    else begin
      grdPlacila.Visible := false;
      grdPlacila_rec.Visible := true;
    end;


    SqlIztrzek.Close;
    SqlIztrzek_rec.Close;

    if rgIztrzek.ItemIndex = 0 then begin
      if (Recepcija_prm<>'KRKA_ZDR'){not MsSQL} then begin

        SqlIztrzek.SQL.Clear;
        Stavek := KonvertSQL.Prevedi_SQL(
              'select P.TIP, P.TIP*10+P.ZAVEZ as ZAVEZANEC, '+
              '       P.TIP_PLACILO_ID, P.TIP_PLACILO, '+
              '       sum(P.ZNESEK) as ZNESEK, VALUTA.OZNAKA '+
              'from ( '+
              'SELECT decode(PLACILO.ZAVEZANEC, 2, 0, PLACILO.ZAVEZANEC) AS ZAVEZ, '+
              '       case when coalesce(RACUNI_PLACILA.PREJEMEK,0) = 1 then '+
              '                  case when RACUNI_PLACILA.RACUN_ID=0 or RACUNI_PLACILA.DATUM_PLAC > :DatumDo then 1.0 '+
              '                       when RACUNI_PLACILA.DATUM_UPDATE < :DatumOd then 2.0 '+
              '                       else 3.0 end '+
              '            else 0.0 end AS TIP, '+
              '       RACUNI_PLACILA.TIP_PLACILO_ID, PLACILO.TIP_PLACILO, '+
              '       RACUNI_PLACILA.ZNESEK, RACUNI_PLACILA.VALUTA_ID '+
              'FROM RACUNI_PLACILA, PLACILO '+
              'WHERE RACUNI_PLACILA.TIP_PLACILO_ID = PLACILO.TIP_PLACILO_ID AND '+ FilterPlacil_Str +
              '      RACUNI_PLACILA.OBRAT_ID :VezaniObrazi_replace AND ' +
              '      ((RACUNI_PLACILA.DATUM_PLAC >= :DatumOd AND '+
              '        RACUNI_PLACILA.DATUM_PLAC <= :DatumDo) OR '+
              '       (nvl(RACUNI_PLACILA.PREJEMEK,0)=1 AND RACUNI_PLACILA.DATUM_UPDATE >= :DatumOd AND '+
              '                                             RACUNI_PLACILA.DATUM_UPDATE <= :DatumDo)) AND '+
              '      RACUNI_PLACILA.STATUS <> 0 AND '+
              '      RACUNI_PLACILA.STATUS <> 3 AND '+
              '      PLACILO.ZAVEZANEC < 9 '+
              ') P, VALUTA '+
              'where decode(P.TIP, 0, '+IntToStr(VodilnaValuta_prm)+', P.VALUTA_ID) = VALUTA.VALUTA_ID '+ OmejitevPlacilBD_str +
              'group by P.TIP, P.ZAVEZ, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA '+
              'order by ZAVEZANEC, P.TIP_PLACILO_ID, P.TIP_PLACILO, VALUTA.OZNAKA');

        Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);

        SqlIztrzek.SQL.Add(Stavek);
        SqlIztrzek.ParamByName('Obrat').AsInteger := TekociObrat;
        SqlIztrzek.ParamByName('DatumOd').AsDateTime := DatumOd;
        SqlIztrzek.ParamByName('DatumDo').AsDateTime:= DatumDo;

      end
      else begin
        SqlIztrzek.ParamByName('Obrat').AsInteger := TekociObrat;
        SqlIztrzek.ParamByName('DatumOd').AsDateTime := DatumOd;
        SqlIztrzek.ParamByName('DatumDo').AsDateTime:= DatumDo;
        {SqlIztrzek.SQL.Add(Stavek);}
      end;

      SqlIztrzek.Open;

      DolociZnesekSkupaj;
    end
    else begin
      {SqlIztrzek_rec.SQL.Clear;}
      Stavek := SqlIztrzek_rec_osn.SQL.Text;
      Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
      SqlIztrzek_rec.SQL.Text := Stavek;
      SqlIztrzek_rec.ParamByName('Obrat').AsInteger := TekociObrat;
      SqlIztrzek_rec.ParamByName('DatumOd').AsDateTime := DatumOd;
      SqlIztrzek_rec.ParamByName('DatumDo').AsDateTime:= DatumDo;
      {SqlIztrzek_rec.SQL.Add(Stavek);}
      SqlIztrzek_rec.Open;

      DolociZnesekSkupaj_rec;
    end;


    SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);

  end;
end;

procedure TfrmIztrzek.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmIztrzek.EditDatumOdExit(Sender: TObject);
var
  DanUra : TDateTime;
begin
  with dmObracun do begin
    if EditDatumOd.Modified AND (ID_oper=1) AND
       DolociDatumUroObracuna(1, Int(StrToDate(EditDatumOd.Text)), DanUra) then begin

      EditDatumOd.Text := DateToStr(Int(DanUra));
      EditUraOd.Text := TimeToStr(Frac(DanUra));
    end;

    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmIztrzek.EditDatumDoExit(Sender: TObject);
var
  DanUra : TDateTime;
begin
  with dmObracun do begin
    if EditDatumDo.Modified AND (ID_oper=1) AND
       DolociDatumUroObracuna(2, Int(StrToDate(EditDatumDo.Text)), DanUra) then begin

      EditDatumDo.Text := DateToStr(Int(DanUra));
      EditUraDo.Text := TimeToStr(Frac(DanUra));
    end;

    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

  PostaviPregled(Self);
end;



procedure TfrmIztrzek.FormActivate(Sender: TObject);
begin
 { sgrdIztrzek.ColWidths[0] := 10;
  sgrdIztrzek.ColWidths[1] := 180;
  sgrdIztrzek.ColWidths[2] := 102;
  sgrdIztrzek.Cells[1,0] := 'Vrsta plaèila';
  sgrdIztrzek.Cells[2,0] := 'Znesek';
  sgrdIztrzek.RowCount := 2;
  sgrdIztrzek.Cells[1,1] := '';
  sgrdIztrzek.Cells[2,1] := '';  }
end;

{procedure TfrmIztrzek.sgrdIztrzekGetAlignment(Sender: TObject; Col,
  Row: Longint; State: TGridDrawState; var Alignment: TAlignment);
begin
  if (Row > 0) AND (Col = 2) then
    Alignment := taRightJustify
  else
    Alignment := taLeftJustify;
end;}

procedure TfrmIztrzek.btnTiskajClick(Sender: TObject);

  procedure IzpisIztrzka;
  begin
    try
      if QRIztrzek = nil then begin
        QRIztrzek:=TQRIztrzek.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRIztrzek');
        Prevedi_formo(19, QRIztrzek);
      end;

      with QRIztrzek do begin
        try
          ID_izpisa := 1;
          {if Recepcija_prm = 'DOBRNA' then
            QuickReport.Print
          else}
            QuickReport.Preview;

        except
          QuickReport.QRPrinter.Free;
          QuickReport.QRPrinter := nil;
        end;
      end;
    finally
      QRIztrzek.Free;
      QRIztrzek:=Nil;
    end;
  end;

  procedure IzpisPlacanihStoritev;
  begin
    try
      if QRPlacaneStor = nil then begin
        QRPlacaneStor:=TQRPlacaneStor.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
        Prevedi_formo(19, QRPlacaneStor);
      end;

      ObdelajPlacaneStoritve(1,1,true,false, cbVsiVezaniObrati.Checked);
    finally
      QRPlacaneStor.Free;
      QRPlacaneStor:=Nil;
    end;
  end;

begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    if rgIztrzek.ItemIndex = 0 then begin
      {if Recepcija_prm = 'DOBRNA' then begin
        if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin
          IzpisIztrzka;

          if SporociloPotrdi('Izpis poroèila plaèanih storitev na tiskalnik?') then
            IzpisPlacanihStoritev;
        end;
      end
      else}
        IzpisIztrzka;

    end
    else begin
      try
        if QRIztrzekReceprotjev = nil then begin
          QRIztrzekReceprotjev:=TQRIztrzekReceprotjev.create(self);
          KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRIztrzekReceprotjev');
          Prevedi_formo(19, QRIztrzekReceprotjev);
        end;

        TiskajIztrzekReceptorjev;
      finally
        QRIztrzekReceprotjev.Free;
        QRIztrzekReceprotjev:=Nil;
      end;
    end;
end;

procedure TfrmIztrzek.btnTiskajRClick(Sender: TObject);
begin
  try
    if QRIztrzek = nil then begin
      QRIztrzek:=TQRIztrzek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRIztrzek');
      Prevedi_formo(19, QRIztrzek);
    end;

    with QRIztrzek do begin
      try
        ID_izpisa := 2;
        QuickReport.Preview;

      except
        QuickReport.QRPrinter.Free;
        QuickReport.QRPrinter := nil;
      end;
    end;
  finally
    QRIztrzek.Free;
    QRIztrzek:=Nil;
  end;
end;

procedure TfrmIztrzek.btnTiskajDClick(Sender: TObject);
begin
  try
    if QRIztrzek = nil then begin
      QRIztrzek:=TQRIztrzek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRIztrzek');
      Prevedi_formo(19, QRIztrzek);
    end;

    with QRIztrzek do begin
      try
        ID_izpisa := 3;
        QuickReport.Preview;

      except
        QuickReport.QRPrinter.Free;
        QuickReport.QRPrinter := nil;
      end;
    end;
  finally
    QRIztrzek.Free;
    QRIztrzek:=Nil;
  end;
end;

procedure TfrmIztrzek.rgIztrzekExit(Sender: TObject);
begin
  PostaviPregled(Self);
end;

procedure TfrmIztrzek.btnTiskZbirnikClick(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if frmQR_ZbirnikRac = nil then begin
        frmQR_ZbirnikRac:=TfrmQR_ZbirnikRac.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_ZbirnikRac');
        Prevedi_formo(19, frmQR_ZbirnikRac);
      end;

      TiskajZbirnikRacunov(2);
    finally
      frmQR_ZbirnikRac.Free;
      frmQR_ZbirnikRac:=Nil;
    end;
end;

procedure TfrmIztrzek.Button1Click(Sender: TObject);
begin
  if SporociloPotrdi('Zakljuèek obraèuna in odjava na SixPay sistemu?') then begin
//  if SporociloPotrdi('Potrdi izpis zakljuèka in odjava na SixPay sistemu?') then begin

    if frmSixTrans=nil then
      Application.CreateForm(TfrmSixTrans, frmSixTrans);

    frmSixTrans.btnZakljuciClick(Sender);

  end;
end;

procedure TfrmIztrzek.Button2Click(Sender: TObject);
begin
  if SporociloPotrdi('Zakljuèek obraèuna na SixPay sistemu?') then begin
//  if SporociloPotrdi('Potrdi izpis zakljuèka na SixPay sistemu?') then begin


    if frmSixTrans=nil then
      Application.CreateForm(TfrmSixTrans, frmSixTrans);

    frmSixTrans.btnSaldoClick(frmSixTrans);

  end;
end;

procedure TfrmIztrzek.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(dmObracun.TekociObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmIztrzek.btnPlacStorClick(Sender: TObject);
begin
  {if SporociloPotrdi('Izpis poroèila plaèanih storitev na tiskalnik?') then}
    try
      if QRPlacaneStor = nil then begin
        QRPlacaneStor:=TQRPlacaneStor.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
        Prevedi_formo(19, QRPlacaneStor);
      end;

      ObdelajPlacaneStoritve(1,1,false,false, cbVsiVezaniObrati.Checked);
    finally
      QRPlacaneStor.Free;
      QRPlacaneStor:=Nil;
    end;
end;

procedure TfrmIztrzek.BitBtn1Click(Sender: TObject);
begin
  if SporociloPotrdi('Izpis poroèila na tiskalnik?') then
    try
      if frmQR_ZbirnikRac = nil then begin
        frmQR_ZbirnikRac:=TfrmQR_ZbirnikRac.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_ZbirnikRac');
        Prevedi_formo(19, frmQR_ZbirnikRac);
      end;

      TiskajZbirnikRacunov(1);
    finally
      frmQR_ZbirnikRac.Free;
      frmQR_ZbirnikRac:=Nil;
    end;
end;

procedure TfrmIztrzek.FormShow(Sender: TObject);
begin
  Button1.Visible := False; //Obdelaj_SixPay_prm;
  Button2.Visible := Obdelaj_SixPay_prm;

  EditDatumOd.SetFocus;
end;

end.
