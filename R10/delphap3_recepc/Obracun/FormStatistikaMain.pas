unit FormStatistikaMain;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, ExtCtrls, ComCtrls, Menus;

type
  TfrmStatistikaMain = class(TForm)
    StatusBar1: TStatusBar;
    pnlGlava: TPanel;
    cbObrat: TComboBox;
    MainMenu1: TMainMenu;
    Obrauni1: TMenuItem;
    Finannipromet1: TMenuItem;
    Izpisdnevnegaobrauna1: TMenuItem;
    Periodniobraun1: TMenuItem;
    N1: TMenuItem;
    Plaanestoritve1: TMenuItem;
    Plaanestoritvepokategorijah1: TMenuItem;
    Iztrekrecepcije1: TMenuItem;
    Iztrekreceptorja1: TMenuItem;
    Finannipromet2: TMenuItem;
    N2: TMenuItem;
    Zbirnikkreditorjev1: TMenuItem;
    Analitonipregledraunov1: TMenuItem;
    Pregledavansov1: TMenuItem;
    Statistika1: TMenuItem;
    Statistikaobrata1: TMenuItem;
    Statistikakategorij1: TMenuItem;
    Poroilozastatistiniurad1: TMenuItem;
    Stanjegostov1: TMenuItem;
    N3: TMenuItem;
    Neplaanestoritve1: TMenuItem;
    N4: TMenuItem;
    Zasedenostsobe1: TMenuItem;
    Zasedenostnoitve1: TMenuItem;
    N5: TMenuItem;
    Statistikagostov1: TMenuItem;
    Kronologija1: TMenuItem;
    Rezervacije1: TMenuItem;
    Prostoriinstoritve1: TMenuItem;
    N6: TMenuItem;
    Statistikakreditorjev1: TMenuItem;
    Obraunstoritevindavka1: TMenuItem;
    Obraunstoritevindavkaobrat1: TMenuItem;
    Prihodipodnevih1: TMenuItem;
    Pokreditorjih1: TMenuItem;
    Prijaveinrezervacije1: TMenuItem;
    Statistikatipovgostov1: TMenuItem;
    N7: TMenuItem;
    Prometpotipihgostov1: TMenuItem;
    Raunivmirovanju1: TMenuItem;
    Noitvetukajni1: TMenuItem;
    ZbirnikraunovzaZZZS1: TMenuItem;
    Tekoiobrat1: TMenuItem;
    Zavseobrate1: TMenuItem;
    Zbirnikkreditorjev2: TMenuItem;
    Plaanestoritveindavek1: TMenuItem;
    Tekoiobrat2: TMenuItem;
    Zavseobrate2: TMenuItem;
    Periodniobraun2: TMenuItem;
    Tekoiobrat3: TMenuItem;
    Poobratih1: TMenuItem;
    Statistikatipivprogramov1: TMenuItem;
    Noitvetukajnitipiprogramov1: TMenuItem;
    Periodnarealizacija1: TMenuItem;
    Analizakreditorja1: TMenuItem;
    Prometpotipihprogramov1: TMenuItem;
    Periodnarealizkreditorjev1: TMenuItem;
    N8: TMenuItem;
    Plaanestoritvesintetino1: TMenuItem;
    Statistikatipigostovtipiprogramov1: TMenuItem;
    N9: TMenuItem;
    Periodnarealizacijakategorije1: TMenuItem;
    Pripravapodatkovanalitike1: TMenuItem;
    Plaanestoritvepoplailih1: TMenuItem;
    Plaanestoritveanalitino1: TMenuItem;
    Plaanestoritvesintetino2: TMenuItem;
    Poplailih1: TMenuItem;
    Sumarno1: TMenuItem;
    Poplailih2: TMenuItem;
    Sumarno2: TMenuItem;
    Zbirnikkreditnihkartic1: TMenuItem;
    Plaanestoritvesintetinokategorija1: TMenuItem;
    Pregledraunovspopusti1: TMenuItem;
    Prometgostov1: TMenuItem;
    Pregledpopustovobprijavigosta1: TMenuItem;
    N10: TMenuItem;
    Obraunkomercialeapartmaji1: TMenuItem;
    Statistikapoplanikih1: TMenuItem;
    Statistikaposkupinah1: TMenuItem;
    Periodniobraunkategorije1: TMenuItem;
    N11: TMenuItem;
    Obraunpenzionskuhobrokov1: TMenuItem;
    Periodniobraunkomercialeapartmaji1: TMenuItem;
    Blagajnikidnevnik1: TMenuItem;
    Obraungostinskihstoritev1: TMenuItem;
    Plaanestoritvesintetinosumarno1: TMenuItem;
    Statistikapostarostnihskupinah1: TMenuItem;
    Analizaodprtegasalda1: TMenuItem;
    Tekoiobrat4: TMenuItem;
    Vsiobrati1: TMenuItem;
    Analizanoitevposobah1: TMenuItem;
    Realizacijacelotnerecepcije1: TMenuItem;
    Realizacijasamorecepcije1: TMenuItem;
    Kategorije1: TMenuItem;
    Analizabonussistema1: TMenuItem;
    N12: TMenuItem;
    Prometpoosebju1: TMenuItem;
    Obraunturistinetakse1: TMenuItem;
    Sestavljeniizpisi1: TMenuItem;
    Sestavjeniizpisiplaanarealizacija1: TMenuItem;
    N13: TMenuItem;
    Sestavjeniizpisikorienarealizacija1: TMenuItem;
    Noitvetukajnidrave1: TMenuItem;
    Brutopregled1: TMenuItem;
    Netopregled1: TMenuItem;
    Pregledavansnihraunov1: TMenuItem;
    Zapadlostekovpobanki1: TMenuItem;
    Obaundavkapodatumuplaila1: TMenuItem;
    ZbirnikWEBplail1: TMenuItem;
    Analizaodprtegasaldasamorecepcija1: TMenuItem;
    Tekoiobrat5: TMenuItem;
    Vsiobrati2: TMenuItem;
    Kategorije2: TMenuItem;
    Poplailihinplanikih1: TMenuItem;
    Prihodipodnevihkategorije1: TMenuItem;
    Storniranirauni1: TMenuItem;
    Raunudobavnice1: TMenuItem;
    Obraunkomercialeapartmajisobe1: TMenuItem;
    Seznamgostzovpopogodbi1: TMenuItem;
    Natrtovanenoitve1: TMenuItem;
    Tekoiobrat6: TMenuItem;
    Vsiobrati3: TMenuItem;
    Kategorije3: TMenuItem;
    Poobratih2: TMenuItem;
    Poobratihexcel1: TMenuItem;
    N14: TMenuItem;
    Racunizadanezavezance1: TMenuItem;
    N15: TMenuItem;
    TekoiobratExcel1: TMenuItem;
    VsiobratiExcel1: TMenuItem;
    Pripravapodatkov1: TMenuItem;
    Postoritvah1: TMenuItem;
    Postoritvahexcel1: TMenuItem;
    Izpis1: TMenuItem;
    Excel1: TMenuItem;
    Promettipigostovtipiprogramov1: TMenuItem;
    Analizaplaanihnoitevposobah1: TMenuItem;
    Raunireprezentanca1: TMenuItem;
    Internarealizacija1: TMenuItem;
    Obraundelovnihnalogov1: TMenuItem;
    Prometpovrstahplail1: TMenuItem;
    Podnevih1: TMenuItem;
    Sumarno3: TMenuItem;
    Stoplistadolg1: TMenuItem;
    Dinamikanoitevpokreditorjih1: TMenuItem;
    Stoplistadolnikov1: TMenuItem;
    Raunivdolgu1: TMenuItem;
    Vsiobrati4: TMenuItem;
    Analizaprodanihsob1: TMenuItem;
    Nartovaneprodanesobe1: TMenuItem;
    Poraunih1: TMenuItem;
    Poplanikihskupinah1: TMenuItem;
    N16: TMenuItem;
    Raunivdolguexcel1: TMenuItem;
    Stoplistadolnikovexcel1: TMenuItem;
    Storniraniraunivrednost1: TMenuItem;
    Postoritvah2: TMenuItem;
    N17: TMenuItem;
    Tekoiobratexcel2: TMenuItem;
    Vsiobratiexcel2: TMenuItem;
    Postoritvahexcel2: TMenuItem;
    MangerFlash1: TMenuItem;
    StatistikaPZDUDU1: TMenuItem;
    btnClose: TButton;
    Kapacitetehotela1: TMenuItem;
    Sinhronizacijazasedenosti1: TMenuItem;
    Podaljanjekapacitet1: TMenuItem;
    Pripravakapacitet1: TMenuItem;
    Obraunturistiniboni1: TMenuItem;
    N18: TMenuItem;
    Sifrantprostorov1: TMenuItem;
    Sifranttipovprostorov1: TMenuItem;
    Analizaodprtegasaldastaro1: TMenuItem;
    ekoiobrat1: TMenuItem;
    Vsiobrati5: TMenuItem;
    Kategorije4: TMenuItem;
    Postoritvah3: TMenuItem;
    N19: TMenuItem;
    ekoiobratexcel1: TMenuItem;
    Vsiobratiexcel3: TMenuItem;
    Postoritvahexcel3: TMenuItem;
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbObratChange(Sender: TObject);
    procedure Kronologija1Click(Sender: TObject);
    procedure Izpisdnevnegaobrauna1Click(Sender: TObject);
    procedure Periodniobraun1Click(Sender: TObject);
    procedure Plaanestoritve1Click(Sender: TObject);
    procedure Plaanestoritvepokategorijah1Click(Sender: TObject);
    procedure Neplaanestoritve1Click(Sender: TObject);
    procedure Iztrekrecepcije1Click(Sender: TObject);
    procedure Iztrekreceptorja1Click(Sender: TObject);
    procedure Zbirnikkreditorjev1Click(Sender: TObject);
    procedure Analitonipregledraunov1Click(Sender: TObject);
    procedure Pregledavansov1Click(Sender: TObject);
    procedure Statistikaobrata1Click(Sender: TObject);
    procedure Statistikakategorij1Click(Sender: TObject);
    procedure Stanjegostov1Click(Sender: TObject);
    procedure Zasedenostsobe1Click(Sender: TObject);
    procedure Zasedenostnoitve1Click(Sender: TObject);
    procedure Statistikagostov1Click(Sender: TObject);
    procedure Prostoriinstoritve1Click(Sender: TObject);
    procedure Obraunstoritevindavka1Click(Sender: TObject);
    procedure Obraunstoritevindavkaobrat1Click(Sender: TObject);
    procedure Prihodipodnevih1Click(Sender: TObject);
    procedure Pokreditorjih1Click(Sender: TObject);
    procedure Prijaveinrezervacije1Click(Sender: TObject);
    procedure Statistikatipovgostov1Click(Sender: TObject);
    procedure Prometpotipihgostov1Click(Sender: TObject);
    procedure Raunivmirovanju1Click(Sender: TObject);
    procedure Noitvetukajni1Click(Sender: TObject);
    procedure ZbirnikraunovzaZZZS1Click(Sender: TObject);
    procedure Tekoiobrat1Click(Sender: TObject);
    procedure Zavseobrate1Click(Sender: TObject);
    procedure Tekoiobrat2Click(Sender: TObject);
    procedure Zavseobrate2Click(Sender: TObject);
    procedure Tekoiobrat3Click(Sender: TObject);
    procedure Poobratih1Click(Sender: TObject);
    procedure Statistikatipivprogramov1Click(Sender: TObject);
    procedure Noitvetukajnitipiprogramov1Click(Sender: TObject);
    procedure Analizakreditorja1Click(Sender: TObject);
    procedure Prometpotipihprogramov1Click(Sender: TObject);
    procedure Periodnarealizkreditorjev1Click(Sender: TObject);
    procedure Plaanestoritvesintetino1Click(Sender: TObject);
    procedure Statistikatipigostovtipiprogramov1Click(Sender: TObject);
    procedure Periodnarealizacijakategorije1Click(Sender: TObject);
    procedure Pripravapodatkovanalitike1Click(Sender: TObject);
    procedure Plaanestoritvepoplailih1Click(Sender: TObject);
    procedure Poplailih1Click(Sender: TObject);
    procedure Sumarno1Click(Sender: TObject);
    procedure Poplailih2Click(Sender: TObject);
    procedure Sumarno2Click(Sender: TObject);
    procedure Zbirnikkreditnihkartic1Click(Sender: TObject);
    procedure Plaanestoritvesintetinokategorija1Click(Sender: TObject);
    procedure Prometgostov1Click(Sender: TObject);
    procedure Pregledpopustovobprijavigosta1Click(Sender: TObject);
    procedure Obraunkomercialeapartmaji1Click(Sender: TObject);
    procedure Statistikapoplanikih1Click(Sender: TObject);
    procedure Statistikaposkupinah1Click(Sender: TObject);
    procedure Periodniobraunkategorije1Click(Sender: TObject);
    procedure Obraunpenzionskuhobrokov1Click(Sender: TObject);
    procedure Periodniobraunkomercialeapartmaji1Click(Sender: TObject);
    procedure Blagajnikidnevnik1Click(Sender: TObject);
    procedure Plaanestoritvesintetinosumarno1Click(Sender: TObject);
    procedure Statistikapostarostnihskupinah1Click(Sender: TObject);
    procedure Tekoiobrat4Click(Sender: TObject);
    procedure Analizanoitevposobah1Click(Sender: TObject);
    procedure Realizacijacelotnerecepcije1Click(Sender: TObject);
    procedure Realizacijasamorecepcije1Click(Sender: TObject);
    procedure Kategorije1Click(Sender: TObject);
    procedure Analizabonussistema1Click(Sender: TObject);
    procedure Prometpoosebju1Click(Sender: TObject);
    procedure Obraunturistinetakse1Click(Sender: TObject);
    procedure Sestavjeniizpisiplaanarealizacija1Click(Sender: TObject);
    procedure Sestavjeniizpisikorienarealizacija1Click(Sender: TObject);
    procedure Noitvetukajnidrave1Click(Sender: TObject);
    procedure Brutopregled1Click(Sender: TObject);
    procedure Netopregled1Click(Sender: TObject);
    procedure Pregledavansnihraunov1Click(Sender: TObject);
    procedure Zapadlostekovpobanki1Click(Sender: TObject);
    procedure Obaundavkapodatumuplaila1Click(Sender: TObject);
    procedure Tekoiobrat5Click(Sender: TObject);
    procedure Vsiobrati2Click(Sender: TObject);
    procedure Kategorije2Click(Sender: TObject);
    procedure Poplailihinplanikih1Click(Sender: TObject);
    procedure Prihodipodnevihkategorije1Click(Sender: TObject);
    procedure Storniranirauni1Click(Sender: TObject);
    procedure Raunudobavnice1Click(Sender: TObject);
    procedure Obraunkomercialeapartmajisobe1Click(Sender: TObject);
    procedure Seznamgostzovpopogodbi1Click(Sender: TObject);
    procedure Natrtovanenoitve1Click(Sender: TObject);
    procedure Tekoiobrat6Click(Sender: TObject);
    procedure Vsiobrati3Click(Sender: TObject);
    procedure Kategorije3Click(Sender: TObject);
    procedure Poobratih2Click(Sender: TObject);
    procedure Poobratihexcel1Click(Sender: TObject);
    procedure Racunizadanezavezance1Click(Sender: TObject);
    procedure TekoiobratExcel1Click(Sender: TObject);
    procedure VsiobratiExcel1Click(Sender: TObject);
    procedure Vsiobrati1Click(Sender: TObject);
    procedure Pripravapodatkov1Click(Sender: TObject);
    procedure Postoritvah1Click(Sender: TObject);
    procedure Postoritvahexcel1Click(Sender: TObject);
    procedure Excel1Click(Sender: TObject);
    procedure Izpis1Click(Sender: TObject);
    procedure Promettipigostovtipiprogramov1Click(Sender: TObject);
    procedure Analizaplaanihnoitevposobah1Click(Sender: TObject);
    procedure Raunireprezentanca1Click(Sender: TObject);
    procedure Internarealizacija1Click(Sender: TObject);
    procedure Obraundelovnihnalogov1Click(Sender: TObject);
    procedure Prometpovrstahplail1Click(Sender: TObject);
    procedure Podnevih1Click(Sender: TObject);
    procedure Sumarno3Click(Sender: TObject);
    procedure Dinamikanoitevpokreditorjih1Click(Sender: TObject);
    procedure Raunivdolgu1Click(Sender: TObject);
    procedure Stoplistadolnikov1Click(Sender: TObject);
    procedure Vsiobrati4Click(Sender: TObject);
    procedure Analizaprodanihsob1Click(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Nartovaneprodanesobe1Click(Sender: TObject);
    procedure Poraunih1Click(Sender: TObject);
    procedure Poplanikihskupinah1Click(Sender: TObject);
    procedure Raunivdolguexcel1Click(Sender: TObject);
    procedure Stoplistadolnikovexcel1Click(Sender: TObject);
    procedure Storniraniraunivrednost1Click(Sender: TObject);
    procedure Postoritvah2Click(Sender: TObject);
    procedure Tekoiobratexcel2Click(Sender: TObject);
    procedure Vsiobratiexcel2Click(Sender: TObject);
    procedure Postoritvahexcel2Click(Sender: TObject);
    procedure MangerFlash1Click(Sender: TObject);
    procedure StatistikaPZDUDU1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Podaljanjekapacitet1Click(Sender: TObject);
    procedure Pripravakapacitet1Click(Sender: TObject);
    procedure Sinhronizacijazasedenosti1Click(Sender: TObject);
    procedure Obraunturistiniboni1Click(Sender: TObject);
    procedure Sifrantprostorov1Click(Sender: TObject);
    procedure Sifranttipovprostorov1Click(Sender: TObject);
    procedure ekoiobrat1Click(Sender: TObject);
    procedure Vsiobrati5Click(Sender: TObject);
    procedure Kategorije4Click(Sender: TObject);
    procedure Postoritvah3Click(Sender: TObject);
    procedure ekoiobratexcel1Click(Sender: TObject);
    procedure Vsiobratiexcel3Click(Sender: TObject);
    procedure Postoritvahexcel3Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmStatistikaMain: TfrmStatistikaMain;

implementation

uses
  DataObracun, FormIzbiraDatuma, FormIzbiraOdDoDatuma, FormStatistika, 
  FormQR_PeriodObrac, FormIztrzek, FormQR_PlacaneStor, FormAvansi, 
  FormStanjeGostov, FormZasedenost_noci, FormZasedenost_sobe, DataSQL, 
  FormIzpisObracuna, FormIztrzekReceptor, FormNeplacStor, FormQR_Statist_SURS, 
  FormKronolog, FormQR_FinPromet, FormAnaliticniRacuni, FormQR_ZbirKred, 
  FormStat_gosti, FormStat_rezerv, FormStat_ProstoriStoritve, FormProm_kreditor, 
  FormQR_AnalitPlacaneStor, FormRezerv_kreditor, FormPrijave_Rezerv, 
  FormStat_tipi_gostov, FormPromet_tipi_gostov, FormQR_RacuniMirovanje, 
  Global_params, FormNocitve_tukaj, FormQR_ZbirnikRacZZZS, OdjavaGlob, 
  UnitKonvertSQL, FormQR_PeriodRealizac, FormAnaliza_kreditor, 
  FormRealizacija_kreditor, FormQR_SintetPlacaneStor, FormStat_TG_TP, 
  FormQR_PlacStorPoPlacilih, FormQR_ZbirKartic, FormQR_Racuni_popusti, 
  FormPromet_gosti, FormQR_Prijava_popusti, FormQR_ObracunApart, 
  FormQR_PeriodObracKat, FormQR_ObracPenzObr, FormQR_PeriodObracApart, 
  FormQR_BlagDnev, FormQR_ObracunGast, FormStat_starost_skup, 
  FormQR_AnalizaSalda, FormAnalizaSob, FormBonus_posredniki, FormPromet_osebje, 
  FormQR_PeriodTaks, FormSestavljenIzpis, FormAvansniRacuni, 
  FormQR_ZapadlostCekov, FormQR_ZbirWebPlacil, FormQR_RacuniStorno, 
  FormQR_ObracunApartSobe, FormGosti_kreditor, FormNocitve_tukaj_TG_TP, 
  FormQR_Statist_SURS_obrati, FormQR_Racuni_DZ, FormPromet_TG_TP, 
  FormPlacAnalizaSob, AppGlob, FormQR_Racuni_Reprezent, FormInternaReal, 
  FormDelovniNalogi, FormPromet_vrsta_plac, FormQR_RacuniDolg, FormDinamika_noc, 
  FormAnalizaProdSob, FormSobe_tukaj_TG_TP, FormQR_Racuni_popusti_skupine, 
  FormQR_RacuniStorno_Vred, UnitPrivilegiji, FormFlash, FormProm_PZDU, 
  FireDAC.Comp.Client,FormCitanjeOsebe,FormCitanjeOsebeAD, FormT_BON,
  FormProstori_S, FormTipiProstorov_S, DataKronologija;

{$R *.DFM}

procedure TfrmStatistikaMain.FormActivate(Sender: TObject);
begin
  dmObracun.TekocaOseba := AppGlob.Uporabnik;
  dmObracun.ImeTekoceOsebe := AppGlob.UporabnikovNaziv;


  if (UpperCase(Application.Title) = 'STATISTIKA') OR (Recepcija_prm='BLED_GHT') OR (Recepcija_prm='KRKA_ZDR') OR (Recepcija_prm='HIT') then begin
    if PrioriteteDaNe then
      privilegiji.Nastavi_Menije(true,MainMenu1,AppGlob.Uporabnik,67);
  end;

  if (UpperCase(Application.Title) = 'STATISTIKA') then begin

    if (AppTitle_prm<>'') then
      Application.Title := Application.Title + ' ' + AppTitle_prm;

    if (AppIcon_prm<>'') AND (FileExists(ExeFilePath + AppIcon_prm)) then
      Application.Icon.LoadFromFile(ExeFilePath + AppIcon_prm);

  end;


  Pripravapodatkovanalitike1.Visible := (UpperCase(AppGlob.UporabniskoIme) = 'ROS') OR
                                        Glob_PlacaneStor;

  Pripravapodatkov1.Visible := (UpperCase(AppGlob.UporabniskoIme) = 'ROS') OR
                                        Glob_PlacaneStor;



//KonvertSQL.Zapisi_SQL_Stavke;   // !!!!!
end;

procedure TfrmStatistikaMain.FormCreate(Sender: TObject);

  function GetEnvVarValue(const VarName: string): string;
  var
    BufSize: Integer;  // buffer size required for value
  begin
    // Get required buffer size (inc. terminal #0)
    BufSize := GetEnvironmentVariable(PChar(VarName), nil, 0);
    if BufSize > 0 then
    begin
      // Read env var value into result string
      SetLength(Result, BufSize - 1);
      GetEnvironmentVariable(PChar(VarName),
        PChar(Result), BufSize);
    end
    else
      // No such environment variable
      Result := '';
  end;

begin
  InicializirajGlobalneParametre;

  if WinMinimize_prm AND (UpperCase(Application.Title) <> 'STATISTIKA') then begin
    Self.BorderIcons := [biSystemMenu,biMaximize];
  end;
  {
  if (Application.Title = 'Statistika') AND (PdoxUsrs_prm <> '') then begin
    if Pos('TEMP',PdoxUsrs_prm) <> 0  then begin
      FDManager.NetFileDir := GetEnvVarValue('TEMP');
//      ShowMessage(FDManager.NetFileDir);
    end
    else
      FDManager.NetFileDir := PdoxUsrs_prm;
;
  end;
  }

  with cbObrat,dmObracun do
    begin
      Items.Assign(SeznamObratov);
      cbObrat.ItemIndex := PozicijaObrata(TekociObrat);
    end;

  if Mirovanje_prm then
    Raunivmirovanju1.Visible := true
  else
    Raunivmirovanju1.Visible := false;

  if TipPrograma_prm then begin
    Statistikatipivprogramov1.Visible := true;
    Noitvetukajnitipiprogramov1.Visible := true;
    Noitvetukajni1.Caption := 'Noèitve tukajšni - tipi gostov';

    Prometpotipihprogramov1.Visible := true;
  end
  else begin
    Statistikatipivprogramov1.Visible := false;
    Noitvetukajnitipiprogramov1.Visible := false;
    Noitvetukajni1.Caption := 'Noèitve tukajšni';

    Prometpotipihprogramov1.Visible := false;
  end;

  if Recepcija_prm = 'DOBRNA' then begin
    ZbirnikraunovzaZZZS1.Visible := true;

    Periodniobraun1.Visible := false;
    Periodniobraun2.Visible := true;

    Zbirnikkreditorjev1.Visible := false;
    Zbirnikkreditorjev2.Visible := true;

    Obraunstoritevindavka1.Visible := false;
    Plaanestoritveindavek1.Visible := true;
    Plaanestoritve1.Caption := 'Plaèane storitve analitièno';
    Plaanestoritvepokategorijah1.Visible := false;
    Plaanestoritvesintetinokategorija1.Visible := false;
  end
  else if Recepcija_prm = 'ZDR_DOM' then begin
    ZbirnikraunovzaZZZS1.Visible := false;

    Periodniobraun1.Visible := false;
    Periodniobraun2.Visible := true;

    Zbirnikkreditorjev1.Visible := false;
    Zbirnikkreditorjev2.Visible := true;

    Obraunstoritevindavka1.Visible := false;
    Plaanestoritveindavek1.Visible := true;
    Plaanestoritve1.Caption := 'Plaèane storitve analitièno';
    Plaanestoritvepokategorijah1.Visible := false;
    Plaanestoritvesintetinokategorija1.Visible := false;
  end
  else begin
    ZbirnikraunovzaZZZS1.Visible := false;

    Periodniobraun1.Visible := true;
    Periodniobraun2.Visible := false;

    Zbirnikkreditorjev1.Visible := true;
    Zbirnikkreditorjev2.Visible := false;

    Obraunstoritevindavka1.Visible := true;
    Plaanestoritveindavek1.Visible := false;
  end;

  if (Recepcija_prm = 'HIT') OR Obrac_PoPlacilih_prm then begin
    Plaanestoritve1.Visible := false;
    Plaanestoritvepokategorijah1.Visible := false;
    Plaanestoritvesintetino1.Visible := false;
    Plaanestoritvesintetinokategorija1.Visible := false;
    Plaanestoritvesintetinosumarno1.Visible := false;

    if BlokadaStatGost_prm then
      Statistikagostov1.Visible := false;
  end
  else begin
    Plaanestoritveanalitino1.Visible := false;
    Plaanestoritvesintetino2.Visible := false;
    Plaanestoritvepoplailih1.visible := false;
  end;

  if VecKategorij_prm then begin
    Periodniobraunkategorije1.Visible := true;
    Periodnarealizacijakategorije1.Visible := true;
    Obraunstoritevindavkaobrat1.Visible := true;
    Plaanestoritvepokategorijah1.Visible := true;
    Plaanestoritvesintetinokategorija1.Visible := true;
    Statistikakategorij1.Visible := true;
    Kategorije3.Visible := true;
    Prihodipodnevihkategorije1.Visible := true;
  end
  else begin
    Periodniobraunkategorije1.Visible := false;
    Periodnarealizacijakategorije1.Visible := false;
    Obraunstoritevindavkaobrat1.Visible := false;
    Plaanestoritvepokategorijah1.Visible := false;
    Plaanestoritvesintetinokategorija1.Visible := false;
    Statistikakategorij1.Visible := false;
    Kategorije3.Visible := false;
    Prihodipodnevihkategorije1.Visible := false;
  end;

  if (Recepcija_prm = 'OLIMJE') OR ObracunNajem_prm then begin
    Obraunkomercialeapartmaji1.Visible := true;
    Periodniobraunkomercialeapartmaji1.Visible := true;
  end
  else begin
    Obraunkomercialeapartmaji1.Visible := false;
    Periodniobraunkomercialeapartmaji1.Visible := false;
  end;

  Analizaodprtegasalda1.Visible := AnalizaSalda_prm;

  Analizaodprtegasaldastaro1.Visible := (Recepcija_prm='KRKA_ZDR') and (Date <= EncodeDate(2025, 1, 31));

  Vsiobrati1.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  Kategorije1.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  VsiobratiExcel1.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  Postoritvah1.Visible := AnalizaSalda_prm AND ((Recepcija_prm='KRKA_ZDR') OR AnalizaSalda_Stor_prm);
  Postoritvahexcel1.Visible := AnalizaSalda_prm AND ((Recepcija_prm='KRKA_ZDR') OR AnalizaSalda_Stor_prm);

  Vsiobrati2.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  Kategorije2.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  Postoritvah2.Visible := AnalizaSalda_prm AND ((Recepcija_prm='KRKA_ZDR') OR AnalizaSalda_Stor_prm);
  Vsiobratiexcel2.Visible := AnalizaSalda_prm AND (Recepcija_prm<>'KRKA_ZDR');
  Postoritvahexcel2.Visible := AnalizaSalda_prm AND ((Recepcija_prm='KRKA_ZDR') OR AnalizaSalda_Stor_prm);

  Analizaodprtegasaldasamorecepcija1.Visible := AnalizaSalda_prm AND ((Recepcija_prm='HIT') OR (Recepcija_prm='KRKA_ZDR'));

  Analizabonussistema1.Visible := BonusSistem_prm;

  Pregledavansov1.Visible := not AvansJeRacun_prm;
  Pregledavansnihraunov1.Visible := AvansJeRacun_prm;
  Obaundavkapodatumuplaila1.Visible := AvansJeRacun_prm;
  Zapadlostekovpobanki1.Visible := PlaciloCek_prm <> 0;

  StatistikaPZDUDU1.Visible := Recepcija_prm = 'DELFIN';

  ZbirnikWEBplail1.Visible := WebPlacila_prm;

  Internarealizacija1.Visible := Recepcija_prm = 'HIT';
  Obraundelovnihnalogov1.Visible := DelovniNalog_prm;

  if ((Recepcija_prm = 'PALACE') AND (not Prevedi_prm)) OR (Recepcija_prm = 'BLED_GHT') then begin
    Statistikatipovgostov1.Visible := false;
    Statistikatipivprogramov1.Visible := false;
    Noitvetukajni1.Visible := false;
    Noitvetukajnitipiprogramov1.Visible := false;
    Noitvetukajnidrave1.Visible := false;
  end;

  Stoplistadolg1.Visible := PlaciloDolg_prm <> 0;

  Sestavljeniizpisi1.Visible := not Racun_IT_prm;

  MangerFlash1.Visible := (Recepcija_prm = 'LARIX') OR ManagerFlash_prm;

  Obraunturistiniboni1.Visible := TB_prm;
end;

procedure TfrmStatistikaMain.FormShow(Sender: TObject);
begin
  if (UpperCase(Application.Title) = 'STATISTIKA') then begin
    if FDprijava then Begin
      if not frmcitanjeosebeAD.PrecitajOsebo(appglob.Uporabnik) then
        Application.Terminate
      else begin
        dmKronologija.VpisiKronologijo(dmObracun.TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
        KonvertSQL.debug := false;
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
      end;
    end
    else begin
      if not frmCitanjeOsebe.PrecitajOsebo(appglob.Uporabnik,Preverigeslo_prm) then
        Application.Terminate
      else begin
        dmKronologija.VpisiKronologijo(dmObracun.TekociObrat,  AppGlob.Uporabnik,now,'PRIJAVA V APLIKACIJO '+UpperCase(Application.Title)+' ŠIFRA OSEBE: '+ AppGlob.Uporabnik.ToString + ' ' + AppGlob.UporabnikovNaziv);
        KonvertSQL.debug := false;
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('');
      end;
    end;
  end;
end;

procedure TfrmStatistikaMain.cbObratChange(Sender: TObject);
begin
  try
    with dmObracun do
      TekociObrat := SifraObrataIzPozicije(cbObrat.ItemIndex);
  except
  end;
end;

procedure TfrmStatistikaMain.Kronologija1Click(Sender: TObject);
begin
  try
    if frmKronologija = nil then begin
      frmKronologija:=TfrmKronologija.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmKronologija');
      Prevedi_formo(19, frmKronologija);
    end;

    frmKronologija.ObdelajPregledKronologije;
  finally
    frmKronologija.Free;
    frmKronologija:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Izpisdnevnegaobrauna1Click(Sender: TObject);
begin
  try
    if QRDnevniObrac = nil then begin
      QRDnevniObrac:=TQRDnevniObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRDnevniObrac');
      Prevedi_formo(19, QRDnevniObrac);
    end;

    with dmObracun do
      if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then begin

        with QRDnevniObrac do begin
//          AnalitikaPrijav := true;
          AnalitikaPrijav := AnalitikaObr_prm;

          try
            QuickReport.Preview;
            {QuickReport.Print;}

          except
            QuickReport.QRPrinter.Free;
            QuickReport.QRPrinter := nil;
          end;
        end;

      end;
  finally
    QRDnevniObrac.Free;
    QRDnevniObrac:=Nil;
  end;


  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Periodniobraun1Click(Sender: TObject);
begin
  try
    if QRPeriodObrac = nil then begin
      QRPeriodObrac:=TQRPeriodObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPeriodObrac');
      Prevedi_formo(19, QRPeriodObrac);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajPeriodniObracun(false);
  finally
    QRPeriodObrac.Free;
    QRPeriodObrac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat3Click(Sender: TObject);
begin
  try
    if QRPeriodObrac = nil then begin
      QRPeriodObrac:=TQRPeriodObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPeriodObrac');
      Prevedi_formo(19, QRPeriodObrac);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajPeriodniObracun(false);
  finally
    QRPeriodObrac.Free;
    QRPeriodObrac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poobratih1Click(Sender: TObject);
var
  ObratTmp,I : LongInt;
begin
  try
    if QRPeriodObrac = nil then begin
      QRPeriodObrac:=TQRPeriodObrac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPeriodObrac');
      Prevedi_formo(19, QRPeriodObrac);
    end;

    with dmObracun do begin
      if IzbranDatumOdDoOK(2,0) then
        if SporociloPotrdi('Izpis poroèila na tiskalnik?') then begin
          ObratTmp := TekociObrat;
          for I:=0 to SeznamObratov.Count-1 do begin
            TekociObrat := Integer(SeznamObratov.Objects[I]);
            TiskajPeriodniObracun(true);
          end;
          TekociObrat := ObratTmp;
        end;
    end;
  finally
    QRPeriodObrac.Free;
    QRPeriodObrac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Periodniobraunkategorije1Click(
  Sender: TObject);
begin
  try
    if QR_PeriodObrKat = nil then begin
      QR_PeriodObrKat:=TQR_PeriodObrKat.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PeriodObrKat');
      Prevedi_formo(19, QR_PeriodObrKat);
    end;

    if IzbranDatumOdDoOK(2,1) then
      TiskajPeriodniObracunKategorij;
  finally
    QR_PeriodObrKat.Free;
    QR_PeriodObrKat:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Periodnarealizacijakategorije1Click(
  Sender: TObject);
begin
  try
    if QR_PeriodRealizac = nil then begin
      QR_PeriodRealizac:=TQR_PeriodRealizac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PeriodRealizac');
      Prevedi_formo(19, QR_PeriodRealizac);
    end;

    if IzbranDatumOdDoOK(2,1) then
      TiskajPeriodnoRealizacijo(2,1);
  finally
    QR_PeriodRealizac.Free;
    QR_PeriodRealizac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat2Click(Sender: TObject);
begin
  try
    if QRPlacaneStor = nil then begin
      QRPlacaneStor:=TQRPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
      Prevedi_formo(19, QRPlacaneStor);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritve(1,0,false,false, false);
  finally
    QRPlacaneStor.Free;
    QRPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zavseobrate2Click(Sender: TObject);
begin
  try
    if QRPlacaneStor = nil then begin
      QRPlacaneStor:=TQRPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
      Prevedi_formo(19, QRPlacaneStor);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritve(1,0,false,true, false);
  finally
    QRPlacaneStor.Free;
    QRPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunstoritevindavka1Click(Sender: TObject);
begin
  try
    if QRPlacaneStor = nil then begin
      QRPlacaneStor:=TQRPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
      Prevedi_formo(19, QRPlacaneStor);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritve(1,0,false,false, false);
  finally
    QRPlacaneStor.Free;
    QRPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obaundavkapodatumuplaila1Click(
  Sender: TObject);
begin
  try
    if QRPlacaneStor = nil then begin
      QRPlacaneStor:=TQRPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
      Prevedi_formo(19, QRPlacaneStor);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritve(3,0,false,false, false);
  finally
    QRPlacaneStor.Free;
    QRPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunstoritevindavkaobrat1Click(
  Sender: TObject);
begin
  try
    if QRPlacaneStor = nil then begin
      QRPlacaneStor:=TQRPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacaneStor');
      Prevedi_formo(19, QRPlacaneStor);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritve(2,0,false,false, false);
  finally
    QRPlacaneStor.Free;
    QRPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Plaanestoritve1Click(Sender: TObject);
begin
  try
    if QRAnalitPlacaneStor = nil then begin
      QRAnalitPlacaneStor:=TQRAnalitPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRAnalitPlacaneStor');
      Prevedi_formo(19, QRAnalitPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajAnalitikoPlacaneStoritve(1);
  finally
    QRAnalitPlacaneStor.Free;
    QRAnalitPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Plaanestoritvesintetino1Click(
  Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(1);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Plaanestoritvesintetinokategorija1Click(
  Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,1) then
      ObdelajSintetikoPlacaneStoritve(6);
//      ObdelajSintetikoPlacaneStoritve(2);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Plaanestoritvepokategorijah1Click(
  Sender: TObject);
begin
  try
    if QRAnalitPlacaneStor = nil then begin
      QRAnalitPlacaneStor:=TQRAnalitPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRAnalitPlacaneStor');
      Prevedi_formo(19, QRAnalitPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,1) then
      ObdelajAnalitikoPlacaneStoritve(6);
//      ObdelajAnalitikoPlacaneStoritve(2);
  finally
    QRAnalitPlacaneStor.Free;
    QRAnalitPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunkomercialeapartmaji1Click(
  Sender: TObject);
begin
  try
    if QRObracunApart = nil then begin
      QRObracunApart:=TQRObracunApart.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRObracunApart');
      Prevedi_formo(19, QRObracunApart);
    end;

    if IzbranDatumOdDoOK(2,1) then
      ObdelajObracunApartmajev(2);
  finally
    QRObracunApart.Free;
    QRObracunApart:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Periodniobraunkomercialeapartmaji1Click(
  Sender: TObject);
begin
  try
    if QR_PeriodObrApart = nil then begin
      QR_PeriodObrApart:=TQR_PeriodObrApart.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PeriodObrApart');
      Prevedi_formo(19, QR_PeriodObrApart);
    end;

    if IzbranDatumOdDoOK(2,1) then
      TiskajPeriodniObracunApartmajev;
  finally
    QR_PeriodObrApart.Free;
    QR_PeriodObrApart:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poplailih1Click(Sender: TObject);
begin
  try
    if QRAnalitPlacaneStor = nil then begin
      QRAnalitPlacaneStor:=TQRAnalitPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRAnalitPlacaneStor');
      Prevedi_formo(19, QRAnalitPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajAnalitikoPlacaneStoritve(1);
  finally
    QRAnalitPlacaneStor.Free;
    QRAnalitPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sumarno1Click(Sender: TObject);
begin
  try
    if QRAnalitPlacaneStor = nil then begin
      QRAnalitPlacaneStor:=TQRAnalitPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRAnalitPlacaneStor');
      Prevedi_formo(19, QRAnalitPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajAnalitikoPlacaneStoritve(3);
  finally
    QRAnalitPlacaneStor.Free;
    QRAnalitPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poplailih2Click(Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(1);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poplailihinplanikih1Click(Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(4);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Raunudobavnice1Click(Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(5);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sumarno2Click(Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(3);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Plaanestoritvesintetinosumarno1Click(
  Sender: TObject);
begin
  try
    if QRSintetPlacaneStor = nil then begin
      QRSintetPlacaneStor:=TQRSintetPlacaneStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRSintetPlacaneStor');
      Prevedi_formo(19, QRSintetPlacaneStor);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajSintetikoPlacaneStoritve(3);
  finally
    QRSintetPlacaneStor.Free;
    QRSintetPlacaneStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pripravapodatkovanalitike1Click(
  Sender: TObject);
begin
  if IzbranDatumOdDoOK(1,0) then
    if SporociloPotrdi('Potrdi pripravo podatkov o analitiki plaèanih storitev') then begin

      dmObracun.Obdelaj_PripraviAnalitikoPlacaneStoritve;

      SplosnoSporocilo('Postopek je zakljuèen');

    end;
end;

procedure TfrmStatistikaMain.Plaanestoritvepoplailih1Click(
  Sender: TObject);
begin
  try
    if QRPlacStorPoPlacilih = nil then begin
      QRPlacStorPoPlacilih:=TQRPlacStorPoPlacilih.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPlacStorPoPlacilih');
      Prevedi_formo(19, QRPlacStorPoPlacilih);
    end;

    if IzbranDatumOdDoOK(1,0) then
      ObdelajPlacaneStoritvePoPlacilih(1);
  finally
    QRPlacStorPoPlacilih.Free;
    QRPlacStorPoPlacilih:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Neplaanestoritve1Click(Sender: TObject);
begin
  try
    if frmNeplacStor = nil then begin
      frmNeplacStor:=TfrmNeplacStor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNeplacStor');
      Prevedi_formo(19, frmNeplacStor);
    end;

    frmNeplacStor.ObdelajPregledNeplacanihStoritev;
  finally
    frmNeplacStor.Free;
    frmNeplacStor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Iztrekrecepcije1Click(Sender: TObject);
begin
  try
    if frmIztrzek = nil then begin
      frmIztrzek:=TfrmIztrzek.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIztrzek');
      Prevedi_formo(19, frmIztrzek);
    end;

    frmIztrzek.ObdelajIztrzekRecepcije(1);
  finally
    frmIztrzek.Free;
    frmIztrzek:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Iztrekreceptorja1Click(Sender: TObject);
begin
  try
    if frmIztrzekReceptor = nil then begin
      frmIztrzekReceptor:=TfrmIztrzekReceptor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmIztrzekReceptor');
      Prevedi_formo(19, frmIztrzekReceptor);
    end;

    frmIztrzekReceptor.ObdelajIztrzekReceptorja;
  finally
    frmIztrzekReceptor.Free;
    frmIztrzekReceptor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Podnevih1Click(Sender: TObject);
begin
  try
    if QR_FinPromet = nil then begin
      QR_FinPromet:=TQR_FinPromet.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_FinPromet');
      Prevedi_formo(19, QR_FinPromet);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajFinancniPromet(1);
  finally
    QR_FinPromet.Free;
    QR_FinPromet:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sumarno3Click(Sender: TObject);
begin
  try
    if QR_FinPromet = nil then begin
      QR_FinPromet:=TQR_FinPromet.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_FinPromet');
      Prevedi_formo(19, QR_FinPromet);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajFinancniPromet(2);
  finally
    QR_FinPromet.Free;
    QR_FinPromet:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobrati4Click(Sender: TObject);
begin
  try
    if QR_FinPromet = nil then begin
      QR_FinPromet:=TQR_FinPromet.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_FinPromet');
      Prevedi_formo(19, QR_FinPromet);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajFinancniPromet(3);
  finally
    QR_FinPromet.Free;
    QR_FinPromet:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zbirnikkreditnihkartic1Click(Sender: TObject);
begin
  try
    if QRZbirKartic = nil then begin
      QRZbirKartic:=TQRZbirKartic.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirKartic');
      Prevedi_formo(19, QRZbirKartic);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajZbirnikKreditnihKartic;
  finally
    QRZbirKartic.Free;
    QRZbirKartic:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


procedure TfrmStatistikaMain.Zbirnikkreditorjev1Click(Sender: TObject);
var
  ID : byte;
begin
  if Recepcija_prm = 'DOBRNA' then
    ID := 2
  else
    ID := 1;

  try
    if QRZbirKred = nil then begin
      QRZbirKred:=TQRZbirKred.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirKred');
      Prevedi_formo(19, QRZbirKred);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajZbirnikKreditirjev(ID);
  finally
    QRZbirKred.Free;
    QRZbirKred:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat1Click(Sender: TObject);
begin
  try
    if QRZbirKred = nil then begin
      QRZbirKred:=TQRZbirKred.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirKred');
      Prevedi_formo(19, QRZbirKred);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajZbirnikKreditirjev(1);
  finally
    QRZbirKred.Free;
    QRZbirKred:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zavseobrate1Click(Sender: TObject);
begin
  try
    if QRZbirKred = nil then begin
      QRZbirKred:=TQRZbirKred.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirKred');
      Prevedi_formo(19, QRZbirKred);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajZbirnikKreditirjev(2);
  finally
    QRZbirKred.Free;
    QRZbirKred:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analitonipregledraunov1Click(Sender: TObject);
begin
  try
    if frmAnaliticniRacuni = nil then begin
      frmAnaliticniRacuni:=TfrmAnaliticniRacuni.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAnaliticniRacuni');
      Prevedi_formo(19, frmAnaliticniRacuni);
    end;

    frmAnaliticniRacuni.ObdelajAnaliticniRacuni;
  finally
    frmAnaliticniRacuni.Free;
    frmAnaliticniRacuni:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pregledavansov1Click(Sender: TObject);
begin
  try
    if frmAvansi = nil then begin
      frmAvansi:=TfrmAvansi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAvansi');
      Prevedi_formo(19, frmAvansi);
    end;

    frmAvansi.ObdelajPregledAvansov;
  finally
    frmAvansi.Free;
    frmAvansi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikaobrata1Click(Sender: TObject);
begin
  try
    if frmStatistika = nil then begin
      frmStatistika:=TfrmStatistika.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatistika');
      Prevedi_formo(19, frmStatistika);
    end;

    frmStatistika.ObdelajStatistiko(1);
  finally
    frmStatistika.Free;
    frmStatistika:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikakategorij1Click(Sender: TObject);
begin
  try
    if frmStatistika = nil then begin
      frmStatistika:=TfrmStatistika.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStatistika');
      Prevedi_formo(19, frmStatistika);
    end;

    frmStatistika.ObdelajStatistiko(2);
  finally
    frmStatistika.Free;
    frmStatistika:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat6Click(Sender: TObject);
begin
  try
    if frmQRStat_SURS = nil then begin
      frmQRStat_SURS:=TfrmQRStat_SURS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS');
      Prevedi_formo(19, frmQRStat_SURS);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajStatistika_SURS(1);
  finally
    frmQRStat_SURS.Free;
    frmQRStat_SURS:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Kategorije3Click(Sender: TObject);
begin
  try
    if frmQRStat_SURS = nil then begin
      frmQRStat_SURS:=TfrmQRStat_SURS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS');
      Prevedi_formo(19, frmQRStat_SURS);
    end;

    if IzbranDatumOdDoOK(2,1) then
      TiskajStatistika_SURS(2);
  finally
    frmQRStat_SURS.Free;
    frmQRStat_SURS:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


procedure TfrmStatistikaMain.Vsiobrati3Click(Sender: TObject);
begin
  try
    if frmQRStat_SURS = nil then begin
      frmQRStat_SURS:=TfrmQRStat_SURS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS');
      Prevedi_formo(19, frmQRStat_SURS);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajStatistika_SURS(0);
  finally
    frmQRStat_SURS.Free;
    frmQRStat_SURS:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poobratih2Click(Sender: TObject);
begin
  try
    if frmQRStat_SURS_obr = nil then begin
      frmQRStat_SURS_obr:=TfrmQRStat_SURS_obr.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS_obr');
      Prevedi_formo(19, frmQRStat_SURS_obr);
    end;

    if IzbranDatumOdDoOK(2,0) then
      frmQRStat_SURS_obr.TiskajStatistika_SURS_obr;
  finally
    frmQRStat_SURS_obr.Free;
    frmQRStat_SURS_obr:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poobratihexcel1Click(Sender: TObject);
begin
  try
    if frmQRStat_SURS_obr = nil then begin
      frmQRStat_SURS_obr:=TfrmQRStat_SURS_obr.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQRStat_SURS_obr');
      Prevedi_formo(19, frmQRStat_SURS_obr);
    end;

    if IzbranDatumOdDoOK(2,0) then
      frmQRStat_SURS_obr.IzvoziStatistika_SURS_obr;
  finally
    frmQRStat_SURS_obr.Free;
    frmQRStat_SURS_obr:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Stanjegostov1Click(Sender: TObject);
begin
  try
    if frmStanjeGostov = nil then begin
      frmStanjeGostov:=TfrmStanjeGostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStanjeGostov');
      Prevedi_formo(19, frmStanjeGostov);
    end;

    frmStanjeGostov.ObdelajStanjeGostov;
  finally
    frmStanjeGostov.Free;
    frmStanjeGostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zasedenostsobe1Click(Sender: TObject);
begin
  try
    if frmZasedenost_S = nil then begin
      frmZasedenost_S:=TfrmZasedenost_S.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost_S');
      Prevedi_formo(19, frmZasedenost_S);
    end;

    frmZasedenost_S.ObdelajZasedenost_sobe;
  finally
    frmZasedenost_S.Free;
    frmZasedenost_S:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zasedenostnoitve1Click(Sender: TObject);
begin
  try
    if frmZasedenost_N = nil then begin
      frmZasedenost_N:=TfrmZasedenost_N.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmZasedenost_N');
      Prevedi_formo(19, frmZasedenost_N);
    end;

    frmZasedenost_N.ObdelajZasedenost_nocitve;
  finally
    frmZasedenost_N.Free;
    frmZasedenost_N:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikagostov1Click(Sender: TObject);
begin
  try
    if frmStat_gosti = nil then begin
      frmStat_gosti:=TfrmStat_gosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_gosti');
      Prevedi_formo(19, frmStat_gosti);
    end;

    frmStat_gosti.ObdelajStatistiko_gostov;
  finally
    frmStat_gosti.Free;
    frmStat_gosti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prostoriinstoritve1Click(Sender: TObject);
begin
  try
    if frmStat_ProstoriStoritve = nil then begin
      frmStat_ProstoriStoritve:=TfrmStat_ProstoriStoritve.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_ProstoriStoritve');
      Prevedi_formo(19, frmStat_ProstoriStoritve);
    end;

    frmStat_ProstoriStoritve.ObdelajStatistiko_ProstoriStoritve;
  finally
    frmStat_ProstoriStoritve.Free;
    frmStat_ProstoriStoritve:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikapoplanikih1Click(Sender: TObject);
begin
  try
    if frmProm_kreditor = nil then begin
      frmProm_kreditor:=TfrmProm_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProm_kreditor');
      Prevedi_formo(19, frmProm_kreditor);
    end;

    frmProm_kreditor.ObdelajPrometKreditorjev(1);
  finally
    frmProm_kreditor.Free;
    frmProm_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


procedure TfrmStatistikaMain.Statistikaposkupinah1Click(Sender: TObject);
begin
  try
    if frmProm_kreditor = nil then begin
      frmProm_kreditor:=TfrmProm_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProm_kreditor');
      Prevedi_formo(19, frmProm_kreditor);
    end;

    frmProm_kreditor.ObdelajPrometKreditorjev(2);
  finally
    frmProm_kreditor.Free;
    frmProm_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;
procedure TfrmStatistikaMain.Periodnarealizkreditorjev1Click(
  Sender: TObject);
begin
  try
    if frmRealizacija_kreditor = nil then begin
      frmRealizacija_kreditor:=TfrmRealizacija_kreditor.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRealizacija_kreditor');
      Prevedi_formo(19, frmRealizacija_kreditor);
    end;

    frmRealizacija_kreditor.ObdelajRealizacijoKreditorjev;
  finally
    frmRealizacija_kreditor.Free;
    frmRealizacija_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prihodipodnevih1Click(Sender: TObject);
begin
  try
    if frmStat_rezerv = nil then begin
      frmStat_rezerv:=TfrmStat_rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_rezerv');
      Prevedi_formo(19, frmStat_rezerv);
    end;

    frmStat_rezerv.ObdelajStatistiko_rezervacij(0);
  finally
    frmStat_rezerv.Free;
    frmStat_rezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prihodipodnevihkategorije1Click(
  Sender: TObject);
begin
  try
    if frmStat_rezerv = nil then begin
      frmStat_rezerv:=TfrmStat_rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_rezerv');
      Prevedi_formo(19, frmStat_rezerv);
    end;

    if IzbranDatumOdDoOK(4,1) then
      frmStat_rezerv.ObdelajStatistiko_rezervacij(1);
  finally
    frmStat_rezerv.Free;
    frmStat_rezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pokreditorjih1Click(Sender: TObject);
begin
  try
    if frmRezerv_kreditor = nil then begin
      frmRezerv_kreditor:=TfrmRezerv_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmRezerv_kreditor');
      Prevedi_formo(19, frmRezerv_kreditor);
    end;

    frmRezerv_kreditor.ObdelajRezervacijeKreditorjev;
  finally
    frmRezerv_kreditor.Free;
    frmRezerv_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prijaveinrezervacije1Click(Sender: TObject);
begin
  try
    if frmPrijave_Rezerv = nil then begin
      frmPrijave_Rezerv:=TfrmPrijave_Rezerv.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrijave_Rezerv');
      Prevedi_formo(19, frmPrijave_Rezerv);
    end;

    frmPrijave_Rezerv.ObdelajPrijaveInRezervacije;
  finally
    frmPrijave_Rezerv.Free;
    frmPrijave_Rezerv:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikatipovgostov1Click(Sender: TObject);
begin
  try
    if frmStat_tipi_gostov = nil then begin
      frmStat_tipi_gostov:=TfrmStat_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_tipi_gostov');
      Prevedi_formo(19, frmStat_tipi_gostov);
    end;

    frmStat_tipi_gostov.ObdelajStat_tipi_gostov(1);
  finally
    frmStat_tipi_gostov.Free;
    frmStat_tipi_gostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikatipivprogramov1Click(
  Sender: TObject);
begin
  try
    if frmStat_tipi_gostov = nil then begin
      frmStat_tipi_gostov:=TfrmStat_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_tipi_gostov');
      Prevedi_formo(19, frmStat_tipi_gostov);
    end;

    frmStat_tipi_gostov.ObdelajStat_tipi_gostov(2);
  finally
    frmStat_tipi_gostov.Free;
    frmStat_tipi_gostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Promettipigostovtipiprogramov1Click(
  Sender: TObject);
begin
  try
    if frmPromet_TG_TP = nil then begin
      frmPromet_TG_TP:=TfrmPromet_TG_TP.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPromet_TG_TP');
      Prevedi_formo(19, frmPromet_TG_TP);
    end;

    frmPromet_TG_TP.ObdelajPromet_TG_TP;
  finally
    frmPromet_TG_TP.Free;
    frmPromet_TG_TP:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prometpotipihgostov1Click(Sender: TObject);
begin
  try
    if frmPromet_tipi_gostov = nil then begin
      frmPromet_tipi_gostov:=TfrmPromet_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPromet_tipi_gostov');
      Prevedi_formo(19, frmPromet_tipi_gostov);
    end;

    frmPromet_tipi_gostov.ObdelajPromet_tipi_gostov(0);
  finally
    frmPromet_tipi_gostov.Free;
    frmPromet_tipi_gostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prometpotipihprogramov1Click(Sender: TObject);
begin
  try
    if frmPromet_tipi_gostov = nil then begin
      frmPromet_tipi_gostov:=TfrmPromet_tipi_gostov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPromet_tipi_gostov');
      Prevedi_formo(19, frmPromet_tipi_gostov);
    end;

    frmPromet_tipi_gostov.ObdelajPromet_tipi_gostov(1);
  finally
    frmPromet_tipi_gostov.Free;
    frmPromet_tipi_gostov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Raunivmirovanju1Click(Sender: TObject);
begin
  try
    if QR_RacuniMirovanje = nil then begin
      QR_RacuniMirovanje:=TQR_RacuniMirovanje.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniMirovanje');
      Prevedi_formo(19, QR_RacuniMirovanje);
    end;

    TiskajRacuniMorovanje;
  finally
    QR_RacuniMirovanje.Free;
    QR_RacuniMirovanje:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Noitvetukajni1Click(Sender: TObject);
begin
  try
    if frmNocitve_tukaj = nil then begin
      frmNocitve_tukaj:=TfrmNocitve_tukaj.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNocitve_tukaj');
      Prevedi_formo(19, frmNocitve_tukaj);
    end;

    frmNocitve_tukaj.ObdelajNocitve_tukajsnji(1);
  finally
    frmNocitve_tukaj.Free;
    frmNocitve_tukaj:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Noitvetukajnitipiprogramov1Click(
  Sender: TObject);
begin
  try
    if frmNocitve_tukaj = nil then begin
      frmNocitve_tukaj:=TfrmNocitve_tukaj.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNocitve_tukaj');
      Prevedi_formo(19, frmNocitve_tukaj);
    end;

    frmNocitve_tukaj.ObdelajNocitve_tukajsnji(2);
  finally
    frmNocitve_tukaj.Free;
    frmNocitve_tukaj:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Noitvetukajnidrave1Click(Sender: TObject);
begin
  try
    if frmNocitve_tukaj = nil then begin
      frmNocitve_tukaj:=TfrmNocitve_tukaj.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNocitve_tukaj');
      Prevedi_formo(19, frmNocitve_tukaj);
    end;

    frmNocitve_tukaj.ObdelajNocitve_tukajsnji(3);
  finally
    frmNocitve_tukaj.Free;
    frmNocitve_tukaj:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.ZbirnikraunovzaZZZS1Click(Sender: TObject);
begin
  try
    if frmQR_ZbirnikRacZZZS = nil then begin
      frmQR_ZbirnikRacZZZS:=TfrmQR_ZbirnikRacZZZS.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmQR_ZbirnikRacZZZS');
      Prevedi_formo(19, frmQR_ZbirnikRacZZZS);
    end;

    if IzbranDatumOdDoOK(3,0) then
      TiskajZbirnikRacunovZZZS;
  finally
    frmQR_ZbirnikRacZZZS.Free;
    frmQR_ZbirnikRacZZZS:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analizakreditorja1Click(Sender: TObject);
begin
  try
    if frmAnaliza_kreditor = nil then begin
      frmAnaliza_kreditor:=TfrmAnaliza_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAnaliza_kreditor');
      Prevedi_formo(19, frmAnaliza_kreditor);
    end;

    frmAnaliza_kreditor.ObdelajAnalizoKreditorja;
  finally
    frmAnaliza_kreditor.Free;
    frmAnaliza_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikatipigostovtipiprogramov1Click(
  Sender: TObject);
begin
  try
    if frmStat_TG_TP = nil then begin
      frmStat_TG_TP:=TfrmStat_TG_TP.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_TG_TP');
      Prevedi_formo(19, frmStat_TG_TP);
    end;

    frmStat_TG_TP.ObdelajStat_TG_TP;
  finally
    frmStat_TG_TP.Free;
    frmStat_TG_TP:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Natrtovanenoitve1Click(Sender: TObject);
begin
  try
    if frmNuc_tukaj_TG_TP = nil then begin
      frmNuc_tukaj_TG_TP:=TfrmNuc_tukaj_TG_TP.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmNuc_tukaj_TG_TP');
      Prevedi_formo(19, frmNuc_tukaj_TG_TP);
    end;

    frmNuc_tukaj_TG_TP.ObdelajNocitve_tukaj_TG_TP;
  finally
    frmNuc_tukaj_TG_TP.Free;
    frmNuc_tukaj_TG_TP:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Nartovaneprodanesobe1Click(Sender: TObject);
begin
  try
    if frmSobe_tukaj_TG_TP = nil then begin
      frmSobe_tukaj_TG_TP:=TfrmSobe_tukaj_TG_TP.create(self);
//      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmSobe_tukaj_TG_TP');
      Prevedi_formo(19, frmSobe_tukaj_TG_TP);
    end;

    frmSobe_tukaj_TG_TP.ObdelajSobe_tukaj_TG_TP;
  finally
    frmSobe_tukaj_TG_TP.Free;
    frmSobe_tukaj_TG_TP:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poraunih1Click(Sender: TObject);
begin
  try
    if QR_Racuni_popusti= nil then begin
      QR_Racuni_popusti:=TQR_Racuni_popusti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_popusti');
      Prevedi_formo(19, QR_Racuni_popusti);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajRacuni_popusti;
  finally
    QR_Racuni_popusti.Free;
    QR_Racuni_popusti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Poplanikihskupinah1Click(Sender: TObject);
begin
  try
    if QR_Racuni_popusti_skupine= nil then begin
      QR_Racuni_popusti_skupine:=TQR_Racuni_popusti_skupine.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_popusti_skupine');
      Prevedi_formo(19, QR_Racuni_popusti_skupine);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajRacuni_popusti_skupine;
  finally
    QR_Racuni_popusti_skupine.Free;
    QR_Racuni_popusti_skupine:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prometgostov1Click(Sender: TObject);
begin
  try
    if frmPrometGosti = nil then begin
      frmPrometGosti:=TfrmPrometGosti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrometGosti');
      Prevedi_formo(19, frmPrometGosti);
    end;

    frmPrometGosti.ObdelajPrometGosti;
  finally
    frmPrometGosti.Free;
    frmPrometGosti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pregledpopustovobprijavigosta1Click(
  Sender: TObject);
begin
  try
    if QR_Prijava_popusti= nil then begin
      QR_Prijava_popusti:=TQR_Prijava_popusti.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Prijava_popusti');
      Prevedi_formo(19, QR_Prijava_popusti);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajPrijava_popusti;
  finally
    QR_Prijava_popusti.Free;
    QR_Prijava_popusti:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunpenzionskuhobrokov1Click(
  Sender: TObject);
begin
  try
    if QR_ObracPenzObr = nil then begin
      QR_ObracPenzObr:=TQR_ObracPenzObr.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ObracPenzObr');
      Prevedi_formo(19, QR_ObracPenzObr);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajObracunPenzionskihObrokov;
  finally
    QR_ObracPenzObr.Free;
    QR_ObracPenzObr:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Blagajnikidnevnik1Click(Sender: TObject);
begin
  try
    if QR_BlagDnev = nil then begin
      QR_BlagDnev:=TQR_BlagDnev.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_BlagDnev');
      Prevedi_formo(19, QR_BlagDnev);
    end;

    if IzbranDatumOdDoOK(1,0) then
      QR_BlagDnev.TiskajBlagajniskiDnevnik;
  finally
    QR_BlagDnev.Free;
    QR_BlagDnev:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Brutopregled1Click(Sender: TObject);
begin
  try
    if QR_ObracunGast = nil then begin
      QR_ObracunGast:=TQR_ObracunGast.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ObracunGast');
      Prevedi_formo(19, QR_ObracunGast);
    end;

    if IzbranDatumOdDoOK(1,0) then
      QR_ObracunGast.TiskajObracunGastro(0);
  finally
    QR_ObracunGast.Free;
    QR_ObracunGast:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Netopregled1Click(Sender: TObject);
begin
  try
    if QR_ObracunGast = nil then begin
      QR_ObracunGast:=TQR_ObracunGast.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ObracunGast');
      Prevedi_formo(19, QR_ObracunGast);
    end;

    if IzbranDatumOdDoOK(1,0) then
      QR_ObracunGast.TiskajObracunGastro(1);
  finally
    QR_ObracunGast.Free;
    QR_ObracunGast:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Statistikapostarostnihskupinah1Click(
  Sender: TObject);
begin
  try
    if frmStat_starost_skupine = nil then begin
      frmStat_starost_skupine:=TfrmStat_starost_skupine.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmStat_starost_skupine');
      Prevedi_formo(19, frmStat_starost_skupine);
    end;

    frmStat_starost_skupine.ObdelajStat_StarostneSkupine;
  finally
    frmStat_starost_skupine.Free;
    frmStat_starost_skupine:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat4Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(1,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(1,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvah1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(4,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(4,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvah2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(4,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(4,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


procedure TfrmStatistikaMain.TekoiobratExcel1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(1,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(1,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobratexcel2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(1,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(1,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvahexcel1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(4,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(4,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvahexcel2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(4,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(4,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Tekoiobrat5Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(1,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(1,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobrati1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(2,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(2,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.VsiobratiExcel1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(2,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(2,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobratiexcel2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(2,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(2,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobrati2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(2,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(2,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Kategorije1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(3,0);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(3,0);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Kategorije2Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(3,1);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(3,1);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analizaprodanihsob1Click(Sender: TObject);
begin
  try
    if frmAnalizaProdSob = nil then begin
      frmAnalizaProdSob:=TfrmAnalizaProdSob.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAnalizaProdSob');
      Prevedi_formo(19, frmAnalizaProdSob);
    end;

    frmAnalizaProdSob.ObdelajAnalizoProdSob;

  finally
    frmAnalizaProdSob.Free;
    frmAnalizaProdSob:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analizanoitevposobah1Click(Sender: TObject);
begin
  try
    if frmAnalizaSob = nil then begin
      frmAnalizaSob:=TfrmAnalizaSob.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAnalizaSob');
      Prevedi_formo(19, frmAnalizaSob);
    end;

    frmAnalizaSob.ObdelajAnalizoSob;

  finally
    frmAnalizaSob.Free;
    frmAnalizaSob:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analizaplaanihnoitevposobah1Click(
  Sender: TObject);
begin
  try
    if frmPlacAnalizaSob = nil then begin
      frmPlacAnalizaSob:=TfrmPlacAnalizaSob.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPlacAnalizaSob');
      Prevedi_formo(19, frmPlacAnalizaSob);
    end;

    frmPlacAnalizaSob.ObdelajAnalizoSob;

  finally
    frmPlacAnalizaSob.Free;
    frmPlacAnalizaSob:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Realizacijacelotnerecepcije1Click(
  Sender: TObject);
begin
  try
    if QR_PeriodRealizac = nil then begin
      QR_PeriodRealizac:=TQR_PeriodRealizac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PeriodRealizac');
      Prevedi_formo(19, QR_PeriodRealizac);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajPeriodnoRealizacijo(1,2);
  finally
    QR_PeriodRealizac.Free;
    QR_PeriodRealizac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Realizacijasamorecepcije1Click(
  Sender: TObject);
begin
  try
    if QR_PeriodRealizac = nil then begin
      QR_PeriodRealizac:=TQR_PeriodRealizac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_PeriodRealizac');
      Prevedi_formo(19, QR_PeriodRealizac);
    end;

    if IzbranDatumOdDoOK(2,0) then
      TiskajPeriodnoRealizacijo(1,1);
  finally
    QR_PeriodRealizac.Free;
    QR_PeriodRealizac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Analizabonussistema1Click(Sender: TObject);
begin
  try
    if frmBonus_posredniki = nil then begin
      frmBonus_posredniki:=TfrmBonus_posredniki.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmBonus_posredniki');
      Prevedi_formo(19, frmBonus_posredniki);
    end;

    frmBonus_posredniki.ObdelajBonus_posredniki;
  finally
    frmBonus_posredniki.Free;
    frmBonus_posredniki:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.btnCloseClick(Sender: TObject);
begin
  self.Close;
end;

procedure TfrmStatistikaMain.Prometpoosebju1Click(Sender: TObject);
begin
  try
    if frmPrometOsebje = nil then begin
      frmPrometOsebje:=TfrmPrometOsebje.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPrometOsebje');
      Prevedi_formo(19, frmPrometOsebje);
    end;

    frmPrometOsebje.ObdelajPrometPoOsebju;
  finally
    frmPrometOsebje.Free;
    frmPrometOsebje:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunturistinetakse1Click(Sender: TObject);
begin
  try
    if QRPeriodTaks = nil then begin
      QRPeriodTaks:=TQRPeriodTaks.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRPeriodTaks');
      Prevedi_formo(19, QRPeriodTaks);
    end;

    if Prevedi_prm AND (SIT_str='EUR') then begin
      if IzbranDatumOdDoOK(1,0) then
        TiskajPeriodTaks(false);
    end
    else begin
      if IzbranDatumOdDoOK(2,0) then
        TiskajPeriodTaks(false);
    end;
  finally
    QRPeriodTaks.Free;
    QRPeriodTaks:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunturistiniboni1Click(Sender: TObject);
begin
  try
    if frmT_BON = nil then begin
      frmT_BON:=TfrmT_BON.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmT_BON');
      Prevedi_formo(19, frmT_BON);
    end;

    frmT_BON.ObdelajT_BON;
  finally
    frmT_BON.Free;
    frmT_BON:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sestavjeniizpisiplaanarealizacija1Click(
  Sender: TObject);
begin
  try
    if frmSestavljenIzpis = nil then Begin
      frmSestavljenIzpis := TfrmSestavljenIzpis.create(self);
      {KonvertSQL.Zapisi_SQL_stavke_v_objekte('frmSestavljenIzpis');}
      Prevedi_formo(19,frmSestavljenIzpis);
    End;

    frmSestavljenIzpis.Obdelaj(2);
  finally
    frmSestavljenIzpis.Free;
    frmSestavljenIzpis := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sestavjeniizpisikorienarealizacija1Click(
  Sender: TObject);
begin
  try
    if frmSestavljenIzpis = nil then Begin
      frmSestavljenIzpis := TfrmSestavljenIzpis.create(self);
      {KonvertSQL.Zapisi_SQL_stavke_v_objekte('frmSestavljenIzpis');}
      Prevedi_formo(19,frmSestavljenIzpis);
    End;

    frmSestavljenIzpis.Obdelaj(1);
  finally
    frmSestavljenIzpis.Free;
    frmSestavljenIzpis := Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pregledavansnihraunov1Click(Sender: TObject);
begin
  try
    if frmAvansniRacuni = nil then begin
      frmAvansniRacuni:=TfrmAvansniRacuni.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmAvansniRacuni');
      Prevedi_formo(19, frmAvansniRacuni);
    end;

    frmAvansniRacuni.ObdelajPregledAvansov;
  finally
    frmAvansniRacuni.Free;
    frmAvansniRacuni:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Zapadlostekovpobanki1Click(Sender: TObject);
begin
  try
    if QR_ZapadlostCekov = nil then begin
      QR_ZapadlostCekov:=TQR_ZapadlostCekov.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_ZapadlostCekov');
      Prevedi_formo(19, QR_ZapadlostCekov);
    end;

    if IzbranDatumOdDoOK(4,0) then
      TiskajZapadlostCekov;

  finally
    QR_ZapadlostCekov.Free;
    QR_ZapadlostCekov:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Izpis1Click(Sender: TObject);
begin
  try
    if QRZbirWebPlacil = nil then begin
      QRZbirWebPlacil:=TQRZbirWebPlacil.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirWebPlacil');
      Prevedi_formo(19, QRZbirWebPlacil);
    end;

    if IzbranDatumOdDoOK(3,0) then
      TiskajZbirnikWebPlacil;
  finally
    QRZbirWebPlacil.Free;
    QRZbirWebPlacil:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Excel1Click(Sender: TObject);
begin
  try
    if QRZbirWebPlacil = nil then begin
      QRZbirWebPlacil:=TQRZbirWebPlacil.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRZbirWebPlacil');
      Prevedi_formo(19, QRZbirWebPlacil);
    end;

    if IzbranDatumOdDoOK(3,0) then
      IzvoziZbirnikWebPlacil;
  finally
    QRZbirWebPlacil.Free;
    QRZbirWebPlacil:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Storniranirauni1Click(Sender: TObject);
begin
  try
    if QR_RacuniStorno= nil then begin
      QR_RacuniStorno:=TQR_RacuniStorno.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniStorno');
      Prevedi_formo(19, QR_RacuniStorno);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajStorniraneRacune;
  finally
    QR_RacuniStorno.Free;
    QR_RacuniStorno:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Storniraniraunivrednost1Click(
  Sender: TObject);
begin
  try
    if QR_RacuniStorno_Vred= nil then begin
      QR_RacuniStorno_Vred:=TQR_RacuniStorno_Vred.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniStorno_Vred');
      Prevedi_formo(19, QR_RacuniStorno_Vred);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajStorniraneRacune_Vrednost;
  finally
    QR_RacuniStorno_Vred.Free;
    QR_RacuniStorno_Vred:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Racunizadanezavezance1Click(Sender: TObject);
begin
  try
    if QR_Racuni_DZ= nil then begin
      QR_Racuni_DZ:=TQR_Racuni_DZ.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_DZ');
      Prevedi_formo(19, QR_Racuni_DZ);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajRacune_DZ;
  finally
    QR_Racuni_DZ.Free;
    QR_Racuni_DZ:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Raunireprezentanca1Click(Sender: TObject);
begin
  try
    if QR_Racuni_Reprezent= nil then begin
      QR_Racuni_Reprezent:=TQR_Racuni_Reprezent.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_Racuni_Reprezent');
      Prevedi_formo(19, QR_Racuni_Reprezent);
    end;

    if IzbranDatumOdDoOK(1,0) then
      TiskajRacune_Reprezent;
  finally
    QR_Racuni_Reprezent.Free;
    QR_Racuni_Reprezent:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraunkomercialeapartmajisobe1Click(
  Sender: TObject);
begin
  try
    if QRObracunApartSobe = nil then begin
      QRObracunApartSobe:=TQRObracunApartSobe.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRObracunApartSobe');
      Prevedi_formo(19, QRObracunApartSobe);
    end;

    if IzbranDatumOdDoOK(2,0) then
      ObdelajObracunApartSobe(2);
  finally
    QRObracunApartSobe.Free;
    QRObracunApartSobe:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Seznamgostzovpopogodbi1Click(Sender: TObject);
begin
  try
    if frmGosti_kreditor = nil then begin
      frmGosti_kreditor:=TfrmGosti_kreditor.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmGosti_kreditor');
      Prevedi_formo(19, frmGosti_kreditor);
    end;

    frmGosti_kreditor.ObdelajSeznamGostovPoPogodbi;
  finally
    frmGosti_kreditor.Free;
    frmGosti_kreditor:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Pripravapodatkov1Click(Sender: TObject);
begin
  with dmObracun do
    if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then begin
      if SporociloPotrdi('Potrdi pripravo podatkov o analizi odprtega salda') then begin

        PripraviAnalizoOdprtegaSalda(TekociObrat,DatumObracuna);

        SplosnoSporocilo('Postopek je zakljuèen');

      end;
    end;
end;

procedure TfrmStatistikaMain.Internarealizacija1Click(Sender: TObject);
begin
  try
    if frmInternaReal = nil then begin
      frmInternaReal:=TfrmInternaReal.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmInternaReal');
      Prevedi_formo(19, frmInternaReal);
    end;

    frmInternaReal.ObdelajPregledIntReal;
  finally
    frmInternaReal.Free;
    frmInternaReal:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Obraundelovnihnalogov1Click(Sender: TObject);
begin
  try
    if frmDelovniNalogi = nil then begin
      frmDelovniNalogi:=TfrmDelovniNalogi.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmDelovniNalogi');
      Prevedi_formo(19, frmDelovniNalogi);
    end;

    frmDelovniNalogi.ObdelajPregledDN;
  finally
    frmDelovniNalogi.Free;
    frmDelovniNalogi:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Prometpovrstahplail1Click(Sender: TObject);
begin
  try
    if frmPromet_vrsta_plac = nil then begin
      frmPromet_vrsta_plac:=TfrmPromet_vrsta_plac.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmPromet_vrsta_plac');
      Prevedi_formo(19, frmPromet_vrsta_plac);
    end;

    frmPromet_vrsta_plac.ObdelajPromet_vrsta_plac;
  finally
    frmPromet_vrsta_plac.Free;
    frmPromet_vrsta_plac:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Dinamikanoitevpokreditorjih1Click(
  Sender: TObject);
begin
  try
    if frmDinamika_noc = nil then begin
      frmDinamika_noc:=TfrmDinamika_noc.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmDinamika_noc');
      Prevedi_formo(19, frmDinamika_noc);
    end;

    frmDinamika_noc.ObdelajDinamikoNocitev;
  finally
    frmDinamika_noc.Free;
    frmDinamika_noc:=Nil;
  end;

  Screen.Cursor := crArrow;

end;

//---- KRKA - ANALIZA_SALDA_SINT -----------------------------------------------------------------
procedure TfrmStatistikaMain.ekoiobrat1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(1,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(1,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobrati5Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(2,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(2,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Kategorije4Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(3,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(3,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvah3Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          TiskajAnalizoSalda(4,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          TiskajAnalizoSalda(4,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.ekoiobratexcel1Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(1,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(1,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Vsiobratiexcel3Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(2,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(2,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Postoritvahexcel3Click(Sender: TObject);
begin
  try
    if QR_AnalizaSalda = nil then begin
      QR_AnalizaSalda:=TQR_AnalizaSalda.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_AnalizaSalda');
      Prevedi_formo(19, QR_AnalizaSalda);
    end;

    with dmObracun do
      if ZacetniDatum_prm=-1 then begin
        if IzbranDatumOdDoOK(2,0) then
          IzvoziAnalizoSalda(4,9);
      end
      else begin
        if IzbraniObracunOK(DatumObracuna,DatumOd,DatumDo) then
          IzvoziAnalizoSalda(4,9);
      end;

  finally
    QR_AnalizaSalda.Free;
    QR_AnalizaSalda:=Nil;
  end;

  Screen.Cursor := crArrow;
end;


//---- KRKA - ANALIZA_SALDA_SINT -----------------------------------------------------------------

procedure TfrmStatistikaMain.FormKeyDown(Sender: TObject; var Key: Word; Shift:
    TShiftState);
begin
  if key=vk_escape then begin
    Close;
    Key := 0;
  end;
end;

procedure TfrmStatistikaMain.Raunivdolgu1Click(Sender: TObject);
begin
  try
    if QR_RacuniDolg= nil then begin
      QR_RacuniDolg:=TQR_RacuniDolg.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniDolg');
      Prevedi_formo(19, QR_RacuniDolg);
    end;

    if IzbranDatumOdDoOK(3,0) then
      TiskajRacuneDolg(1);
  finally
    QR_RacuniDolg.Free;
    QR_RacuniDolg:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Stoplistadolnikov1Click(Sender: TObject);
begin
  try
    if QR_RacuniDolg= nil then begin
      QR_RacuniDolg:=TQR_RacuniDolg.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniDolg');
      Prevedi_formo(19, QR_RacuniDolg);
    end;

    if IzbranDatumOdDoOK(3,0) then
      TiskajRacuneDolg(2);
  finally
    QR_RacuniDolg.Free;
    QR_RacuniDolg:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Raunivdolguexcel1Click(Sender: TObject);
begin
  try
    if QR_RacuniDolg= nil then begin
      QR_RacuniDolg:=TQR_RacuniDolg.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniDolg');
      Prevedi_formo(19, QR_RacuniDolg);
    end;

    if IzbranDatumOdDoOK(3,0) then
      IzvoziRacuneDolg(1);
  finally
    QR_RacuniDolg.Free;
    QR_RacuniDolg:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Stoplistadolnikovexcel1Click(Sender: TObject);
begin
  try
    if QR_RacuniDolg= nil then begin
      QR_RacuniDolg:=TQR_RacuniDolg.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QR_RacuniDolg');
      Prevedi_formo(19, QR_RacuniDolg);
    end;

    if IzbranDatumOdDoOK(3,0) then
      IzvoziRacuneDolg(2);
  finally
    QR_RacuniDolg.Free;
    QR_RacuniDolg:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.MangerFlash1Click(Sender: TObject);
begin
  try
    if frmFlash = nil then begin
      frmFlash:=TfrmFlash.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmFlash');
      Prevedi_formo(19, frmFlash);
    end;

    frmFlash.ObdelajFlash;
  finally
    frmFlash.Free;
    frmFlash:=Nil;
  end;
end;

procedure TfrmStatistikaMain.Podaljanjekapacitet1Click(Sender: TObject);
begin
  dmObracun.PodaljsajInverte;
end;

procedure TfrmStatistikaMain.Pripravakapacitet1Click(Sender: TObject);
begin
  dmObracun.PripraviInverte;
end;

procedure TfrmStatistikaMain.Sifrantprostorov1Click(Sender: TObject);
begin
  try
    if frmProstori_S = nil then begin
      frmProstori_S:=TfrmProstori_S.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProstori_S');
      Prevedi_formo(19, frmProstori_S);
    end;

    frmProstori_S.ObdelajProstori_S;
  finally
    frmProstori_S.Free;
    frmProstori_S:=Nil;
  end;
end;

procedure TfrmStatistikaMain.Sifranttipovprostorov1Click(Sender: TObject);
begin
  try
    if frmTipiProstorov_S = nil then begin
      frmTipiProstorov_S:=TfrmTipiProstorov_S.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmTipiProstorov_S');
      Prevedi_formo(19, frmTipiProstorov_S);
    end;

    frmTipiProstorov_S.ObdelajTipiProstorov_S;
  finally
    frmTipiProstorov_S.Free;
    frmTipiProstorov_S:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

procedure TfrmStatistikaMain.Sinhronizacijazasedenosti1Click(Sender: TObject);
begin
  dmObracun.Prozi_SinhronizacijoZasedenosti;
end;

procedure TfrmStatistikaMain.StatistikaPZDUDU1Click(Sender: TObject);
begin
  try
    if frmProm_PZDU = nil then begin
      frmProm_PZDU:=TfrmProm_PZDU.create(self);
      KonvertSQL.Zapisi_SQL_Stavke_v_objekte('frmProm_PZDU');
      Prevedi_formo(19, frmProm_PZDU);
    end;

    frmProm_PZDU.ObdelajPrometKreditorjev;
  finally
    frmProm_PZDU.Free;
    frmProm_PZDU:=Nil;
  end;

  Screen.Cursor := crArrow;
end;

end.
