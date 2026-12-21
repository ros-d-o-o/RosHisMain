unit FormDinamika_noc;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Db, ExtCtrls, DBCGrids, StdCtrls, Mask, DBCtrls,
  //mxstore, mxDB, mxtables, mxpivsrc, mxgrid, mxcommon, mxarrays,
  ComCtrls, Buttons,
  Grids, wwdblook, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmDinamika_noc = class(TForm)
    pnlGlava: TPanel;
    sqlStat_rezerv: TFDQuery;
    StatusBar1: TStatusBar;
    Label2: TLabel;
    EditObrat: TEdit;
    Label4: TLabel;
    EditDatumOd: TMaskEdit;
    Label5: TLabel;
    EditDatumDo: TMaskEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    btnTiskaj_S: TBitBtn;
    btnPrikaz: TBitBtn;
    sqlStat_10: TFDQuery;
    StringField1: TStringField;
    StringField2: TStringField;
    StringField3: TStringField;
    StringField4: TStringField;
    DateTimeField1: TDateTimeField;
    FloatField1: TFloatField;
    FloatField2: TFloatField;
    StringField5: TStringField;
    StringField6: TStringField;
    sqlStat_rezervPARTNER_ID: TFloatField;
    sqlStat_rezervNAZIV: TStringField;
    sqlStat_rezervMESEC: TStringField;
    sqlStat_rezervNOCITEV: TFloatField;
    sqlStat_rezervTEDEN: TStringField;
    cbVsiObrati: TCheckBox;
    {
    DecisionGrid1: TDecisionGrid;
    DecisionPivot1: TDecisionPivot;
    dcStat_rezerv: TDecisionCube;
    dsStat_rezerv: TDecisionSource;
    }
    cbDrzava: TCheckBox;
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
    cmbDrzava: TwwDBLookupCombo;
    Label3: TLabel;
    edOdKred: TEdit;
    NazivOdKred: TEdit;
    Label8: TLabel;
    edLet: TEdit;
    udLet: TUpDown;
    Label6: TLabel;
    cbSkupaj: TCheckBox;
    Panel4: TPanel;
    procedure EditDatumOdExit(Sender: TObject);
    procedure EditDatumDoExit(Sender: TObject);
    procedure DecisionGrid1Enter(Sender: TObject);
    procedure dsStat_rezervLayoutChange(Sender: TObject);
    procedure btnPrikazClick(Sender: TObject);
    {
    procedure DecisionGrid1DecisionDrawCell(Sender: TObject; Col,
      Row: Integer; var Value: String; var aFont: TFont;
      var aColor: TColor; AState: TGridDrawState;
      FDrawState: TDecisionDrawState);
    }
    procedure cbVsiObratiClick(Sender: TObject);
    procedure cbDrzavaClick(Sender: TObject);
    procedure cmbDrzavaChange(Sender: TObject);
    procedure edOdKredKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure udLetClick(Sender: TObject; Button: TUDBtnType);
    procedure edLetEnter(Sender: TObject);
  private
    { Private declarations }
    OdKreditor, Drzava : LongInt;
    procedure PostaviPregled;
  public
    { Public declarations }
    procedure ObdelajDinamikoNocitev;
  end;

var
  frmDinamika_noc: TfrmDinamika_noc;

implementation

uses
  DataObracun, UnitKonvertSQL, Global_params, UnitListeREC, FormStylesRcp;

{$R *.DFM}

procedure TfrmDinamika_noc.ObdelajDinamikoNocitev;
var
  Year, Month, Day: Word;
begin
  with dmObracun do begin
    if VecObratov_prm then begin
      cbVsiObrati.Visible := true;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
//      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      cbVsiObrati.Visible := false;
      cbVsiObrati.Checked := false;
      EditObrat.Text := NazivObrata(TekociObrat);
    end;

    DecodeDate(Date, Year, Month, Day);
    DatumOd := EncodeDate(Year, 1, 1);
    DatumDo := EncodeDate(Year, 12, 31);

    EditDatumOd.Text := DateToStr(DatumOd);
    EditDatumDo.Text := DateToStr(DatumDo);

    sqlDrzava.Open;

    OdKreditor := 0;
    edOdKred.Text := '';
    NazivOdKred.Text := '';

    cbSkupaj.Checked := Recepcija_prm = 'BLED_GHT';

    //ActiveControl := DecisionGrid1;


    {try
      PostaviPregled;
    except
    end;}

    ShowModal;

    if sqlStat_rezerv.Active = true then
      sqlStat_rezerv.Close;

    sqlDrzava.Close;
  end;
end;

procedure TfrmDinamika_noc.PostaviPregled;
var
  OdObrata, DoObrata, Drz : LongInt;
  Year, Month, Day: Word;
  D1_lani, D2_lani : TDateTime;
begin
  with dmObracun do begin

    if cbVsiObrati.Checked then begin
      OdObrata := Integer(SeznamObratov.Objects[0]);
      DoObrata := Integer(SeznamObratov.Objects[SeznamObratov.Count-1]);
    end
    else begin
      OdObrata := TekociObrat;
      DoObrata := TekociObrat;
    end;

    DecodeDate(DatumOd, Year, Month, Day);
    D1_lani := EncodeDate(Year-udLet.Position, 1, 1);
    D2_lani := EncodeDate(Year-1, 12, 31);

    if cbDrzava.Checked then
      Drz := Drzava
    else
      Drz := 0;

    sqlStat_rezerv.Close;

    if Oracle10_prm then
      sqlStat_rezerv.SQL.Text := sqlStat_10.SQL.Text;


    sqlStat_rezerv.paramByName('ObratOd').AsInteger:=OdObrata;
    sqlStat_rezerv.paramByName('ObratDo').AsInteger:=DoObrata;
    sqlStat_rezerv.paramByName('DatOd').AsDateTime:=DatumOd;
    sqlStat_rezerv.paramByName('DatDo').AsDateTime:=DatumDo;
    sqlStat_rezerv.paramByName('DatOd_1').AsDateTime:=D1_lani;
    sqlStat_rezerv.paramByName('DatDo_1').AsDateTime:=D2_lani;
    sqlStat_rezerv.paramByName('Drz').AsInteger:=Drz;
    sqlStat_rezerv.paramByName('Part').AsInteger:=OdKreditor;
    if cbSkupaj.Checked then
      sqlStat_rezerv.paramByName('sk').AsString:=' '
    else
      sqlStat_rezerv.paramByName('sk').AsString:='';

    sqlStat_rezerv.Prepare;
    sqlStat_rezerv.Open;
    {
    DecisionGrid1.Dimensions.Items[2].Subtotals := true;

    TStringGrid(DecisionGrid1).ColWidths[0] := 220;
    TStringGrid(DecisionGrid1).ColWidths[1] := 120;
    }
  end;
end;

procedure TfrmDinamika_noc.dsStat_rezervLayoutChange(Sender: TObject);
var
  I,K : integer;
begin
  K := 0;
  {
  if dsStat_rezerv.GetState(0) = dmOpen then //Inc(K);
    TStringGrid(DecisionGrid1).ColWidths[0] := 220;
  if dsStat_rezerv.GetState(1) = dmOpen then //Inc(K);
    TStringGrid(DecisionGrid1).ColWidths[1] := 120;
  }
//  for I:=1 to K do
//    TStringGrid(DecisionGrid1).ColWidths[I-1] := 150;
end;

procedure TfrmDinamika_noc.EditDatumOdExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmDinamika_noc.EditDatumDoExit(Sender: TObject);
begin
  with dmObracun do begin
    DatumDo := Int(StrToDate(EditDatumDo.Text));
    {PostaviPregled;}
  end;
end;

procedure TfrmDinamika_noc.DecisionGrid1Enter(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmDinamika_noc.btnPrikazClick(Sender: TObject);
begin
  PostaviPregled;
end;
{
procedure TfrmDinamika_noc.DecisionGrid1DecisionDrawCell(Sender: TObject;
  Col, Row: Integer; var Value: String; var aFont: TFont;
  var aColor: TColor; AState: TGridDrawState;
  FDrawState: TDecisionDrawState);

  procedure DolociBarve;
  var
    Oznaka : string;
    Ind : integer;
    ValueArray: TSmallIntArray;
  begin
    ValueArray := TSmallIntArray.Create(0,0);
    if dsStat_rezerv.GetValueArray(Col,Row,ValueArray) then begin

      Ind := ValueArray.Items[1];
      ValueArray.Free;

      if Ind<0 then
        Exit;

      Oznaka := dsStat_rezerv.GetMemberAsVariant(1,Ind);

      if Length(Oznaka) = 5 then
        aColor := $00AEA41E
      else if (copy(Oznaka,6,6) = 'Skupaj') OR (copy(Oznaka,7,6) = 'Skupaj') then
        aColor := clTeal
      else
        aColor := $00EBBF9C;

    end;
  end;

begin
  try
    if (dsData in FDrawState) then //AND (not (dsSum in FDrawState)) then
      DolociBarve;

  except
  end;
end;
}

procedure TfrmDinamika_noc.cbVsiObratiClick(Sender: TObject);
begin
  with dmObracun do
    if cbVsiObrati.Checked then begin
      EditObrat.Text := NazivObrata(OceObrat);
    end
    else begin
      EditObrat.Text := NazivObrata(TekociObrat);
    end;
end;

procedure TfrmDinamika_noc.cbDrzavaClick(Sender: TObject);
begin
  if cbDrzava.Checked then begin
    cmbDrzava.Visible := true;
    ActiveControl := cmbDrzava;
  end
  else begin
    cmbDrzava.Visible := false;
  end;
end;

procedure TfrmDinamika_noc.cmbDrzavaChange(Sender: TObject);
begin
  Drzava := sqlDrzavaDRZAVA_ID.AsInteger;
end;

procedure TfrmDinamika_noc.edOdKredKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmDinamika_noc.udLetClick(Sender: TObject; Button: TUDBtnType);
begin
  ActiveControl := edLet;
end;

procedure TfrmDinamika_noc.edLetEnter(Sender: TObject);
begin
  edLet.SelectAll;
end;

end.
