unit AppConsts;

interface
const
  JeSLO = True;

resourcestring
  { MTabele }
  SNapakaPriZapisu = 'Pri zapisu v bazo je prišlo do napake !'#13+
                     'Postopek je potrebno ponoviti';
  { DialogOsnova }
  SDodajanje = 'Dodajanje';
  SSpreminjanje = 'Spreminjanje';
  SBrisanje = 'Brisanje';
  SVpogled = 'Vpogled';
  SKopiranje = 'Kopiranje';

  { FormOsnova }
  SBrisemTekocega = 'Brišem tekoèi zapis ?';

  SHintPrvi = 'Prvi';
  SHintPredhodni = 'Predhodni';
  SHintNaslednji = 'Naslednji';
  SHintZadnji = 'Zadnji';

  SHintNew = 'Dodajanje novega podatka';
  SHintEdit = 'Spreminjanje podatka';
  SHintDelete = 'Brisanje podatka';
  SHintRefresh = 'Osvežitev vsebine seznama';
  SHintVpogled = 'Vpogled v podatke';
  SHintPrint = 'Izpis|Izpis vsebine';
  ShintHelp = 'Pomoè|Prikaz pomoèi';

  SGumbOK = 'Potrdi';
  SGumbCancel = 'Preklic';

  { FormPrijava }
  SPrijavaCaption = 'Prijava uporabnika';
  SUserName = 'Uporabniško ime';
  SPassword = 'Geslo';

  { FormSpremembaGesla }
  SSpremembaGCaption = 'Sprememba gesla';
  SOldPassword = 'Staro geslo';
  SNewPassword = 'Novo geslo';
  SRetypePassword = 'Kontrola novega';

  SNapakaPriPonovnem = 'Napaka pri ponovnem vnosu gesla !';
  SGesliEnaki = 'Novo geslo mora biti razlièno od starega !';
  SGesloPrazno = 'Novo geslo ne sme biti prazno !';
  SDeloBrezGesla = 'Želite delo brez gesla ?';

  { Splošno }
  SWarning = 'Opozorilo';
  SError = 'Napaka';

  { Prijava - odjava }
  SNiUporabnika = 'Uporabnika ni možno doloèiti !';
  SPovezavaPrekinjena = 'Povezava s strežnikom je bila prekinjena !';
  SPovezaveNi = 'Povezave s strežnikom ni bilo mogoèe vzpostaviti !'#13+
                'Poskusite znova kasneje !';
  SNapacnoImeAliGeslo = 'Napaèno uporabniško ime ali geslo';

implementation

end.
