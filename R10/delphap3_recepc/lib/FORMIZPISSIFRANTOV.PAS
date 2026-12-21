unit FormIzpisSifrantov;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, StdCtrls, DB, DBGrids, QuickRpt, Qrctrls, Grids, Wwdbigrd,
  Wwdbgrid;

type
  TfrmIzpisSifrantov = class(TForm)
    bndNaslovStrani: TQRBand;
    bndDetajl: TQRBand;
    qrIzpis: TQuickRep;
    qrCrta: TQRShape;
    qrsNaslov: TQRSysData;
    PageFooter: TQRBand;
    QRSysData1: TQRSysData;
    PageNumber: TQRSysData;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    FDataSet : TDataSet;
    FNaslov : string;
    FLevo : Integer;
    FPromptTop, FFieldTop : Integer;
    FFirstLeft, FFieldGap : Integer;
  protected
    procedure DodajLabelo(Levo:Integer;const Prompt:string;
                          FieldWidth:Integer;Algn:TAlignment);
    procedure DodajField(Levo:Integer;const FldName:string;
                         FieldWidth:Integer;Algn:TAlignment);
    procedure PripravaIzpisa;
  public
    { Public declarations }
    procedure Priprava(ds:TDataSet;const Nasl:string);
    procedure DodajStolpec(const FldName,Prompt:string;
                           FieldWidth:Integer;FAlgn,PAlgn:TAlignment);
    procedure PripravaIzGrida(Grid:TDBGrid;const Nasl:string);
    procedure PripravaIzwwGrida(Grid:TwwDBGrid;const Nasl:string);

    procedure Print;
    procedure Preview;
  end;

var
  frmIzpisSifrantov: TfrmIzpisSifrantov;

implementation

uses AppGlob, UnitPrevod;

{$R *.DFM}

procedure TfrmIzpisSifrantov.Priprava(ds:TDataSet;const Nasl:string);
begin
  FDataSet := ds;
  FNaslov := Nasl;
  qrIzpis.DataSet := ds;
  qrIzpis.ReportTitle := Nasl;
  FLevo := FFirstLeft;
end;

procedure TfrmIzpisSifrantov.DodajStolpec(const FldName,Prompt:string;
                           FieldWidth:Integer;FAlgn,PAlgn:TAlignment);
begin
  DodajLabelo(FLevo,Prompt,FieldWidth,PAlgn);
  DodajField(FLevo,FldName,FieldWidth,PAlgn{FAlgn});
  FLevo := FLevo+FieldWidth+FFieldGap;
end;

procedure TfrmIzpisSifrantov.DodajLabelo(Levo:Integer;const Prompt:string;
                                         FieldWidth:Integer;Algn:TAlignment);
var
  X : TQRLabel;
begin
  X := TQRLabel.Create(Self);
  with X do
    begin
      Parent  := bndNaslovStrani;
      Top     := FPromptTop;
      Left    := Levo;
      Width   := FieldWidth;
      Alignment := Algn;
      Caption := Prompt;
    end;
end;

procedure TfrmIzpisSifrantov.DodajField(Levo:Integer;const FldName:string;
                                        FieldWidth:Integer;Algn:TAlignment);
var
  X : TQRDBText;
begin
  X := TQRDBText.Create(Self);
  with X do
    begin
      Parent  := bndDetajl;
      DataSet := FDataSet;
      DataField  := FldName;
      Top     := FFieldTop;
      Left    := Levo;
      Alignment := Algn;
      Width   := FieldWidth;
    end;
end;

procedure TfrmIzpisSifrantov.FormCreate(Sender: TObject);
begin
  BindMultiLanguage(Self);
  FPromptTop := bndNaslovStrani.Height-30;
  FFieldTop  := 0;
  FFirstLeft := 0;//4;
  FFieldGap  := 0;//5{8};
end;

procedure TfrmIzpisSifrantov.PripravaIzGrida(Grid:TDBGrid;const Nasl:string);
var
  I : Integer;
begin
  Priprava(Grid.DataSource.DataSet,PrevedenTekst(Nasl));
  with Grid.Columns do
    for I:=0 to Count-1 do
      with Items[I] do
        if TField<>nil then
          DodajStolpec(Field.FieldName,Title.Caption,
                       Trunc(Width*0.8),Field.Alignment,Title.Alignment);
end;

procedure TfrmIzpisSifrantov.PripravaIzwwGrida(Grid:TwwDBGrid;const Nasl:string);
var
  I : Integer;
begin
//  FFieldGap  := 20;
  Priprava(Grid.DataSource.DataSet,PrevedenTekst(Nasl));
  with Grid.DataSource.DataSet do
    for I:=0 to FieldCount-1 do
      with fields[I] do
        if Visible then
          DodajStolpec(FieldName,DisplayLabel,
                       DisplayWidth*8,Alignment,Alignment);
end;

procedure TfrmIzpisSifrantov.Print;
begin
  PripravaIzpisa;
  qrIzpis.Print;
end;

procedure TfrmIzpisSifrantov.Preview;
begin
  PripravaIzpisa;
  qrIzpis.Preview;
end;

procedure TfrmIzpisSifrantov.PripravaIzpisa;
//var
//  L,W : Integer;
begin
  {qrCrta.Width := FLevo-qrCrta.Left;}
  (*
  W := qrsNaslov.Canvas.TextWidth(qrIzpis.ReportTitle);
  L := (FLevo-FFirstLeft-W) div 2 + FFirstLeft;
  if L<FFirstLeft then
    L := FFirstLeft;
  qrsNaslov.Left := L;
  *)
end;

end.
