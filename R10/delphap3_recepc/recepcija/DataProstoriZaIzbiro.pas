unit DataProstoriZaIzbiro;
{ FUJ }
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmProstoriZaIzbiro = class(TDataModule)
    tblProstori: TFDTable;
    dsProstori: TDataSource;
    tblProstoriOBRAT_ID: TFloatField;
    tblProstoriVRSTA_PROSTORA: TFloatField;
    tblProstoriPROSTOR_ID: TFloatField;
    tblProstoriTIP_PROSTOR_ID: TFloatField;
    tblProstoriSTATUS_PROSTOR: TFloatField;
    tblProstoriNADSTROPJE: TFloatField;
    tblProstoriOPIS_LEGE: TStringField;
    tblProstoriOPREMA: TStringField;
    tblProstoriBIVANJE: TFloatField;
    tblProstoriTEL: TFloatField;
    tblProstoriKAPACITETA: TFloatField;
    tblProstoriOpisstatusa: TStringField;
    procedure dmProstoriZaIzbiroCreate(Sender: TObject);
    procedure dmProstoriZaIzbiroDestroy(Sender: TObject);
    procedure tblProstoriCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
    FStatusiSob : TStringList;

    FTekociPrikaz : Integer;
    FObrat         : Integer;
    FVrstaProstora : Integer;
    FTipProstora   : Integer;
    FStatusProstora : Integer;
  public
    { Public declarations }
    function  Search(const SearchStr:string):Boolean;
    { funkcija za iskanje. Postavi se na najblizji podatek.
      Alfanumericne sifre naj bodo podane z YU_UPPER. }
    procedure PostaviRange(Prikaz,Obrat,Vrsta,Tip,Status:Integer);

    property StatusiSob : TStringList read FStatusiSob;
    property TekociPrikaz : Integer read FTekociPrikaz;
  end;

var
  dmProstoriZaIzbiro: TdmProstoriZaIzbiro;

implementation

uses
  AppGlob;

{$R *.DFM}

procedure TdmProstoriZaIzbiro.PostaviRange(Prikaz,Obrat,Vrsta,Tip,Status:Integer);
begin
  FTekociPrikaz   := Prikaz;
  FObrat          := Obrat;
  FVrstaProstora  := Vrsta;
  FTipProstora    := Tip;
  FStatusProstora := Status;
  tblProstori.CancelRange;
  case Prikaz of
  0 : begin
        tblProstori.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID';
        tblProstori.SetRange([Obrat,Vrsta,Tip],[Obrat,Vrsta,Tip]);
      end;
  1 : begin
        tblProstori.IndexFieldNames := 'OBRAT_ID;VRSTA_PROSTORA;STATUS_PROSTOR;PROSTOR_ID';
        tblProstori.SetRange([Obrat,Vrsta,Status],[Obrat,Vrsta,Status]);
      end;
  end;
end;

procedure TdmProstoriZaIzbiro.dmProstoriZaIzbiroCreate(Sender: TObject);
begin
  FStatusiSob := TStringList.Create;
  FStatusiSob.Add('Prosta');
  FStatusiSob.Add('Zasedena');
  FStatusiSob.Add('Neoèišèena');
  FStatusiSob.Add('Neuporabna');
  tblProstori.Active := True;
end;

procedure TdmProstoriZaIzbiro.dmProstoriZaIzbiroDestroy(Sender: TObject);
begin
  FStatusiSob.Free;
end;

procedure TdmProstoriZaIzbiro.tblProstoriCalcFields(DataSet: TDataSet);
var
  Status : Integer;
begin
  Status := tblProstoriSTATUS_PROSTOR.AsInteger;
  if (Status<0) or (Status>=FStatusiSob.Count) then
    Status := FStatusiSob.Count;
  tblProstoriOpisstatusa.AsString := FStatusiSob[Status];
end;

function  TdmProstoriZaIzbiro.Search(const SearchStr:string):Boolean;
{ funkcija za iskanje. Postavi se na najblizji podatek.
  Alfanumericne sifre naj bodo podane z YU_UPPER. }
begin
  Result := True;
  if SearchStr = '' then Exit;
  if not IsNumber(Trim(SearchStr)) then
    Result := False
  else if FTekociPrikaz=0 then { Izbira sobe }
    tblProstori.FindNearest([FObrat,FVrstaProstora,FTipProstora,StrToInt(Trim(SearchStr))])
  else
    tblProstori.FindNearest([FObrat,FVrstaProstora,FStatusProstora,StrToInt(Trim(SearchStr))]);
end;


end.
