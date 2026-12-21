unit FormIztrzekReceptor;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  MipsComp, DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmIztrzekReceptor = class(TForm)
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
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    ScrollBox1: TScrollBox;
    SkupniZnesek: TEdit;
    Label7: TLabel;
    Label8: TLabel;
    EditReceptor: TEdit;
    grdPlacila: TDBGrid;
    grdRacuni: TDBGrid;
    Label9: TLabel;
    Panel4: TPanel;
    SqlPlacila_osn: TFDQuery;
    SqlRacuni_osn: TFDQuery;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
  private
    { Private declarations }
    ZnesekSkup : Double;
  public
    { Public declarations }
    procedure ObdelajIztrzekReceptorja;
  end;

var
  frmIztrzekReceptor: TfrmIztrzekReceptor;

implementation

uses
  DataObracun, OdjavaGlob, FormQR_IztrReceptor, Global_params, UnitKonvertSQL,
  DataSQL, StrFunc, UnitListeREC, FormStylesRcp;

{$R *.DFM}

procedure TfrmIztrzekReceptor.ObdelajIztrzekReceptorja;
var
  D1,T1,D2,T2 : TDateTime;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    EditReceptor.Text := ImeTekoceOsebe;

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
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
    T2 := Time;
    EditDatumOd.Text := DateToStr(D1);
    EditUraOd.Text := TimeToStr(T1);
    EditDatumDo.Text := DateToStr(D2);
    EditUraDo.Text := TimeToStr(T2);


    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Int(D2) + Frac(T2);

    FormActivate(Self);

    PostaviPregled(Self);

    ShowModal;

  end;
end;

procedure TfrmIztrzekReceptor.PostaviPregled(Sender: TObject);
var
  Stavek : string;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      SqlPlacila.DisableControls;
      ZnesekSkup := 0;
      SqlPlacila.First;
      while not SqlPlacila.Eof do begin

        ZnesekSkup := ZnesekSkup + SqlPlacilaZNESEK.AsFloat;

        SqlPlacila.Next;
      end;
      SkupniZnesek.Text := FormatFloat('###,###,##0.00',ZnesekSkup);
      SqlPlacila.EnableControls;
    end;
  end;


begin
  with dmObracun do begin
    SqlPlacila.Close;

    Stavek := SqlPlacila_osn.SQL.Text;
    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
    SqlPlacila.SQL.Text := Stavek;

    SqlPlacila.ParamByName('Obrat').AsInteger := TekociObrat;
    SqlPlacila.ParamByName('Oseba').AsInteger := TekocaOseba;
    SqlPlacila.ParamByName('DatumOd').AsDateTime := DatumOd;
    SqlPlacila.ParamByName('DatumDo').AsDateTime:= DatumDo;
    SqlPlacila.Prepare;
    SqlPlacila.Open;

    DolociZnesekSkupaj;

    SqlRacuni.Close;

    Stavek := SqlRacuni_osn.SQL.Text;
    Stavek := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);
    SqlRacuni.SQL.Text := Stavek;

    SqlRacuni.ParamByName('Obrat').AsInteger := TekociObrat;
    SqlRacuni.ParamByName('Oseba').AsInteger := TekocaOseba;
    SqlRacuni.ParamByName('DatumOd').AsDateTime := DatumOd;
    SqlRacuni.ParamByName('DatumDo').AsDateTime:= DatumDo;
    SqlRacuni.Prepare;
    SqlRacuni.Open;

  end;
end;


procedure TfrmIztrzekReceptor.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(dmObracun.TekociObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmIztrzekReceptor.EditDatumExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

  PostaviPregled(Self);
end;

procedure TfrmIztrzekReceptor.FormActivate(Sender: TObject);
begin
  {sgrdIztrzek.ColWidths[0] := 10;
  sgrdIztrzek.ColWidths[1] := 180;
  sgrdIztrzek.ColWidths[2] := 102;
  sgrdIztrzek.Cells[1,0] := 'Vrsta plaèila';
  sgrdIztrzek.Cells[2,0] := 'Znesek';
  sgrdIztrzek.RowCount := 2;
  sgrdIztrzek.Cells[1,1] := '';
  sgrdIztrzek.Cells[2,1] := '';}
end;

procedure TfrmIztrzekReceptor.btnTiskajClick(Sender: TObject);
begin
  {if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    try
      if QRIztrzekReceptor = nil then begin
        QRIztrzekReceptor:=TQRIztrzekReceptor.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRIztrzekReceptor');
        Prevedi_formo(19, QRIztrzekReceptor);
      end;

      TiskajIztrzekReceptorja({sgrdIztrzek, }ZnesekSkup);
    finally
      QRIztrzekReceptor.Free;
      QRIztrzekReceptor:=Nil;
    end;
end;

procedure TfrmIztrzekReceptor.FormShow(Sender: TObject);
begin
  EditDatumOd.SetFocus;
end;

end.
