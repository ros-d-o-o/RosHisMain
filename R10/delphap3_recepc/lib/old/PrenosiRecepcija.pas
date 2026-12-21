unit PrenosiRecepcija;

interface

uses DataKartprij, DataPrijave, DataGosti, DataSTRM;

implementation

Procedure IzPrijaveVKartPrij; {prenos zapisov}
Begin
End;

Procedure IzRecVgastro; {prenos prijav}
{dmPrijave.tblPrijave, dmGosti.tblGosti ==> dmKartPrij.tblKartPrij}
var ZadnjaGastro, ZadnjaRec : Integer;
Begin
   dmSTRM.tblSTRM.IndexFieldNames:='STR_MESTO_ID';
   dmKartPrij.tblKartPrij.IndexFieldNames:='PRIJAVA_ID;POZICIJA';
   dmKartPrij.tblKartPrij.Last;
   ZadnjaGastro:=dmKartPrij.tblKartPrijPRIJAVA_ID.AsInteger;
   dmPrijave.tblPrijave.IndexFieldNames:='OBRAT_ID;PRIJAVA_ID';
   dmPrijave.tblPrijave.Last;
   ZadnjaRec:=dmPrijave.tblPrijavePRIJAVA_ID.AsInteger;
   if ZadnjaRec <> ZadnjaGastro then
   Begin {poišèimo zadnjo še prenešeno}
         { ali se prijave AI višajo neodvisno od obrata ?}
         While not dmSTRM.tblSTRM.eof do Begin
               dmPrijave.tblPrijave.SetRange([dmSTRM.tblSTRMSTR_MESTO_ID.AsInteger, ZadnjaGastro],[dmSTRM.tblSTRMSTR_MESTO_ID.AsInteger, ZadnjaRec]);
               dmPrijave.tblPrijave.First;
               While  not dmPrijave.tblPrijave.eof do Begin
                      {prenos v tblKartPrij}
                      {IzPrijaveVKartPrij;}
                      dmPrijave.tblPrijave.Next;
               End; {if not tblPrijave.eof}
               dmSTRM.tblSTRM.next;
         end; {eof STRM}

   End;{if prijava <> zadnjaprijava}
End;

Procedure IzGastroVrec; {prenos gostinskih storitev}
{dmMpostor.tblMpostor ==> }

Begin

End;

end.
