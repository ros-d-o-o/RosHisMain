unit FormUNZ;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, StdCtrls, Buttons, Mask, ExtCtrls, Grids, DBGrids, ComCtrls, 
  Wwdbigrd, Wwdbgrid, Db, Wwdatsrc, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, 
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, 
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmUNZ = class(TForm)
    StatusBar1: TStatusBar;
    grdUNZ: TwwDBGrid;
    pnlGlava: TPanel;
    Label2: TLabel;
    Label3: TLabel;
    EditObrat: TEdit;
    pnlGumbi: TPanel;
    btnCancel: TBitBtn;
    btnTiskaj: TBitBtn;
    Label4: TLabel;
    EditDatumDo: TMaskEdit;
    Label5: TLabel;
    Label6: TLabel;
    EditUraOd: TMaskEdit;
    EditDatumOd: TMaskEdit;
    EditUraDo: TMaskEdit;
    btnIzvoz: TBitBtn;
    tblStrMesta: TFDQuery;
    tblStrMestaNAS_ULICA: TStringField;
    tblStrMestaPOD_NAZIV: TStringField;
    tblStrMestaNAS_KRAJ: TStringField;
    BitBtn1: TBitBtn;
    btnPodatGosta: TSpeedButton;
    lbNapaka: TLabel;
    Panel4: TPanel;
    procedure PostaviPregled(Sender: TObject);
    function KontrokaPodatkovOK : boolean;
    procedure EditDatumExit(Sender: TObject);
    procedure btnTiskajClick(Sender: TObject);
    procedure btnIzvozClick(Sender: TObject);
    procedure grdUNZCalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
    procedure grdUNZEnter(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnPodatGostaClick(Sender: TObject);
    procedure grdUNZCalcTitleAttributes(Sender: TObject; AFieldName: string;
      AFont: TFont; ABrush: TBrush; var ATitleAlignment: TAlignment);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
    D1,T1,D2,T2 : TDateTime;
    OperacOK,Napaka : boolean;
    procedure PostaviTermine;
    procedure ZapisiTermin;
    procedure Pripravi_UNZ_podatke;
  public
    { Public declarations }
    procedure ObdelajListoZaUNZ;
    procedure AutomatskaObdelavaUNZ(Obrat,Oseba : integer);
  end;

var
  frmUNZ: TfrmUNZ;

implementation

uses
  IniFiles, DataListe, FormQR_ListaUNZ, OdjavaGlob, IzvozPodatkov, 
  AsciiStandard, Global_params, UnitKonvertSQL, DataSQL, AppGlob, 
  DataKronologija, DataGosti, DialogGosti;

{$R *.DFM}

procedure TfrmUNZ.PostaviTermine;
var
  AsciiFile:TextFile;
begin
  D1 := Date;
  if Recepcija_prm = 'HIT' then
    T1 := EncodeTime(0,0,0,0)
  else
    T1 := EncodeTime(5,0,0,0);
  D2 := D1;
  T2 := Time;

  if not FileExists(POLICIJA_TXT_prm) then begin
    AssignFile(AsciiFile, POLICIJA_TXT_prm);
    Rewrite(AsciiFile);
    system.Reset(AsciiFile);
    system.Append(AsciiFile);
    Write(AsciiFile,'[PARAMETRI]');
    Flush(AsciiFile);
    CloseFile(AsciiFile);
  end
  else begin
    with TIniFile.Create(POLICIJA_TXT_prm) do begin
      D1:=StrToDate(ReadString('PARAMETRI','PRENOS_ZADNJI_DATUM',DateToStr(D1)));
      T1:=StrToTime(ReadString('PARAMETRI','PRENOS_ZADNJI_URA',TimeToStr(T1)));
      Free;
    end;
  end;
end;

procedure TfrmUNZ.ZapisiTermin;
begin
  try
    with TIniFile.Create(POLICIJA_TXT_prm) do begin
      WriteString('PARAMETRI','PRENOS_ZADNJI_DATUM',DateToStr(dmListe.DatumDo));
      WriteString('PARAMETRI','PRENOS_ZADNJI_URA',TimeTostr(dmListe.DatumDo));
      WriteString('PARAMETRI','PRENOS_POLICIJA '+DateToStr(dmListe.DatumOd)+' '+TimeTostr(dmListe.DatumOd)+' - '+
                                                 DateToStr(dmListe.DatumDo)+' '+TimeTostr(dmListe.DatumDo),'OK');
      Free;
    end;
  except
  end;
end;

procedure TfrmUNZ.ObdelajListoZaUNZ;

begin
  with dmListe do begin
    if Recepcija_prm = 'GARNI' then
      Panel4.Caption := 'POROÈILO ZA PU MARIBOR';

    PostaviTermine;
    if not CheckUNZ_termini_prm then begin
      D1 := Date-1;
      if Recepcija_prm = 'HIT' then
        T1 := EncodeTime(0,0,0,0)
      else
        T1 := EncodeTime(5,0,0,0);
    end;

    EditObrat.Text := NazivObrata(OceObrat {TekociObrat});
    EditDatumOd.Text := DateToStr(D1);
    EditUraOd.Text := TimeToStr(T1);
    EditDatumDo.Text := DateToStr(D2);
    EditUraDo.Text := TimeToStr(T2);
    //ActiveControl := EditDatumOd;

    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Int(D2) + Frac(T2);

    PostaviPregled(Self);

   ShowModal;

    tblPrijave.Close;
  end;
end;

procedure TfrmUNZ.PostaviPregled(Sender: TObject);
begin
  with dmListe do begin
    {tblPrijave.Filtered := true;
    tblPrijave.IndexFieldNames := 'OBRAT_ID;DAT_PRI';
    tblPrijave.SetRange([TekociObrat,DatumOd],[TekociObrat,DatumDo]);}

    tblPrijave.Close;

    if StrM_IzlociUNZ_prm <> '0' then
      tblPrijave.SQL.Text := KonvertSQL.Prevedi_SQL(
        'select PRIJAVA.OBRAT_ID,PRIJAVA.PRIJAVA_ID,PRIJAVA.GOST_ID, '+
              ' PRIJAVA.DAT_PRI,Trunc(PRIJAVA.DATUM_ODHODA) as DAT_ODH, PREMESTITEV.PROSTOR_ID as SobaGosta, '+
              ' DRZAVA.OZNAKA as DrzavaGosta, GOST.NAZIV as ImeGosta, '+
              ' GOST.PRIIMEK, GOST.IME, '+
              ' GOST.KRAJ_ROJSTVA, GOST.DAT_ROJSTVA as DatumRojstva '+
        ' from PRIJAVA,PREMESTITEV,GOST,DRZAVA,STATUS_GOSTA '+
       ' where PRIJAVA.GOST_ID=GOST.GOST_ID AND '+
             ' decode(GOST.DRZAVLJAN_ID,null,GOST.DRZAVA_ID,GOST.DRZAVLJAN_ID)=DRZAVA.DRZAVA_ID(+) AND '+
             ' GOST.STALNOST=STATUS_GOSTA.STATUS_GOSTA_ID(+) AND '+
             ' nvl(STATUS_GOSTA.NAZIV,'' '')<> :BrezUNZ AND '+
             ' PRIJAVA.PRIJAVA_ID = PREMESTITEV.PRIJAVA_ID AND '+
             ' PREMESTITEV.VRSTA_PROSTORA = 0 AND '+
             ' PREMESTITEV.VRSTA_STORITVE = 3 AND '+
             ' PREMESTITEV.STATUS = ''A'' AND '+
             ' PRIJAVA.PRIJAVLJEN<>''S'' AND '+
             ' PRIJAVA.OBRAT_ID>=:OdObr AND '+
             ' PRIJAVA.OBRAT_ID<=:DoObr AND '+
             ' PRIJAVA.OBRAT_ID not in (' + StrM_IzlociUNZ_prm + ') AND ' +
             ' PRIJAVA.DATUM_SPREMEMBE>=:OdDat AND '+
             ' PRIJAVA.DATUM_SPREMEMBE<=:DoDat '+
       ' order by PRIJAVA.OBRAT_ID ');


    tblPrijave.paramByName('OdObr').AsInteger:=0;
    tblPrijave.paramByName('DoObr').AsInteger:=999999999;
    tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
    tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
    tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;

    tblPrijave.Open;

    if KontrokaPodatkovOK then
      tblPrijave.First;

  end;
end;

function TfrmUNZ.KontrokaPodatkovOK : boolean;
var
  ok : boolean;
begin
  Napaka := false;
  lbNapaka.Visible := Napaka;
  btnIzvoz.Enabled := not Napaka;

  with dmListe do begin
    ok := true;
  {  ok := not tblPrijave.Locate('DatumRojstva',0,[]);

    if ok then
      ok := not tblPrijave.Locate('DatumRojstva',null,[]);

    if ok AND GlokadaKrajRoj_prm then
      ok := not tblPrijave.Locate('KRAJ_ROJSTVA','',[]);  }

    if ok then begin
      tblPrijave.DisableControls;
      tblPrijave.First;
      while (not tblPrijave.Eof) AND (tblPrijaveERR.AsInteger=0) do
        tblPrijave.Next;

      ok := tblPrijaveERR.AsInteger = 0;
      tblPrijave.EnableControls;
    end;

    Result := ok;

    if not ok then begin
      Napaka := true;
      lbNapaka.Visible := Napaka;
      btnIzvoz.Enabled := not Napaka;
    end;
  end;
end;

procedure TfrmUNZ.EditDatumExit(Sender: TObject);
begin
  with dmListe do begin
    DatumOd := Int(StrToDate(EditDatumOd.Text)) +
               Frac(StrToTime(EditUraOd.Text));
    DatumDo := Int(StrToDate(EditDatumDo.Text)) +
               Frac(StrToTime(EditUraDo.Text));
  end;

 { PostaviPregled(Self);}
end;

procedure TfrmUNZ.btnTiskajClick(Sender: TObject);
begin
 { if SporociloPotrdi('Izpis poroèila na tiskalnik?') then }
    try
      if QRListaUNZ = nil then begin
        QRListaUNZ:=TQRListaUNZ.create(self);
        KonvertSQL.Zapisi_SQL_Stavke_v_objekte('QRListaUNZ');
        Prevedi_formo(16, QRListaUNZ);
      end;

      TiskajListoZaUNZ;
    finally
      QRListaUNZ.Free;
      QRListaUNZ:=Nil;
    end;
end;


{--------------------------------------------------------------}

type
  TIzvozZaUZN = class(TIzvoz)
    function Pripravi(Nacin : byte; const Ime:string):Boolean;override;
    function PripraviPodatke(var Podatki:Variant):Boolean;override;
  end;

function TIzvozZaUZN.PripraviPodatke(var Podatki:Variant):Boolean;
begin
  Result := True;
  Podatki := VarArrayOf(['Primer']);
end;

function WinCode2Slo(const Niz:string;Dolzina:Integer):string;
var
  L,I : Integer;
begin
  Result := Niz;
  L := Length(Result);
  if L>Dolzina then begin
    SetLength(Result,Dolzina);
    L := Dolzina;
  end;

  for I:=1 to L do
    case Niz[I] of
      'È' : Result[I] :=  Chr(94);     {'^';     {C}
      'è' : Result[I] :=  Chr(126);    {'~';     {c}
      'Š' : Result[I] :=  Chr(91);     {'[';     {S}
      'š' : Result[I] :=  Chr(123);    {'{';     {s}
      'Ž' : Result[I] :=  Chr(64);     {'@';     {Z}
      'ž' : Result[I] :=  Chr(96);     {'`';     {z}
      'Æ' : Result[I] :=  Chr(93);     {']';     {C,}
      'æ' : Result[I] :=  Chr(125);    {'}{';     {c,}
      'Ð' : Result[I] :=  Chr(92);     {'\';     {D-}
      'ð' : Result[I] :=  Chr(124);    {'|';     {d-}
      {#33..#46 : Result[I] := ' ';}
      {#58..#63 : Result[I] := ' ';}
    end;

  if L<Dolzina then
    Result := Result+StringOfChar(' ',Dolzina-L);
end;

function ExtendStr(const Niz:string;Dolzina:Integer):string;
var
  L : Integer;
begin
  Result := Niz;
  L := Length(Result);
  if L>Dolzina then
    SetLength(Result,Dolzina)
  else if L<Dolzina then
    Result := Result+StringOfChar(' ',Dolzina-L);
end;

function VodilniZapis : string;
begin
  Result := '';

  with frmUNZ do begin
    tblStrMesta.Close;
    tblStrMesta.ParamByName('ID').AsInteger:=dmListe.TekociObrat;
    tblStrMesta.Open;


    if PolicijaWeb_prm then begin
      if not tblStrMesta.EOF then
        Result := StringOfChar('H',1) +
                  ExtendStr(W1250To852(tblStrMestaPOD_NAZIV.AsString),12) +
                  ExtendStr(W1250To852(tblStrMestaNAS_KRAJ.AsString),15) +
                  ExtendStr(W1250To852(tblStrMestaNAS_ULICA.AsString),20) +
                  StringOfChar(' ',62)
      else
        Result := StringOfChar('H',1) +
                  StringOfChar(' ',109);
    end
    else begin
      if not tblStrMesta.EOF then
        Result := WinCode2Slo(tblStrMestaNAS_ULICA.AsString,20) +
                  WinCode2Slo(tblStrMestaPOD_NAZIV.AsString,12) +
                  StringOfChar(' ',6) +
                  WinCode2Slo(tblStrMestaNAS_KRAJ.AsString,15) +
                  StringOfChar(' ',8) +
                  'VODILNIZAPIS'
      else
        Result := StringOfChar(' ',61) +
                  'VODILNIZAPIS';
    end;
  end;
end;

function TIzvozZaUZN.Pripravi(Nacin : byte; const Ime:string):boolean;
begin
  if inherited Pripravi(Nacin, Ime) then begin
    if Zacetek then
      Writeln(FDat,VodilniZapis);
    Result := true;
  end
  else begin
    if Prevedi_prm then
      SplosnaNapaka('Greška kot pripreme podataka!')
    else
      SplosnaNapaka('Napaka pri pripravi podatkov!');
    Result := false;
  end;
end;

procedure TfrmUNZ.btnIzvozClick(Sender: TObject);
begin
  if Pos('A:',PotPrijava_dat_prm) <> 0 then
    SplosnoSporocilo('Vstavi disketo v disketni pogon!');


  OperacOK := false;
  dmListe.tblPrijave.DisableControls;

  Pripravi_UNZ_podatke;

  dmListe.tblPrijave.EnableControls;
  PostaviPregled(Self);

  if OperacOK then begin
    if Prevedi_prm then
      SplosnoSporocilo('Radnja je završena')
    else
      SplosnoSporocilo('Postopek je zakljuèen');
  end;
end;


procedure TfrmUNZ.Pripravi_UNZ_podatke;
const
  FormatiD = '[Priimek_G]X20;[Ime_G]X12;[DatumRojstva]Dyymmdd;'+
             '[KrajRojstva]X15;[DrzavaGosta]X2;[DatumPrihoda]Dyymmdd;';
  FormatiW = '"G";[Priimek_G]S33;[Ime_G]S25;[DatumRojstva]Dddmmyyyy;'+
             '[KrajRojstva]S25;[DrzavaGosta]S2;[DatumPrihoda]Dddmmyyyy;[DAT_ODH]Dddmmyyyy;';
  {FormatiW = '"G";[Priimek_G]S33;[Ime_G]S25;[DatumRojstva]Dddmmyyyy;'+
             '[KrajRojstva]S25;[DrzavaGosta]S2;[DatumPrihoda]Dddmmyyyy;[DAT_ODH]Dddmmyyyy;';}
var
  IzvozZaUZN : TIzvozZaUZN;
  ObratTmp,Prvi,I : LongInt;
  Formati,ImeDatoteke : string;
  dmSQL1 : TdmSql;
begin
  with dmListe do begin
    OperacOK := false;
    if PotPrijava_dat_prm='' then
      ImeDatoteke := 'c:\zveza\oddaja\'
    else
      ImeDatoteke := PotPrijava_dat_prm;

    if ImePrijava_dat_prm='' then
      ImeDatoteke := ImeDatoteke + 'PRIJAVA.DAT'
    else
      ImeDatoteke := ImeDatoteke + ImePrijava_dat_prm;


    if PolicijaWeb_prm then
      Formati := FormatiW
    else
      Formati := FormatiD;


    if UNZ_PoObratih_prm OR
       ((Recepcija_prm = 'HIT') AND (StrM_IzlociUNZ_prm='0')) then begin
      ObratTmp := dmListe.TekociObrat;

      try

        dmSQL1:=TdmSql.Create(self);

        Prvi := 0;
        dmSQL1.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                      'where TIP_STR_MESTO = '+IntToStr(14{TipSTRM}) +
                       ' order by STR_MESTO_ID', 'dbRecepc');

        while not dmSQL1.SQL.EOF do begin
          dmListe.TekociObrat := dmSQL1.SQL.FieldByName('STR_MESTO_ID').AsInteger;

          tblPrijave.Close;
          tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
          tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
          tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
          tblPrijave.Open;

          IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
          try
            if IzvozZaUZN.Izvozi(Prvi, ImeDatoteke) then
              OperacOK := true;
            Prvi := 1;
          finally
            IzvozZaUZN.Free;
          end;

          dmSQL1.SQL.Next;
        end;

      finally
        dmListe.TekociObrat := ObratTmp;
      end;
    end

    else if (Recepcija_prm = 'DOBRNA') OR (Recepcija_prm = 'PALACE') OR (Recepcija_prm = 'OLIMJE') then begin
      ObratTmp := dmListe.TekociObrat;
      Prvi := 0;

      for I:=0 to SeznamObratov.Count-1 do begin
        dmListe.TekociObrat := Integer(SeznamObratov.Objects[I]);

        tblPrijave.Close;
        tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
        tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
        tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
        tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
        tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
        tblPrijave.Open;

        IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
        try
          if IzvozZaUZN.Izvozi(Prvi, ImeDatoteke) then
            OperacOK := true;
          Prvi := 1;
        finally
          IzvozZaUZN.Free;
        end;
      end;

      dmListe.TekociObrat := ObratTmp;
    end

    else if (Recepcija_prm = 'HIT') then begin
      ObratTmp := dmListe.TekociObrat;

      try

        dmSQL1:=TdmSql.Create(self);

        Prvi := 0;
        if PolicijaWeb_prm then
          ImeDatoteke := 'c:\zveza\oddaja\PRIJAVN.DAT'
        else
          ImeDatoteke := 'c:\zveza\oddaja\PRIJAVA.DAT';
        dmSQL1.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                      'where STR_MESTO_ID not in (' + StrM_IzlociUNZ_prm + ')' +
                       ' and TIP_STR_MESTO = '+IntToStr(14{TipSTRM}) +
                       ' order by STR_MESTO_ID', 'dbRecepc');

        while not dmSQL1.SQL.EOF do begin
          dmListe.TekociObrat := dmSQL1.SQL.FieldByName('STR_MESTO_ID').AsInteger;

          tblPrijave.Close;
          tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
          tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
          tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
          tblPrijave.Open;

          IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
          try
            if IzvozZaUZN.Izvozi(Prvi, ImeDatoteke) then
              OperacOK := true;
            Prvi := 1;
          finally
            IzvozZaUZN.Free;
          end;

          dmSQL1.SQL.Next;
        end;

        Prvi := 0;
        if PolicijaWeb_prm then
          ImeDatoteke := 'c:\zveza\oddaja\PRIJAVN1.DAT'
        else
          ImeDatoteke := 'c:\zveza\oddaja\PRIJAVA1.DAT';
        dmSQL1.Query('select STR_MESTO_ID,NAZIV from STR_MESTO ' +
                      'where STR_MESTO_ID in  (' + StrM_IzlociUNZ_prm + ')' +
                       ' and TIP_STR_MESTO= '+IntToStr(14{TipSTRM}), 'dbRecepc');

        while not dmSQL1.SQL.EOF do begin
          dmListe.TekociObrat := dmSQL1.SQL.FieldByName('STR_MESTO_ID').AsInteger;

          tblPrijave.Close;
          tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
          tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
          tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
          tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
          tblPrijave.Open;

          IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
          try
            if IzvozZaUZN.Izvozi(Prvi, ImeDatoteke) then
              OperacOK := true;
            Prvi := 1;
          finally
            IzvozZaUZN.Free;
          end;

          dmSQL1.SQL.Next;
        end;

      finally
        dmListe.TekociObrat := ObratTmp;
      end;
    end

    else if (dmListe.TekociObrat = 2) OR (dmListe.TekociObrat = 3) then begin    { Izvoz Rogla, BGW }
      ObratTmp := dmListe.TekociObrat;

      TekociObrat := 2;              {   Izvoz za Roglo }
      tblPrijave.Close;
      tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
      tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
      tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
      tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
      tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
      tblPrijave.Open;

      IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
      try
        if IzvozZaUZN.Izvozi(0, ImeDatoteke) then
          OperacOK := true;
      finally
        IzvozZaUZN.Free;
      end;


      dmListe.TekociObrat := 3;              {   Izvoz za BGW }
      tblPrijave.Close;
      tblPrijave.paramByName('OdObr').AsInteger:=dmListe.TekociObrat;
      tblPrijave.paramByName('DoObr').AsInteger:=dmListe.TekociObrat;
      tblPrijave.paramByName('OdDat').AsDateTime:=DatumOd;
      tblPrijave.paramByName('DoDat').AsDateTime:=DatumDo;
      tblPrijave.paramByName('BrezUNZ').AsString:=BrezUNZ_prm;
      tblPrijave.Open;

      IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
      try
        if IzvozZaUZN.Izvozi(1, ImeDatoteke) then
          OperacOK := true;
      finally
        IzvozZaUZN.Free;
      end;

      dmListe.TekociObrat := ObratTmp;
    end

    else begin
      IzvozZaUZN := TIzvozZaUZN.Create(Formati,dmListe.tblPrijave);
      try
        if IzvozZaUZN.Izvozi(0, ImeDatoteke) then
          OperacOK := true;
      finally
        IzvozZaUZN.Free;
      end;
    end;
  end;

  if OperacOK then begin
    ZapisiTermin;
    dmKronologija.VpisiKronologijo(dmListe.TekociObrat,dmListe.TekocaOseba,Now,
                     'PRIPRAVA PODATKOV ZA PRENOS GOSTOV NA POLICIJO');
  end;
end;

procedure TfrmUNZ.grdUNZCalcCellColors(Sender: TObject; Field: TField;
  State: TGridDrawState; Highlight: Boolean; AFont: TFont; ABrush: TBrush);
var
  CheckCharOK : boolean;

  function PodatkiOK(niz : string) : boolean;
  var
    L,I : Integer;
  begin
    Result := true;
    L := Length(niz);

    for I:=1 to L do begin

      if not (niz[I] in ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q','R','S','T','U','V','W','X','Y','Z','Ä','Á','É','Í','Ö','Ó','Õ','Ü','Ú','Û','È','Æ','Ð','Š','Ž','/','-']) then
        Result := false;

    end;

{      'A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','R','Q','S','T','U','V','W','X','Y','Z'
      'Ä','Á','É','Í','Ö','Ó','Õ','Ü','Ú','Û','È','Æ','Ð','Š','Ž','/','-'
}
  end;

begin
  if gdFixed in State then
    ABrush.Color := clBtnFace;


  with dmListe do begin
//    CheckCharOK := PodatkiOK(tblPrijavePriimek_G.AsString) AND
//                   PodatkiOK(tblPrijaveIme_G.AsString);

    if (tblPrijavePriimek_G.AsString = '') OR
       (tblPrijaveIme_G.AsString = '') OR
       (tblPrijaveERR.AsInteger = 1) OR
//       (not CheckCharOK) OR
       (tblPrijaveKrajRojstva.AsString = '') OR
       (tblPrijave['DatumRojstva'] = NULL) OR
       (tblPrijaveDatumRojstva.AsDateTime = 0) OR
       (tblPrijaveDrzavaGosta.AsString = '') then
      AFont.Color := clRed;

    if (tblPrijaveDatumRojstva.AsDateTime = 0) OR (tblPrijaveERR.AsInteger = 1) OR //(not CheckCharOK) OR
       (GlokadaKrajRoj_prm AND (tblPrijaveKrajRojstva.AsString = '')) then begin
//      Highlight := true;
      AFont.Style := [fsBold,fsItalic,fsUnderline];

//      Napaka := true;
//      lbNapaka.Visible := Napaka;
//      btnIzvoz.Enabled := not Napaka;
    end;
  end;
end;

procedure TfrmUNZ.grdUNZCalcTitleAttributes(Sender: TObject; AFieldName: string;
  AFont: TFont; ABrush: TBrush; var ATitleAlignment: TAlignment);
begin
  ABrush.Color := clBtnFace;
end;

procedure TfrmUNZ.grdUNZEnter(Sender: TObject);
begin
  PostaviPregled(Self);
end;

//-----------------------------------------------

procedure TfrmUNZ.AutomatskaObdelavaUNZ(Obrat,Oseba : integer);
begin
  dmListe.TekociObrat := Obrat;
  dmListe.TekocaOseba := Oseba;
  with dmListe do begin
    PostaviTermine;
    if not CheckUNZ_termini_prm then begin
      D1 := Date-1;
      T1 := EncodeTime(5,0,0,0);
    end;

    DatumOd := Int(D1) + Frac(T1);
    DatumDo := Int(D2) + Frac(T2);

    PostaviPregled(Self);

    OperacOK := false;
    Pripravi_UNZ_podatke;

    tblPrijave.Close;
  end;
end;

procedure TfrmUNZ.BitBtn1Click(Sender: TObject);
begin
  dmListe.tblPrijave.DisableControls;
  dmListe.tblPrijaveSOBAGOSTA.Visible := false;
  dmListe.tblPrijaveDAT_ODH.Visible := false;
  try
    SaveToAscii(dmListe.tblPrijave ,'c:\zveza\oddaja\'+'PRIJAVA.CSV',true,false);
    if Prevedi_prm then
      SplosnoSporocilo('Radnja je završena')
    else
      SplosnoSporocilo('Postopek je zakljuèen');
  except
  end;
  dmListe.tblPrijaveSOBAGOSTA.Visible := true;
  dmListe.tblPrijaveDAT_ODH.Visible := true;
  dmListe.tblPrijave.EnableControls;

  ZapisiTermin;
  dmKronologija.VpisiKronologijo(dmListe.TekociObrat,dmListe.TekocaOseba,Now,
                   'PRIPRAVA Excel PODATKOV ZA PRENOS GOSTOV NA POLICIJO');

end;

procedure TfrmUNZ.FormCreate(Sender: TObject);
begin
  WindowState:=wsMaximized;
end;

procedure TfrmUNZ.FormShow(Sender: TObject);
begin
  BitBtn1.Visible := UNZ_Excel_prm;
end;

procedure TfrmUNZ.btnPodatGostaClick(Sender: TObject);
var
  OK : boolean;
begin
  dmGosti.aktivengost:=dmListe.tblPrijaveGOST_ID.Value;
  dmGosti.tblgosti.Close;
  dmGosti.tblgosti.Open;
  dlgGosti.IzPrijave := true;
  OK := dlgGosti.spreminjanje;
  if OK then begin
    dmListe.tblPrijave.Close;
    dmListe.tblPrijave.Open;

    if KontrokaPodatkovOK then
      dmListe.tblPrijave.Locate('GOST_ID',dmGosti.aktivengost,[]);

  end;
end;

end.
