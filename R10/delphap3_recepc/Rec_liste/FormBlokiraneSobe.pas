unit FormBlokiraneSobe;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmBlokiraneSobe = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    grdBlokirane: TwwDBGrid;
    dsBlokirane: TwwDataSource;
    sqlBlokirane: TFDQuery;
    sqlBlokiranePROSTOR_ID: TFloatField;
    sqlBlokiraneDATUM_ZAC: TDateTimeField;
    sqlBlokiraneDATUM_KON: TDateTimeField;
    sqlBlokiraneNAZIV_DOL: TStringField;
    sqlBlokiraneNAZIV_SOB: TStringField;
    sqlBlokiraneREZERVACIJA_ID: TFloatField;
    sqlBlokiraneImeGosta: TStringField;
    sqlBlokiraneOPOMBA: TStringField;
    sqlBlokiraneOpis: TStringField;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure sqlBlokiraneCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajBlokiraneSobe;
  end;

var
  frmBlokiraneSobe: TfrmBlokiraneSobe;

implementation

uses
  DataListe, OdjavaGlob, UnitKonvertSQL, DataSQL, Global_params, AppGlob, 
  FormQR_BlokiraneSobe, UnitPrevod, FormStylesRcp;

{$R *.DFM}

procedure TfrmBlokiraneSobe.ObdelajBlokiraneSobe;
begin
  with dmListe do begin
    EditObrat.Text := NazivObrata(TekociObrat);


    PostaviPregled(Self);

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

//    sqlBlokirane.Close;
  end;
end;

procedure TfrmBlokiraneSobe.PostaviPregled(Sender: TObject);

begin
  with dmListe do begin
    sqlBlokirane.Close;
    sqlBlokirane.paramByName('Obrat').AsInteger:=TekociObrat;
    sqlBlokirane.paramByName('Danes').AsDateTime:=Date;
    sqlBlokirane.Open;
  end;
end;

procedure TfrmBlokiraneSobe.btnTiskajClick(Sender: TObject);
begin
    try
      if QRBlokiraneSobe = nil then begin
        QRBlokiraneSobe:=TQRBlokiraneSobe.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRBlokiraneSobe');
        Prevedi_formo(16, QRBlokiraneSobe);
      end;

      TiskajBlokiraneSobe;
    finally
      QRBlokiraneSobe.Free;
      QRBlokiraneSobe:=Nil;
    end;
end;

procedure TfrmBlokiraneSobe.FormShow(Sender: TObject);
begin
    grdBlokirane.SetFocus;

end;

procedure TfrmBlokiraneSobe.sqlBlokiraneCalcFields(DataSet: TDataSet);
begin
  if Trim(sqlBlokiraneNAZIV_sob.AsString) = '' then
    sqlBlokirane['ImeGosta'] := sqlBlokiraneNAZIV_dol.AsString
  else
    sqlBlokirane['ImeGosta'] := sqlBlokiraneNAZIV_sob.AsString;

  if sqlBlokiraneREZERVACIJA_ID.AsInteger = -1 then
    sqlBlokirane['Opis'] := PrevedenTekst('Premestitev')
  else if sqlBlokiraneREZERVACIJA_ID.AsInteger = -2 then
    sqlBlokirane['Opis'] := PrevedenTekst('Blokirana')
  else
    sqlBlokirane['Opis'] := PrevedenTekst('Rezervacija ')+IntToStr(sqlBlokiraneREZERVACIJA_ID.AsInteger);
end;

end.
