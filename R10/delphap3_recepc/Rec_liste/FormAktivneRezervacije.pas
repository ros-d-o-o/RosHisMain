unit FormAktivneRezervacije;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, Data.DB;

type
  TfrmAktivneRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    grdRezervac: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    EditObrat: TEdit;
    EditDatumOd: TMaskEdit;
    EditDatumDo: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajAktivneRezervacije;
  end;

var
  frmAktivneRezervacije: TfrmAktivneRezervacije;

implementation

uses DataListe, FormQR_aktivneRezrevacije, OdjavaGlob, Global_params, UnitKonvertSQL, FormStylesRcp;

{$R *.DFM}

procedure TfrmAktivneRezervacije.ObdelajAktivneRezervacije;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    //ActiveControl := EditDatumOd;

    PostaviPregled(Self);

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

  end;
end;

procedure TfrmAktivneRezervacije.PostaviPregled(Sender: TObject);
begin
  with dmListe do begin
    sqlAktivRez.Close;
    sqlAktivRez.paramByName('Obrat').AsInteger := TekociObrat;
    sqlAktivRez.paramByName('OdDatuma').AsDateTime := DatumOd;
    sqlAktivRez.paramByName('DoDatuma').AsDateTime := DatumDo;
    sqlAktivRez.Prepare;
    sqlAktivRez.Open;

  end;
end;

procedure TfrmAktivneRezervacije.EditDatumOdExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmAktivneRezervacije.EditDatumDoExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    PostaviPregled(Self);
  end;
end;

procedure TfrmAktivneRezervacije.btnTiskajClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then}
    try
      if frmQR_aktivneRezervacije = nil then begin
        frmQR_aktivneRezervacije:=TfrmQR_aktivneRezervacije.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_aktivneRezervacije');
        Prevedi_formo(16, frmQR_aktivneRezervacije);
      end;

      TiskajAktivneRezervacije;
    finally
      frmQR_aktivneRezervacije.Free;
      frmQR_aktivneRezervacije:=Nil;
    end;
end;

procedure TfrmAktivneRezervacije.FormShow(Sender: TObject);
begin
    EditDatumOd.SetFocus;
end;

end.
