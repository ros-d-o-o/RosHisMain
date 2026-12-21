unit PrenosPartnerji;

interface

uses FormPrenos,dataBTF, dataPartnerjiOsnova, Appglob;

Procedure PrenosRecordPartner; {samo za kopiranje zapisa}
Procedure PrenosRecordPartnerOra; {samo za kopiranje zapisa}
Procedure PrenosPartnerjiOraVbtf; {samo za kopiranje zapisa}
Procedure PrenosPartnerjiBtfVOra; {samo za kopiranje zapisa}

implementation


Procedure PrenosRecordPartner; {samo za kopiranje zapisa}
Begin
with dmPartnerjiOsnova do Begin
     dmBtf.tblPartnerjipartner_ID.AsInteger := tblPartnerjiPartner_id.AsInteger;
     dmBtf.tblPartnerjinaziv.AsString := W1250To852(tblPartnerjiNaziv.AsString);
     dmBtf.tblPartnerjiTip_Partner.AsInteger := tblPartnerjiTip_partner.AsInteger;
     dmBtf.tblPartnerjinaziv.AsString:=W1250To852(tblPartnerjiNaziv.AsString);
     dmBtf.tblPartnerjinaslov.AsString:=W1250To852(tblPartnerjiNAS_ULICA.AsString);
//     dmBtf.tblPartnerjiposta_id.AsInteger:=tblPartnerjiposta_id.AsInteger;
     dmBtf.tblPartnerjimesto_posta.AsString:=tblPartnerjiposta_id.AsString+' '+W1250To852(tblPartnerjiNazivposta.AsString);
     dmBtf.tblPartnerjitelefon.AsString:=tblPartnerjitel.AsString;
     dmBtf.tblPartnerjifax.AsString:=tblPartnerjiFax.AsString;
     dmBtf.tblPartnerjiziro_racun.AsString:=tblPartnerjiZiro.AsString;
     dmBtf.tblPartnerjisklicna_stevilka.AsString:=tblPartnerjisklic.AsString;
     dmBtf.tblPartnerjikontaktna_oseba.AsString:=W1250To852(tblPartnerjikon_oseba.AsString);
     dmBtf.tblPartnerjirok_placila.AsInteger:=tblPartnerjiDob_rok_pla.AsInteger;
     dmBtf.tblPartnerjiopomba.AsString:=W1250To852(tblPartnerjiOpomba.AsString);
     dmBtf.tblPartnerjirabat.AsFloat:=tblPartnerjiRabat.AsFloat;
     dmBtf.tblPartnerjiKonto.AsString:=tblPartnerjiKonto_dob.AsString;
     dmBtf.tblPartnerjivrsta_prometa.AsInteger:=tblPartnerjiVRS_PROMET_DOB.AsInteger;
     dmBtf.tblPartnerjikonto_kupci.AsString:=tblPartnerjiKonto_kup.AsString;
     dmBtf.tblPartnerjiVP_kupci.AsInteger:=tblPartnerjiVRS_PROMET_KUP.AsInteger;
     dmBtf.tblPartnerjiobmocna_enota.AsString:=tblPartnerjiZZZS_OE_IZP.AsString;
     dmBtf.tblPartnerjiDrzava.AsString:=tblPartnerjiDrzava_id.AsString;
     dmBtf.tblPartnerjitip_obracuna.AsInteger:=tblPartnerjiNac_obracun.AsInteger;
     dmBtf.tblPartnerjiprovizija.AsFloat:=tblPartnerjiProvizija.AsFloat;
     dmBtf.tblPartnerjiklavzula.AsInteger:=tblPartnerjiKlavzula.AsInteger;
end;
End;

Procedure PrenosPartnerjiOraVbtf; {samo za kopiranje zapisa}
Begin
with dmPartnerjiOsnova do Begin
     if not (tblPartnerji.IndexFieldNames='PARTNER_ID') then
       tblPartnerji.IndexFieldNames:='PARTNER_ID';
     tblPartnerji.First;
     dmBtf.tblPartnerji.IndexFieldNames:='PARTNER_ID';
     dmBtf.tblPartnerji.First;
     While not tblPartnerji.eof do Begin
          if not dmBtf.tblPartnerji.Locate('PARTNER_ID',tblPartnerjiPartner_id.AsInteger,[]) then
             dmBtf.tblPartnerji.Append
          else
             dmBtf.tblPartnerji.Edit;
          PrenosRecordPartner;{prepis/zapis}
          dmBtf.tblPartnerji.Post;
          tblPartnerji.Next;
     end;{not eof}
end; {with dm do }
end;

Procedure PrenosPartnerjiBtfVOra; {samo za kopiranje zapisa}
Begin
with dmPartnerjiOsnova do Begin
     if not (tblPartnerji.IndexFieldNames='PARTNER_ID') then
       tblPartnerji.IndexFieldNames:='PARTNER_ID';
     tblPartnerji.First;
     dmBtf.tblPartnerji.IndexFieldNames:='PARTNER_ID';
     dmBtf.tblPartnerji.First;
     While not tblPartnerji.eof do Begin
          if not dmBtf.tblPartnerji.Locate('PARTNER_ID',tblPartnerjiPartner_id.AsInteger,[]) then
             dmBtf.tblPartnerji.Append
          else
             dmBtf.tblPartnerji.Edit;
          PrenosRecordPartner;{prepis/zapis}
          dmBtf.tblPartnerji.Post;
          tblPartnerji.Next;
     end;{not eof}
end; {with dm do }
end;

Procedure PrenosRecordPartnerOra; {samo za kopiranje zapisa}
Begin
with dmPartnerjiOsnova do Begin
     dmBtf.tblPartnerjipartner_ID.AsInteger := tblPartnerjiPartner_id.AsInteger;
     dmBtf.tblPartnerjinaziv.AsString := W1250To852(tblPartnerjiNaziv.AsString);
     dmBtf.tblPartnerjiTip_Partner.AsInteger := tblPartnerjiTip_partner.AsInteger;
     dmBtf.tblPartnerjinaziv.AsString:=W1250To852(tblPartnerjiNaziv.AsString);
     dmBtf.tblPartnerjinaslov.AsString:=W1250To852(tblPartnerjiNAS_ULICA.AsString);
//     dmBtf.tblPartnerjiposta_id.AsInteger:=tblPartnerjiposta_id.AsInteger;
     dmBtf.tblPartnerjimesto_posta.AsString:=tblPartnerjiposta_id.AsString+' '+W1250To852(tblPartnerjiNazivposta.AsString);
     dmBtf.tblPartnerjitelefon.AsString:=tblPartnerjitel.AsString;
     dmBtf.tblPartnerjifax.AsString:=tblPartnerjiFax.AsString;
     dmBtf.tblPartnerjiziro_racun.AsString:=tblPartnerjiZiro.AsString;
     dmBtf.tblPartnerjisklicna_stevilka.AsString:=tblPartnerjisklic.AsString;
     dmBtf.tblPartnerjikontaktna_oseba.AsString:=W1250To852(tblPartnerjikon_oseba.AsString);
     dmBtf.tblPartnerjirok_placila.AsInteger:=tblPartnerjiDob_rok_pla.AsInteger;
     dmBtf.tblPartnerjiopomba.AsString:=W1250To852(tblPartnerjiOpomba.AsString);
     dmBtf.tblPartnerjirabat.AsFloat:=tblPartnerjiRabat.AsFloat;
     dmBtf.tblPartnerjiKonto.AsString:=tblPartnerjiKonto_dob.AsString;
     dmBtf.tblPartnerjivrsta_prometa.AsInteger:=tblPartnerjiVRS_PROMET_DOB.AsInteger;
     dmBtf.tblPartnerjikonto_kupci.AsString:=tblPartnerjiKonto_kup.AsString;
     dmBtf.tblPartnerjiVP_kupci.AsInteger:=tblPartnerjiVRS_PROMET_KUP.AsInteger;
     dmBtf.tblPartnerjiobmocna_enota.AsString:=tblPartnerjiZZZS_OE_IZP.AsString;
     dmBtf.tblPartnerjiDrzava.AsString:=tblPartnerjiDrzava_id.AsString;
     dmBtf.tblPartnerjitip_obracuna.AsInteger:=tblPartnerjiNac_obracun.AsInteger;
     dmBtf.tblPartnerjiprovizija.AsFloat:=tblPartnerjiProvizija.AsFloat;
     dmBtf.tblPartnerjiklavzula.AsInteger:=tblPartnerjiKlavzula.AsInteger;
end;
End;

end.
