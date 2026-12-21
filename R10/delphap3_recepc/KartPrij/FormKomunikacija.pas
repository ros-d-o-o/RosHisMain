unit FormKomunikacija;

interface

uses
  Windows,Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, uIrooms2ApiNet,System.json,
  StdCtrls, Buttons, ExtCtrls, XSBuiltIns,uServiceProvider, service1;

type
  TfrmKomunikacija = class(TForm)
    lblSporocilo: TLabel;
    Timer: TTimer;
    btnDelam: TBitBtn;
    btnCancel: TBitBtn;
    procedure FormActivate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    KomunikacijaID : integer;   { 1 = Metra; 2 = Salto; 3 = RFID }
    Preklici : boolean;

    K_Obrat, K_Soba, K_Access, K_AccessInvalid, K_ID : Integer;
    K_Sobe : ArrayOfString;
    K_SobaOznaka : string;
    K_Prijava : Double;
    K_Gost, Opis : string;
    K_DatumOd,K_DatumDo,K_A_DatumDo : TDateTime;
    K_InvalidVhod, K_Duplikat, OK : boolean;
    StK : string;
    IzhodniString : String;
  public
    { Public declarations }
    function PisiMetra_XML(Hotel,Access,Soba : Integer;
                         DatumOd,DatumDo : TDateTime;
                         Duplikat,InvalidVhod : boolean;
                         AccessInvalid : Integer;
                         Prijava : Double;
                         Gost : string;
                         H_OK,A_OK : boolean; A_DatumDo : TDateTime;
                         var StCard : string; var St : string) : boolean;
    function PisiSALTO(ID : integer; Soba : string;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
    function PisiRFID(ID : integer;
                         var StCard : string) : boolean;
    function PisiVISION(ID : integer; Soba : integer;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
    function PisiVISION2(ID : integer; Sobe : ArrayOfString;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
    function PisiAdriaI2(ID:Integer; // 1 - make key, 2 Modify, 3 delete
                         Obrat : Integer;
                         Soba : Integer;
                         Prijava : Double;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
  end;

var
  frmKomunikacija: TfrmKomunikacija;

implementation

uses UnitPrevod, Global_params, Appglob, Globals, SALTOConnector,
  StrFunc, DataKronologija, DataSQL;

{$R *.DFM}

// METRA XML
type TKartica= class(TObject)
  rezultat:Integer;
  Stevlka:ShortString;
  napaka:boolean;
  napaka_opis:ShortString;
end;

type TIIrezultat=class(TObject)
  rezultat:Integer;
  userdata:ShortString;
  napaka:boolean;
  napaka_opis:ShortString;
end;

type
  TMinit = function(link:ShortString;port:Integer):boolean;
  TMdeinit = procedure;
  TMGetCard = function(pos,device,Timeout,IssueCount:Integer):Tkartica;
  TMItemIssue=function(pos,user:Integer;item,card,userdata,uid,description:ShortString;datefrom,dateto:TdateTime):TIIrezultat;
  TTicketErase=function(st_kartice,UserData:ShortString):boolean;

var
  ws:Service1Soap;

procedure TfrmKomunikacija.btnCancelClick(Sender: TObject);

  function AbortTask : boolean;
  var msg,rezultat : TSALTOMsg_EX;
  begin
    result := false;

    msg := TSALTOMsg_EX.Create(prm_SALTO_Encoder);
    rezultat := TSALTOMsg_EX(modulSALTO.PosljiSaltoCommand(msg));

     if(rezultat <> nil) then
     begin
        if(rezultat.Odgovor <> nil) then
        begin
          if(rezultat.Odgovor.IsError) then
          begin
            ShowMessage(rezultat.Odgovor.ErrorMsg);
          end
          else
            Result := False;
        end;
     end
     else Result := False;
  end;


begin
  if btnCancel.Visible AND (KomunikacijaID in [2,6]) AND (not Preklici) AND (not Timer.Enabled) then begin
    Preklici := true;
    Timer.Enabled := true;
    try
      if KomunikacijaID = 2 then
        AbortTask;
    except
    end;

//    Timer.Enabled := true;
  end;
end;

procedure TfrmKomunikacija.FormActivate(Sender: TObject);
var
  dllnit:Thandle;
  init:TMinit;
  deinit:TMdeinit;
  GetCard:TMgetCard;
  ItemIssue:TMitemIssue;
  ticketErase:TTicketErase;

  r:TKartica;
  rr:TIIrezultat;


//- METRA ---------------------------------------------
  procedure ObdelajMetra;
  begin
    dllnit:=LoadLibrary('METRA.dll');
    if dllnit>0 then begin
      @init:=GetProcAddress(dllnit,'init');
      @deinit:=GetProcAddress(dllnit,'deinit');
      @GetCard:=GetProcAddress(dllnit,'GetCard');
      @ItemIssue:=GetProcAddress(dllnit,'ItemIssue');
      @ticketErase:=GetProcAddress(dllnit,'TicketErase');

      init(MetraXML_link_prm, MetraXML_port_prm);

      StK := '';

      r:= GEtcard(MetraXML_pos_prm,MetraXML_device_prm,MetraXML_Timeout_prm,0);
//      ShowMessage(r.Stevlka);
      StK := r.Stevlka;

      if StK <> '' then begin

        lblSporocilo.Caption :=  PrevedenTekst('  Priprava podatkov za sistem METRA ');
        Repaint;

        try
          if Pisi_FirstStorno_prm then
           ticketErase(StK,IntToStr(TekocaOseba));

          if MetraXML_ZaSobo_prm then
            rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(K_Soba),StK,IntToStr(TekocaOseba),FloatToStr(K_Prijava),W1250ToEU(K_Gost),K_DatumOd,K_A_DatumDo)
          else begin
            if K_InvalidVhod AND (K_AccessInvalid<>0) then
              rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(K_AccessInvalid),StK,IntToStr(TekocaOseba),FloatToStr(K_Prijava),W1250ToEU(K_Gost),K_DatumOd,K_A_DatumDo)
            else
              rr:= ItemIssue(MetraXML_pos_prm,MetraXML_user_prm,IntToStr(K_Access),StK,IntToStr(TekocaOseba),FloatToStr(K_Prijava),W1250ToEU(K_Gost),K_DatumOd,K_A_DatumDo);
          end;

          if rr.napaka then begin
            OK := false;
            Opis := rr.napaka_opis;
          end
          else begin
            OK := true;
            Opis := '';
          end;

        except
          on e:exception do begin
            OK := false;
            Opis := e.message;
          end;
        end;
      end
      else begin
        OK := false;
        Opis := 'Postaja ni poslala številke kartice. Preveri napako!';
      end;

      deinit;
      FreeLibrary(dllnit);

    end;
  end;
//- METRA ---------------------------------------------

//- SALTO ---------------------------------------------
  function CheckIn : boolean;
  var msg,rezultat : TSALTOMsg_CN;
  begin
    result := false;

    msg := TSALTOMsg_CN.Create(prm_SALTO_ENCODER,'E',K_SobaOznaka);
//    msg.SecondRoom := ed_cn_room2.Text;
//    msg.ThirdRoom := ed_cn_room3.Text;
//    msg.FourthRoom := ed_cn_room4.Text;
//    msg.AuthorisationsGranted := ed_cn_authgranted.Text;
//    msg.AuthorisationsDenied := ed_cn_authdenied.Text;
    if K_DatumOd < K_DatumDo then begin
      msg.Card_Start := K_DatumOd;
      msg.Card_End := K_DatumDo;
    end;
//    msg.OperatorData := ed_cn_Operator.Text;
//    msg.Track1Data := ed_cn_Track1Data.Text;
//    msg.Track2Data := ed_cn_Track2Data.Text;
//    msg.Track3Data := ed_cn_Track3Data.Text;
//    msg.NumCopies := StrToInt(cn_ed_NumCopies.Text);
    msg.ReturnCardSerialNumber := 1;

    rezultat := TSALTOMsg_CN(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else begin
          StK := rezultat.Odgovor.SerijskaStevilkaKartice;
          Result := true;
        end;
      end;
    end;
  end;

  function AddGuest : boolean;
  var msg,rezultat : TSALTOMsg_CC;
  begin
    result := false;

    msg := TSALTOMsg_CC.Create(prm_SALTO_ENCODER,'E',K_SobaOznaka);
//    msg.SecondRoom := ed_cn_room2.Text;
//    msg.ThirdRoom := ed_cn_room3.Text;
//    msg.FourthRoom := ed_cn_room4.Text;
//    msg.AuthorisationsGranted := ed_cn_authgranted.Text;
//    msg.AuthorisationsDenied := ed_cn_authdenied.Text;
    if K_DatumOd < K_DatumDo then begin
      msg.Card_Start := K_DatumOd;
      msg.Card_End := K_DatumDo;
    end;
//    msg.OperatorData := ed_cn_Operator.Text;
//    msg.Track1Data := ed_cn_Track1Data.Text;
//    msg.Track2Data := ed_cn_Track2Data.Text;
//    msg.Track3Data := ed_cn_Track3Data.Text;
//    msg.NumCopies := StrToInt(cn_ed_NumCopies.Text);
    msg.ReturnCardSerialNumber := 1;

    rezultat := TSALTOMsg_CC(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else begin
          StK := rezultat.Odgovor.SerijskaStevilkaKartice;
          Result := true;
        end;
      end;
    end;
  end;

  function CheckOut : boolean;
  var msg,rezultat : TSALTOMsg_CO;
  begin
    result := false;

    msg := TSALTOMsg_CO.Create(K_SobaOznaka);
    rezultat := TSALTOMsg_CO(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else
          Result := true;

      end;
    end;
  end;

  function CheckCancel : boolean;
  var msg,rezultat : TSALTOMsg_CP;
  begin
    result := false;

    msg := TSALTOMsg_CP.Create(K_SobaOznaka);
    rezultat := TSALTOMsg_CP(modulSALTO.PosljiSaltoCommand(msg));

    if(rezultat <> nil) then
    begin
      if(rezultat.Odgovor <> nil) then
      begin
        if(rezultat.Odgovor.IsError) then
        begin
          ShowMessage(rezultat.Odgovor.ErrorMsg);
        end
        else
          Result := true;

      end;
    end;
  end;

  procedure ObdelajSALTO;
  begin
    lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
    Repaint;

      case K_ID of
        0 : begin
              if K_Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        1 : begin
              if K_Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        2 : begin
              if K_Duplikat then
                OK := AddGuest
              else
                OK := CheckIn;
            end;
        3 : OK := CheckCancel;
        4 : OK := CheckOut;
      end;
//      BlockInput(false);
  end;
//- SALTO ---------------------------------------------

//- VISION ---------------------------------------------

  Function VisioDTtoDT(const pdatumura:string):String;
  var
    fs: TFormatSettings;
    s: string;
    dt: TDateTime;
  Begin
  try
    fs := TFormatSettings.Create;
    fs.DateSeparator := '-';
    fs.ShortDateFormat := 'yyyyMMdd';
    fs.TimeSeparator := ':';
    fs.ShortTimeFormat := 'hhmm';
    fs.LongTimeFormat := 'hhmmss';
    s := pdatumura;
  //  dt := StrToDateTime(s, fs);
    if TryStrToDateTime(s,dt,fs) then
      result:=DateTimeToStr(dt)
    else
      Result:=pdatumura;
  except
    Result:=pdatumura;
  end;
  End;


  Function CreateCard(const pRoomNumber: Integer; pDatumDo:Tdatetime; pOverRide,pOverWrite,pAutoJoin:Boolean; var pStrList:TStringList):String;
  var
   odg:VisiRsTp;
   DatumDo:TXSDateTime;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    DatumDo:=Txsdatetime.Create;
    DatumDO.AsDateTime:=pdatumDo;
//    if ws=nil then
//      ws:=GetService1Soap;
    //odg:=ws.VisiEncodeNewCard(pApiId,vision_encoder,vision_room,DatumDo,vision_format,ckOverride.Checked,ckOverWrite.Checked,ckAutoJoin.Checked);
    odg:=uServiceProvider.ClientSvc.Service.VisiEncodeNewCard(pApiId,vision_encoder,pRoomNumber,DatumDo,vision_format,pOverRide,pOverWrite,pAutoJoin);
    if odg.fault='' then begin
      pStrList.Add('VisiEncodeNewCard: ');
      pStrList.Add('Datum od: '+VisioDTtoDT(odg.ApiResponse.startTime));
      pStrList.Add('Datum do: '+VisioDTtoDT(odg.ApiResponse.expireTime));
      pStrList.Add('Id Vision: '+odg.ApiResponse.id);
      pStrList.Add(odg.ApiResponse.cardHolder);
      if odg.ApiResponse.doorOperations<>Nil then Begin
        for var i := Low(odg.ApiResponse.doorOperations) to High(odg.ApiResponse.doorOperations) do Begin
         for var j := Low(odg.ApiResponse.doorOperations[i].doors) to High(odg.ApiResponse.doorOperations[i].doors) do
           pStrList.Add('Soba: '+odg.ApiResponse.doorOperations[i].doors[j]); // vsaka vrata
        End;
      End;
      if odg.ApiResponse.serialNumbers<>Nil then Begin
        for var i := Low(odg.ApiResponse.serialNumbers) to High(odg.ApiResponse.serialNumbers) do Begin
         pStrList.Add('ST_KARTICE: '+odg.ApiResponse.serialNumbers[i]);
         result := UpperCase(RTrimS(odg.ApiResponse.serialNumbers[i], 'ff'));
        End;
      End;
    end
    else begin
     pStrList.Add('NAPAKA: '+odg.fault);
     Result:='';
    end;
  End;

  Function CreateCard2(const pRooms: ArrayOfString; pDatumOd,pDatumDo:Tdatetime; pOverRide,pOverWrite,pAutoJoin:Boolean; var pStrList:TStringList):String;
  var
   odg:VisiRsTp;
   DatumOd:Txsdatetime;
   DatumDo:Txsdatetime;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    DatumOd:=Txsdatetime.Create;
    DatumOd.AsDateTime:=pdatumOd;
    DatumDo:=Txsdatetime.Create;
    DatumDo.AsDateTime:=pdatumDo;
//    if ws=nil then
//      ws:=GetService1Soap;
    //odg:=ws.VisiEncodeNewCard(pApiId,vision_encoder,vision_room,DatumDo,vision_format,ckOverride.Checked,ckOverWrite.Checked,ckAutoJoin.Checked);
    odg:=uServiceProvider.ClientSvc.Service.VisiEncodeNewCard3(pApiId,vision_encoder,pRooms,DatumOd,DatumDo,vision_format,pOverRide,pOverWrite,pAutoJoin);
    if odg.fault='' then begin
      pStrList.Add('VisiEncodeNewCard: ');
      pStrList.Add('Datum od: '+VisioDTtoDT(odg.ApiResponse.startTime));
      pStrList.Add('Datum do: '+VisioDTtoDT(odg.ApiResponse.expireTime));
      pStrList.Add('Id Vision: '+odg.ApiResponse.id);
      pStrList.Add(odg.ApiResponse.cardHolder);
      if odg.ApiResponse.doorOperations<>Nil then Begin
        for var i := Low(odg.ApiResponse.doorOperations) to High(odg.ApiResponse.doorOperations) do Begin
         for var j := Low(odg.ApiResponse.doorOperations[i].doors) to High(odg.ApiResponse.doorOperations[i].doors) do
           pStrList.Add('Soba: '+odg.ApiResponse.doorOperations[i].doors[j]); // vsaka vrata
        End;
      End;
      if odg.ApiResponse.serialNumbers<>Nil then Begin
        for var i := Low(odg.ApiResponse.serialNumbers) to High(odg.ApiResponse.serialNumbers) do Begin
         pStrList.Add('ST_KARTICE: '+odg.ApiResponse.serialNumbers[i]);
         result := UpperCase(RTrimS(odg.ApiResponse.serialNumbers[i], 'ff'));
        End;
      End;
    end
    else begin
     pStrList.Add('NAPAKA: '+odg.fault);
     Result:='';
    end;
  End;


  Function AddCard(const pRoomNumber: Integer; pDatumDo:Tdatetime; var pStrList:TStringList):String;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    Result:=CreateCard(pRoomNumber,pDatumDo,False,True,True,pStrList);

    if Result<>'' then
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'AddCard ST: ' + Result+' -Soba:'+IntToStr(pRoomNumber)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo))
    else
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'AddCard ST: ' + Result+' -Soba:'+IntToStr(pRoomNumber)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo)+' - NAPAKA');
  End;

  Function AddCard2(const pRooms: ArrayOfString; pDatumOd,pDatumDo:Tdatetime; var pStrList:TStringList):String;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    Result:=CreateCard2(pRooms,pDatumOd,pDatumDo,False,True,True,pStrList);

    if Result<>'' then
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'AddCard ST: ' + Result+' -Soba:'+string.join(';', pRooms)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo))
    else
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'AddCard ST: ' + Result+' -Soba:'+string.join(';', pRooms)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo)+' - NAPAKA');
  End;

  Function NewCard(const pRoomNumber: Integer; pDatumDo:Tdatetime; var pStrList:TStringList):String;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    Result:=CreateCard(pRoomNumber,pDatumDo,True,True,False,pStrList);

    if Result<>'' then
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'NewCard ST: ' + Result+' -Soba:'+IntToStr(pRoomNumber)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo))
    else
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'NewCard ST: ' + Result+' -Soba:'+IntToStr(pRoomNumber)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo)+' - NAPAKA');
  End;

  Function NewCard2(const pRooms: ArrayOfString; pDatumOd,pDatumDo:Tdatetime; var pStrList:TStringList):String;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
    Result:=CreateCard2(pRooms,pDatumOd,pDatumDo,True,True,False,pStrList);

    if Result<>'' then
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'NewCard ST: ' + Result+' -Soba:'+string.join(';', pRooms)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo))
    else
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,
                                    'NewCard ST: ' + Result+' -Soba:'+string.join(';', pRooms)+' -'+FormatDateTime('dd.mm.yyyy',pDatumDo)+' - NAPAKA');
  End;

  Function ReadCard(var pStrList:TStringList):String;
  var
   odg:VisiRsTp;
  Begin
    if pStrList=nil then
      pStrList:=TstringList.Create;
//    if ws=nil then
//      ws:=GetService1Soap;
    odg:=uServiceProvider.ClientSvc.Service.VisiReadCard(pApiId,vision_encoder);
    if odg.fault='' then begin
      pStrList.Add('VisiReadCard: ');
      pStrList.Add('Datum od: '+VisioDTtoDT(odg.ApiResponse.startTime));
      pStrList.Add('Datum do: '+VisioDTtoDT(odg.ApiResponse.expireTime));
      pStrList.Add('Id Vision: '+odg.ApiResponse.id);
      pStrList.Add(odg.ApiResponse.cardHolder);
      if odg.ApiResponse.doorOperations<>Nil then Begin
        for var i := Low(odg.ApiResponse.doorOperations) to High(odg.ApiResponse.doorOperations) do Begin
         for var j := Low(odg.ApiResponse.doorOperations[i].doors) to High(odg.ApiResponse.doorOperations[i].doors) do
           pStrList.Add('Soba: '+odg.ApiResponse.doorOperations[i].doors[j]); // vsaka vrata
        End;
      End;

      if odg.ApiResponse.serialNumbers<>Nil then Begin
        for var i := Low(odg.ApiResponse.serialNumbers) to High(odg.ApiResponse.serialNumbers) do Begin
         pStrList.Add('ST_KARTICE: '+odg.ApiResponse.serialNumbers[i]);
         result := UpperCase(RTrimS(odg.ApiResponse.serialNumbers[i], 'ff'));
        End;
      end;
    end
    else begin
     pStrList.Add('NAPAKA: '+odg.fault);
     Result:='';
    end;
  End;


  procedure ObdelajVISION;
  var
    StrList:TStringList;
//    StCard:string;
  begin
    lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
    Repaint;

      case K_ID of
        0 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard(K_Soba, K_DatumDo, StrList)
              else
                StK := NewCard(K_Soba, K_DatumDo, StrList);
              OK := StK <> '';
            end;
        1 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard(K_Soba, K_DatumDo, StrList)
              else
                StK := NewCard(K_Soba, K_DatumDo, StrList);
              OK := StK <> '';
            end;
        2 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard(K_Soba, K_DatumDo, StrList)
              else
                StK := NewCard(K_Soba, K_DatumDo, StrList);
              OK := StK <> '';
            end;
//        4 : OK := CheckOut;
      end;
  end;

  procedure ObdelajVISION2;
  var
    StrList:TStringList;
//    StCard:string;
  begin
    lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
    Repaint;

      case K_ID of
        0 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
              else
                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
              OK := StK <> '';
            end;
        1 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
              else
                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
              OK := StK <> '';
            end;
        2 : begin
//              StK := ReadCard(StrList);
              if K_Duplikat then
                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
              else
                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
              OK := StK <> '';
            end;
//        4 : OK := CheckOut;
      end;
  end;
//- VISION ---------------------------------------------

//- AdriaI2 --------------------------------------------
  procedure ObdelajAdriaI2;
  var
    mojkey:TIrooms2ApiNetSimple;
    ResponseContent: string;
    LJSONValue: TJSONValue;
    CardUID, Description: string;
    AnswerStatus: Integer;
    LJSONObject: TJSONObject;
    pomurl:string;
    podatki:TroomKeyInfo;

    AdriaIR2_url:string;
    AdriaIR2_apikey:string;
    AdriaIR2_HotelId:string;
    AdriaIR2_WorkStationId:string;
    AdriaIR2_KeyCoderId:string;
    AdriaIR2_KeyOptions:string;
    AdriaIR2_KeyType:string;

  begin
    lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
    Repaint;

    AdriaIR2_url := AdriaIR2_url_prm;
    AdriaIR2_apikey := AdriaIR2_apikey_prm;
    AdriaIR2_HotelId := AdriaIR2_HotelId_prm;
    AdriaIR2_WorkStationId := AdriaIR2_WorkStationId_prm;
    AdriaIR2_KeyCoderId := AdriaIR2_KeyCoderId_prm;
    AdriaIR2_KeyOptions := AdriaIR2_KeyOptions_prm;
    AdriaIR2_KeyType := AdriaIR2_KeyType_prm;

    dmSQL.Query('select OBRAT_ID, URL, API_KEY, KEY_OPTIONS, HOTEL_ID from ADRIA where OBRAT_ID = '+IntToStr(K_Obrat), 'dbRecepc');
    if (not dmSQL.Prazno) then begin
      if dmSQL.SQL.FieldByName('URL').AsString<>'' then
        AdriaIR2_url := dmSQL.SQL.FieldByName('URL').AsString;

      if dmSQL.SQL.FieldByName('API_KEY').AsString<>'' then
        AdriaIR2_apikey := dmSQL.SQL.FieldByName('API_KEY').AsString;

      if dmSQL.SQL.FieldByName('KEY_OPTIONS').AsString<>'' then
        AdriaIR2_KeyOptions := dmSQL.SQL.FieldByName('KEY_OPTIONS').AsString;

      if dmSQL.SQL.FieldByName('HOTEL_ID').AsString<>'' then
        AdriaIR2_HotelId := dmSQL.SQL.FieldByName('HOTEL_ID').AsString;
    end;

    Podatki.HotelId:=AdriaIR2_HotelId;
    Podatki.WorkstationID:=AdriaIR2_WorkStationId;
    Podatki.KeyCoderID:=StrToInt(AdriaIR2_KeyCoderId);
    Podatki.RoomNumber:=K_Soba.ToString;
    Podatki.ReservationNumber:=Trunc(K_Prijava);
    Podatki.KeyOptions:=AdriaIR2_KeyOptions;
    Podatki.GuestName:='';
    Podatki.UsingAdriaCard:=True;
    Podatki.DeleteExistingCardOnNewKeyRequest:=true;
    Podatki.UsingAdriaEncoder:=True;
    Podatki.GuestArrivalDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', K_DatumOd);
    Podatki.GuestDepartureDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', K_DatumDo);
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 VSTOP PRIJAVA:'+TRUNC(K_Prijava).ToString+' URL:'+AdriaIR2_url+' APIKEY'+AdriaIR2_apikey
    +' KeyCoderID:'+AdriaIR2_KeyCoderId+' soba:'+K_soba.ToString+' Operacija:'+K_ID.ToString);

    case K_ID of
    0,1: begin  // make key
      pomUrl:=AdriaIR2_url;
      if pomUrl.Contains('/fias/kd') then
         pomUrl:=pomUrl.Replace('/fias/kd','');
      if pomUrl.Contains('/fias/km') then
         pomUrl:=pomUrl.Replace('/fias/km','');

      If not pomUrl.Contains('/fias/kr') then  // set create
        pomUrl:=pomUrl+'/fias/kr'
      else
        pomUrl:=pomUrl;
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 make URL:'+pomURL);

      Podatki.KeyType:='N';
      mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey);
      ResponseContent:=mojkey.NewRoomKey(podatki);

    end;
    2: begin // modify
      pomUrl:=AdriaIR2_url;
      if pomUrl.Contains('/fias/kd') then
         pomUrl:=pomUrl.Replace('/fias/kd','');
      if pomUrl.Contains('/fias/kr') then
         pomUrl:=pomUrl.Replace('/fias/kr','');

      If not pomUrl.Contains('/fias/km') then // set modify
        pomUrl:=pomUrl+'/fias/km'
      else
        pomUrl:=pomUrl;
       dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 modify URL:'+pomURL);

      Podatki.KeyType:='D';
      mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey);
      ResponseContent:=mojkey.ModifyRoomKey(podatki);
    end;
    3,4: Begin  // delete
      pomUrl:=AdriaIR2_url;
      if pomUrl.Contains('/fias/km') then
         pomUrl:=pomUrl.Replace('/fias/km','');
      if pomUrl.Contains('/fias/kr') then
         pomUrl:=pomUrl.Replace('/fias/kr','');

      If not pomUrl.Contains('/fias/kd') then // set delete
        pomUrl:=pomUrl+'/fias/kd'
      else
        pomUrl:=pomUrl;
       Podatki.KeyType:='N'; // KAKO BRIŠEMO ?
       dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 delete URL:'+pomURL);
       mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey);
       ResponseContent:=mojkey.DeleteRoomKey(podatki);
    End;
    end; // case
    if mojkey<>nil then
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 PRIJAVA:'+TRUNC(K_Prijava).ToString+' '+mojkey.pLog.text);

    LJSONValue := TJSONObject.ParseJSONValue(ResponseContent);
    if LJSONValue = nil then
    begin
    // za kronologijo 'Error no JSON data !');
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 Napaka PRIJAVA:'+TRUNC(K_Prijava).ToString+' STATUS no JSON data ');
      StK := '';
      OK := false;
      Exit;
    end;
    if LJSONValue is TJSONObject then
    begin
      LJSONObject := LJSONValue as TJSONObject;
      try
        CardUID := LJSONObject.GetValue<string>('cardUID', '');
        Description := LJSONObject.GetValue<string>('description', 'No description');
        AnswerStatus := LJSONObject.GetValue<Integer>('answerStatus', -1);
        StK := CardUID;
        if K_ID in [2,3,4] then
          OK := true
        else
          OK := StK <> '';
        dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 OK PRIJAVA:'+TRUNC(K_Prijava).ToString+' STATUS: '+AnswerStatus.ToString+' '+CardUID+' '+Description)
      finally
        LJSONValue.Free;
      end;
    end;



//      case K_ID of
//        0 : begin
////              StK := ReadCard(StrList);
//              if K_Duplikat then
//                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
//              else
//                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
//              OK := StK <> '';
//            end;
//        1 : begin
////              StK := ReadCard(StrList);
//              if K_Duplikat then
//                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
//              else
//                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
//              OK := StK <> '';
//            end;
//        2 : begin
////              StK := ReadCard(StrList);
//              if K_Duplikat then
//                StK := AddCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList)
//              else
//                StK := NewCard2(K_Sobe, K_DatumOd,K_DatumDo, StrList);
//              OK := StK <> '';
//            end;
////        4 : OK := CheckOut;
//      end;
  end;
//- AdriaI2 --------------------------------------------

begin
  Preklici := false;
  Timer.Enabled := false;

  if KomunikacijaID=1 then begin      // METRA;
    Repaint;
    ObdelajMetra;
  end
  else if KomunikacijaID=2 then begin  // SALTO
    Repaint;
    ObdelajSALTO;
  end
  else if KomunikacijaID=4 then begin  // VISION
    Repaint;
    ObdelajVISION;
  end
  else if KomunikacijaID=5 then begin  // VISION
    Repaint;
    ObdelajVISION2;
  end
  else if KomunikacijaID=6 then begin  // AdriaI2
    Repaint;
    ObdelajAdriaI2;
  end;


  if (not Preklici) AND (KomunikacijaID<>3) then
    Timer.Enabled := true;
end;

procedure TfrmKomunikacija.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
const
  CHARS = ['0'..'9', 'a'..'z', 'A'..'Z'];
begin
  if KomunikacijaID=3 then begin   { RFID }

    if Key=27 then begin
      self.Close;
    end;
    if Key=13 then Begin
     if IzhodniString<>'' then Begin
       StK := IzhodniString;
       OK := true;
       IzhodniString:='';
       self.Close;
     End;
    End;

    if  chr(Key) in CHARS THEN
      IzhodniString:=IzhodniString+chr(Key);
    IzhodniString:=IzhodniString.ToUpper;   // to upper 10.09.2019
    key:=0;

  end;
end;

function TfrmKomunikacija.PisiMetra_XML(Hotel,Access,Soba : Integer;
                         DatumOd,DatumDo : TDateTime;
                         Duplikat,InvalidVhod : boolean;
                         AccessInvalid : Integer;
                         Prijava : Double;
                         Gost : string;
                         H_OK,A_OK : boolean; A_DatumDo : TDateTime;
                         var StCard : string; var St : string) : boolean;
begin
  KomunikacijaID := 1;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := true;
  btnCancel.Visible := false;

  K_Soba := Soba;
  K_Access := Access;
  K_AccessInvalid := AccessInvalid;
  K_Prijava := Prijava;
  K_Gost := Gost;
  Opis := '';
  K_DatumOd := DatumOd;
  K_DatumDo := DatumDo;
  K_A_DatumDo := A_DatumDo;
  K_InvalidVhod := InvalidVhod;

  frmKomunikacija.KeyPreview := false;
  frmKomunikacija.btnCancel.Visible := true;

  ShowModal;

  Result := OK;
  StCard := StK;
  St := Opis;
end;

function TfrmKomunikacija.PisiSALTO(ID : integer; Soba : string;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
begin
  KomunikacijaID := 2;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := false;
  btnCancel.Visible := true;

  K_ID := ID;
  K_SobaOznaka := Soba;
  K_Duplikat := Duplikat;
  Opis := '';
  K_DatumOd := DatumOd;
  K_DatumDo := DatumDo;

  frmKomunikacija.KeyPreview := false;
  frmKomunikacija.btnCancel.Visible := true;

  ShowModal;

  Result := OK;
  StCard := StK;
end;

function TfrmKomunikacija.PisiRFID(ID : integer;
                         var StCard : string) : boolean;
begin
  KomunikacijaID := 3;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := false;
  btnCancel.Visible := true;

  K_ID := ID;
  K_SobaOznaka := '';
  K_Duplikat := false;
  Opis := '';
  K_DatumOd := Date;
  K_DatumDo := Date;

  OK := false;
  frmKomunikacija.KeyPreview := true;
  frmKomunikacija.btnCancel.Visible := false;

  ShowModal;

  Result := OK;
  StCard := StK;
end;

function TfrmKomunikacija.PisiVISION(ID : integer; Soba : integer;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
begin
  KomunikacijaID := 4;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := false;
  btnCancel.Visible := true;

  K_ID := ID;
  K_Soba := Soba;
  K_Duplikat := Duplikat;
  Opis := '';
  K_DatumOd := DatumOd;
  K_DatumDo := DatumDo;

  frmKomunikacija.KeyPreview := false;
  frmKomunikacija.btnCancel.Visible := true;

  ShowModal;

  Result := OK;
  StCard := StK;
end;



function TfrmKomunikacija.PisiVISION2(ID : integer; Sobe : ArrayOfString;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
begin
  KomunikacijaID := 5;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := false;
  btnCancel.Visible := true;

  K_ID := ID;
  K_Sobe := Sobe;
  K_Duplikat := Duplikat;
  Opis := '';
  K_DatumOd := DatumOd;
  K_DatumDo := DatumDo;

  frmKomunikacija.KeyPreview := false;
  frmKomunikacija.btnCancel.Visible := true;

  ShowModal;

  Result := OK;
  StCard := StK;
end;


function TfrmKomunikacija.PisiAdriaI2(ID : integer;
                         Obrat : Integer;
                         Soba : Integer;
                         Prijava : Double;
                         Duplikat : boolean;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
begin
  KomunikacijaID := 6;
  lblSporocilo.Caption :=  PrevedenTekst('  Približaj kartico programatorju ');
  btnDelam.Caption := PrevedenTekst('Èakam...');
  btnDelam.Visible := false;
  btnCancel.Visible := true;

  K_ID := ID;
  K_Obrat := Obrat;
  K_Soba := Soba;
  K_Prijava := Prijava;
  K_Duplikat := Duplikat;
  Opis := '';
  K_DatumOd := DatumOd;
  K_DatumDo := DatumDo;

  frmKomunikacija.KeyPreview := false;
  frmKomunikacija.btnCancel.Visible := true;

  ShowModal;

  Result := OK;
  StCard := StK;
end;



procedure TfrmKomunikacija.TimerTimer(Sender: TObject);
begin
  Timer.Enabled := false;
  Preklici := false;
  ModalResult := mrOK;
  Close;
end;

{--------------
function TfrmKomunikacija.PisiAdriaI2(Operacija:Integer; // 1 - make key, 2 Modify, 3 delete
                         Soba : Integer;
                         Prijava : Double;
                         DatumOd,DatumDo : TDateTime;
                         var StCard : string) : boolean;
var
  mojkey:TIrooms2ApiNetSimple;
  ResponseContent: string;
  LJSONValue: TJSONValue;
  CardUID, Description: string;
  AnswerStatus: Integer;
  LJSONObject: TJSONObject;
  pomurl:string;
  podatki:TroomKeyInfo;

Begin
  Result:=False;


  Podatki.HotelId:=AdriaIR2_HotelId_prm;
  Podatki.WorkstationID:=AdriaIR2_WorkStationId_prm;
  Podatki.KeyCoderID:=StrToInt(AdriaIR2_KeyCoderId_prm);
  Podatki.RoomNumber:=Soba.ToString;
  Podatki.ReservationNumber:=Trunc(Prijava);
  Podatki.KeyOptions:=AdriaIR2_KeyOptions_prm;
  Podatki.GuestName:='';
  Podatki.UsingAdriaCard:=True;
  Podatki.DeleteExistingCardOnNewKeyRequest:=true;
  Podatki.UsingAdriaEncoder:=True;
  Podatki.GuestArrivalDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', DatumOd);
  Podatki.GuestDepartureDate:=FormatDateTime('yyyy-mm-dd"T"hh:nn:ss', DatumDo);
  dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 VSTOP PRIJAVA:'+TRUNC(Prijava).ToString+' URL:'+AdriaIR2_url_prm+' APIKEY'+AdriaIR2_apikey_prm
  +' KeyCoderID:'+AdriaIR2_KeyCoderId_prm+' soba:'+soba.ToString+' Operacija:'+Operacija.ToString);

  case Operacija of
  1: begin  // make key
    pomUrl:=AdriaIR2_url_prm;
    if pomUrl.Contains('/fias/kd') then
       pomUrl:=pomUrl.Replace('/fias/kd','');
    if pomUrl.Contains('/fias/km') then
       pomUrl:=pomUrl.Replace('/fias/km','');

    If not pomUrl.Contains('/fias/kr') then  // set create
      pomUrl:=pomUrl+'/fias/kr'
    else
      pomUrl:=pomUrl;

    Podatki.KeyType:='N';
    mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey_prm);
    ResponseContent:=mojkey.NewRoomKey(podatki);

  end;
  2: begin // modify
    pomUrl:=AdriaIR2_url_prm;
    if pomUrl.Contains('/fias/kd') then
       pomUrl:=pomUrl.Replace('/fias/kd','');
    if pomUrl.Contains('/fias/kr') then
       pomUrl:=pomUrl.Replace('/fias/km','');

    If not pomUrl.Contains('/fias/km') then // set modify
      pomUrl:=pomUrl+'/fias/km'
    else
      pomUrl:=pomUrl;

    Podatki.KeyType:='D';
    mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey_prm);
    ResponseContent:=mojkey.ModifyRoomKey(podatki);
  end;
  3: Begin  // delete
    pomUrl:=AdriaIR2_url_prm;
    if pomUrl.Contains('/fias/km') then
       pomUrl:=pomUrl.Replace('/fias/km','');
    if pomUrl.Contains('/fias/kr') then
       pomUrl:=pomUrl.Replace('/fias/km','');

    If not pomUrl.Contains('/fias/kd') then // set delete
      pomUrl:=pomUrl+'/fias/kd'
    else
      pomUrl:=pomUrl;
     Podatki.KeyType:='N'; // KAKO BRIŠEMO ?
     mojkey:=TIrooms2ApiNetSimple.Create(pomUrl,AdriaIR2_apikey_prm);
     ResponseContent:=mojkey.DeleteRoomKey(podatki);
  End;
  end; // case
  if mojkey<>nil then
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 PRIJAVA:'+TRUNC(Prijava).ToString+' '+mojkey.pLog.text);

  LJSONValue := TJSONObject.ParseJSONValue(ResponseContent);
  if LJSONValue = nil then
  begin
  // za kronologijo 'Error no JSON data !');
    dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 Napaka PRIJAVA:'+TRUNC(Prijava).ToString+' STATUS no JSON data ');
    Exit;
  end;
  if LJSONValue is TJSONObject then
  begin
    LJSONObject := LJSONValue as TJSONObject;
    try
      Result:=True;
      CardUID := LJSONObject.GetValue<string>('cardUID', '');
      Description := LJSONObject.GetValue<string>('description', 'No description');
      AnswerStatus := LJSONObject.GetValue<Integer>('answerStatus', -1);
      StCard := CardUID;
      dmKronologija.VpisiKronologijo(TekociObrat,TekocaOseba,now,'IROOMS2 OK PRIJAVA:'+TRUNC(Prijava).ToString+' STATUS: '+AnswerStatus.ToString+' '+CardUID+' '+Description)
    finally
      LJSONValue.Free;
    end;
  end;
//     procedure VpisiKronologijo(Obrat,Oseba : LongInt; Datum : TDateTime;                             Opis : String);
End;
---------------}

end.
