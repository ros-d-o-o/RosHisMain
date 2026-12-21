unit FormRCG_case;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.DB, cxDBData,
  Datasnap.DBClient, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxGridCustomView, cxGrid,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.StdCtrls, Vcl.Buttons, Vcl.ExtCtrls, Datasnap.Provider, dxDateRanges,
  dxScrollbarAnnotations;

type
  TfrmRCG_case = class(TForm)
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    dsRCG_case: TDataSource;
    tblRCG_case: TClientDataSet;
    sqlRCG_case: TFDQuery;
    sqlRCG_caseRCGID: TFloatField;
    sqlRCG_caseSHORTDESCRIPTION: TStringField;
    sqlRCG_caseAREA: TStringField;
    sqlRCG_caseSERVICETYPE: TStringField;
    sqlRCG_caseROSNUMBERS: TFloatField;
    sqlRCG_caseLANGUAGE: TStringField;
    sqlRCG_caseCOMMUNICATIONFROM: TStringField;
    sqlRCG_caseSTATUS: TStringField;
    sqlRCG_caseRCGPERSONID: TFloatField;
    sqlRCG_casePERSONCOUNTRY: TStringField;
    sqlRCG_casePERSONADDRESS: TStringField;
    sqlRCG_casePERSONEMAIL: TStringField;
    sqlRCG_casePERSONFIRSTNAME: TStringField;
    sqlRCG_casePERSONLASTNAME: TStringField;
    sqlRCG_casePERSONPHONENUMBER: TStringField;
    sqlRCG_casePERSONHOUSENUMBER: TStringField;
    sqlRCG_casePERSONEXTRAHOUSENUMBER: TStringField;
    sqlRCG_casePERSONMUNICIPALITY: TStringField;
    sqlRCG_casePERSONPLACE: TStringField;
    sqlRCG_casePERSONPOSTALNUMBER: TStringField;
    sqlRCG_casePERSONPOSTALOFFICE: TStringField;
    sqlRCG_casePERSONSPOKENLANGUAGES: TStringField;
    tblRCG_caseRCGID: TFloatField;
    tblRCG_caseSHORTDESCRIPTION: TStringField;
    tblRCG_caseAREA: TStringField;
    tblRCG_caseSERVICETYPE: TStringField;
    tblRCG_caseROSNUMBERS: TFloatField;
    tblRCG_caseLANGUAGE: TStringField;
    tblRCG_caseCOMMUNICATIONFROM: TStringField;
    tblRCG_caseSTATUS: TStringField;
    tblRCG_caseRCGPERSONID: TFloatField;
    tblRCG_casePERSONCOUNTRY: TStringField;
    tblRCG_casePERSONADDRESS: TStringField;
    tblRCG_casePERSONEMAIL: TStringField;
    tblRCG_casePERSONFIRSTNAME: TStringField;
    tblRCG_casePERSONLASTNAME: TStringField;
    tblRCG_casePERSONPHONENUMBER: TStringField;
    tblRCG_casePERSONHOUSENUMBER: TStringField;
    tblRCG_casePERSONEXTRAHOUSENUMBER: TStringField;
    tblRCG_casePERSONMUNICIPALITY: TStringField;
    tblRCG_casePERSONPLACE: TStringField;
    tblRCG_casePERSONPOSTALNUMBER: TStringField;
    tblRCG_casePERSONPOSTALOFFICE: TStringField;
    tblRCG_casePERSONSPOKENLANGUAGES: TStringField;
    cxGrid1DBTableView1RCGID: TcxGridDBColumn;
    cxGrid1DBTableView1SHORTDESCRIPTION: TcxGridDBColumn;
    cxGrid1DBTableView1AREA: TcxGridDBColumn;
    cxGrid1DBTableView1SERVICETYPE: TcxGridDBColumn;
    cxGrid1DBTableView1ROSNUMBERS: TcxGridDBColumn;
    cxGrid1DBTableView1LANGUAGE: TcxGridDBColumn;
    cxGrid1DBTableView1COMMUNICATIONFROM: TcxGridDBColumn;
    cxGrid1DBTableView1STATUS: TcxGridDBColumn;
    cxGrid1DBTableView1RCGPERSONID: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONCOUNTRY: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONADDRESS: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONEMAIL: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONFIRSTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONLASTNAME: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONPHONENUMBER: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONHOUSENUMBER: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONEXTRAHOUSENUMBER: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONMUNICIPALITY: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONPLACE: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONPOSTALNUMBER: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONPOSTALOFFICE: TcxGridDBColumn;
    cxGrid1DBTableView1PERSONSPOKENLANGUAGES: TcxGridDBColumn;
    Panel2: TPanel;
    BitBtn2: TBitBtn;
    BitBtn1: TBitBtn;
    pRCG_case: TDataSetProvider;
    btnRefresh: TSpeedButton;
    procedure btnRefreshClick(Sender: TObject);
  private
    { Private declarations }
    RCG_Iduporabnika : string;
    function PrecitajRCG : boolean;
  public
    { Public declarations }
    pRCG_ID, pROS_ID : Integer;
    pKomunikacija, pDrzavaId : integer;
    pNaziv, pTelefon, pE_mail : string;
    function ObdelajRCG(var RCG_ID, ROS_ID : Integer;
                        var Komunikacija : integer;
                        var Naziv, Telefon, E_mail : string) : boolean;
    procedure PocistiRCG_case;
    function PosljiRCG(RCG_ID, ROS_ID : Integer) : boolean;
  end;

var
  frmRCG_case: TfrmRCG_case;

implementation

{$R *.dfm}

uses UnitListeREC, Service1,uServiceProvider, UnitPrevod, Appglob, Global_params;

procedure TfrmRCG_case.PocistiRCG_case;
begin
  pRCG_ID := 0;
  pROS_ID := 0;
  pKomunikacija := 0;
  pNaziv := '';
  pTelefon := '';
  pE_mail := '';
  pDrzavaId := 0;
end;

procedure TfrmRCG_case.btnRefreshClick(Sender: TObject);
begin
  PrecitajRCG;
end;

function TfrmRCG_case.PrecitajRCG : boolean;
var
  rezultat : OpenedAgentEventsRsTp;
  OK : boolean;

{
"rcgId": 336326,
  "shortDescription": "LJU - lower minstays for FTI staff",
  "area": "Bled > Bled Agency",
  "serviceType": "Informacije",
  "rosNumbers": "",
  "language": "",
  "communicationFrom": "E-pošta",
  "status": "Odprt",
  "rcgPersonId": 748090,
  "personCountry": "Slovenija",
  "personAddress": "",
  "personEmail": "josipa.sverko@meetingpointcroatia.com",
  "personFirstName": "Josipa",
  "personLastName": "Sverko",
  "personPhoneNumber": "",
  "personHouseNumber": "",
  "personExtraHouseNumber": "",
  "personMunicipality": "",
  "personPlace": "",
  "personPostalNumber": "",
  "personPostalOffice": "",
  "personSpokenLanguages": ""


}
  function Odpri_OpenedAgentEvents : boolean;
  var
    Iti : integer;
  begin
    if Length(rezultat.Persons) > 0 then begin

      for Iti := 0 to Length(rezultat.Persons) - 1 do begin
        tblRCG_case.Append;

        tblRCG_caseRCGID.AsInteger := rezultat.Persons[Iti].rcgId;
        tblRCG_caseSHORTDESCRIPTION.AsString := rezultat.Persons[Iti].shortDescription;
        tblRCG_caseAREA.AsString := rezultat.Persons[Iti].area;
        tblRCG_caseSERVICETYPE.AsString := rezultat.Persons[Iti].serviceType;
        try
          if rezultat.Persons[Iti].rosNumbers <> '' then
            tblRCG_caseROSNUMBERS.AsInteger := StrToInt(rezultat.Persons[Iti].rosNumbers);
        except
        end;
        tblRCG_caseLANGUAGE.AsString := rezultat.Persons[Iti].language;
        tblRCG_caseCOMMUNICATIONFROM.AsString := rezultat.Persons[Iti].communicationFrom;
        tblRCG_caseSTATUS.AsString := rezultat.Persons[Iti].status;
        tblRCG_caseRCGPERSONID.AsInteger := rezultat.Persons[Iti].rcgPersonId;
        tblRCG_casePERSONCOUNTRY.AsString := rezultat.Persons[Iti].personCountry;
        tblRCG_casePERSONADDRESS.AsString := rezultat.Persons[Iti].personAddress;
        tblRCG_casePERSONEMAIL.AsString := rezultat.Persons[Iti].personEmail;
        tblRCG_casePERSONFIRSTNAME.AsString := rezultat.Persons[Iti].personFirstName;
        tblRCG_casePERSONLASTNAME.AsString := rezultat.Persons[Iti].personLastName;
        tblRCG_casePERSONPHONENUMBER.AsString := rezultat.Persons[Iti].personPhoneNumber;
        tblRCG_casePERSONHOUSENUMBER.AsString := rezultat.Persons[Iti].personHouseNumber;
        tblRCG_casePERSONEXTRAHOUSENUMBER.AsString := rezultat.Persons[Iti].personExtraHouseNumber;
        tblRCG_casePERSONMUNICIPALITY.AsString := rezultat.Persons[Iti].personMunicipality;
        tblRCG_casePERSONPLACE.AsString := rezultat.Persons[Iti].personPlace;
        tblRCG_casePERSONPOSTALNUMBER.AsString := rezultat.Persons[Iti].personPostalNumber;
        tblRCG_casePERSONPOSTALOFFICE.AsString := rezultat.Persons[Iti].personPostalOffice;
        tblRCG_casePERSONSPOKENLANGUAGES.AsString := rezultat.Persons[Iti].personSpokenLanguages;

        tblRCG_case.Post;
      end;


    end
    else begin
      Result := false;
      MessageDlg(PrevedenTekst('Seznem dogodkov je prazen!'),mtError,[mbOk],0);
    end;
  end;


begin
  try
    OK := false;
    tblRCG_case.Close;
    tblRCG_case.Open;
    tblRCG_case.Delete;      { !!!!! }

    repeat
      rezultat := uServiceProvider.ClientSvc.Service.RcgOpenedAgentEvents(RCG_Iduporabnika);
      OK := rezultat.fault = '';

      if OK then begin
        Odpri_OpenedAgentEvents;
        Result := true;
      end;

      if not OK then
        OK := MessageDlg(PrevedenTekst('Pri povezavi s RCG je prišlo do napake! ')+rezultat.fault+#13#13+
                         PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
    until OK;
  finally
    rezultat.Free;
  end;
end;


function TfrmRCG_case.ObdelajRCG(var RCG_ID, ROS_ID : Integer;
                                 var Komunikacija : integer;
                                 var Naziv, Telefon, E_mail : string) : boolean;
var
  Email : string;
begin
  Result := false;
  if not EmailOsebja(AppGlob.Uporabnik, Email) then begin
    MessageDlg(PrevedenTekst('Napaka - email ni podan'), mtError, [mbOK], 0);
    Exit;
  end;

  RCG_Iduporabnika := Email;


  if PrecitajRCG then

    if ShowModal = mrOK then begin

      if (tblRCG_caseCOMMUNICATIONFROM.AsString = 'E-pošta') OR
         (tblRCG_caseCOMMUNICATIONFROM.AsString = 'E-mail') then
        Komunikacija := 2
      else
        Komunikacija := 1;

      RCG_ID := tblRCG_caseRCGID.AsInteger;
      ROS_ID := tblRCG_caseROSNUMBERS.AsInteger;

      Naziv := Trim(AnsiUpperCase(tblRCG_casePERSONLASTNAME.AsString) + ' ' + AnsiUpperCase(tblRCG_casePERSONFIRSTNAME.AsString));

      Telefon := tblRCG_casePERSONPHONENUMBER.AsString;
      E_mail := tblRCG_casePERSONEMAIL.AsString;


      pRCG_ID  := tblRCG_caseRCGID.AsInteger;
      pROS_ID  := tblRCG_caseROSNUMBERS.AsInteger;
      if (tblRCG_caseCOMMUNICATIONFROM.AsString = 'E-pošta') OR
         (tblRCG_caseCOMMUNICATIONFROM.AsString = 'E-mail') then
        pKomunikacija := 2
      else
        pKomunikacija := 1;
      pNaziv   := Trim(AnsiUpperCase(tblRCG_casePERSONLASTNAME.AsString) + ' ' + AnsiUpperCase(tblRCG_casePERSONFIRSTNAME.AsString));
      pTelefon := tblRCG_casePERSONPHONENUMBER.AsString;
      pE_mail  := tblRCG_casePERSONEMAIL.AsString;

      if (UpperCase(tblRCG_casePERSONCOUNTRY.AsString) = UpperCase('Slovenija')) OR
         (UpperCase(tblRCG_casePERSONCOUNTRY.AsString) = UpperCase('SLOVENIA')) OR
         (Copy(tblRCG_caseSHORTDESCRIPTION.AsString,Length(tblRCG_caseSHORTDESCRIPTION.AsString)-2,2) = 'SI') then
        pDrzavaId := 1;

      Result := true;
    end
    else
      Result := false;


  tblRCG_case.Close;
end;


function TfrmRCG_case.PosljiRCG(RCG_ID, ROS_ID : Integer) : boolean;
var
  rezultat : ResponseType;
  OK : boolean;
begin
  if RCG_SetRosId_prm then begin

    try
      OK := false;
      repeat
        rezultat := uServiceProvider.ClientSvc.Service.RcgSetRosId(IntToStr(RCG_ID), IntToStr(ROS_ID));
        OK := rezultat.fault = '';

        if OK then begin
          Result := true;
        end;

        if not OK then
          OK := MessageDlg(PrevedenTekst('Pri povezavi s RCG je prišlo do napake! ')+rezultat.fault+#13#13+
                           PrevedenTekst('Ali ponovim postopek?'),mtWarning,[mbYes,mbNo],0)=mrNo;
      until OK;
    finally
      rezultat.Free;
    end;

  end;
end;


end.
