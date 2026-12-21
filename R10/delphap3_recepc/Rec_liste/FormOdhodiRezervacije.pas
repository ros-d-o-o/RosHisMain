unit FormOdhodiRezervacije;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, Db, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmOdhodiRezervacije = class(TForm)
    StatusBar1: TStatusBar;
    grdOdhodi: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    sqlOdh_OLIMJE: TFDQuery;
    sqlOdh_osn: TFDQuery;
    Label10: TLabel;
    rgOblika: TRadioGroup;
    cbPoTipih: TCheckBox;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure grdOdhodiEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajListoOdhodovPrekoRezervacij;
  end;

var
  frmOdhodiRezervacije: TfrmOdhodiRezervacije;

implementation

uses
  DataListe, OdjavaGlob, FormQR_OdhodiRezervacije, Global_params, 
  UnitKonvertSQL, FormStylesRcp;

{$R *.DFM}

procedure TfrmOdhodiRezervacije.ObdelajListoOdhodovPrekoRezervacij;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);
    DatumOd := Date;
    DatumDo := Date + 7;
    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);
    //ActiveControl := EditDatumOd;

    rgOblika.ItemIndex := 0;
    cbPoTipih.Checked := true;

    PostaviPregled(Self);

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    sqlOdhodi_rez.Close;
  end;
end;

procedure TfrmOdhodiRezervacije.PostaviPregled(Sender: TObject);
begin
  with dmListe do begin
    sqlOdhodi_rez.Close;

    if cbPoTipih.Checked then
      dmListe.sqlOdhodi_rez.SQL.Text :=
           'SELECT A.Odhod, A.Tip, A.Naziv, A.Oznaka, sum(A.Oseb) as Oseb, sum(A.Sob) as Sob '
    else
      dmListe.sqlOdhodi_rez.SQL.Text :=
           'SELECT A.Odhod, 0.0 as Tip, ''---                           '' as Naziv, A.Oznaka, sum(A.Oseb) as Oseb, sum(A.Sob) as Sob ';

    if Recepcija_prm = 'OLIMJE' then
      sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text + sqlOdh_OLIMJE.SQL.Text
    else
      sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text + sqlOdh_osn.SQL.Text;

    if cbPoTipih.Checked then begin
      sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text +
           ' group by A.Odhod, A.Tip, A.Naziv, A.Oznaka ';

      if rgOblika.ItemIndex = 0 then
        sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text +
           ' order by A.Odhod, A.Tip, A.Oznaka'
        else
        sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text +
           ' order by A.Odhod, A.Oznaka, A.Tip';
    end
    else
      sqlOdhodi_rez.SQL.Text := sqlOdhodi_rez.SQL.Text +
           ' group by A.Odhod, A.Oznaka '+
           ' order by A.Odhod, A.Oznaka';


    sqlOdhodi_rez.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlOdhodi_rez.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlOdhodi_rez.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlOdhodi_rez.paramByName('Danes').AsDateTime:=Date;
    sqlOdhodi_rez.Open;
  end;
end;

procedure TfrmOdhodiRezervacije.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text));
  end;
end;

procedure TfrmOdhodiRezervacije.btnTiskajClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then }
    try
      if QROdhodiRezervacije = nil then begin
        QROdhodiRezervacije:=TQROdhodiRezervacije.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QROdhodiRezervacije');
        Prevedi_formo(16, QROdhodiRezervacije);
      end;

      TiskajListoOdhodovRezervacij;
    finally
      QROdhodiRezervacije.Free;
      QROdhodiRezervacije:=Nil;
    end;
end;

procedure TfrmOdhodiRezervacije.grdOdhodiEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

end.
