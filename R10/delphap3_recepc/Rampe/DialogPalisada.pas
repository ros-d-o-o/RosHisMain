unit DialogPalisada;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ComCtrls, Vcl.ExtCtrls,
  Vcl.Buttons, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxCore, cxDateUtils, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit;

type
  TdlgPalisada = class(TForm)
    GridPanel1: TGridPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edT4: TEdit;
    Label4: TLabel;
    edT5: TEdit;
    Label5: TLabel;
    edT1: TEdit;
    Label6: TLabel;
    edT2: TEdit;
    Label7: TLabel;
    edT3: TEdit;
    Label8: TLabel;
    Label9: TLabel;
    uraOd: TDateTimePicker;
    uraDo: TDateTimePicker;
    BtnOK: TBitBtn;
    BtnCancel: TBitBtn;
    BtnDel: TBitBtn;
    Panel1: TPanel;
    Panel2: TPanel;
    dtOd: TcxDateEdit;
    dtDo: TcxDateEdit;
    Label10: TLabel;
    cbStoritev: TComboBox;
    procedure Button1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dtOdChange(Sender: TObject);
    procedure BtnDelClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
    procedure Pripravi_podatke;
    function Zapisi_podatke : boolean;
  public
    { Public declarations }
    Rampa_Novi : boolean;
    RampaAi, ObratId, TipProstorId,ProstorId,StoritevId, RezervacijaId, PrijavaId, RacunId : integer;
    daturaod,daturado : TdateTime;
    RegTablice, pomtablica : string;
    procedure PobrisiRampe(Rampa_Ai,obrat,storitev:integer);
    function SpremeniRampe : boolean;
  end;

var
  dlgPalisada: TdlgPalisada;

implementation

{$R *.dfm}

uses uPalisada, Service1,uServiceProvider, DataAIOsnovaSeqRCP, DataSQL, StrFunc, Appglob,
  UnitPrevod, Global_params, DataKronologija, Globals, FormStylesRcp;


procedure TdlgPalisada.Pripravi_podatke;
var
  I,Item : integer;
begin
  uraOd.Enabled := true;
  uraDo.Enabled := true;
  dtOd.Properties.MinDate:= 0;
  dtOd.Properties.MaxDate:= 0;
  dtDo.Properties.MinDate:= 0;
  dtDo.Properties.MaxDate:= 0;
  dtOd.Date:=date;
  uraOd.Time:= StrToTime('00:00:01');
  dtDo.date:=date+1;
  uraDo.Time:= StrToTime('23:59:00');

  dtOd.Date := Int(daturaod);
  uraOd.Time:= Frac(daturaod);
  dtDo.date := Int(daturado);
  uraDo.Time:= Frac(daturado);

  if Int(daturaod)<>Int(daturado) then begin
    dtOd.Properties.MinDate:= Int(daturaod);
    dtOd.Properties.MaxDate:= Int(daturado)-1;
    dtDo.Properties.MinDate:= Int(daturaod)+1;
    dtDo.Properties.MaxDate:= Int(daturado);
    dtOd.Properties.ReadOnly := dtOd.Properties.MinDate = dtOd.Properties.MaxDate;
    dtDo.Properties.ReadOnly := dtDo.Properties.MinDate = dtDo.Properties.MaxDate;
  end
  else begin
    dtOd.Properties.ReadOnly := true;
    dtDo.Properties.ReadOnly := true;
    uraOd.Enabled := false;
    uraDo.Enabled := false;
  end;


  EDT1.Text := '';
  EDT2.Text := '';
  EDT3.Text := '';
  EDT4.Text := '';
  EDT5.Text := '';

  Label10.Visible := RampeModel_prm = 'TENSOR';
  cbStoritev.Visible := RampeModel_prm = 'TENSOR';

  if RampeModel_prm = 'TENSOR' then begin

    dmsql.query('select STORITEV_ID, NAZIV from OBRAT_RAMPE where OBRAT_ID='+IntToStr(ObratId)+' order by SORT','DBRECEPC');
    I := 0;
    Item := 0;
    cbStoritev.Clear;
    if not dmsql.Prazno then begin

      while not dmsql.sql.EOF do begin

        cbStoritev.AddItem(dmsql.sql.fieldbyname('NAZIV').AsString,TObject(dmsql.sql.fieldbyname('STORITEV_ID').AsInteger));
        if (StoritevId<>0) AND (StoritevId=dmsql.sql.fieldbyname('STORITEV_ID').AsInteger) then
          Item := I;

        dmsql.SQL.next;
        Inc(I);
      end;

      if (StoritevId<>0) and (Item<>0) then
        cbStoritev.ItemIndex := Item
      else
        cbStoritev.ItemIndex := 0;

    end;
  end
  else
    cbStoritev.ItemIndex := 0;


  if not Rampa_Novi then begin


    if RegTablice<>'' then begin

      if Pos(';',RegTablice)<>0 then
        EDT1.Text := Copy(RegTablice,1,Pos(';',RegTablice)-1)
      else
        EDT1.Text := RegTablice;

      if Pos(';',RegTablice)<>0 then
        RegTablice := Copy(RegTablice,Pos(';',RegTablice)+1, Length(RegTablice))
      else
        RegTablice := '';

    end;

    if RegTablice<>'' then begin

      if Pos(';',RegTablice)<>0 then
        EDT2.Text := Copy(RegTablice,1,Pos(';',RegTablice)-1)
      else
        EDT2.Text := RegTablice;

      if Pos(';',RegTablice)<>0 then
        RegTablice := Copy(RegTablice,Pos(';',RegTablice)+1, Length(RegTablice))
      else
        RegTablice := '';

    end;

    if RegTablice<>'' then begin

      if Pos(';',RegTablice)<>0 then
        EDT3.Text := Copy(RegTablice,1,Pos(';',RegTablice)-1)
      else
        EDT3.Text := RegTablice;

      if Pos(';',RegTablice)<>0 then
        RegTablice := Copy(RegTablice,Pos(';',RegTablice)+1, Length(RegTablice))
      else
        RegTablice := '';

    end;

    if RegTablice<>'' then begin

      if Pos(';',RegTablice)<>0 then
        EDT4.Text := Copy(RegTablice,1,Pos(';',RegTablice)-1)
      else
        EDT4.Text := RegTablice;

      if Pos(';',RegTablice)<>0 then
        RegTablice := Copy(RegTablice,Pos(';',RegTablice)+1, Length(RegTablice))
      else
        RegTablice := '';

    end;

    if RegTablice<>'' then begin

      if Pos(';',RegTablice)<>0 then
        EDT5.Text := Copy(RegTablice,1,Pos(';',RegTablice)-1)
      else
        EDT5.Text := RegTablice;

      if Pos(';',RegTablice)<>0 then
        RegTablice := Copy(RegTablice,Pos(';',RegTablice)+1, Length(RegTablice))
      else
        RegTablice := '';

    end;

  end;
end;

function TdlgPalisada.Zapisi_podatke : boolean;
var
 pomreq:PalisadaReservationTp;
 tensorreq:TensorReservationTp;
 url:string;
 atablice:ArrayOfString;
 sttablic:integer;
 Storitev_Id : integer;
 OK : boolean;
begin
  daturaod:=Int(dtOd.Date)+Frac(uraOd.Time);
  daturado:=Int(dtDo.Date)+Frac(uraDo.Time);

  if RampeModel_prm = 'TENSOR' then
    Storitev_Id := Integer(cbStoritev.Items.Objects[cbStoritev.ItemIndex])
  else
    Storitev_Id := 0;


  if Rampa_Novi then begin

    RampaAi := dmAIOsnovaSeqRCP.NovaSifra('RAMPE_AI');

    if dlgPalisada.RezervacijaId <> 0 then
      dmSQL.Exec('INSERT INTO RAMPE '+
                        '(RAMPE_AI,REZERVACIJA_ID,RACUN_ID,PRIJAVA_ID,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,'+
                        'REGTABLICE,DATUMURA_OD,DATUMURA_DO,POSLANO,DATUM_POSILJANJA) ' +
                 'VALUES (' + IntToStr(RampaAi) + ',' +
                          IntToStr(RezervacijaId) + ',' +
                          'NULL, NULL, ' +
                          IntToStr(ObratId) + ',' +
                          IntToStr(TipProstorId) + ',' +
                          IntToStr(ProstorId) + ',' +
                          IntToStr(Storitev_Id) + ',' +
                          '''' + pomtablica + '''' + ',' +
                          FormatSQLDateTime(daturaod) + ',' +
                          FormatSQLDateTime(daturado) + ',' +
                          'NULL, NULL ' + ')','DBRECEPC')
    else if dlgPalisada.PrijavaId <> 0 then
      dmSQL.Exec('INSERT INTO RAMPE '+
                        '(RAMPE_AI,REZERVACIJA_ID,RACUN_ID,PRIJAVA_ID,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,'+
                        'REGTABLICE,DATUMURA_OD,DATUMURA_DO,POSLANO,DATUM_POSILJANJA) ' +
                 'VALUES (' + IntToStr(RampaAi) + ',' +
                          'NULL, NULL, ' +
                          IntToStr(PrijavaId) + ',' +
                          IntToStr(ObratId) + ',' +
                          IntToStr(TipProstorId) + ',' +
                          IntToStr(ProstorId) + ',' +
                          IntToStr(Storitev_Id) + ',' +
                          '''' + pomtablica + '''' + ',' +
                          FormatSQLDateTime(daturaod) + ',' +
                          FormatSQLDateTime(daturado) + ',' +
                          'NULL, NULL ' + ')','DBRECEPC')
    else if dlgPalisada.RacunId <> 0 then
      dmSQL.Exec('INSERT INTO RAMPE '+
                        '(RAMPE_AI,REZERVACIJA_ID,RACUN_ID,PRIJAVA_ID,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,'+
                        'REGTABLICE,DATUMURA_OD,DATUMURA_DO,POSLANO,DATUM_POSILJANJA) ' +
                 'VALUES (' + IntToStr(RampaAi) + ',' +
                          'NULL, ' +
                          IntToStr(RacunId) + ',' +
                          'NULL, ' +
                          IntToStr(ObratId) + ',' +
                          IntToStr(TipProstorId) + ',' +
                          IntToStr(ProstorId) + ',' +
                          IntToStr(Storitev_Id) + ',' +
                          '''' + pomtablica + '''' + ',' +
                          FormatSQLDateTime(daturaod) + ',' +
                          FormatSQLDateTime(daturado) + ',' +
                          'NULL, NULL ' + ')','DBRECEPC')
    else
      dmSQL.Exec('INSERT INTO RAMPE '+
                        '(RAMPE_AI,REZERVACIJA_ID,RACUN_ID,PRIJAVA_ID,OBRAT_ID,TIP_PROSTOR_ID,PROSTOR_ID,STORITEV_ID,'+
                        'REGTABLICE,DATUMURA_OD,DATUMURA_DO,POSLANO,DATUM_POSILJANJA) ' +
                 'VALUES (' + IntToStr(RampaAi) + ',' +
                          'NULL, ' +
                          'NULL, ' +
                          'NULL, ' +
                          IntToStr(ObratId) + ',' +
                          IntToStr(TipProstorId) + ',' +
                          IntToStr(ProstorId) + ',' +
                          IntToStr(Storitev_Id) + ',' +
                          '''' + pomtablica + '''' + ',' +
                          FormatSQLDateTime(daturaod) + ',' +
                          FormatSQLDateTime(daturado) + ',' +
                          'NULL, NULL ' + ')','DBRECEPC');


  end
  else begin
    if dlgPalisada.PrijavaId <> 0 then
      dmSQL.Exec('UPDATE RAMPE set '+
                         ' PRIJAVA_ID='+IntToStr(PrijavaId)+
                         ',TIP_PROSTOR_ID='+IntToStr(TipProstorId)+
                         ',PROSTOR_ID='+IntToStr(ProstorId)+
                         ',STORITEV_ID='+IntToStr(Storitev_Id)+
                         ',REGTABLICE='+'''' + pomtablica + '''' +
                         ',DATUMURA_OD='+FormatSQLDateTime(daturaod) +
                         ',DATUMURA_DO='+FormatSQLDateTime(daturado) +
                 ' WHERE RAMPE_AI='+IntToStr(RampaAi),'DBRECEPC')
    else
      dmSQL.Exec('UPDATE RAMPE set '+
                         ' TIP_PROSTOR_ID='+IntToStr(TipProstorId)+
                         ',PROSTOR_ID='+IntToStr(ProstorId)+
                         ',STORITEV_ID='+IntToStr(Storitev_Id)+
                         ',REGTABLICE='+'''' + pomtablica + '''' +
                         ',DATUMURA_OD='+FormatSQLDateTime(daturaod) +
                         ',DATUMURA_DO='+FormatSQLDateTime(daturado) +
                 ' WHERE RAMPE_AI='+IntToStr(RampaAi),'DBRECEPC');
  end;


//  if (dlgPalisada.PrijavaId <> 0) OR
//     ((dlgPalisada.RezervacijaId <> 0) AND (not Rampe_SamoPrijava_prm)) then begin
  if not ((dlgPalisada.RezervacijaId <> 0) AND (Rampe_SamoPrijava_prm)) then begin


    sttablic:=0;

    pomtablica:=EDT1.Text;
    pomtablica:=pomtablica.Replace(' ','');
    pomtablica:=pomtablica.Replace('-','');
    if pomtablica<>'' then Begin
      Inc(sttablic);
      SetLength(atablice,sttablic);
      atablice[sttablic-1]:=pomtablica;
    End;

    pomtablica:=EDT2.Text;
    pomtablica:=pomtablica.Replace(' ','');
    pomtablica:=pomtablica.Replace('-','');
    if pomtablica<>'' then Begin
      Inc(sttablic);
      SetLength(atablice,sttablic);
      atablice[sttablic-1]:=pomtablica;
    End;

    pomtablica:=EDT3.Text;
    pomtablica:=pomtablica.Replace(' ','');
    pomtablica:=pomtablica.Replace('-','');
    if pomtablica<>'' then Begin
      Inc(sttablic);
      SetLength(atablice,sttablic);
      atablice[sttablic-1]:=pomtablica;
    End;

    pomtablica:=EDT4.Text;
    pomtablica:=pomtablica.Replace(' ','');
    pomtablica:=pomtablica.Replace('-','');
    if pomtablica<>'' then Begin
      Inc(sttablic);
      SetLength(atablice,sttablic);
      atablice[sttablic-1]:=pomtablica;
    End;

    pomtablica:=EDT5.Text;
    pomtablica:=pomtablica.Replace(' ','');
    pomtablica:=pomtablica.Replace('-','');
    if pomtablica<>'' then Begin
      Inc(sttablic);
      SetLength(atablice,sttablic);
      atablice[sttablic-1]:=pomtablica;
    End;


    if RampeModel_prm = 'TENSOR' then begin

      tensorreq:=TensorReservationTp.Create;

      tensorreq.reservation:=IntToStr(RampaAi); // sekvenca iz tabele

      tensorreq.registration_numbers:=atablice;

      tensorreq.location := '';
      url := '';
      dmsql.query('select OBRAT_ID, LOKACIJA_ID, URL from OBRAT_RAMPE where OBRAT_ID='+IntToStr(ObratId)+' and STORITEV_ID='+IntToStr(Storitev_Id),'DBRECEPC');
      if not dmsql.Prazno then begin
        if dmsql.sql.fieldbyname('LOKACIJA_ID').AsString<>'' then
          tensorreq.location := dmsql.sql.fieldbyname('LOKACIJA_ID').AsString;
        if dmsql.sql.fieldbyname('URL').AsString<>'' then
          url := dmsql.sql.fieldbyname('URL').AsString;
      end;

      tensorreq.restriction_start_time:=FormatDateTime('yyyy-mm-dd hh:nn:ss',daturaod);
      tensorreq.restriction_end_time:=FormatDateTime('yyyy-mm-dd hh:nn:ss',daturado);

      OK := RosTensorReservation(tensorreq, url);

    end
    else if RampeModel_prm = 'PALISADA' then begin

      pomreq:=PalisadaReservationTp.Create;

      pomreq.property_id:=IntToStr(ObratId);
      pomreq.space_id:=IntToStr(TipProstorId);
      pomreq.room_number:=IntToStr(ProstorId);
      pomreq.reservation:=IntToStr(RampaAi); // sekvenca iz tabele

      pomreq.registration_numbers:=atablice;

      pomreq.restriction_start_time:=FormatDateTime('yyyy-mm-dd hh:nn:ss',daturaod);
      pomreq.restriction_end_time:=FormatDateTime('yyyy-mm-dd hh:nn:ss',daturado);

      OK := RosPalisadaReservation(pomreq);

    end;

    if OK then begin


      dmSQL.Exec('UPDATE RAMPE set POSLANO='+ IntToStr(AppGlob.Uporabnik) +
                                 ',DATUM_POSILJANJA='+FormatSQLDateTime(Now) +
                 ' WHERE RAMPE_AI='+IntToStr(RampaAi),'DBRECEPC');

      result := true
    end
    else
      result := false;
  end
  else
    result := true

end;


function TdlgPalisada.SpremeniRampe : boolean;
begin
  Pripravi_podatke;

  pomtablica := '';
  if EDT1.Text <> '' then
    pomtablica := pomtablica + EDT1.Text + ';';
  if EDT2.Text <> '' then
    pomtablica := pomtablica + EDT2.Text + ';';
  if EDT3.Text <> '' then
    pomtablica := pomtablica + EDT3.Text + ';';
  if EDT4.Text <> '' then
    pomtablica := pomtablica + EDT4.Text + ';';
  if EDT5.Text <> '' then
    pomtablica := pomtablica + EDT5.Text + ';';
  pomtablica := RTrimS(pomtablica,';');

  if pomtablica <> '' then begin
    Result := Zapisi_podatke;
  end;
end;

procedure TdlgPalisada.PobrisiRampe(Rampa_Ai,obrat,storitev:integer);
var
  OK : boolean;
begin
  if RampeModel_prm = 'TENSOR' then
    OK := RosTensorDelete(IntToStr(RampaAi), obrat,storitev)

  else if RampeModel_prm = 'PALISADA' then
    OK := RosPalisadaDelete(IntToStr(RampaAi));

  if OK then begin
    dmSQL.Exec('DELETE RAMPE WHERE RAMPE_AI='+IntToStr(Rampa_Ai),'DBRECEPC');
  end;
end;

procedure TdlgPalisada.BtnDelClick(Sender: TObject);
var
  OK : boolean;
begin
  if MessageDlg(PrevedenTekst('Potrdi brisanja podatkov za parkirišèe '),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

    if RampeModel_prm = 'TENSOR' then
      OK := RosTensorDelete(IntToStr(RampaAi), ObratId,StoritevId)

    else if RampeModel_prm = 'PALISADA' then
      OK := RosPalisadaDelete(IntToStr(RampaAi));

    if OK then begin

      dmSQL.Exec('DELETE RAMPE WHERE RAMPE_AI='+IntToStr(RampaAi),'DBRECEPC');

      ShowMessage('Postopek je zakljuèen');
    end
    else
      ShowMessage('Napaka v postopku!');

  end;
end;

procedure TdlgPalisada.Button1Click(Sender: TObject);
begin
  pomtablica := '';
  if EDT1.Text <> '' then
    pomtablica := pomtablica + EDT1.Text + ';';
  if EDT2.Text <> '' then
    pomtablica := pomtablica + EDT2.Text + ';';
  if EDT3.Text <> '' then
    pomtablica := pomtablica + EDT3.Text + ';';
  if EDT4.Text <> '' then
    pomtablica := pomtablica + EDT4.Text + ';';
  if EDT5.Text <> '' then
    pomtablica := pomtablica + EDT5.Text + ';';
  pomtablica := RTrimS(pomtablica,';');

  if pomtablica = '' then begin
    MessageDlg(PrevedenTekst('Vnesi registrsko tablico!'),mtError,[mbOk],0);
    ModalResult := mrNone;
  end

  else begin //if MessageDlg(PrevedenTekst('Potrdi vpis podatkov za parkirišèe '),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin


//    if Zapisi_podatke then
//      ShowMessage('Postopek je zakljuèen')
//    else
//      ShowMessage('Napaka v postopku!');

    if not Zapisi_podatke then begin
      ShowMessage('Napaka v postopku!');
      ModalResult := mrNone;
    end
    else if (RezervacijaId=0) and (RacunId=0) and (PrijavaId=0)  then begin
      MessageDlg(PrevedenTekst('Podatki o registrski tablici za parkirišèe so aktivirani!  '),mtInformation,[mbOk],0);
      dmKronologija.VpisiKronologijo(Globals.TekociObrat,Globals.TekocaOseba,Now,
                             'Aktiviranje podatkov za prosti vstop na parkirišèe - ID:'+IntToStr(RampaAi)+
                             '   ' + DateTimeToStr(daturaod)+' - ' + DateTimeToStr(daturado) );

    end;

  end;
//  else
//    ModalResult := mrNone;
end;

procedure TdlgPalisada.dtOdChange(Sender: TObject);
begin
  BtnDel.Enabled := false;
end;

procedure TdlgPalisada.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  dtOd.Properties.MinDate:= 0;
  dtOd.Properties.MaxDate:= 0;
  dtDo.Properties.MinDate:= 0;
  dtDo.Properties.MaxDate:= 0;
end;

procedure TdlgPalisada.FormShow(Sender: TObject);
begin
  if Rampa_Novi then
    Panel1.Caption := 'Dodajanje podatkov za parkirišèe'
  else
    Panel1.Caption := 'Spreminjanje podatkov za parkirišèe';

  BtnDel.Visible := not Rampa_Novi;
  BtnDel.Enabled := true;

  Pripravi_podatke;


  if edT1.CanFocus then
    edT1.SetFocus;

end;

end.
