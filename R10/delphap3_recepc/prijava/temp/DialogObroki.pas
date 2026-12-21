unit DialogObroki;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Mask, DBCtrls, ExtCtrls, ComCtrls, Buttons;

type
  TDlgObroki = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    PRIJAVA_ID: TDBEdit;
    ScrollBox1: TScrollBox;
    Panel2: TPanel;
    Panel3: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    podatki1: TEdit;
    podatki2: TEdit;
    podatki3: TEdit;
    podatki4: TEdit;
    podatki5: TEdit;
    Panel4: TPanel;
    Label2: TLabel;
    GOST_ID: TDBEdit;
    pnlButtons: TPanel;
    btnOk: TBitBtn;
    btnCancel: TBitBtn;
    StatusBar: TStatusBar;
    p1z: TEdit;
    p1k: TEdit;
    p1v: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    p2z: TEdit;
    p2k: TEdit;
    p2v: TEdit;
    zaj: TEdit;
    kos: TEdit;
    vec: TEdit;
    VHotelu: TPanel;
    Label42: TLabel;
    stsobe: TEdit;
    nazivbivanja: TEdit;
    zadatum: TEdit;
    procedure GOST_IDChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure btnOkClick(Sender: TObject);
    procedure vecKeyPress(Sender: TObject; var Key: Char);
    procedure kosKeyPress(Sender: TObject; var Key: Char);
    procedure zajKeyPress(Sender: TObject; var Key: Char);
    procedure zajExit(Sender: TObject);
    procedure kosExit(Sender: TObject);
    procedure vecExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    JezikId:integer;
    ProstorId:integer;
    ZapisObstaja:boolean;
    vrzaj,vrkos,vrvec:integer;
  public
    { Public declarations }
  end;

var
  DlgObroki: TDlgObroki;

implementation

uses UnitListeREC, DataStor_Cenik, Globals, DataPremestitve, DataSQL,
  DataKronologija, AppGlob, Global_params;

{$R *.DFM}

procedure TDlgObroki.GOST_IDChange(Sender: TObject);
var naziv,naslov,kraj,rojen,opomba,spol:string;
    drzava:integer;
    jezikId,valutaId,sobaId,bivanjeId:integer;
begin
  if PodatkiGosta(StrToInt(GOST_ID.text),naziv,naslov,kraj,rojen,opomba,drzava,spol) then begin
    Podatki1.text:=Naziv;
    Podatki2.text:=Naslov;
    Podatki3.text:=Kraj;
    Podatki4.text:=Rojen;
    Podatki5.text:=Opomba;
  end else begin
    Podatki1.text:='';
    Podatki2.text:='';
    Podatki3.text:='';
    Podatki4.text:='';
    Podatki5.text:='';
  end;
  if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then begin
    stsobe.text:=inttostr(sobaId);
    nazivbivanja.text:=nazivstoritve(3,bivanjeId);
  end else begin
    stsobe.text:='';
    nazivbivanja.text:='';
  end;
end;

procedure TDlgObroki.FormActivate(Sender: TObject);
var valutaId,valutaIdTT,tipprostorId,storitevId,Dajatev1Id,Dajatev2Id,
    PopustId,PogodbaId,cenikai,daj1ai,daj2ai:integer;
    cena,cenad1,cenad2,popods:double;
    Z,K,V : Integer;
    Obroki : string;
begin
  p1z.text:='';
  p1k.text:='';
  p1v.text:='';
  TekocaValuta:=705;
  if PodatkiBivanjaPrijave(TekocaPrijava,jezikId,valutaId,valutaIdTT,tipprostorId,prostorId,storitevId,Dajatev1Id,Dajatev2Id,PopustId,PogodbaId,cenikai,daj1ai,daj2ai,cena,cenad1,cenad2,popods,obroki)then begin
      DolociObrokeStoritve(Cenikai, Z,K,V, vrzaj,vrkos,vrvec);
      p1z.text:=copy(Obroki,1,1);
      p1k.text:=copy(Obroki,2,1);
      p1v.text:=copy(Obroki,3,1);
      {p1z.text:=inttostr(z);
      p1k.text:=inttostr(k);
      p1v.text:=inttostr(v);}
  end;
  if ObrokiGostaZaDan(TekociObrat,TekocaPrijava,Date, Z,K,V) then begin
      zapisobstaja:=True;
      p2z.text:=inttostr(z);zaj.text:=inttostr(z);
      p2k.text:=inttostr(k);kos.text:=inttostr(k);
      p2v.text:=inttostr(v);vec.text:=inttostr(v);
  end else begin
      zapisobstaja:=False;
      p2z.text:=p1z.text;zaj.text:=p1z.text;
      p2k.text:=p1k.text;kos.text:=p1k.text;
      p2v.text:=p1v.text;vec.text:=p1v.text;
  end;
  activecontrol:=zaj;
end;

procedure TDlgObroki.btnOkClick(Sender: TObject);
var belezi,origPrijava,koliko:integer;
    cenikai,storitevId:longint;
    CenaZaVnos:Double;
    tekstkronolog:string;
    VpisStoritve : boolean;

  Procedure pomoczapisa;
  begin
    if VpisStoritve then begin
      CenaZaVnos:=cenastoritvenadan(999999,TekociObrat,5,storitevId,TekocaValuta,date,cenikai);
      if (storitevId=Storitev_KS_prm)or(storitevId=Storitev_VS_prm) then
        CenaZaVnos:=(-1)*CenaZaVnos;

      DmPremestitve.ZapisiVPremestitve(-1,0,0,JezikID,999999,5,storitevId,CenikAi,CenaZaVnos,
                                       Koliko,0,'N',Now,Now,0,0,0,0,TekocaValuta,'');

      dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                        tekstkronolog+' -P:'+IntToStr(OrigPrijava)+
                        ' -'+Podatki1.Text+' -Kol:'+IntToStr(koliko)+
                        ' -S:'+IntToStr(storitevId));
    end
    else
      dmKronologija.VpisiKronologijo(tekociobrat,tekocaoseba,now,
                        tekstkronolog+' -P:'+IntToStr(OrigPrijava)+
                        ' -'+Podatki1.Text+' -Kol:'+IntToStr(koliko));
  end;

begin
if (not(ZAJ.text=''))and
   (not(KOS.text=''))and
   (not(VEC.text=''))then begin
     OrigPrijava:=TekocaPrijava;
     if MessageDlg('Beležim k dodatnim storitvam ?',mtConfirmation,[mbYes,mbNo],0)=mrNo then begin
       TekocaPrijava:=0;
       VpisStoritve :=false;
     end
     else
       VpisStoritve :=true;


     TekocaPremestitev:=SteviloPremestitev(TekocaPrijava);
     if strtoint(p2k.text) < strtoint(kos.text) then begin
{       'DOKNJIŽIMO POTREBNA KOSILA'         }
       storitevId:=Storitev_KD_prm;
       koliko:=strtoint(kos.text)-strtoint(p2k.text);
       tekstkronolog:='VPIS DODATNIH KOSIL ';
       pomoczapisa;
     end;
     if strtoint(p2k.text) > strtoint(kos.text) then begin
{       'STORNIRAMO POTREBNA KOSILA'         }
       storitevId:=Storitev_KS_prm;
       koliko:=strtoint(p2k.text)-strtoint(kos.text);
       tekstkronolog:='VPIS STORNO KOSIL ';
       pomoczapisa;
     end;
     if strtoint(p2v.text) < strtoint(vec.text) then begin
{       'DOKNJIŽIMO POTREBNE VEÈERJE'         }
       storitevId:=Storitev_VD_prm;
       koliko:=strtoint(vec.text)-strtoint(p2v.text);
       tekstkronolog:='VPIS DODATNIH VEÈERIJ ';
       pomoczapisa;
     end;
     if strtoint(p2v.text) > strtoint(vec.text) then begin
{       'STORNIRAMO POTREBNE VEÈERJE'         }
       storitevId:=Storitev_VS_prm;
       koliko:=strtoint(p2v.text)-strtoint(vec.text);
       tekstkronolog:='VPIS STORNO VEÈERIJ ';
       pomoczapisa;
     end;

     if ZapisObstaja then dmsql.exec('UPDATE PRIJAVA_OBROKI SET KOLICINA_Z='+zaj.text+
                                     ' , KOLICINA_K='+kos.text+' , KOLICINA_V='+vec.text+
                                     ' WHERE OBRAT_ID='+IntToStr(TekociObrat)+
                                     ' AND DATUM='+FormatSQLDate(Date)+
                                     ' AND PRIJAVA_ID='+IntToStr(OrigPrijava),'DBRECEPC')
                     else dmsql.exec('INSERT INTO PRIJAVA_OBROKI VALUES ('+IntToStr(TekociObrat)+
                                     ' , '+FormatSQLDate(Date)+
                                     ' , '+IntToStr(OrigPrijava)+
                                     ' , '+IntToStr(ProstorId)+
                                     ' , '+zaj.text+' , '+kos.text+' , '+vec.text+
                                     ' , '+IntToStr(vrzaj)+
                                     ' , '+IntToStr(vrkos)+
                                     ' , '+IntToStr(vrvec)+' )','DBRECEPC');

   end else begin
     MessageDlg('Preveri vnešene kolièine !',mtError,[mbOk],0);
     activecontrol:=zaj;
     zaj.selectall; end;
end;

procedure TDlgObroki.vecKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    activecontrol:=BtnOK;
  end;
end;

procedure TDlgObroki.kosKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    activecontrol:=vec;
  end;
end;

procedure TDlgObroki.zajKeyPress(Sender: TObject; var Key: Char);
begin
  if key=#13 then begin
    key:=#0;
    activecontrol:=kos;
  end;
end;

procedure TDlgObroki.zajExit(Sender: TObject);
var stevilo,err:integer;
begin
  Val(zaj.text,stevilo,err);
  if err>0 then begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    activecontrol:=zaj;
    zaj.selectall;
  end;
end;

procedure TDlgObroki.kosExit(Sender: TObject);
var stevilo,err:integer;
begin
  Val(kos.text,stevilo,err);
  if err>0 then begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    activecontrol:=kos;
    kos.selectall;
  end;
end;

procedure TDlgObroki.vecExit(Sender: TObject);
var stevilo,err:integer;
begin
  Val(vec.text,stevilo,err);
  if err>0 then begin
    MessageDlg('Vnešeni znaki niso številke!',mtError,[mbOk],0);
    activecontrol:=vec;
    vec.selectall;
  end;
end;

procedure TDlgObroki.FormShow(Sender: TObject);
var jezikId,valutaId,sobaId,bivanjeId:integer;
begin
  StatusBar.Panels[0].text:='Obrat: '+TekociNazivObrata;
  StatusBar.Panels[1].text:='Receptor: '+TekociNazivOsebe;
  zadatum.text:=DateToStr(Date);
  if PodatkiPrijave(TekocaPrijava,jezikId,valutaId,sobaId,bivanjeId) then begin
    stsobe.text:=inttostr(sobaId);
    nazivbivanja.text:=nazivstoritve(3,bivanjeId);
  end else begin
    stsobe.text:='';
    nazivbivanja.text:='';
  end;
end;

end.
