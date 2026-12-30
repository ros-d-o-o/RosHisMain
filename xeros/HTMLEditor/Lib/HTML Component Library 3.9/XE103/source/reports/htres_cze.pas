unit htres_cze;

interface

uses htresource;

implementation

const
 Res='<localization codepage="1250">'+
 '<s name="printbtn_hint" value="Tisk"/>'+
 '<s name="saveasbtn_hint" value="Uložit jako"/>'+
 '<s name="emailbtn_hint" value="Odeslat emailem"/>'+
 '<s name="browserbtn_hint" value="Otevøít v prohlížeèi"/>'+
 '<s name="copybtn_hint" value="Kopírovat"/>'+
 '<s name="findbtn_hint" value="Najít"/>'+
 '<s name="pagesetupbtn_hint" value="Nastavení stránky"/>'+
 '<s name="pagesmergingbtn_hint" value="Okraje stránky"/>'+
 '<s name="splitviewbtn_hint" value="Rozdìlené zobrazení"/>'+
 '<s name="prevpagebtn_hint" value="Pøedchozí strana"/>'+
 '<s name="nextpagebtn_hint" value="Následující strana"/>'+
 '<s name="zoomboxbtn_hint" value="Zvìtšení"/>'+
 '<s name="closebtn_hint" value="Zavøít"/>'+
 '<s name="zpagewidth_caption" value="Šíøka stránky"/>'+
 '<s name="ztwopages_caption" value="Dvì stránky"/>'+
 '<s name="zfittowindow_caption" value="Celá stránka"/>'+
 '<s name="thumbnailspage_caption" value="Náhledy"/>'+
 '<s name="searchpage_caption" value="Hledat"/>'+
 '<s name="sselected" value="vybraný"/>'+
 '<s name="tolabel_caption" value="Komu"/>'+
 '<s name="subjectlabel_caption" value="Pøedmìt"/>'+
 '<s name="attachmentlabel_caption" value="Pøíloha"/>'+
 '<s name="accountpage_caption" value="Úèet"/>'+
 '<s name="sendvialabel_caption" value="Odeslat pomoci"/>'+
 '<s name="confirmbox_caption" value="Potvrdit pøijetí"/>'+
 '<s name="viewmodebtn_caption" value="Zobrazení"/>'+
 '<s name="zcontinuous_caption" value="Prùbìžné"/>'+
 '<s name="pagesmodeitem_caption" value="Stránky"/>'+
 '<s name="columnsmodeitem_caption" value="Sloupce"/>'+
 '</localization>';

 initialization

   HtRegisterResource(Res);

end.
