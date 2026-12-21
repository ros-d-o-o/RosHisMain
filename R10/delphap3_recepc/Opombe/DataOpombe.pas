unit DataOpombe;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, DataOsnova, Provider, DB, DBClient, StrUtils, cxGridDBTableView, 
  cxGridCustomTableView, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TIzvor = record
            Cenik : integer;
            Pogodba : integer;
            Rezervac : integer;
            Dolocilo : integer;
            Prijava : integer;
            Gost : double;
            Racun : integer;
          end;

type
  TdmOpombe = class(TdmOsnova)
    sqlIzvorOpombe: TFDQuery;
    sqlTipOpombe: TFDQuery;
    tblIzvorOpombe: TClientDataSet;
    dsIzvorOpombe: TDataSource;
    providerIzvorOpombe: TDataSetProvider;
    sqlIzvorOpombeIZVOR_ID: TFloatField;
    sqlIzvorOpombeNAZIV: TStringField;
    tblIzvorOpombeIZVOR_ID: TFloatField;
    tblIzvorOpombeNAZIV: TStringField;
    tblTipOpombe: TClientDataSet;
    dsTipOpombe: TDataSource;
    providerTipOpombe: TDataSetProvider;
    sqlTipOpombeTIP_ID: TFloatField;
    sqlTipOpombeNAZIV: TStringField;
    tblTipOpombeTIP_ID: TFloatField;
    tblTipOpombeNAZIV: TStringField;
    sqlNaborOpombe: TFDQuery;
    tblNaborOpombe: TClientDataSet;
    dsNaborOpombe: TDataSource;
    providerNaborOpombe: TDataSetProvider;
    sqlNaborOpombeAI: TFloatField;
    sqlNaborOpombeIZVOR_ID: TFloatField;
    sqlNaborOpombeNAZIV_IZVOR: TStringField;
    sqlNaborOpombeID: TFloatField;
    sqlNaborOpombeID_D: TFloatField;
    sqlNaborOpombeTIP_ID: TFloatField;
    sqlNaborOpombeNAZIV_TIPA: TStringField;
    sqlNaborOpombeDATUM_VPISA: TDateTimeField;
    sqlNaborOpombeDATUM_VELJ_OD: TDateTimeField;
    sqlNaborOpombeDATUM_VELJ_DO: TDateTimeField;
    sqlNaborOpombeOSEBA_ID: TFloatField;
    sqlNaborOpombeNAZIV_OSEBA: TStringField;
    tblNaborOpombeAI: TFloatField;
    tblNaborOpombeIZVOR_ID: TFloatField;
    tblNaborOpombeNAZIV_IZVOR: TStringField;
    tblNaborOpombeID: TFloatField;
    tblNaborOpombeID_D: TFloatField;
    tblNaborOpombeTIP_ID: TFloatField;
    tblNaborOpombeNAZIV_TIPA: TStringField;
    tblNaborOpombeDATUM_VPISA: TDateTimeField;
    tblNaborOpombeDATUM_VELJ_OD: TDateTimeField;
    tblNaborOpombeDATUM_VELJ_DO: TDateTimeField;
    tblNaborOpombeOSEBA_ID: TFloatField;
    tblNaborOpombeNAZIV_OSEBA: TStringField;
    sqlAI: TFDQuery;
    tblTipOpombeList: TClientDataSet;
    dsTipOpombeList: TDataSource;
    tblTipOpombeListTIP_ID: TFloatField;
    tblTipOpombeListNAZIV: TStringField;
    sql_preveriTipOpombe: TFDQuery;
    sql_preveriTipOpombeSTEVILO: TFloatField;
    sqlOpombe: TFDQuery;
    providerOpombe: TDataSetProvider;
    sqlOpombeZAPOREDNA_STEVILKA: TFloatField;
    sqlOpombeCENIK_AI: TFloatField;
    sqlOpombeGOST_ID: TFloatField;
    sqlOpombePRIJAVA_ID: TFloatField;
    sqlOpombeRACUN_ID: TFloatField;
    sqlOpombeSES_CENIK_AI: TFloatField;
    sqlOpombeMENJLIST_ID: TFloatField;
    sqlOpombeBLAGDNEVNIK_ID: TFloatField;
    sqlOpombeTECAJNICA_ID: TFloatField;
    sqlOpombeOSEBA_ID: TFloatField;
    sqlOpombePARTNER_ID: TFloatField;
    sqlOpombeTEMELJNICA_ID: TFloatField;
    sqlOpombeOBRAVNAVA_ID: TFloatField;
    sqlOpombeREZERVACIJA_ID: TFloatField;
    sqlOpombeDOLOCILO_ID: TFloatField;
    sqlOpombeMENJALNICA_ID: TFloatField;
    sqlOpombeFAKTURA_ID: TFloatField;
    sqlOpombeFAKTVR_AI: TFloatField;
    sqlOpombeFAKTVRS_AI: TStringField;
    sqlOpombePOGODBA_ID: TFloatField;
    dsOpombe: TDataSource;
    tblOpombe: TClientDataSet;
    tblOpombeZAPOREDNA_STEVILKA: TFloatField;
    tblOpombeCENIK_AI: TFloatField;
    tblOpombeGOST_ID: TFloatField;
    tblOpombePRIJAVA_ID: TFloatField;
    tblOpombeRACUN_ID: TFloatField;
    tblOpombeSES_CENIK_AI: TFloatField;
    tblOpombeMENJLIST_ID: TFloatField;
    tblOpombeBLAGDNEVNIK_ID: TFloatField;
    tblOpombeTECAJNICA_ID: TFloatField;
    tblOpombeOSEBA_ID: TFloatField;
    tblOpombePARTNER_ID: TFloatField;
    tblOpombeTEMELJNICA_ID: TFloatField;
    tblOpombeOBRAVNAVA_ID: TFloatField;
    tblOpombeREZERVACIJA_ID: TFloatField;
    tblOpombeDOLOCILO_ID: TFloatField;
    tblOpombeMENJALNICA_ID: TFloatField;
    tblOpombeFAKTURA_ID: TFloatField;
    tblOpombeFAKTVR_AI: TFloatField;
    tblOpombeFAKTVRS_AI: TStringField;
    tblOpombePOGODBA_ID: TFloatField;
    sqlNaborOpombeOPOMBA: TWideMemoField;
    tblNaborOpombeOPOMBA: TWideMemoField;
    procedure MDataModuleCreate(Sender: TObject);
    procedure tblNaborOpombeAfterPost(DataSet: TDataSet);
    procedure tblNaborOpombeAfterDelete(DataSet: TDataSet);
    procedure tblNaborOpombeBeforePost(DataSet: TDataSet);
    procedure dmOsnovaCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    OpombaInit : boolean;
    procedure PripraviNaborIzvorovOpomb(vrednosti : string); overload;
    procedure PripraviNaborTipovOpomb(vrednosti : string); overload;
    procedure DodajPogojTip(Tip_ID : integer);
	  procedure DodajPogojDanesNaprej(bDanesNaprej : boolean);
  	procedure DodajPogojOrderBy(bOrderByHIS_Dostop : boolean);
    procedure PripraviOpombe(Izvor : TIzvor; Param1 : integer; Param2 : integer = -1; Izvor_ID : integer = 0; Tip_ID : integer = 0; bDanesNaprej : boolean = false; bOrderByHIS_DOSTOP : boolean = false);
    //procedure PripraviOpombe(izvor : integer; id : integer; tip : integer); Overload;
    //procedure PripraviOpombe(izvor : integer; id : integer; tip : integer; datum_do : TDateTime); Overload;
    //procedure PripraviOpombe(izvor : integer; id : integer; datum_do : TDateTime); Overload;

    procedure AppendRecordOpomba(grdw : TcxGridDBTableView; TrenutniIzvor : integer; TrenutniID,TrenutniID_D : integer);

    function GetOpombaAI() : integer;
    function PreveriSpremembeOpombe():boolean;
    function PreveriSteviloPraznih():integer;

    var shranjen_sql_IzvOpom, shranjen_sql_TipOpom, shranjen_sql_Opom : string;
  published
    procedure PripraviNaborIzvorovOpomb(); overload;
    procedure PripraviNaborTipovOpomb(); overload;
    //procedure PripraviOpombe(izvor : integer; id : integer); Overload;
  end;

var
  dmOpombe: TdmOpombe;

implementation

{$R *.dfm}

uses
  Globals, DataKronologija, Global_params, Appglob;

/////////////////////////////////////////////////
//
//      DODAJANJE OPOMBE
//
/////////////////////////////////////////////////

procedure TdmOpombe.AppendRecordOpomba(grdw : TcxGridDBTableView; TrenutniIzvor : integer; TrenutniID,TrenutniID_D : integer);
var
 CurCol:TcxGridDBColumn;
 curAI : integer;
 shranjen_event : TcxGridFocusedRecordChangedEvent;
begin
  inherited;
  try
    shranjen_event := grdw.OnFocusedRecordChanged;

    grdw.OnFocusedRecordChanged := nil;
    grdw.DataController.Edit;
    grdw.DataController.Append;

    dmOpombe.tblNaborOpombe.FieldValues['AI'] := dmOpombe.GetOpombaAI;
    dmOpombe.tblNaborOpombe.FieldValues['IZVOR_ID'] := TrenutniIzvor;
    dmOpombe.tblNaborOpombe.FieldValues['ID'] := TrenutniID;
    dmOpombe.tblNaborOpombe.FieldValues['ID_D'] := TrenutniID_D;
    dmOpombe.tblNaborOpombe.FieldValues['TIP_ID'] := -1;
    dmOpombe.tblNaborOpombe.FieldValues['DATUM_VPISA'] := Date;
    dmOpombe.tblNaborOpombe.FieldValues['DATUM_VELJ_OD'] := Date;
    dmOpombe.tblNaborOpombe.FieldValues['DATUM_VELJ_DO'] := Date+180;
    dmOpombe.tblNaborOpombe.FieldValues['OSEBA_ID'] := AppGlob.Uporabnik;// tekocaoseba;

    curAI := dmOpombe.tblNaborOpombeAI.AsInteger;

    dmOpombe.tblNaborOpombe.Post;
    dmOpombe.tblNaborOpombe.Locate('AI',curAI,[]);

    dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Vpis Nove Opombe - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' - ' + dmOpombe.tblNaborOpombeIZVOR_ID.AsString + ' ' + dmOpombe.tblNaborOpombeNAZIV_IZVOR.AsString + ' , ' + dmOpombe.tblNaborOpombeID.AsString + ',' + dmOpombe.tblNaborOpombeTIP_ID.AsString + ' ' + dmOpombe.tblNaborOpombeNAZIV_TIPA.AsString + ' DatVelj:' + dmOpombe.tblNaborOpombeDATUM_VELJ_OD.AsString + '-' + dmOpombe.tblNaborOpombeDATUM_VELJ_DO.AsString);
    grdw.OnFocusedRecordChanged := shranjen_event;
  except
  on E : Exception do
      ShowMessage('Napaka pri dodajanju nove opombe: ' + E.ClassName + '  ' + E.Message);
  end;
end;

/////////////////////////////////////////////////
//
//      OSNOVE
//
/////////////////////////////////////////////////

procedure TdmOpombe.dmOsnovaCreate(Sender: TObject);
begin
  inherited;
  MDataModuleCreate(Self);
end;


procedure TdmOpombe.MDataModuleCreate(Sender: TObject);
begin
  inherited;
  //vklopi le èe je modul za opombe vklopljen
  if(g_ModulOpombe) then
  begin
    // Shrani SQL-e za kasnejšo veèkratno uporabo - za reset zaradi appendov ipd.
    shranjen_sql_IzvOpom := sqlIzvorOpombe.SQL.Text;
    shranjen_sql_TipOpom := sqlTipOpombe.SQL.Text;
    //shranjen_sql_Opom := sqlNaborOpombe.Text;

// sql NOVO !!!!  25.02.2019
{
    ' select HIS_OPOMBE.AI,HIS_OPOMBE.IZVOR_ID, HIS_IZVOR_OPOMBE.NAZIV as NAZIV_IZVOR, '
    +'        HIS_OPOMBE.ID, HIS_OPOMBE.ID_D,  '
    +'        HIS_OPOMBE_TIP_VR.TIP_ID, HIS_TIP_OPOMBE.NAZIV as NAZIV_TIPA, '
    +'        HIS_OPOMBE.OPOMBA,  '
    +'        HIS_OPOMBE.DATUM_VPISA,  '
    +'        HIS_OPOMBE.DATUM_VELJ_OD,  '
    +'        HIS_OPOMBE.DATUM_VELJ_DO,  '
    +'        HIS_OPOMBE.OSEBA_ID, OSEBJE.NAZIV as NAZIV_OSEBA '
    +' from HIS_OPOMBE inner join HIS_OPOMBE_TIP_VR on HIS_OPOMBE.AI = HIS_OPOMBE_TIP_VR.AI '
    +'                 left outer join HIS_IZVOR_OPOMBE on HIS_IZVOR_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID  '
    +'                 left outer join HIS_TIP_OPOMBE on HIS_TIP_OPOMBE.TIP_ID = HIS_OPOMBE_TIP_VR.TIP_ID  '
    +'                 left outer join OSEBJE on OSEBJE.OSEBA_ID = HIS_OPOMBE.OSEBA_ID  '
    +'                 left outer join HIS_DOSTOP_OPOMBE on HIS_DOSTOP_OPOMBE.TIP_ID = HIS_OPOMBE.TIP_ID '
    +'                                                  and HIS_DOSTOP_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID '
//    +' where (0=0) ';
    +' where (HIS_OPOMBE.IZVOR_ID = :IZVOR_OPERACIJE OR HIS_OPOMBE_TIP_VR.TIP_ID = :TIP_OPERACIJE OR 0 = :TIP_OPERACIJE) AND  '
    +'       ((HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = :CENIK) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = :POGODBA) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = :REZERVACIJA AND coalesce(HIS_OPOMBE.ID_D,0)=0) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = :REZERVACIJA AND HIS_OPOMBE.ID_D = :DOLOCILO) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 5 AND HIS_OPOMBE.ID = :PRIJAVA) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = :GOST) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 7 AND HIS_OPOMBE.ID = :RACUN))';
}
    shranjen_sql_Opom :=
    ' select HIS_OPOMBE.AI,HIS_OPOMBE.IZVOR_ID, HIS_IZVOR_OPOMBE.NAZIV as NAZIV_IZVOR, '
    +'        HIS_OPOMBE.ID, HIS_OPOMBE.ID_D,  '
    +'        HIS_OPOMBE.TIP_ID, HIS_TIP_OPOMBE.NAZIV as NAZIV_TIPA, '
    +'        HIS_OPOMBE.OPOMBA,  '
    +'        HIS_OPOMBE.DATUM_VPISA,  '
    +'        HIS_OPOMBE.DATUM_VELJ_OD,  '
    +'        HIS_OPOMBE.DATUM_VELJ_DO,  '
    +'        HIS_OPOMBE.OSEBA_ID, OSEBJE.NAZIV as NAZIV_OSEBA '
    +' from HIS_OPOMBE left outer join HIS_IZVOR_OPOMBE on HIS_IZVOR_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID  '
    +'                 left outer join HIS_TIP_OPOMBE on HIS_TIP_OPOMBE.TIP_ID = HIS_OPOMBE.TIP_ID  '
    +'                 left outer join OSEBJE on OSEBJE.OSEBA_ID = HIS_OPOMBE.OSEBA_ID  '
    +'                 left outer join HIS_DOSTOP_OPOMBE on HIS_DOSTOP_OPOMBE.TIP_ID = HIS_OPOMBE.TIP_ID '
    +'                                                  and HIS_DOSTOP_OPOMBE.IZVOR_ID = HIS_OPOMBE.IZVOR_ID '
//    +' where (0=0) ';
    +' where (HIS_OPOMBE.IZVOR_ID = :IZVOR_OPERACIJE OR HIS_OPOMBE.TIP_ID = :TIP_OPERACIJE OR 0 = :TIP_OPERACIJE) AND  '
    +'       ((HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = :CENIK) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = :POGODBA) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = :REZERVACIJA AND coalesce(HIS_OPOMBE.ID_D,0)=0) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = :REZERVACIJA AND HIS_OPOMBE.ID_D = :DOLOCILO) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 5 AND HIS_OPOMBE.ID = :PRIJAVA) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = :GOST) OR  '
    +'        (HIS_OPOMBE.IZVOR_ID = 7 AND HIS_OPOMBE.ID = :RACUN))';



    // Pripravi osnovne module za opombe glede na nastavitve v .ini
    // glej g_IzvoriOpomb in g_TipiOpomb - se bo aktiviralo le èe je v .ini kaj nastavljeno drugaèe niè
    PripraviNaborIzvorovOpomb();
    PripraviNaborTipovOpomb();
  end;
end;

function TdmOpombe.GetOpombaAI() : integer;
var rezultat : integer;
begin
  if MsSQL then
  begin

  end
  else
  begin
    sqlAI.Open;
    rezultat := sqlAI.FieldByName('NEXTVAL').AsInteger;
    sqlAI.Close;

    Result := rezultat;
  end;
end;

function TdmOpombe.PreveriSteviloPraznih():integer;
var count : integer;
begin
  sql_preveriTipOpombe.Open;
  count := sql_preveriTipOpombe.FieldByName('STEVILO').AsInteger;
  sql_preveriTipOpombe.Close;
  Result := count;
end;


/////////////////////////////////////////////////
//
//      IZVOR OPOMBE
//
/////////////////////////////////////////////////

procedure TdmOpombe.PripraviNaborIzvorovOpomb();
begin
  sqlIzvorOpombe.SQL.Clear;
  sqlIzvorOpombe.SQL.Text := shranjen_sql_IzvOpom;

  if(tblIzvorOpombe.Active = true) then tblIzvorOpombe.Active := false;
  if(g_IzvoriOpomb<>'') then sqlIzvorOpombe.SQL.Append(' and IZVOR_ID in (' + g_IzvoriOpomb + ')');
  tblIzvorOpombe.Active := true;
end;

procedure TdmOpombe.PripraviNaborIzvorovOpomb(vrednosti : string);
begin
  sqlIzvorOpombe.SQL.Clear;
  sqlIzvorOpombe.SQL.Text := shranjen_sql_IzvOpom;

  if(tblIzvorOpombe.Active = true) then tblIzvorOpombe.Active := false;
  sqlIzvorOpombe.SQL.Append(' and IZVOR_ID in (' + vrednosti + ')');
  tblIzvorOpombe.Active := true;
end;

/////////////////////////////////////////////////
//
//      TIP OPOMBE
//
/////////////////////////////////////////////////

procedure TdmOpombe.PripraviNaborTipovOpomb();
begin
  sqlTipOpombe.SQL.Clear;
  sqlTipOpombe.SQL.Text := shranjen_sql_TipOpom;

  if(tblTipOpombe.Active = true) then tblTipOpombe.Active := false;
  if(g_TipiOpomb<>'') then sqlTipOpombe.SQL.Append(' and TIP_ID in (' + g_TipiOpomb + ')');

  sqlTipOpombe.SQL.Append(' union select -1 AS TIP_ID,''<izberite tip opombe>'' as NAZIV from dual ');
  tblTipOpombe.Active := true;
  tblTipOpombeList.Active := true;
end;

procedure TdmOpombe.PripraviNaborTipovOpomb(vrednosti : string);
begin
  sqlTipOpombe.SQL.Clear;
  sqlTipOpombe.SQL.Text := shranjen_sql_TipOpom;

  if(tblTipOpombe.Active = true) then tblTipOpombe.Active := false;
  sqlTipOpombe.SQL.Append(' and IZVOR_ID in (' + vrednosti + ')');

  sqlTipOpombe.SQL.Append(' union select -1 AS TIP_ID,''<izberite tip opombe>'' as NAZIV from dual ');
  tblTipOpombe.Active := true;
  tblTipOpombeList.Active := true;
end;

//////////////////////////////////
//
//    POGOJI
//    --------------
//
//		Obvezni Parametri pri klicu:
//		IzvorID (int) - ID Izvora, da se gre za katerega gre, 1 - cenik, 2 - pogodbe ipd.
//		Param1 (int) - Polje ID v opombi, pri Ceniku gre za CENIK_ID, pogodba - POGODBA_ID, rezervacija - REZERVACIJA_ID ipd.)
//
//		Neobvezni Parametri ampak funkcionalno pomembni:
//    Param2 (int) - se uporablja le za IZVOR_ID = 4, in vedno pomeni doloèilo, se bo polnilo v param :DOLOCILO)
//		Tip_ID (int) - se uporabi za omejitev prikaza na doloèen tip. (1 = GASTRO, 2 = ZDRAVSTVO ipd.), èe se ne vnese prikaže vse
//		bDanesNaprej (true/false) - se uporabi za omejitev prikaza na aktivne opombe, ki so veljavnje datumsko od danes naprej.
//		bOrderByHIS_DOSTOP - order po nastavitvah v bazi drugaèe order po IZVOR ID, TIP_ID
//
//////////////////////////////////

procedure TdmOpombe.PripraviOpombe(Izvor : TIzvor; Param1 : integer; Param2 : integer = -1; Izvor_ID : integer = 0; Tip_ID : integer = 0; bDanesNaprej : boolean = false; bOrderByHIS_DOSTOP : boolean = false);
begin
  if OpombaInit then Exit;

  if(tblNaborOpombe.Active = true) then tblNaborOpombe.Active := false;

	sqlNaborOpombe.SQL.Clear;
	sqlNaborOpombe.SQL.Text := shranjen_sql_Opom;

    sqlNaborOpombe.ParamByName('TIP_OPERACIJE').AsInteger := Tip_ID;
    sqlNaborOpombe.ParamByName('CENIK').AsInteger := Izvor.Cenik;
    sqlNaborOpombe.ParamByName('POGODBA').AsInteger := Izvor.Pogodba;
    sqlNaborOpombe.ParamByName('REZERVACIJA').AsInteger := Izvor.Rezervac;
		sqlNaborOpombe.ParamByName('DOLOCILO').AsInteger := Izvor.Dolocilo;
    sqlNaborOpombe.ParamByName('PRIJAVA').AsInteger := Izvor.Prijava;
    sqlNaborOpombe.ParamByName('GOST').AsFloat := Izvor.Gost;
    sqlNaborOpombe.ParamByName('RACUN').AsInteger := Izvor.Racun;
    sqlNaborOpombe.ParamByName('IZVOR_OPERACIJE').AsInteger := Izvor_ID;



{  // Ceniki
	if(IzvorID.Cenik = 1) then
  begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 1 AND HIS_OPOMBE.ID = :CENIK)');
    sqlNaborOpombe.ParamByName('CENIK').AsInteger := Param1;
  end;

  // Pogodbe
  if(IzvorID.Cenik = 2) then
	begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 2 AND HIS_OPOMBE.ID = :POGODBA)');
    sqlNaborOpombe.ParamByName('POGODBA').AsInteger := Param1;
  end;

	// Rezervacije
	if(IzvorID.Cenik = 3) then
  begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 3 AND HIS_OPOMBE.ID = :REZERVACIJA AND coalesce(HIS_OPOMBE.ID_D,0)=0)');
    sqlNaborOpombe.ParamByName('REZERVACIJA').AsInteger := Param1;
  end;

	// Rezervacija + Doloèilo
	if(IzvorID.Cenik = 4) then
	begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 4 AND HIS_OPOMBE.ID = :REZERVACIJA AND HIS_OPOMBE.ID_D = :DOLOCILO)');
		sqlNaborOpombe.ParamByName('REZERVACIJA').AsInteger := Param1;
		sqlNaborOpombe.ParamByName('DOLOCILO').AsInteger := Param2;
	end;

	// Prijave
	if(IzvorID.Cenik = 5)
	then
  begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 5 AND HIS_OPOMBE.ID = :PRIJAVA)');
    sqlNaborOpombe.ParamByName('PRIJAVA').AsInteger := Param1;
  end;
  // Gost
	if(IzvorID.Cenik = 6) then
  begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 6 AND HIS_OPOMBE.ID = :GOST)');
    sqlNaborOpombe.ParamByName('GOST').AsInteger := Param1;
  end;

	// Racun
	if(IzvorID.Cenik = 7) then
	begin
    sqlNaborOpombe.SQL.Append(' AND(HIS_OPOMBE.IZVOR_ID = 7 HIS_OPOMBE.ID = :RACUN)');
    sqlNaborOpombe.ParamByName('RACUN').AsInteger := Param1;
  end;  }

	//DodajPogojTip(Tip_ID);
	DodajPogojDanesNaprej(bDanesNaprej);
  // NUJNO ZADNJE
	DodajPogojOrderBy(bOrderByHIS_Dostop);

  tblNaborOpombe.Active := true
end;

//////////////////////////////////
//
//		POGOJI - V FUNKCIJAH DA SE JIH SAMO ENKRAT MORA SPREMENITI V PRIMERU SPREMEMB
//
//////////////////////////////////

procedure TdmOpombe.DodajPogojTip(Tip_ID : integer);
begin
	if(Tip_ID <> 0) then
	begin
		sqlNaborOpombe.SQL.Append('AND (HIS_OPOMBE.TIP_ID = :TIP_OPERACIJE OR HIS_OPOMBE.TIP_ID = -1)');
		sqlNaborOpombe.ParamByName('TIP_OPERACIJE').AsInteger := TIP_ID;
	end;
end;

procedure TdmOpombe.DodajPogojDanesNaprej(bDanesNaprej : boolean);
begin
  if(bDanesNaprej) then
  begin
  	sqlNaborOpombe.SQL.Append(' AND DATUM_VELJ_DO >= :danes');
	  sqlNaborOpombe.ParamByName('danes').AsDateTime := Date;
  end;
end;

procedure TdmOpombe.DodajPogojOrderBy(bOrderByHIS_DOSTOP : boolean);
begin
	if(bOrderByHIS_DOSTOP)
	then sqlNaborOpombe.SQL.Append(' order by HIS_DOSTOP_OPOMBE.IZVOR_ID')
	else sqlNaborOpombe.SQL.Append(' order by HIS_IZVOR_OPOMBE.IZVOR_ID,HIS_TIP_OPOMBE.TIP_ID');
end;

/////////////////////////////////////////////////
//
//      OPOMBE
//
/////////////////////////////////////////////////
{*
// Osnovni nabor opomb, izvor in 'izbrana' toèka - prikaže vse opombe za doloèen izvor in ID
procedure TdmOpombe.PripraviOpombe(izvor : integer; id : integer);
begin
  if(tblNaborOpombe.Active = true) then tblNaborOpombe.Active := false;
  
  sqlNaborOpombe.SQL.Clear;
  sqlNaborOpombe.SQL.Text := shranjen_sql_Opom;
  sqlNaborOpombe.SQL.Append(' AND HO.IZVOR_ID = :izvor_id');
  sqlNaborOpombe.SQL.Append(' AND HO.ID = :vrsta_id');
  sqlNaborOpombe.SQL.Append(' OR HO.TIP_ID = -1');  

  sqlNaborOpombe.ParamByName('izvor_id').AsInteger := izvor;
  sqlNaborOpombe.ParamByName('vrsta_id').AsInteger := id;

  tblNaborOpombe.Active := true;
end;

// Osnovni nabor opomb z tipsko omejitvijo
procedure TdmOpombe.PripraviOpombe(izvor : integer; id : integer; tip : integer);
begin
  if(tblNaborOpombe.Active = true) then tblNaborOpombe.Active := false;
  
  sqlNaborOpombe.SQL.Clear;
  sqlNaborOpombe.SQL.Text := shranjen_sql_Opom;
  sqlNaborOpombe.SQL.Append(' AND HO.IZVOR_ID = :izvor_id');
  sqlNaborOpombe.SQL.Append(' AND HO.ID = :vrsta_id');
  sqlNaborOpombe.SQL.Append(' AND (HO.TIP_ID = :tip OR HO.TIP_ID = -1)');

  sqlNaborOpombe.ParamByName('izvor_id').AsInteger := izvor;
  sqlNaborOpombe.ParamByName('vrsta_id').AsInteger := id;
  sqlNaborOpombe.ParamByName('tip').AsInteger := tip;

  tblNaborOpombe.Active := true;
end;

// Osnovni nabor ki prikaže vse opombe, kjer je današnji datum manjši od konènega.
procedure TdmOpombe.PripraviOpombe(izvor : integer; id : integer; datum_do : TDateTime);
begin
  if(tblNaborOpombe.Active = true) then tblNaborOpombe.Active := false;
  
  sqlNaborOpombe.SQL.Clear;
  sqlNaborOpombe.SQL.Text := shranjen_sql_Opom;
  sqlNaborOpombe.SQL.Append(' AND HO.IZVOR_ID = :izvor_id');
  sqlNaborOpombe.SQL.Append(' AND HO.ID = :vrsta_id');
  sqlNaborOpombe.SQL.Append(' AND HO.DATUM_VELJ_DO >= :datum_kon');
  sqlNaborOpombe.SQL.Append(' OR HO.TIP_ID = -1');

  sqlNaborOpombe.ParamByName('izvor_id').AsInteger := izvor;
  sqlNaborOpombe.ParamByName('vrsta_id').AsInteger := id;
  sqlNaborOpombe.ParamByName('datum_kon').AsDate := datum_do;

  tblNaborOpombe.Active := true;
end;

// Osnovni nabor ki prikaže vse opombe, kjer je današnji datum manjši od konènega in le doloèen tip
procedure TdmOpombe.PripraviOpombe(izvor : integer; id : integer; tip : integer; datum_do : TDateTime);
begin
  if(tblNaborOpombe.Active = true) then tblNaborOpombe.Active := false;
  
  sqlNaborOpombe.SQL.Clear;
  sqlNaborOpombe.SQL.Text := shranjen_sql_Opom;
  sqlNaborOpombe.SQL.Append(' AND HO.IZVOR_ID = :izvor_id');
  sqlNaborOpombe.SQL.Append(' AND HO.ID = :vrsta_id');
  sqlNaborOpombe.SQL.Append(' AND HO.DATUM_VELJ_DO >= :datum_kon');
  sqlNaborOpombe.SQL.Append(' AND (HO.TIP_ID = :tip OR HO.TIP_ID = -1)');

  sqlNaborOpombe.ParamByName('izvor_id').AsInteger := izvor;
  sqlNaborOpombe.ParamByName('vrsta_id').AsInteger := id;
  sqlNaborOpombe.ParamByName('datum_kon').AsDate := datum_do;
  sqlNaborOpombe.ParamByName('tip').AsInteger := tip;  

  tblNaborOpombe.Active := true;
end;

*}

/////////////////////////////////////////////////
//
//      KRONOLOGIJA & DATASET FUNKCIJE
//
/////////////////////////////////////////////////

function TdmOpombe.PreveriSpremembeOpombe() : boolean;
var spremenjeno : boolean;
begin
  spremenjeno := false;

  // Èe gre za prvi insert.
  if not ((dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').OldValue = '') and (dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').NewValue = '')) then
  begin
    if(dmOpombe.tblNaborOpombe.FieldByName('TIP_ID').OldValue <> dmOpombe.tblNaborOpombe.FieldByName('TIP_ID').NewValue) then
    begin
        dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Sprememba Tipa na Opombi - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' ' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('TIP_ID').OldValue) + ' ->' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('TIP_ID').NewValue));
        spremenjeno := true;
    end;

    if(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_DO').OldValue <> dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_DO').NewValue) then
    begin
        dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Sprememba Kon. Datuma Velj. - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' ' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_DO').OldValue) + ' ->' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_DO').NewValue));
        spremenjeno := true;
    end;

    if(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_OD').OldValue <> dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_OD').NewValue) then
    begin
        dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Sprememba Zaè. Datuma Velj. - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' ' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_OD').OldValue) + ' ->' + VarToStr(dmOpombe.tblNaborOpombe.FieldByName('DATUM_VELJ_OD').NewValue));
        spremenjeno := true;
    end;

    if(dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').OldValue <> dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').NewValue) then
    begin
        if(dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').IsNull) then
        begin
         dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Sprememba Opombe - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' ' + LeftStr(dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').OldValue,30) + ' -> PRAZNO');        
        end
        else
        begin
          dmKronologija.VpisiKronologijo(0,tekocaoseba,Now(),'CENIKI - Sprememba Opombe - AI:' + dmOpombe.tblNaborOpombeAI.AsString + ' ' + LeftStr(dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').OldValue,30) + ' ->' + LeftStr(dmOpombe.tblNaborOpombe.FieldByName('OPOMBA').NewValue,30));
        end;
        
        spremenjeno := true;
    end;
  end
  else spremenjeno := true; //ker gre za prvi insert je OK.

  Result := spremenjeno;
end;


procedure TdmOpombe.tblNaborOpombeAfterDelete(DataSet: TDataSet);
begin
  inherited;
  tblNaborOpombe.ApplyUpdates(-1);
end;

procedure TdmOpombe.tblNaborOpombeAfterPost(DataSet: TDataSet);
begin
  inherited;
    tblNaborOpombe.ApplyUpdates(-1);
end;

procedure TdmOpombe.tblNaborOpombeBeforePost(DataSet: TDataSet);
begin
  inherited;
  if(PreveriSpremembeOpombe = false) then Abort;
end;

end.
