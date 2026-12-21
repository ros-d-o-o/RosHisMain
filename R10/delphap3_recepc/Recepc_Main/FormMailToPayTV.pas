unit FormMailToPayTV;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, ExtCtrls, Db, FireDAC.Stan.Intf, 
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMailToPayTV = class(TForm)
    pnlGlava: TPanel;
    pnlGumbi: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    ScrollBox1: TScrollBox;
    sqlPrijSobe: TFDQuery;
    sqlPrijSobePROSTOR_ID: TFloatField;
    sqlPrijSobePRIJAVA: TFloatField;
    Panel1: TPanel;
    Label1: TLabel;
    edPriimek: TEdit;
    edIme: TEdit;
    Label2: TLabel;
    edSoba: TEdit;
    Label3: TLabel;
    rgBlokada: TRadioGroup;
    cbBlokada: TCheckBox;
    Panel2: TPanel;
    Label4: TLabel;
    cbSporocilo: TCheckBox;
    edSporocilo: TEdit;
    sqlPrijave_v_skupini: TFDQuery;
    sqlPrijave_v_skupiniPROSTOR_ID: TFloatField;
    sqlPrijave_v_skupiniPRIJAVA: TFloatField;
    cbSkupina: TCheckBox;
    sqlPS_MsSql: TFDQuery;
    Label5: TLabel;
    cbBlokadaVB: TCheckBox;
    rgBlokadaVB: TRadioGroup;
    procedure cbBlokadaClick(Sender: TObject);
    procedure cbSporociloClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cbBlokadaVBClick(Sender: TObject);
  private
    { Private declarations }
    Naz,Priim,Ime,Titula,Jezik,Sporoc,Status,StatMsg : String;
    JeSkupina : boolean;
  public
    { Public declarations }
    procedure SporociloToPayTV(Soba,Obrat,Prijava, Skup, Rez : Integer);
    procedure SporociloToAllPayTV(Obrat : Integer);
    procedure RefreshPayTV(Obrat : integer);
  end;

var
  frmMailToPayTV: TfrmMailToPayTV;

implementation

uses
  DataAITelPrij, DataSQL, Global_params, DataCheckPTT, StrFunc, UnitPrevod, 
  AppGlob, FormStylesRcp;
{$R *.DFM}


procedure TfrmMailToPayTV.SporociloToPayTV(Soba,Obrat,Prijava, Skup, Rez : Integer);
var
  TelAI,Soba1 : Integer;
  StopPyTV, StopBill : Integer;
  GostId : double;
  Tekst : string;
  SporocOK : boolean;

  function ObdelajCeloSkupino : boolean;
  var
    Tekst : string;
  begin
    Result := false;

    if (Skup <> 0) then begin
      sqlPrijave_v_skupini.Close;
      sqlPrijave_v_skupini.paramByName('Obrat').AsInteger:=Obrat;
      sqlPrijave_v_skupini.paramByName('Skup').AsInteger:=Skup;
      sqlPrijave_v_skupini.paramByName('Rez').AsInteger:=Rez;
      sqlPrijave_v_skupini.Open;

      if not sqlPrijave_v_skupini.EOF then begin
        sqlPrijave_v_skupini.Next;
        if not sqlPrijave_v_skupini.EOF then begin

          JeSkupina := true;
          cbSkupina.Enabled := true;
          cbSkupina.Checked := false;

        end;
      end;
    end;
  end;

  procedure PreveriSporocilo;
  begin
    dmSQL.Query('select PRIJAVLJEN,SPOROCILO from TELPRIJ'+
                  ' where (PRIJAVLJEN = '+#39+'A'+#39+' or PRIJAVLJEN = '+#39+'X'+#39+')'+
                    ' and OBRAT_ID='+IntToStr(Obrat)+
                    ' and PROSTOR_ID='+IntToStr(Soba), 'dbRecepc');

    if (not dmSQL.Prazno) AND ((dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'A') OR
                               (dmSQL.SQL.FieldByName('PRIJAVLJEN').AsString = 'X')) then begin
      edSporocilo.Text := Trim(dmSQL.SQL.FieldByName('SPOROCILO').AsString);
      SporocOK := true;
    end
    else begin
      edSporocilo.Text := '';
      SporocOK := false;
    end;
  end;

  procedure ObdelajSporociloToPayTV(Soba,Obrat,Prijava : LongInt);
  begin
    GostId := 0;
    Naz := '';
    Priim := '';
    Ime := '';
    Titula := '';
    Jezik := '';

    try
      dmSQL.Query( dmCheckPTT.StavekGostPayTV(Obrat,Prijava), 'dbRecepc');

      if not dmSQL.Prazno then begin
        GostId := dmSQL.SQL.FieldByName('GOST_ID').Value;
        Naz := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Priim := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
        Ime := dmSQL.SQL.FieldByName('IME').AsString;

        dmCheckPTT.PodajJS_Titulo(dmSQL.SQL.FieldByName('OZNAKA').AsString, Jezik, Titula);
        if TitulaPYTV_IzGosta_prm then
          Titula := dmSQL.SQL.FieldByName('TITULA').AsString;
      end;
    except
    end;

    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      dmSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(Prijava)+','+
                                  FloatToStr(GostId)+','+
                                  IntToStr(21)+','+
                                  FormatSQLDateTime(Now)+','+
                                  apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                  #39+Status+#39+','+
                                  #39+StatMsg+#39+','+
                                  #39+edSporocilo.Text+#39+')', 'dbRecepc');

      if (Recepcija_prm='HIT') AND Prevedi_prm AND
         ( (Soba=1701) OR
           (Soba=1702) OR
           (Soba=1703) OR
           (Soba=1707) OR
           (Soba=2508) OR
           (Soba=2509)) then begin

        case Soba of
          1701 : Soba1 := 2701;
          1702 : Soba1 := 2702;
          1703 : Soba1 := 2703;
          1707 : Soba1 := 2707;
          2508 : Soba1 := 508;
          2509 : Soba1 := 509;
        end;

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        dmSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    FloatToStr(GostId)+','+
                                    IntToStr(21)+','+
                                    FormatSQLDateTime(Now)+','+
                                    apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                    #39+Status+#39+','+
                                    #39+StatMsg+#39+','+
                                    #39+edSporocilo.Text+#39+')', 'dbRecepc');
      end;
    end;
  end;

  procedure ObdelajOblokade;
  var
    Stavek : string;
  begin
    if cbBlokada.Checked OR cbBlokadaVB.Checked then begin

      Stavek := 'update PRIJAVA set ';
      if cbBlokada.Checked then begin
        Stavek := Stavek + ' STOP_PAY_TV = '#39+IntToStr(rgBlokada.ItemIndex+1)+#39;

        if cbBlokadaVB.Checked then
          Stavek := Stavek + ', ';
      end;

      if cbBlokadaVB.Checked then
        Stavek := Stavek + ' STOP_VIEW_BILL = '#39+IntToStr(rgBlokadaVB.ItemIndex)+#39;

      Stavek := Stavek +
                ' where PRIJAVA_ID in ('+
                ' select PRIJAVA_ID '+
                  ' from PREMESTITEV '+
                 ' where VRSTA_PROSTORA = 0 '+
                   ' and VRSTA_STORITVE = 3 '+
                   ' and STATUS = ''A'''+
                   ' and PRIJAVLJEN = ''D'''+
                   ' and OBRAT_ID='+IntToStr(Obrat)+
                   ' and PROSTOR_ID='+IntToStr(Soba);

      if JeSkupina AND cbSkupina.Enabled AND cbSkupina.Checked then
        Stavek := Stavek +
              ' union '+
              ' select PRIJAVA_ID '+
                ' from PRIJAVA '+
               ' where PRIJAVLJEN = ''D'''+
                 ' and PRIJAVA.OBRAT_ID='+IntToStr(Obrat)+
                 ' and PRIJAVA.SKUPINA_ID='+IntToStr(Skup)+
                 ' and PRIJAVA.REZERVACIJA_ID='+IntToStr(Rez);

      Stavek := Stavek + ')';

      dmSQL.Exec(Stavek, 'dbRecepc');
    end;
  end;

begin
  GostId := 0;
  Naz := '';
  Priim := '';
  Ime := '';
  Titula := '';
  Jezik := '';
  Sporoc := '';
  StopPyTV := 0;
  StopBill := 0;


  cbSkupina.Visible := true;
  cbSkupina.Enabled := false;
  cbSkupina.Checked := false;
  JeSkupina := false;

  try
    dmSQL.Query( dmCheckPTT.StavekGostPayTV(Obrat,Prijava), 'dbRecepc');

    if not dmSQL.Prazno then begin
      GostId := dmSQL.SQL.FieldByName('GOST_ID').Value;
      Naz := dmSQL.SQL.FieldByName('NAZIV').AsString;
      Priim := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
      Ime := dmSQL.SQL.FieldByName('IME').AsString;

      StopPyTV := dmSQL.SQL.FieldByName('STOP_PAY_TV').AsInteger;
      StopBill := dmSQL.SQL.FieldByName('STOP_VIEW_BILL').AsInteger;

      dmCheckPTT.PodajJS_Titulo(dmSQL.SQL.FieldByName('OZNAKA').AsString, Jezik, Titula);
      if TitulaPYTV_IzGosta_prm then
        Titula := dmSQL.SQL.FieldByName('TITULA').AsString;
    end;
  except
  end;


  edPriimek.Text := Priim;
  edIme.Text := Ime;
  edSoba.Text := IntToStr(Soba);

  if StopPyTV <> 0 then
    rgBlokada.ItemIndex := StopPyTV-1
  else
    rgBlokada.ItemIndex := 0;
  cbBlokada.Checked := false;
  rgBlokada.Enabled := false;

  rgBlokadaVB.ItemIndex := StopBill;
  cbBlokadaVB.Checked := false;
  rgBlokadaVB.Enabled := false;

  cbSporocilo.Checked := true;


  PreveriSporocilo;
  ObdelajCeloSkupino;


  ActiveControl := edSporocilo;


  if ShowModal = mrOK then begin
    if Prevedi_prm then
      Tekst := 'Podaci èe se slati na sistem Pay TV. POTVRDI!'
    else
      Tekst := 'Podatki se bodo poslali na sistem Pay TV.  POTRDI!';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

      if cbBlokada.Checked then begin
        if rgBlokada.ItemIndex = 1 then
          Status := BlokadaOtrokStr_prm
        else if rgBlokada.ItemIndex = 2 then
          Status := BlokadaPornoStr_prm
        else
          Status := 'A';
      end
      else
        Status := '';

      if cbSporocilo.Checked AND ((edSporocilo.Text <> '') OR SporocOK) then
        StatMsg := 'A'
      else
        StatMsg := '';

      ObdelajOblokade;

      if JeSkupina AND cbSkupina.Enabled AND cbSkupina.Checked then begin

        sqlPrijave_v_skupini.First;
        while not sqlPrijave_v_skupini.EOF do begin
          if sqlPrijave_v_skupiniPRIJAVA.AsInteger <> 0 then
            ObdelajSporociloToPayTV(sqlPrijave_v_skupiniPROSTOR_ID.AsInteger,Obrat,sqlPrijave_v_skupiniPRIJAVA.AsInteger);
          sqlPrijave_v_skupini.Next;
        end;

        if Prevedi_prm then
          Tekst := 'Radnja je završena'
        else
          Tekst := 'Postopek je zakljuèen';

        MessageDlg(PrevedenTekst(Tekst),mtInformation,[mbOk],0);

      end
      else begin

        if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
          TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
          dmSQL.Exec('insert into TELPRIJ '+
                           '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                           'values ('+IntToStr(TelAI)+','+
                                      IntToStr(Soba)+','+
                                      IntToStr(Soba)+','+
                                      IntToStr(Obrat)+','+
                                      IntToStr(Prijava)+','+
                                      FloatToStr(GostId)+','+
                                      IntToStr(21)+','+
                                      FormatSQLDateTime(Now)+','+
                                      apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                      #39+Status+#39+','+
                                      #39+StatMsg+#39+','+
                                      #39+edSporocilo.Text+#39+')', 'dbRecepc');

          if (Recepcija_prm='HIT') AND Prevedi_prm AND
             ( (Soba=1701) OR
               (Soba=1702) OR
               (Soba=1703) OR
               (Soba=1707) OR
               (Soba=2508) OR
               (Soba=2509)) then begin

            case Soba of
              1701 : Soba1 := 2701;
              1702 : Soba1 := 2702;
              1703 : Soba1 := 2703;
              1707 : Soba1 := 2707;
              2508 : Soba1 := 508;
              2509 : Soba1 := 509;
            end;

            TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
            dmSQL.Exec('insert into TELPRIJ '+
                             '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                             'values ('+IntToStr(TelAI)+','+
                                        IntToStr(Soba1)+','+
                                        IntToStr(Soba1)+','+
                                        IntToStr(Obrat)+','+
                                        IntToStr(Prijava)+','+
                                        FloatToStr(GostId)+','+
                                        IntToStr(21)+','+
                                        FormatSQLDateTime(Now)+','+
                                        apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                        #39+Status+#39+','+
                                        #39+StatMsg+#39+','+
                                        #39+edSporocilo.Text+#39+')', 'dbRecepc');
          end;
        end;
      end;
    end;

  end;
end;

//----------------------------------------------------------

procedure TfrmMailToPayTV.SporociloToAllPayTV(Obrat : Integer);
var
  TelAI,Soba1 : Integer;
  GostId : double;
  Tekst : string;

  procedure ObdelajSporociloToPayTV(Soba,Obrat,Prijava : LongInt);
  begin
    GostId := 0;
    Naz := '';
    Priim := '';
    Ime := '';
    Titula := '';
    Jezik := '';

    try
      dmSQL.Query( dmCheckPTT.StavekGostPayTV(Obrat,Prijava), 'dbRecepc');

      if not dmSQL.Prazno then begin
        GostId := dmSQL.SQL.FieldByName('GOST_ID').Value;
        Naz := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Priim := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
        Ime := dmSQL.SQL.FieldByName('IME').AsString;

        dmCheckPTT.PodajJS_Titulo(dmSQL.SQL.FieldByName('OZNAKA').AsString, Jezik, Titula);
        if TitulaPYTV_IzGosta_prm then
          Titula := dmSQL.SQL.FieldByName('TITULA').AsString;
      end;
    except
    end;

    Status := '';
    StatMsg := 'A';

    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      dmSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(Prijava)+','+
                                  FloatToStr(GostId)+','+
                                  IntToStr(21)+','+
                                  FormatSQLDateTime(Now)+','+
                                  apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                  #39+Status+#39+','+
                                  #39+StatMsg+#39+','+
                                  #39+edSporocilo.Text+#39+')', 'dbRecepc');

      if (Recepcija_prm='HIT') AND Prevedi_prm AND
         ( (Soba=1701) OR
           (Soba=1702) OR
           (Soba=1703) OR
           (Soba=1707) OR
           (Soba=2508) OR
           (Soba=2509)) then begin

        case Soba of
          1701 : Soba1 := 2701;
          1702 : Soba1 := 2702;
          1703 : Soba1 := 2703;
          1707 : Soba1 := 2707;
          2508 : Soba1 := 508;
          2509 : Soba1 := 509;
        end;

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        dmSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, PRIJAVLJEN,SPOROCILO) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    FloatToStr(GostId)+','+
                                    IntToStr(21)+','+
                                    FormatSQLDateTime(Now)+','+
                                    apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                    #39+Status+#39+','+
                                    #39+StatMsg+#39+','+
                                    #39+edSporocilo.Text+#39+')', 'dbRecepc');
      end;
    end;
  end;

begin
  Panel1.Visible := false;
  frmMailToPayTV.Height := 170;

  cbBlokada.Checked := false;
  cbSporocilo.Checked := true;
  edSporocilo.Text := '';

  cbSkupina.Visible := false;
  cbSkupina.Enabled := false;
  cbSkupina.Checked := false;
  JeSkupina := false;


  ActiveControl := edSporocilo;

  if ShowModal = mrOK then begin
    if Prevedi_prm then
      Tekst := 'Podaci èe se slati u sve sobe na sistem Pay TV. POTVRDI!'
    else
      Tekst := 'Podatki se bodo poslali v vse sobe na sistem Pay TV.  POTRDI!';

    if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
      sqlPrijSobe.Close;
      sqlPrijSobe.paramByName('Obrat').AsInteger:=Obrat;
      sqlPrijSobe.Open;

      while not sqlPrijSobe.EOF do begin
        if sqlPrijSobePRIJAVA.AsInteger <> 0 then
          ObdelajSporociloToPayTV(sqlPrijSobePROSTOR_ID.AsInteger,Obrat,sqlPrijSobePRIJAVA.AsInteger);
        sqlPrijSobe.Next;
      end;

      if Prevedi_prm then
        Tekst := 'Radnja je završena'
      else
        Tekst := 'Postopek je zakljuèen';

      MessageDlg(PrevedenTekst(Tekst),mtInformation,[mbOk],0);
    end;

  end;
end;

//----------------------------------------------------------

procedure TfrmMailToPayTV.cbBlokadaClick(Sender: TObject);
begin
  rgBlokada.Enabled := cbBlokada.Checked;
end;

procedure TfrmMailToPayTV.cbBlokadaVBClick(Sender: TObject);
begin
  rgBlokadaVB.Enabled := cbBlokadaVB.Checked;
end;

procedure TfrmMailToPayTV.cbSporociloClick(Sender: TObject);
begin
  edSporocilo.Enabled := cbSporocilo.Checked;
  cbSkupina.Enabled := JeSkupina {AND cbSporocilo.Checked};
end;

//----------------------------------------------------------

procedure TfrmMailToPayTV.RefreshPayTV(Obrat : integer);
var
  TelAI,Soba1, StopPyTV : Integer;
  GostId : double;
  Tekst : string;

  procedure ObdelajRefreshSobe(Soba,Obrat,Prijava : LongInt);
  begin
    GostId := 0;
    Naz := '';
    Priim := '';
    Ime := '';
    Titula := '';
    Jezik := '';

    try
      dmSQL.Query( dmCheckPTT.StavekGostPayTV(Obrat,Prijava), 'dbRecepc');

      if not dmSQL.Prazno then begin
        GostId := dmSQL.SQL.FieldByName('GOST_ID').Value;
        Naz := dmSQL.SQL.FieldByName('NAZIV').AsString;
        Priim := dmSQL.SQL.FieldByName('PRIIMEK').AsString;
        Ime := dmSQL.SQL.FieldByName('IME').AsString;
        Status := dmSQL.SQL.FieldByName('STATUS').AsString;
        StopPyTV := dmSQL.SQL.FieldByName('STOP_PAY_TV').AsInteger;

        dmCheckPTT.PodajJS_Titulo(dmSQL.SQL.FieldByName('OZNAKA').AsString, Jezik, Titula);
        if TitulaPYTV_IzGosta_prm then
          Titula := dmSQL.SQL.FieldByName('TITULA').AsString;
      end;
    except
    end;


    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin

      if StopPyTV <> 0 then begin
        case StopPyTV of
          1 : Status := 'A';
          2 : Status := BlokadaOtrokStr_prm;
          3 : Status := BlokadaPornoStr_prm;
        end;
      end
      else if Status = 'B' then begin
        case BlokadaPYTV_otrok_prm of
          0 : Status := 'A';
          1 : Status := BlokadaOtrokStr_prm;
          2 : Status := BlokadaPornoStr_prm;
        end;
      end;

      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      dmSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, SPOROCILO) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(Prijava)+','+
                                  FloatToStr(GostId)+','+
                                  IntToStr(21)+','+
                                  FormatSQLDateTime(Now)+','+
                                  apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                  #39+Status+#39+','+
                                  #39+'refresh'+#39+')', 'dbRecepc');

      if (Recepcija_prm='HIT') AND Prevedi_prm AND
         ( (Soba=1701) OR
           (Soba=1702) OR
           (Soba=1703) OR
           (Soba=1707) OR
           (Soba=2508) OR
           (Soba=2509)) then begin

        case Soba of
          1701 : Soba1 := 2701;
          1702 : Soba1 := 2702;
          1703 : Soba1 := 2703;
          1707 : Soba1 := 2707;
          2508 : Soba1 := 508;
          2509 : Soba1 := 509;
        end;

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        dmSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID, OBRAT_ID, PRIJAVA_ID, GOST_ID, OPERACIJA, DATUM_URA, IMEGOSTA, PRIIMEK, IME, JEZIK, TITULA, STATUS, SPOROCILO) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(Prijava)+','+
                                    FloatToStr(GostId)+','+
                                    IntToStr(21)+','+
                                    FormatSQLDateTime(Now)+','+
                                    apo2(Naz)+','+apo2(Priim)+','+apo2(Ime)+','+#39+Jezik+#39+','+#39+Titula+#39+','+
                                    #39+Status+#39+','+
                                    #39+'refresh'+#39+')', 'dbRecepc');
      end;
    end;
  end;

  procedure ObdelajCheckOutSobe(Soba,Obrat : LongInt);
  begin
    if (not CheckPyTVsoba_prm) OR dmCheckPTT.SobaPyTV_OK(Soba,Obrat) then begin
      TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
      dmSQL.Exec('insert into TELPRIJ '+
                       '(TELPRIJ_AI, TEL,PROSTOR_ID,OBRAT_ID, OPERACIJA, DATUM_URA, SPOROCILO) '+
                       'values ('+IntToStr(TelAI)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Soba)+','+
                                  IntToStr(Obrat)+','+
                                  IntToStr(12)+','+
                                  FormatSQLDateTime(Now)+','+
                                  #39+'refresh'+#39+')', 'dbRecepc');

      if (Recepcija_prm='HIT') AND Prevedi_prm AND
         ( (Soba=1701) OR
           (Soba=1702) OR
           (Soba=1703) OR
           (Soba=1707) OR
           (Soba=2508) OR
           (Soba=2509)) then begin

        case Soba of
          1701 : Soba1 := 2701;
          1702 : Soba1 := 2702;
          1703 : Soba1 := 2703;
          1707 : Soba1 := 2707;
          2508 : Soba1 := 508;
          2509 : Soba1 := 509;
        end;

        TelAI := dmAITelPrij.NovaSifra('TELPRIJ_AI');
        dmSQL.Exec('insert into TELPRIJ '+
                         '(TELPRIJ_AI, TEL,PROSTOR_ID,OBRAT_ID, OPERACIJA, DATUM_URA, SPOROCILO) '+
                         'values ('+IntToStr(TelAI)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Soba1)+','+
                                    IntToStr(Obrat)+','+
                                    IntToStr(12)+','+
                                    FormatSQLDateTime(Now)+','+
                                    #39+'refresh'+#39+')', 'dbRecepc');
      end;
    end;
  end;

begin
  if Prevedi_prm then
    Tekst := 'Slanje podatako o prijavljenim sobama u PayTV sistem! POTVRDI!'
  else
    Tekst := 'Ponovna postavitev prijavljenih sob v PayTV sistemu. POTRDI!';

  if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
    sqlPrijSobe.Close;
    sqlPrijSobe.paramByName('Obrat').AsInteger:=Obrat;
    sqlPrijSobe.Open;

    while not sqlPrijSobe.EOF do begin
      if sqlPrijSobePRIJAVA.AsInteger = 0 then   { CheckOut }
        ObdelajCheckOutSobe(sqlPrijSobePROSTOR_ID.AsInteger,Obrat)
      else    { CheckIn }
        ObdelajRefreshSobe(sqlPrijSobePROSTOR_ID.AsInteger,Obrat,sqlPrijSobePRIJAVA.AsInteger);

      sqlPrijSobe.Next;
    end;

    if Prevedi_prm then
      Tekst := 'Radnja je završena'
    else
      Tekst := 'Postopek je zakljuèen';

    MessageDlg(PrevedenTekst(Tekst),mtInformation,[mbOk],0);
  end;
end;

procedure TfrmMailToPayTV.FormCreate(Sender: TObject);
begin
  if MsSQL then
    sqlPrijSobe.SQL.Text := sqlPS_MsSql.SQL.Text;
end;

end.
