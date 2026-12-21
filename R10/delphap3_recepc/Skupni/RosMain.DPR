program RosMain;

uses
  Forms,
  MAINosnova in 'MAINosnova.PAS' {MainForm},
  DataOsnova in '\delphap2\LIB\DataOsnova.pas' {dmOsnova: TDataModule},
  AppGlob in '\delphap2\LIB\Appglob.pas',
  FormOsnova in '\delphap2\LIB\FormOsnova.pas' {frmOsnova},
  BazeROS in 'BazeROS.pas' {dmBazeROS: TDataModule},
  DataPartnerjiOsnova in 'DataPartnerjiOsnova.pas' {dmPartnerjiOsnova: TDataModule},
  DataPartnerji in 'DataPartnerji.pas' {dmPartnerji: TDataModule},
  DataEMereOsnova in 'DataEMereOsnova.pas' {dmEMereOsnova: TDataModule},
  DataEmere in 'DataEmere.pas' {dmEMere: TDataModule},
  DataOsebjeOsnova in 'DataOsebjeOsnova.pas' {dmOsebjeOsnova: TDataModule},
  DataOsebje in 'DataOsebje.pas' {dmOsebje: TDataModule},
  DataPopustiOsnova in 'DataPopustiOsnova.pas' {dmPopustiOsnova: TDataModule},
  DataPopusti in 'DataPopusti.pas' {dmPopusti: TDataModule},
  DataPosteOsnova in 'DataPosteOsnova.pas' {dmPosteOsnova: TDataModule},
  DataPrijavaOsnova in 'DataPrijavaOsnova.pas' {dmPrijavaOsnova: TDataModule},
  DataPrijava in 'DataPrijava.pas' {dmPrijava: TDataModule},
  DataProvizijeOsnova in 'DataProvizijeOsnova.pas' {dmProvizijeOsnova: TDataModule},
  DataProvizije in 'DataProvizije.pas' {dmProvizije: TDataModule},
  DataSTRMOsnova in 'DataSTRMOsnova.pas' {dmSTRMOsnova: TDataModule},
  DataSTRM in 'DataSTRM.pas' {dmSTRM: TDataModule},
  DataTarifeOsnova in 'DataTarifeOsnova.pas' {dmTarifeOsnova: TDataModule},
  DataTarife in 'DataTarife.pas' {dmTarife: TDataModule},
  DataValuteOsnova in 'DataValuteOsnova.pas' {dmValuteOsnova: TDataModule},
  DataValute in 'DataValute.pas' {dmValute: TDataModule},
  DataVrstePrometaOsnova in 'DataVrstePrometaOsnova.pas' {dmVrstePrometaOsnova: TDataModule},
  DataVrstePrometa in 'DataVrstePrometa.pas' {dmVrstePrometa: TDataModule},
  DialogOsnova in '\delphap2\LIB\DialogOsnova.pas' {dlgOsnova},
  DialogOsebje in 'DialogOsebje.pas' {dlgOsebje},
  DialogPartner in 'DialogPartner.pas' {dlgPartnerji},
  DialogPopusti in 'DialogPopusti.pas' {dlgPopusti},
  DialogProvizije in 'DialogProvizije.pas' {dlgProvizije},
  DialogSTRM in 'DialogSTRM.pas' {dlgSTRM},
  DialogTarife in 'DialogTarife.pas' {dlgTarife},
  DialogValute in 'DialogValute.pas' {dlgValute},
  DialogVrstePrometa in 'DialogVrstePrometa.pas' {dlgVrstePrometa},
  FormEmere in 'FormEmere.pas' {frmEmere},
  FormOsebje in 'FormOsebje.pas' {frmOsebje},
  FormPopusti in 'FormPopusti.pas' {frmPopusti},
  FormPrijava in 'FormPrijava.pas' {frmPrijava},
  FormProvizije in 'FormProvizije.pas' {frmProvizije},
  FormSpremembaGesla in 'FormSpremembaGesla.pas' {frmSpremembaGesla},
  FormStrm in 'FormStrm.pas' {frmSTRM},
  FormTarife in 'FormTarife.pas' {frmTarife},
  FormValute in 'FormValute.pas' {frmValute},
  FormVrstePrometa in 'FormVrstePrometa.pas' {frmVrstePrometa},
  FormPartner in 'FormPartner.pas' {frmPartnerji},
  DataPoste in 'DataPoste.pas' {dmPoste: TDataModule},
  FormPoste in 'FormPoste.pas' {frmPoste},
  DialogPoste in 'DialogPoste.pas' {dlgPoste},
  DataTecajnicaOsnova in 'DataTecajnicaOsnova.pas' {dmTecajnicaOsnova: TDataModule},
  DataTecajnica in 'DataTecajnica.pas' {dmTecajnica: TDataModule},
  DataTecajiOsnova in 'DataTecajiOsnova.pas' {dmTecajiOsnova: TDataModule},
  DataTecaji in 'DataTecaji.pas' {dmTecaji: TDataModule},
  FormTecaji in 'FormTecaji.pas' {frmTecaji},
  DialogTecaji in 'DialogTecaji.pas' {dlgTecaji},
  DialogEmere in 'DialogEmere.pas' {dlgEmere},
  DataDrzaveOsnova in 'DataDrzaveOsnova.pas' {dmDrzaveOsnova: TDataModule},
  DataDrzave in 'DataDrzave.pas' {dmDrzave: TDataModule},
  DataJezikovneSkupineOsnova in 'DataJezikovneSkupineOsnova.pas' {dmJezikovneSkupineOsnova: TDataModule},
  DataJezikovneSkupine in 'DataJezikovneSkupine.pas' {dmJezikovneSkupine: TDataModule},
  DataPlacilaOsnova in 'DataPlacilaOsnova.pas' {dmPlacilaOsnova: TDataModule},
  DataProstoriOsnova in 'DataProstoriOsnova.pas' {dmProstoriOsnova: TDataModule},
  DataProstori in 'DataProstori.pas' {dmProstori: TDataModule},
  DataTipProstoriOsnova in 'DataTipProstoriOsnova.pas' {dmTipProstoriOsnova: TDataModule},
  DataStoritveOsnova in 'DataStoritveOsnova.pas' {dmStoritveOsnova: TDataModule},
  DataStoritve in 'DataStoritve.pas' {dmStoritve: TDataModule},
  DataStoritveVrsticeOsnova in 'DataStoritveVrsticeOsnova.pas' {dmStoritveVrsticeOsnova: TDataModule},
  DataStoritveVrstice in 'DataStoritveVrstice.pas' {dmStoritveVrstice: TDataModule},
  DataStoritveSestavaOsnova in 'DataStoritveSestavaOsnova.pas' {dmStoritveSestavaOsnova: TDataModule},
  DataStoritveSestava in 'DataStoritveSestava.pas' {dmStoritveSestava: TDataModule},
  DataStoritveVrsteOsnova in 'DataStoritveVrsteOsnova.pas' {dmStoritveVrsteOsnova: TDataModule},
  DataTipGostiOsnova in 'DataTipGostiOsnova.pas' {dmTipGostiOsnova: TDataModule},
  DataStoritveNaziviOsnova in 'DataStoritveNaziviOsnova.pas' {dmStoritveNaziviOsnova: TDataModule},
  DataStoritveVrste in 'DataStoritveVrste.pas' {dmStoritveVrste: TDataModule},
  DataStoritveNazivi in 'DataStoritveNazivi.pas' {dmStoritveNazivi: TDataModule},
  DataCenikiOsnova in 'DataCenikiOsnova.pas' {dmCenikiOsnova: TDataModule},
  DataCeniki in 'DataCeniki.pas' {dmCeniki: TDataModule},
  DataCenikiSestaveOsnova in 'DataCenikiSestaveOsnova.pas' {dmCenikiSestaveOsnova: TDataModule},
  DataCenikiSestave in 'DataCenikiSestave.pas' {dmCenikiSestave: TDataModule},
  DataCenikiSestaveVrsticeOsnova in 'DataCenikiSestaveVrsticeOsnova.pas' {dmCenikiSestaveVrsticeOsnova: TDataModule},
  DataCenikiSestaveVrstice in 'DataCenikiSestaveVrstice.pas' {dmCenikiSestaveVrstice: TDataModule},
  DataCenikiVrsticeOsnova in 'DataCenikiVrsticeOsnova.pas' {dmCenikiVrsticeOsnova: TDataModule},
  DataCenikiVrstice in 'DataCenikiVrstice.pas' {dmCenikiVrstice: TDataModule};

{$R *.RES}

begin
  Application.CreateForm(TMainForm, MainForm);
  Application.CreateForm(TdmBazeROS, dmBazeROS);
  Application.CreateForm(TdmPartnerji, dmPartnerji);
  Application.CreateForm(TdmPartnerjiOsnova, dmPartnerjiOsnova);
  Application.CreateForm(TdmEMereOsnova, dmEMereOsnova);
  Application.CreateForm(TdmEMere, dmEMere);
  Application.CreateForm(TdmOsebjeOsnova, dmOsebjeOsnova);
  Application.CreateForm(TdmOsebje, dmOsebje);
  Application.CreateForm(TdmPopustiOsnova, dmPopustiOsnova);
  Application.CreateForm(TdmPopusti, dmPopusti);
  Application.CreateForm(TdmPosteOsnova, dmPosteOsnova);
  Application.CreateForm(TdmPoste, dmPoste);
  Application.CreateForm(TdmPrijavaOsnova, dmPrijavaOsnova);
  Application.CreateForm(TdmPrijava, dmPrijava);
  Application.CreateForm(TdmProvizijeOsnova, dmProvizijeOsnova);
  Application.CreateForm(TdmProvizije, dmProvizije);
  Application.CreateForm(TdmSTRMOsnova, dmSTRMOsnova);
  Application.CreateForm(TdmSTRM, dmSTRM);
  Application.CreateForm(TdmTarifeOsnova, dmTarifeOsnova);
  Application.CreateForm(TdmTarife, dmTarife);
  Application.CreateForm(TdmValuteOsnova, dmValuteOsnova);
  Application.CreateForm(TdmValute, dmValute);
  Application.CreateForm(TdmVrstePrometaOsnova, dmVrstePrometaOsnova);
  Application.CreateForm(TdmVrstePrometa, dmVrstePrometa);
  Application.CreateForm(TdlgOsebje, dlgOsebje);
  Application.CreateForm(TdlgPartnerji, dlgPartnerji);
  Application.CreateForm(TdlgPopusti, dlgPopusti);
  Application.CreateForm(TdlgProvizije, dlgProvizije);
  Application.CreateForm(TdlgSTRM, dlgSTRM);
  Application.CreateForm(TdlgTarife, dlgTarife);
  Application.CreateForm(TdlgValute, dlgValute);
  Application.CreateForm(TdlgVrstePrometa, dlgVrstePrometa);
  Application.CreateForm(TfrmEmere, frmEmere);
  Application.CreateForm(TfrmOsebje, frmOsebje);
  Application.CreateForm(TfrmPopusti, frmPopusti);
  Application.CreateForm(TfrmProvizije, frmProvizije);
  Application.CreateForm(TfrmSTRM, frmSTRM);
  Application.CreateForm(TfrmTarife, frmTarife);
  Application.CreateForm(TfrmValute, frmValute);
  Application.CreateForm(TfrmVrstePrometa, frmVrstePrometa);
  Application.CreateForm(TfrmPartnerji, frmPartnerji);
  Application.CreateForm(TfrmPoste, frmPoste);
  Application.CreateForm(TdlgPoste, dlgPoste);
  Application.CreateForm(TdmTecajnicaOsnova, dmTecajnicaOsnova);
  Application.CreateForm(TdmTecajnica, dmTecajnica);
  Application.CreateForm(TdmTecajiOsnova, dmTecajiOsnova);
  Application.CreateForm(TdmTecaji, dmTecaji);
  Application.CreateForm(TfrmTecaji, frmTecaji);
  Application.CreateForm(TdlgTecaji, dlgTecaji);
  Application.CreateForm(TdlgEmere, dlgEmere);
  Application.CreateForm(TdmDrzaveOsnova, dmDrzaveOsnova);
  Application.CreateForm(TdmDrzave, dmDrzave);
  Application.CreateForm(TdmJezikovneSkupineOsnova, dmJezikovneSkupineOsnova);
  Application.CreateForm(TdmJezikovneSkupine, dmJezikovneSkupine);
  Application.CreateForm(TdmPlacilaOsnova, dmPlacilaOsnova);
  Application.CreateForm(TdmProstoriOsnova, dmProstoriOsnova);
  Application.CreateForm(TdmProstori, dmProstori);
  Application.CreateForm(TdmTipProstoriOsnova, dmTipProstoriOsnova);
  Application.CreateForm(TdmStoritveOsnova, dmStoritveOsnova);
  Application.CreateForm(TdmStoritve, dmStoritve);
  Application.CreateForm(TdmStoritveVrsticeOsnova, dmStoritveVrsticeOsnova);
  Application.CreateForm(TdmStoritveVrstice, dmStoritveVrstice);
  Application.CreateForm(TdmStoritveSestavaOsnova, dmStoritveSestavaOsnova);
  Application.CreateForm(TdmStoritveSestava, dmStoritveSestava);
  Application.CreateForm(TdmStoritveVrsteOsnova, dmStoritveVrsteOsnova);
  Application.CreateForm(TdmTipGostiOsnova, dmTipGostiOsnova);
  Application.CreateForm(TdmStoritveNaziviOsnova, dmStoritveNaziviOsnova);
  Application.CreateForm(TdmStoritveVrste, dmStoritveVrste);
  Application.CreateForm(TdmStoritveNazivi, dmStoritveNazivi);
  Application.CreateForm(TdmCenikiOsnova, dmCenikiOsnova);
  Application.CreateForm(TdmCeniki, dmCeniki);
  Application.CreateForm(TdmCenikiSestaveOsnova, dmCenikiSestaveOsnova);
  Application.CreateForm(TdmCenikiSestave, dmCenikiSestave);
  Application.CreateForm(TdmCenikiSestaveVrsticeOsnova, dmCenikiSestaveVrsticeOsnova);
  Application.CreateForm(TdmCenikiSestaveVrstice, dmCenikiSestaveVrstice);
  Application.CreateForm(TdmCenikiVrsticeOsnova, dmCenikiVrsticeOsnova);
  Application.CreateForm(TdmCenikiVrstice, dmCenikiVrstice);
  Application.Run;
end.
