unit FormStanjeGostov;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, DB, StdCtrls, Buttons, MipsComp, Mask, ExtCtrls, Grids, DBGrids, 
  ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStanjeGostov = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    SkupajNoci_1: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    SQL_SintGosti: TFDQuery;
    SQL_SintGostiOBRAT_ID: TFloatField;
    SQL_SintGostiKATEGORIJA_ID: TFloatField;
    SQL_SintGostiNAZIV: TStringField;
    //sgrdStanje: TAlignedStringGrid;
    SkupajNoci_2: TMaskEdit;
    SQL_SintGostiDATUM: TDateTimeField;
    SQL_SintGostiNOCITEV: TFloatField;
    sgrdStanje: TStringGrid;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
  private
    { Private declarations }
    ZnesekSkup_M,ZnesekSkup_D : LongInt;
  public
    { Public declarations }
    procedure ObdelajStanjeGostov;
  end;

var
  frmStanjeGostov: TfrmStanjeGostov;

implementation

uses
  DataObracun, FormQR_StanjeGostov, Global_params, UnitKonvertSQL, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmStanjeGostov.ObdelajStanjeGostov;
begin
  with dmObracun do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    SQL_SintGosti.Close;

    FormActivate(Self);

    ShowModal;

  end;
end;

procedure TfrmStanjeGostov.PostaviPregled(Sender: TObject);
var
  Row,CurKategor : LongInt;
  NazivKategor : string;
  Noci_M,Noci_D : LongInt;

  procedure IzpisiCurKategor;

  begin
    Inc(Row);
    sgrdStanje.RowCount := Row + 1;

    sgrdStanje.Cells[1,Row] := NazivKategor;
    sgrdStanje.Cells[2,Row] := IntToStr(Noci_D);
    sgrdStanje.Cells[3,Row] := IntToStr(Noci_M);
  end;

  procedure DolociZnesekSkupaj;
  begin
    with dmObracun do begin
      ZnesekSkup_M := 0;
      ZnesekSkup_D := 0;
      CurKategor := -1;
      NazivKategor := '';

      SQL_SintGosti.First;
      while not SQL_SintGosti.Eof do begin

        if (CurKategor <> SQL_SintGostiKATEGORIJA_ID.AsInteger) then begin
          if (CurKategor = -1) then begin
            CurKategor := SQL_SintGostiKATEGORIJA_ID.AsInteger;
            NazivKategor := SQL_SintGostiNAZIV.AsString;
          end
          else begin
            IzpisiCurKategor;
            CurKategor := SQL_SintGostiKATEGORIJA_ID.AsInteger;
            NazivKategor := SQL_SintGostiNAZIV.AsString;
          end;

          Noci_M := 0;
          Noci_D := 0;
        end;

        Noci_M := Noci_M + SQL_SintGostiNOCITEV.AsInteger;
        if DatumDo = SQL_SintGostiDATUM.AsDateTime then
          Noci_D := Noci_D + SQL_SintGostiNOCITEV.AsInteger;

        ZnesekSkup_M := ZnesekSkup_M + SQL_SintGostiNOCITEV.AsInteger;
        if DatumDo = SQL_SintGostiDATUM.AsDateTime then
          ZnesekSkup_D := ZnesekSkup_D + SQL_SintGostiNOCITEV.AsInteger;

        SQL_SintGosti.Next;
      end;

      if (CurKategor <> -1) then
        IzpisiCurKategor;

      SkupajNoci_1.Text := FormatFloat('########0',ZnesekSkup_D);
      SkupajNoci_2.Text := FormatFloat('########0',ZnesekSkup_M);
    end;
  end;

begin
  with dmObracun do begin
    Row := 0;
    sgrdStanje.RowCount := 2;
    sgrdStanje.Cells[1,1] := '';
    sgrdStanje.Cells[2,1] := '';
    sgrdStanje.Cells[3,1] := '';

    SkupajNoci_1.Text := IntToStr(0);
    SkupajNoci_2.Text := IntToStr(0);

    SQL_SintGosti.Close;
    SQL_SintGosti.paramByName('obrat').AsInteger:=TekociObrat;
    SQL_SintGosti.paramByName('DatOd').AsDateTime:=DatumOd;
    SQL_SintGosti.paramByName('DatDo').AsDateTime:=DatumDo;

    SQL_SintGosti.Open;


    DolociZnesekSkupaj;
    btnTiskaj.Enabled := true;
  end;
end;

procedure TfrmStanjeGostov.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmStanjeGostov.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmStanjeGostov.FormActivate(Sender: TObject);
begin
  sgrdStanje.ColWidths[0] := 10;
  sgrdStanje.ColWidths[1] := 250;
  sgrdStanje.ColWidths[2] := 110;
  sgrdStanje.ColWidths[3] := 110;
  sgrdStanje.Cells[1,0] := PrevedenTekst('Kategorija');
  sgrdStanje.Cells[2,0] := PrevedenTekst('Noèitve za dan');
  sgrdStanje.Cells[3,0] := PrevedenTekst('Noèitve za obdobje');

  sgrdStanje.RowCount := 2;
  sgrdStanje.Cells[1,1] := '';
  sgrdStanje.Cells[2,1] := '';
  sgrdStanje.Cells[3,1] := '';

  SkupajNoci_1.Text := IntToStr(0);
  SkupajNoci_2.Text := IntToStr(0);
  btnTiskaj.Enabled := false;
end;

procedure TfrmStanjeGostov.btnTiskajClick(Sender: TObject);
begin
  try
    if QRStanjeGostov = nil then begin
      QRStanjeGostov:=TQRStanjeGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRStanjeGostov');
      Prevedi_formo(19, QRStanjeGostov);
    end;

    TiskajStanjeGostov(sgrdStanje, ZnesekSkup_D,ZnesekSkup_M);
  finally
    QRStanjeGostov.Free;
    QRStanjeGostov:=Nil;
  end;
end;

end.
