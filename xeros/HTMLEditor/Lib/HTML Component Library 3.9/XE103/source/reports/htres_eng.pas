unit htres_eng;

interface

uses htresource;

implementation

const
 Res='<localization codepage="1250">'+
 '<s name="printbtn_hint" value="Print"/>'+
 '<s name="saveasbtn_hint" value="Save as"/>'+
 '<s name="emailbtn_hint" value="Send by e-mail"/>'+
 '<s name="browserbtn_hint" value="Open in browser"/>'+
 '<s name="copybtn_hint" value="Copy"/>'+
 '<s name="findbtn_hint" value="Find"/>'+
 '<s name="pagesetupbtn_hint" value="Page settings"/>'+
 '<s name="pagesmergingbtn_hint" value="Page merging"/>'+
 '<s name="splitviewbtn_hint" value="Split view"/>'+
 '<s name="prevpagebtn_hint" value="Previous page"/>'+
 '<s name="nextpagebtn_hint" value="Next page"/>'+
 '<s name="zoomboxbtn_hint" value="Zoom"/>'+
 '<s name="closebtn_hint" value="Close"/>'+
 '<s name="zpagewidth_caption" value="Page width"/>'+
 '<s name="ztwopages_caption" value="Two pages"/>'+
 '<s name="zfittowindow_caption" value="Whole page"/>'+
 '<s name="thumbnailspage_caption" value="Thumbnails"/>'+
 '<s name="searchpage_caption" value="Search"/>'+
 '<s name="sselected" value="selected"/>'+
 '<s name="tolabel_caption" value="To"/>'+
 '<s name="subjectlabel_caption" value="Subject"/>'+
 '<s name="attachmentlabel_caption" value="Attachment"/>'+
 '<s name="accountpage_caption" value="Account"/>'+
 '<s name="sendvialabel_caption" value="Send via"/>'+
 '<s name="confirmbox_caption" value="Confirm receiption"/>'+
 '<s name="viewmodebtn_caption" value="Pages"/>'+
 '<s name="zcontinuous_caption" value="Continuous"/>'+
 '<s name="pagesmodeitem_caption" value="Pages"/>'+
 '<s name="columnsmodeitem_caption" value="Columns"/>'+
 '</localization>';

 initialization

   HtRegisterResource(Res);

end.
