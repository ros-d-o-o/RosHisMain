unit htres_eng;

interface

uses htresource;

implementation

const
 Res='<localization codepage="1250">'+
 '<s name="printbtn_hint" value="Drukuj"/>'+
 '<s name="saveasbtn_hint" value="Zapisz jako"/>'+
 '<s name="emailbtn_hint" value="Wyœlij jako e-mail"/>'+
 '<s name="browserbtn_hint" value="Otwórz w przegl¹darce"/>'+
 '<s name="copybtn_hint" value="Kopiuj"/>'+
 '<s name="findbtn_hint" value="ZnajdŸ"/>'+
 '<s name="pagesetupbtn_hint" value="Ustawienia strony"/>'+
 '<s name="pagesmergingbtn_hint" value="£¹czenie stron"/>'+
 '<s name="splitviewbtn_hint" value="Widok dzielony"/>'+
 '<s name="prevpagebtn_hint" value="Poprzednia strona"/>'+
 '<s name="nextpagebtn_hint" value="Nastêpna strona"/>'+
 '<s name="zoomboxbtn_hint" value="Powiêkszenie"/>'+
 '<s name="closebtn_hint" value="Zamknij"/>'+
 '<s name="zpagewidth_caption" value="Szerokoœæ strony"/>'+
 '<s name="ztwopages_caption" value="Dwie strony"/>'+
 '<s name="zfittowindow_caption" value="Ca³a strona"/>'+
 '<s name="thumbnailspage_caption" value="Miniarury"/>'+
 '<s name="searchpage_caption" value="Szukaj"/>'+
 '<s name="sselected" value="wybrane"/>'+
 '<s name="tolabel_caption" value="Do"/>'+
 '<s name="subjectlabel_caption" value="Temat"/>'+
 '<s name="attachmentlabel_caption" value="Za³¹cznik"/>'+
 '<s name="accountpage_caption" value="Konto"/>'+
 '<s name="sendvialabel_caption" value="Wyœlij przez"/>'+
 '<s name="confirmbox_caption" value="PotwierdŸ odebranie"/>'+
 '<s name="viewmodebtn_caption" value="Stron"/>'+
 '<s name="zcontinuous_caption" value="Ci¹g³y"/>'+
 '<s name="pagesmodeitem_caption" value="Strony"/>'+
 '<s name="columnsmodeitem_caption" value="Kolumny"/>'+
 '</localization>';

 initialization

   HtRegisterResource(Res);

end.
