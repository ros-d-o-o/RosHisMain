unit FormOdhodi;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmOdhodi = class(TForm)
    StatusBar1: TStatusBar;
    grdOdhodi: TDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    EditObrat: TEdit;
    Label3: TLabel;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    EditDatum: TMaskEdit;
    btnTiskaj: TBitBtn;
    Label14: TLabel;
    rgPrikaz: TRadioGroup;
    Label16: TLabel;
    rgOblika: TRadioGroup;
    pnlSkupaj: TPanel;
    Label7: TLabel;
    Label10: TLabel;
    Label15: TLabel;
    SkupajGostov: TEdit;
    SkupajPosam: TEdit;
    SkupajSob: TEdit;
    Panel4: TPanel;
    cbVsiVezaniObrati: TCheckBox;
    lblVezaniObrati: TLabel;
    sqlSO_osn: TFDQuery;
    procedure PostaviPregled(Sender: TObject);
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure cbVsiVezaniObratiClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure ObdelajListoOdhodov;
  end;

var
  frmOdhodi: TfrmOdhodi;

implementation

uses DataListe, OdjavaGlob, FormQR_Odhodi, Global_params, UnitKonvertSQL,
  UnitListeREC, StrFunc, FormStylesRcp;

{$R *.DFM}

procedure TfrmOdhodi.ObdelajListoOdhodov;
begin
  with dmListe do begin
    SeznamPoTipih := TStringList.Create;
    SeznamPoTipih.Clear;

    EditObrat.Text := NazivObrata(TekociObrat);

    cbVsiVezaniObrati.Visible := VezaniObrati_prm;
    lblVezaniObrati.Visible := VezaniObrati_prm;
    cbVsiVezaniObratiClick(Self);

    DatumDo := Date;
    EditDatum.Text := DateToStr(DatumDo);
    rgPrikaz.ItemIndex := 0;
    rgOblika.ItemIndex := 0;
    //ActiveControl := EditDatum;

    {tblPrijave.IndexFieldNames := 'OBRAT_ID;DAT_ODH';
    tblPrijave.Refresh;}

    PostaviPregled(Self);

//  if not btnCancel.Enabled then
//     Show
//   else
     ShowModal;

    {tblPrijave.CancelRange;}
    tblSQL_Odhodi.Close;

    SeznamPoTipih.Free;
  end;
end;

procedure TfrmOdhodi.PostaviPregled(Sender: TObject);
var
  Tip : LongInt;
{
var
  MyList: TStringList;
begin
  MyList := TStringList.Create;
  MyList.Add('Plants');
  MyList.Add('Animals');
  MyList.Add('Minerals');
  MyList.Sorted := True;
  ListBox1.Items.AddStrings(MyList);
  MyList.Free;
MyList.Find('Flowers', Index)
}
  procedure DolociSkupajZneske;
  var
    Index,S,G : Integer;
    SkupGostov,SkupSob,CurSoba : Integer;
    SkupPosam : Double;
  begin
    with dmListe do begin
      tblSQL_Odhodi.DisableControls;

      SeznamPoTipih.Clear;
      SeznamPoTipih.Sorted := True;

      SkupGostov := 0;
      SkupSob := 0;
      SkupPosam := 0;
      CurSoba := 0;

      tblSQL_Odhodi.First;
      while not tblSQL_Odhodi.Eof do begin

        if SeznamPoTipih.Find(tblSQL_OdhodiTIP_PROSTOR_ID.AsString, Index) then begin
          S := Integer(SeznamPoTipih.Objects[Index]) div 1000;
          G := Integer(SeznamPoTipih.Objects[Index]) mod 1000;
          SeznamPoTipih.Delete(Index);

          if CurSoba<>tblSQL_OdhodiPROSTOR_ID.AsInteger then
            Inc(S);
          Inc(G);
          SeznamPoTipih.AddObject(tblSQL_OdhodiTIP_PROSTOR_ID.AsString,
                                  Pointer(S*1000+G));
        end
        else
          SeznamPoTipih.AddObject(tblSQL_OdhodiTIP_PROSTOR_ID.AsString,
                                  Pointer(1001));

        Inc(SkupGostov);
        if CurSoba<>tblSQL_OdhodiPROSTOR_ID.AsInteger then begin
          CurSoba := tblSQL_OdhodiPROSTOR_ID.AsInteger;
          Inc(SkupSob);
        end;
        SkupPosam := SkupPosam + tblSQL_OdhodiZnes_posamicnih.AsFloat;

        tblSQL_Odhodi.Next;
      end;

      SkupajGostov.Text := FormatFloat('########0',SkupGostov);
      SkupajSob.Text := FormatFloat('########0',SkupSob);
      SkupajPosam.Text := FormatFloat('###,###,##0.00',SkupPosam);

      tblSQL_Odhodi.First;
      tblSQL_Odhodi.EnableControls;
    end;
  end;

var
  Stavek : string;
begin
  with dmListe do begin
   { tblPrijave.IndexFieldNames := 'OBRAT_ID;DAT_ODH';
    tblPrijave.SetRange([TekociObrat,DatumDo],[TekociObrat,DatumDo]); }

    case rgOblika.ItemIndex of
      1 : Tip := 1;
      2 : Tip := 0;
     else Tip := 2;
    end;


    tblSQL_Odhodi.Close;

    Stavek := sqlSO_osn.SQL.Text;
    tblSQL_Odhodi.SQL.Text := Replace(Stavek, ':VezaniObrazi_replace', NizVezanihObratov(cbVsiVezaniObrati.Checked), False);


    tblSQL_Odhodi.paramByName('Obrat').AsInteger:=TekociObrat;
    tblSQL_Odhodi.paramByName('Datum').AsDateTime:=DatumDo;
    if rgPrikaz.ItemIndex = 0 then
      tblSQL_Odhodi.paramByName('Stat').AsString:='N'
    else
      tblSQL_Odhodi.paramByName('Stat').AsString:='.';
    tblSQL_Odhodi.paramByName('Tip').AsInteger:=Tip;

    tblSQL_Odhodi.Open;

    DolociSkupajZneske;
  end;
end;

procedure TfrmOdhodi.cbVsiVezaniObratiClick(Sender: TObject);
begin
  if cbVsiVezaniObrati.Checked then
    lblVezaniObrati.Caption := SeznamVezanihObratov(dmListe.TekociObrat)
  else
    lblVezaniObrati.Caption := '';
  PostaviPregled(Self);
end;

procedure TfrmOdhodi.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumDo := Int(StrToDate(EditDatum.Text));

    if DatumDo = Date then
      rgPrikaz.ItemIndex := 0
    else
      rgPrikaz.ItemIndex := 1;

    {PostaviPregled(Self);}
  end;
end;

procedure TfrmOdhodi.btnTiskajClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then }
    try
      if QROdhodi = nil then begin
        QROdhodi:=TQROdhodi.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QROdhodi');
        Prevedi_formo(16, QROdhodi);
      end;

      TiskajListoOdhodov;
    finally
      QROdhodi.Free;
      QROdhodi:=Nil;
    end;
end;

end.
