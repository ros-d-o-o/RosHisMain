unit DataSobe;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  DataOsnova, Wwquery, Db, Wwdatsrc, Wwtable, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TdmSobe = class(TdmOsnova)
    tblSobe: TwwTable;
    tblSobeOBRAT_ID: TFloatField;
    tblSobeVRSTA_PROSTORA: TFloatField;
    tblSobePROSTOR_ID: TFloatField;
    tblSobeTIP_PROSTOR_ID: TFloatField;
    tblSobeSTATUS_PROSTOR: TFloatField;
    tblSobeNADSTROPJE: TFloatField;
    tblSobeOPIS_LEGE: TStringField;
    tblSobeOPREMA: TStringField;
    tblSobeBIVANJE: TFloatField;
    tblSobeTEL: TFloatField;
    tblSobeKAPACITETA: TFloatField;
    tblSobeZasedenost: TStringField;
    tblSobeStatusProstora: TStringField;
    tblSobeNazivGosta: TStringField;
    dsSobe: TwwDataSource;
    tblSpoli: TFDQuery;
    tblSpoliSPOL: TStringField;
    tblSpoliNAZIV: TStringField;
    sqlsobe: TFDQuery;
    sqlsobeNADSTROPJE: TFloatField;
    sqlsobePROSTOR_ID: TFloatField;
    sqlsobeSTATUS_PROSTOR: TFloatField;
    sqlsobeTIP_PROSTOR_ID: TFloatField;
    procedure tblSobeCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure GetImenaSortov(Prikaz:Variant;Seznam:TStringList);override;
    procedure InicializacijaParametrov;override;
  end;

var
  dmSobe: TdmSobe;

implementation

{$R *.DFM}

procedure TdmSobe.GetImenaSortov(Prikaz:Variant;Seznam:TStringList);
{ napolni seznam z imeni sortov in pripadajocih kljucev v obliki:
  'naziv=seznam polj za kljuc' }
begin
  if VarIsNull(Prikaz) or (VarArrayHighBound(Prikaz,1)=1) then
    Seznam.Add('Naziv=OBRAT_ID;VRSTA_PROSTORA;PROSTOR_ID')
  else
    Seznam.Add('Naziv=OBRAT_ID;VRSTA_PROSTORA;TIP_PROSTOR_ID;PROSTOR_ID');
end;

procedure TdmSobe.InicializacijaParametrov;
begin
  inherited;
  FRazlicniSortiZaPrikaze := True; { sorti med prikazi se razlikujejo }
end;

procedure TdmSobe.tblSobeCalcFields(DataSet: TDataSet);
var KontrolnaStevilka:integer;
begin
  inherited;
  case tblSobeStatus_prostor.asinteger of
    0: tblSobeStatusprostora.value:='PROSTA';
    1: begin
         tblSobeStatusprostora.value:='  zasedena';
         tblSpoli.ParamByName('Obrat').asinteger:=tblSobeobrat_id.asinteger;
         tblSpoli.ParamByName('Prostor_id').asinteger:=tblSobeProstor_id.asinteger;
         tblSpoli.Open;
         tblSobeZasedenost.value:='';
         KontrolnaStevilka:=0;
         while not(tblSpoli.EOF) do begin
           tblSobeZasedenost.asstring:=tblSobeZasedenost.asstring+tblSpoliSpol.asstring+' ';
           if tblSobeNazivGosta.asstring='' then tblSobeNazivGosta.asstring:=tblSpoliNaziv.asstring;
           KontrolnaStevilka:=KontrolnaStevilka+1;
           tblSpoli.next;
         end;;
         tblSpoli.Close;
       end;
    2: tblSobeStatusprostora.value:='  neoèišèena';
    3: tblSobeStatusprostora.value:='  neuporabna';
  end;
end;

end.
