unit htres_tur;

interface

uses htresource;

implementation

const
  Res = '<localization codepage="1254">' +
    '<s name="printbtn_hint" value="Yazdýr"/>' +
    '<s name="saveasbtn_hint" value="Yeni Adla sakla"/>' +
    '<s name="emailbtn_hint" value="Eposta ile gönder"/>' +
    '<s name="browserbtn_hint" value="Browser da Aç"/>' +
    '<s name="copybtn_hint" value="Kopyala"/>' +
    '<s name="findbtn_hint" value="Bul"/>' +
    '<s name="pagesetupbtn_hint" value="Sayfa Düzeni"/>' +
    '<s name="pagesmergingbtn_hint" value="Sayfa Birleþtirme"/>' +
    '<s name="splitviewbtn_hint" value="Görünümü Böl"/>' +
    '<s name="prevpagebtn_hint" value="Önceki Sayfa"/>' +
    '<s name="nextpagebtn_hint" value="Sonraki Sayfa"/>' +
    '<s name="zoomboxbtn_hint" value="Yakýnlaþtýr"/>' +
    '<s name="closebtn_hint" value="Kapat"/>' +
    '<s name="zpagewidth_caption" value="Sayfa Eni"/>' +
    '<s name="ztwopages_caption" value="Ýki Sayfa"/>' +
    '<s name="zfittowindow_caption" value="Pencereye Sýðdýr"/>' +
    '<s name="thumbnailspage_caption" value="Küçük Resim"/>' +
    '<s name="searchpage_caption" value="Arama"/>' +
    '<s name="sselected" value="seçili"/>' +
    '<s name="tolabel_caption" value="e"/>' +
    '<s name="subjectlabel_caption" value="Konu"/>' +
    '<s name="attachmentlabel_caption" value="Eklenti"/>' +
    '<s name="accountpage_caption" value="Hesap"/>' +
    '<s name="sendvialabel_caption" value="Ýle gönder"/>' +
    '<s name="confirmbox_caption" value="Alýndý Onayý"/>' +
    '</localization>';

initialization

  HtRegisterResource(Res);

end.

