unit FormIzbiraProstora;
{ FUJ }

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls, DB, Mask, 
  Wwdbigrd, Wwdbgrid, Wwdatsrc, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TfrmIzbiraProstora = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    DBGrid1: TwwDBGrid;
    Panel2: TPanel;
    edSearch: TEdit;
    sqlProstori: TFDQuery;
    dsProstori: TwwDataSource;
    sqlProstoriStatus: TStringField;
    sqlProstoriTIP_PROSTOR_ID: TFloatField;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriZ: TFloatField;
    sqlProstoriR: TFloatField;
    sqlProstoriZASEDENO: TFloatField;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    sqlProstoriStatusR: TStringField;
    CheckBox1: TCheckBox;
    sqlP_osn: TFDQuery;
    sqlProstoriZ_M: TFloatField;
    sqlProstoriZ_Z: TFloatField;
    sqlProstoriP_M: TFloatField;
    sqlProstoriP_Z: TFloatField;
    sqlProstoriR_M: TFloatField;
    sqlProstoriR_Z: TFloatField;
    sqlP_osn_vsi: TFDQuery;
    sqlProstoriZAKUPLJENA: TFloatField;
    sqlProstoriBLOKIRANA: TFloatField;
    sqlProstoriProstaOd: TDateField;
    sqlProstoriProstaDo: TDateField;
    sqlProstoriSTATUS_PROSTOR: TFloatField;
    sqlProstoriDAT_NEUPORAB_DO: TDateTimeField;
    CheckBox2: TCheckBox;
    sqlP_osn_zakup: TFDQuery;
    sqlProstoriDAT_NEUPORAB_OD: TDateTimeField;
    sqlProstoriSTATUS_N: TFloatField;
    sqlPosP_osn: TFDQuery;
    CheckBox3: TCheckBox;
    sqlProstoriTIP_PROSTORA: TStringField;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure sqlProstoriCalcFields(DataSet: TDataSet);
    procedure CheckBox1Click(Sender: TObject);
    procedure DBGrid1CalcCellColors(Sender: TObject; Field: TField;
      State: TGridDrawState; Highlight: Boolean; AFont: TFont;
      ABrush: TBrush);
  private
    { Private declarations }
    PObrat,PPogodba,PVrstaProstora,PTipProstora:Integer;
    PDatumOd,PDatumDo : TDateTime;
    PZaseda : string;
    PCalc, PZakupSob : boolean;
    procedure PostaviPregled;
  public
    { Public declarations }
    function IzbiraProstora(Multi, VecTP : boolean;
                            Obrat,Pogodba, VrstaProstora,TipProstora:Integer;
                            DatumOd,DatumDo : TDateTime; Zaseda : string;
                            var TipProstor,Prostor:Integer):Boolean;
    function SeznamProstihSob(Obrat,VrstaProstora,TipProstora:Integer;
                              DatumOd,DatumDo : TDateTime):Boolean;
  end;

var
  frmIzbiraProstora: TfrmIzbiraProstora;

implementation

uses
  Global_params, UnitKonvertSQL, AppGlob, DataSQL;


{$R *.DFM}

function TfrmIzbiraProstora.IzbiraProstora(Multi, VecTP : boolean;
                                           Obrat,Pogodba, VrstaProstora,TipProstora:Integer;
                                           DatumOd,DatumDo : TDateTime; Zaseda : string;
                                           var TipProstor,Prostor:Integer):Boolean;
{
select TIP_PROSTOR_ID,PROSTOR_ID,Z,R,P,Zasedeno
from
(SELECT  INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,
		 Sum(INVERTI.ZASEDENO) Z, Sum(INVERTI.REZERVIRANO) R, Sum(INVERTI.POTRJENO) P,
        Sum(INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) as Zasedeno
FROM INVERTI
WHERE INVERTI.OBRAT_ID=1102011 AND
      INVERTI.PROSTOR_ID<>0 AND
      INVERTI.DATUM>=to_date('10.06.2001','dd.mm.yyyy') AND
      INVERTI.DATUM<=to_date('30.06.2001','dd.mm.yyyy') AND
      INVERTI.TIP_PROSTOR_ID=5
group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID)
where Zasedeno=0
ORDER BY PROSTOR_ID

select TIP_PROSTOR_ID,PROSTOR_ID,Z,R,Zasedeno,Nadstropje,Opis_Lege,Oprema
from
(SELECT  INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,
		 Sum(INVERTI.ZASEDENO) Z, Sum(INVERTI.REZERVIRANO+INVERTI.POTRJENO) R,
        Sum(INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) as Zasedeno,
		PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA
FROM INVERTI,PROSTOR
WHERE INVERTI.OBRAT_ID=2101011 AND
      INVERTI.OBRAT_ID=PROSTOR.OBRAT_ID AND
	  0 = PROSTOR.VRSTA_PROSTORA AND
	  INVERTI.PROSTOR_ID = PROSTOR.PROSTOR_ID AND
      INVERTI.PROSTOR_ID<>0 AND
      INVERTI.DATUM>=to_date('10.06.2001','dd.mm.yyyy') AND
      INVERTI.DATUM<=to_date('30.06.2001','dd.mm.yyyy') AND
      INVERTI.TIP_PROSTOR_ID=1
group by INVERTI.TIP_PROSTOR_ID,INVERTI.PROSTOR_ID,PROSTOR.NADSTROPJE, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA)
where Zasedeno=0
ORDER BY PROSTOR_ID

}
var
  i : integer;
  Params : array[0..3] of Variant;
begin
  PCalc := true;
  PObrat := Obrat;
  PPogodba := Pogodba;
  PVrstaProstora := VrstaProstora;
  PTipProstora := TipProstora;
  PDatumOd := DatumOd;
  PDatumDo := DatumDo;
  PZaseda := Zaseda;

  CheckBox1.Checked := true;
  CheckBox3.Checked := false;
  CheckBox3.Visible := (PVrstaProstora = 0) AND (PTipProstora <> 0) AND VecTP;

  if Multi then
    Caption        := 'Izbira VEÈ sob iz seznama'
  else
    Caption        := 'Izbira prostora';
  {sqlProstori.SQL.Text := 'SELECT * FROM PROSTOR'#13+
                          'WHERE OBRAT_ID = '+IntToStr(Obrat)+' AND '+
                          'VRSTA_PROSTORA = '+IntToStr(VrstaProstora)+' AND '+
                          'TIP_PROSTOR_ID = '+IntToStr(TipProstora);}

  PZakupSob := false;
  if (PTipProstora<>0) AND (PPogodba<>0) AND ObdelajZakup_prm then begin
//    Params[0] := PTipProstora;
    Params[0] := PDatumOd;
    Params[1] := PDatumDo;
    Params[2] := PObrat;
    Params[3] := PPogodba;
    dmSQL.QueryPrm(KonvertSQL.Prevedi_SQL(
                   'select ZAKUP.PROSTOR_ID '+
                    ' from ZAKUP '+
                   ' where ZAKUP.STEVILO = 1 '+
                     ' and nvl(ZAKUP.PROSTOR_ID,0) <> 0 '+
//                     ' and ZAKUP.TIP_PROSTOR_ID = :Tip '+
                     ' and ZAKUP.DATUM_DO > :DatDo '+
                     ' and ZAKUP.DATUM_OD <= :DatOd '+
                     ' and ZAKUP.OBRAT_ID = :Obrat '+
                     ' and ZAKUP.POGODBA_ID = :Pog'), 'dbRecepc', Params);
    if (not dmSQL.Prazno) AND (dmSQL.SQL.FieldByName('PROSTOR_ID').AsInteger <> 0) then
      PZakupSob := true;
  end;

  CheckBox2.Visible := PZakupSob;
  CheckBox2.Checked := PZakupSob;

  PostaviPregled;

  if Multi then begin
    DBGrid1.Options := DBGrid1.Options + [dgMultiSelect] - [dgRowSelect];
    with DBGrid1, DBGrid1.datasource.dataset do begin
      if SelectedList.Count > 0 then
        SelectedList.clear;
    end;
  end
  else
    DBGrid1.Options := DBGrid1.Options - [dgMultiSelect] + [dgRowSelect];


  Result := ShowModal=mrOk;

  if Multi then begin
    with DBGrid1, DBGrid1.datasource.dataset do begin
      if Result then begin
        TipProstor := sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
        Prostor := sqlProstori.FieldByName('PROSTOR_ID').AsInteger;

        if SelectedList.Count = 0 then
          sqlProstori.Close
        else if SelectedList.Count = 1 then begin
          SelectedList.clear;
          sqlProstori.Close;
        end;
      end
      else begin
        if SelectedList.Count > 0 then
          SelectedList.clear;
        sqlProstori.Close;
      end;
    end;
  end
  else begin
    if Result then begin
      TipProstor := sqlProstori.FieldByName('TIP_PROSTOR_ID').AsInteger;
      Prostor := sqlProstori.FieldByName('PROSTOR_ID').AsInteger;
    end;
    sqlProstori.Close;
  end;

{ if Result then begin
    Prostor := sqlProstori.FieldByName('PROSTOR_ID').AsInteger;
  end;

  with DBGrid1, DBGrid1.datasource.dataset do begin
    if not Result then begin
      if Multi AND (SelectedList.Count > 0) then
        SelectedList.clear;
      sqlProstori.Close;
    end
    else if (not Multi) OR (SelectedList.Count = 0) then
      sqlProstori.Close;
  end; }

(*  with DBGrid1, DBGrid1.datasource.dataset do begin
      if SelectedList.Count > 0 then begin
        DisableControls;
        for i:= 0 to SelectedList.Count-1 do begin
          GotoBookmark(SelectedList.items[i]);
          Freebookmark(SelectedList.items[i]);
        end;
        EnableControls;
      end;
    end;
  end; *)

end;

procedure TfrmIzbiraProstora.PostaviPregled;
var
  P_TP : Integer;
begin
  sqlProstori.Close;

  if PVrstaProstora = 1 then begin
    sqlProstori.SQL.Text := sqlPosP_osn.SQL.Text;

    sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
    sqlProstori.paramByName('Tip').AsInteger:=PTipProstora;
    sqlProstori.Open;
  end

  else if (PTipProstora<>0) AND ObdelajZakup_prm AND PZakupSob AND CheckBox2.Checked then begin

    sqlProstori.SQL.Text := 'select TIP_PROSTOR_ID,PROSTOR_ID,TIP_PROSTORA,Z,R,Zasedeno, '+
                                   'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                   'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                   '0.0 as Zakupljena, 0.0 as Blokirana '+
                            'from ';

    sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn_zakup.SQL.Text;

    sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' where Zasedeno=0 '+
                                                     ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                     ' ORDER BY PROSTOR_ID';

    sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
    sqlProstori.paramByName('Pog').AsInteger:=PPogodba;
    sqlProstori.paramByName('Tip').AsInteger:=PTipProstora;
    sqlProstori.paramByName('DatOd').AsDateTime:=PDatumOd;
    sqlProstori.paramByName('DatDo').AsDateTime:=PDatumDo;
    sqlProstori.Open;
  end

  else if PTipProstora<>0 then begin

    if (not MsSql) AND ((TP_najem_prm<>0) OR ObdelajZakup_prm) then begin
      sqlProstori.SQL.Text := 'select I.TIP_PROSTOR_ID,I.PROSTOR_ID,TIP_PROSTOR.NAZIV as TIP_PROSTORA,'+
                                     'Z,R,Zasedeno, '+
                                     'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                     'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                     'Zakupljena, Blokirana '+
                              'from ';

      sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

      sqlProstori.SQL.Text := sqlProstori.SQL.Text +
          {', (select ZAKUP.PROSTOR_ID as Zakupljena '+
             'from ZAKUP,PROSTOR '+
             'where ZAKUP.OBRAT_ID=PROSTOR.OBRAT_ID '+
               ' and ZAKUP.PROSTOR_ID=PROSTOR.PROSTOR_ID '+
               ' and PROSTOR.VRSTA_PROSTORA=0 '+
               ' and PROSTOR.OBRACUN_SOBE=1 '+}
          ', (select ZAKUP.PROSTOR_ID as Zakupljena '+
             'from ZAKUP '+
             'where  ZAKUP.OBRAT_ID=:Obrat '+
               ' and (ZAKUP.TIP_PROSTOR_ID=:Tip OR 0=:Tip)'+
               ' and ZAKUP.STEVILO = 1 '+
               ' and nvl(ZAKUP.PROSTOR_ID,0) <> 0 '+
               ' and ZAKUP.DATUM_OD < :DatDo '+
               ' and ZAKUP.DATUM_DO > :DatOd) Zakup, '+
           ' (select BLOKIRANE_SOBE.PROSTOR_ID as Blokirana '+
             'from BLOKIRANE_SOBE '+
             'where BLOKIRANE_SOBE.OBRAT_ID=:Obrat '+
               ' and BLOKIRANE_SOBE.VRSTA_PROSTORA=0 '+
               ' and (BLOKIRANE_SOBE.TIP_PROSTOR_ID=:Tip OR 0=:Tip)'+
               ' and BLOKIRANE_SOBE.DATUM_ZAC < :DatDo '+
               ' and BLOKIRANE_SOBE.DATUM_KON > :DatOd '+
               ' and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date)+') OR '+
                      '(BLOKIRANE_SOBE.OBLIKA=1) ) ) Blok '+
           ', TIP_PROSTOR '+
             ' where PROSTOR_ID = Blokirana(+)'+
             '   and PROSTOR_ID = Zakupljena(+)'+
             '   and I.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
             '   and TIP_PROSTOR.VRSTA_PROSTORA = 0 ';

      if not CheckBox1.Checked then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR_ID'
      else if PZaseda = 'D' then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and KAPACITETA>Zasedeno and Zakupljena is null and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID'
      else
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 and Zakupljena is null and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID';
    end

    else if not MsSql then begin
      sqlProstori.SQL.Text := 'select I.TIP_PROSTOR_ID,I.PROSTOR_ID,TIP_PROSTOR.NAZIV as TIP_PROSTORA,'+
                                     'Z,R,Zasedeno, '+
                                     'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                     'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                     '0.0 as Zakupljena, Blokirana '+
                              'from ';

      sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

      sqlProstori.SQL.Text := sqlProstori.SQL.Text +
          ', (select BLOKIRANE_SOBE.PROSTOR_ID as Blokirana '+
             'from BLOKIRANE_SOBE '+
             'where BLOKIRANE_SOBE.OBRAT_ID=:Obrat '+
               ' and BLOKIRANE_SOBE.VRSTA_PROSTORA=0 '+
               ' and (BLOKIRANE_SOBE.TIP_PROSTOR_ID=:Tip OR 0=:Tip)'+
               ' and BLOKIRANE_SOBE.DATUM_ZAC < :DatDo '+
               ' and BLOKIRANE_SOBE.DATUM_KON > :DatOd '+
               ' and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date)+') OR '+
                      '(BLOKIRANE_SOBE.OBLIKA=1) ) ) Blok '+
          ', TIP_PROSTOR '+
         ' where PROSTOR_ID = Blokirana(+)'+
           ' and I.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
           ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 ';

      if not CheckBox1.Checked then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR_ID'
      else if PZaseda = 'D' then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and KAPACITETA>Zasedeno and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID'
      else
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID';
    end

    else begin
      sqlProstori.SQL.Text := 'select I.TIP_PROSTOR_ID,I.PROSTOR_ID,TIP_PROSTOR.NAZIV as TIP_PROSTORA,'+
                                     'Z,R,Zasedeno, '+
                                     'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
                                     'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
                                     '0.0 as Zakupljena, Blokirana '+
                              'from ';
//      sqlProstori.SQL.Text := 'select I.TIP_PROSTOR_ID,I.PROSTOR_ID,TIP_PROSTOR.NAZIV as TIP_PROSTORA,'+
//                                     'Z,R,Zasedeno, '+
//                                     'Z_M,Z_Z, P_M,P_Z, R_M,R_Z, '+
//                                     'Nadstropje,Opis_Lege,Oprema,Status_prostor,Dat_neuporab_od,Dat_neuporab_do,Status_N, '+
//                                     '0.0 as Zakupljena, 0.0 as Blokirana '+
//                              'from ';

      sqlProstori.SQL.Text := sqlProstori.SQL.Text + sqlP_osn.SQL.Text;

      sqlProstori.SQL.Text := sqlProstori.SQL.Text +
          ' inner join TIP_PROSTOR on I.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
          ' left outer join '+
          '(select BLOKIRANE_SOBE.PROSTOR_ID as Blokirana '+
             'from BLOKIRANE_SOBE '+
             'where BLOKIRANE_SOBE.OBRAT_ID=:Obrat '+
               ' and BLOKIRANE_SOBE.VRSTA_PROSTORA=0 '+
               ' and (BLOKIRANE_SOBE.TIP_PROSTOR_ID=:Tip OR 0=:Tip)'+
               ' and BLOKIRANE_SOBE.DATUM_ZAC < :DatDo '+
               ' and BLOKIRANE_SOBE.DATUM_KON > :DatOd '+
               ' and ( (BLOKIRANE_SOBE.OBLIKA=0 AND BLOKIRANE_SOBE.DATUM_ZAC >= '+FormatSQLDate(Date)+') OR '+
                      '(BLOKIRANE_SOBE.OBLIKA=1) ) ) Blok  on  I.PROSTOR_ID = Blok.Blokirana '+
         ' where TIP_PROSTOR.VRSTA_PROSTORA = 0 ';

//      sqlProstori.SQL.Text := sqlProstori.SQL.Text +
//          ', TIP_PROSTOR '+
//         ' where I.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
//           ' and TIP_PROSTOR.VRSTA_PROSTORA = 0 ';


      if not CheckBox1.Checked then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY I.PROSTOR_ID'
      else if PZaseda = 'D' then
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and KAPACITETA>Zasedeno and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID'
      else
        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 and Blokirana is null '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                       ' ORDER BY PROSTOR_ID';

//      if not CheckBox1.Checked then
//        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR_ID'
//      else if PZaseda = 'D' then
//        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and KAPACITETA>Zasedeno '+
//                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
//                                                       ' ORDER BY PROSTOR_ID'
//      else
//        sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and Zasedeno=0 '+
//                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
//                                                       ' ORDER BY PROSTOR_ID';
    end;


    if CheckBox3.Checked then
      P_TP := 0
    else
      P_TP := PTipProstora;

    {sqlProstori.SQL.Text := KonvertSQL.Prevedi_SQL(sqlProstori.SQL.Text);}
    sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
    sqlProstori.paramByName('Tip').AsInteger:=P_TP;
    sqlProstori.paramByName('DatOd').AsDateTime:=PDatumOd;
    sqlProstori.paramByName('DatDo').AsDateTime:=PDatumDo;
    sqlProstori.Open;
  end

  else begin
    sqlProstori.SQL.Text := sqlP_osn_vsi.SQL.Text;
    if not CheckBox1.Checked then
      sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR_ID'
    else
      sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' where Zasedeno=0 '+
                                                       ' and N_ZAPISOV = '+IntToStr(Trunc(PDatumDo-PDatumOd)) +
                                                     ' ORDER BY PROSTOR_ID';

    sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
    sqlProstori.paramByName('DatOd').AsDateTime:=PDatumOd;
    sqlProstori.paramByName('DatDo').AsDateTime:=PDatumDo;
    sqlProstori.Open;
  end;
end;


function TfrmIzbiraProstora.SeznamProstihSob(Obrat,VrstaProstora,TipProstora:Integer;
                                             DatumOd,DatumDo : TDateTime):Boolean;
begin
  PCalc := false;
  PObrat := Obrat;
  PVrstaProstora := VrstaProstora;
  PTipProstora := TipProstora;
  PDatumOd := DatumOd;
  PDatumDo := DatumDo;

  CheckBox1.Checked := true;

  PostaviPregled;

  Result := not (sqlProstori.EOF AND sqlProstori.BOF);
end;

procedure TfrmIzbiraProstora.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key=VK_ESCAPE then
    begin
      Close;
      Key := 0;
    end
  else if Key=VK_INSERT then
    begin
//      btnIzbiraClick(Sender);
      Key := 0;
    end
  else if Key=VK_DELETE then
    begin
//      btnBrisanjeClick(Sender);
      Key := 0;
    end
  else if Key=VK_RETURN then
    begin
//      if pnlEdit.Visible then  { navadna pick lista }
//        btnSpreminjanjeClick(Sender)
//      else
        ModalResult := mrOk;  { izbira }
      Key := 0;
    end;
end;

procedure TfrmIzbiraProstora.DBGrid1DblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmIzbiraProstora.FormShow(Sender: TObject);
begin
  edSearch.Text := '';
  ActiveControl := DBGrid1;
end;

procedure TfrmIzbiraProstora.edSearchChange(Sender: TObject);
begin
  if (Trim(edSearch.Text)='') OR (not sqlProstori.Active) then Exit;
  try
    sqlProstori.Locate('PROSTOR_ID',StrToIntDef(Trim(edSearch.Text),0),[]);
  except
  end;
end;

procedure TfrmIzbiraProstora.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #8 then { BS }
    begin
      if edSearch.Text<>'' then
        edSearch.Text := '';
      Key := #0;
    end
  else if (Length(edSearch.Text)<6) and (Key in ['0'..'9']) then
    begin
      edSearch.Text := edSearch.Text+Key;
      Key := #0;
    end;
end;

procedure TfrmIzbiraProstora.sqlProstoriCalcFields(DataSet: TDataSet);
var
  Stavek : string;
begin
  if not PCalc then Exit;

  {case sqlProstoriSTATUS_PROSTOR.AsInteger of
    0 : sqlProstoriStatus.AsString := 'Prosta';
    1 : sqlProstoriStatus.AsString := 'Zasedena';
    2 : sqlProstoriStatus.AsString := 'Neoèišèena';
    3 : sqlProstoriStatus.AsString := 'Neuporabna';
  end;}

  if sqlProstoriZ.AsInteger <> 0 then begin
    if (sqlProstoriZ_M.AsInteger<>999) AND (sqlProstoriZ_Z.AsInteger<>999) then begin
      sqlProstoriStatus.AsString := 'Zasedeno ' +
                                    IntToStr(sqlProstoriZ_M.AsInteger+sqlProstoriZ_Z.AsInteger);
      if sqlProstoriZ_M.AsInteger<>0 then
        sqlProstoriStatus.AsString := sqlProstoriStatus.AsString + 'M';
      if sqlProstoriZ_Z.AsInteger<>0 then
        sqlProstoriStatus.AsString := sqlProstoriStatus.AsString + 'Ž';
    end
    else
      sqlProstoriStatus.AsString := 'ZASEDENA';
  end
  else if (PDatumOd <= Date+1) AND (sqlProstoriSTATUS_PROSTOR.AsInteger = 1) then
    sqlProstoriStatus.AsString := 'v odhodu'
  else if (PDatumOd <= Date+1) AND (sqlProstoriSTATUS_PROSTOR.AsInteger = 2) then
    sqlProstoriStatus.AsString := 'neoèišèena';

  if sqlProstoriR.AsInteger <> 0 then begin
    if (sqlProstoriP_M.AsInteger<>999) AND (sqlProstoriP_Z.AsInteger<>999) AND
       (sqlProstoriR_M.AsInteger<>999) AND (sqlProstoriR_Z.AsInteger<>999) AND
       ( not ((sqlProstoriP_M.AsInteger=0) AND (sqlProstoriP_Z.AsInteger=0) AND
              (sqlProstoriR_M.AsInteger=0) AND (sqlProstoriR_Z.AsInteger=0)) ) then begin
      sqlProstoriStatusR.AsString := 'Rezervirano ' +
                                     IntToStr(sqlProstoriP_M.AsInteger+sqlProstoriP_Z.AsInteger+
                                              sqlProstoriR_M.AsInteger+sqlProstoriR_Z.AsInteger);
      if (sqlProstoriP_M.AsInteger<>0) OR (sqlProstoriR_M.AsInteger<>0) then
        sqlProstoriStatusR.AsString := sqlProstoriStatusR.AsString + 'M';
      if (sqlProstoriP_Z.AsInteger<>0) OR (sqlProstoriR_Z.AsInteger<>0) then
        sqlProstoriStatusR.AsString := sqlProstoriStatusR.AsString + 'Ž';
    end
    else
      sqlProstoriStatusR.AsString := 'REZERVIRANA';

  end;

  if (sqlProstoriStatusR.AsString = '') AND (sqlProstoriZAKUPLJENA.AsInteger <> 0) then
    sqlProstoriStatusR.AsString := 'ZAKUPLJENA'
  else if (sqlProstoriStatusR.AsString = '') AND (sqlProstoriBLOKIRANA.AsInteger <> 0) then
    sqlProstoriStatusR.AsString := 'BLOKIRANA';

  if sqlProstoriSTATUS_PROSTOR.AsInteger = 3 then begin
    sqlProstoriStatus.AsString := 'NEUPORABNA';
    sqlProstoriProstaOd.AsDateTime := sqlProstoriDAT_NEUPORAB_DO.AsDateTime;
  end
  else if sqlProstoriZASEDENO.AsInteger = 0 then begin
    try
      if MsSql then
        Stavek := 'SELECT MIN(D1) as D1, MAX(D2) as D2 from ( '+
                  ' SELECT ISNULL(Max(DATUM)+1,'+FormatSQLDate(Date)+') as D1, CONVERT(DATETIME,null,104) as D2 '+
                  ' FROM INVERTI '+
                  ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                    ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(PTipProstora) +
                    ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                    ' AND INVERTI.DATUM < '+FormatSQLDate(PDatumOd) +
                    ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 '+
                  ' union all ' +
                  ' SELECT CONVERT(DATETIME,null,104) as D1, ISNULL(Min(DATUM),'+FormatSQLDate(PDatumOd)+') as D2 '+
                  ' FROM INVERTI '+
                  ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                    ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(PTipProstora) +
                    ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                    ' AND INVERTI.DATUM >= '+FormatSQLDate(PDatumDo) +
                    ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 ) I '
      else
        Stavek := 'SELECT MIN(D1) as D1, MAX(D2) as D2 from ( '+
                  ' SELECT NVL(Max(DATUM)+1,'+FormatSQLDate(Date)+') as D1, To_date(null) as D2 '+
                  ' FROM INVERTI '+
                  ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                    ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(PTipProstora) +
                    ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                    ' AND INVERTI.DATUM < '+FormatSQLDate(PDatumOd) +
                    ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 '+
                  ' union all ' +
                  ' SELECT To_date(null) as D1, NVL(Min(DATUM),'+FormatSQLDate(PDatumOd)+') as D2 '+
                  ' FROM INVERTI '+
                  ' WHERE INVERTI.OBRAT_ID = '+IntToStr(PObrat) +
                    ' AND INVERTI.TIP_PROSTOR_ID = '+IntToStr(PTipProstora) +
                    ' AND INVERTI.PROSTOR_ID = '+IntToStr(sqlProstoriPROSTOR_ID.AsInteger) +
                    ' AND INVERTI.DATUM >= '+FormatSQLDate(PDatumDo) +
                    ' AND (INVERTI.ZASEDENO+INVERTI.REZERVIRANO+INVERTI.POTRJENO) <> 0 ) ';

      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');
//      dmSQL.Query(KonvertSQL.Prevedi_SQL(Stavek),'dbRecepc');

      if not dmSQL.Prazno then begin
        if dmSQL.SQL.FieldByName('D1').AsDateTime >= Date then
          sqlProstoriProstaOd.AsDateTime := dmSQL.SQL.FieldByName('D1').AsDateTime
        else
          sqlProstoriProstaOd.AsDateTime := Date;

        if dmSQL.SQL.FieldByName('D2').AsDateTime <> PDatumOd then
          sqlProstoriProstaDo.AsDateTime := dmSQL.SQL.FieldByName('D2').AsDateTime;
      end;
    except
    end;
  end;

  if (sqlProstoriSTATUS_N.AsInteger = 3) AND (sqlProstoriSTATUS_PROSTOR.AsInteger <> 3) then begin
    if (sqlProstoriProstaDo.AsDateTime=0) OR (sqlProstoriProstaDo.AsDateTime > sqlProstoriDAT_NEUPORAB_OD.AsDateTime) then
          sqlProstoriProstaDo.AsDateTime := sqlProstoriDAT_NEUPORAB_OD.AsDateTime;
  end;
end;

procedure TfrmIzbiraProstora.CheckBox1Click(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmIzbiraProstora.DBGrid1CalcCellColors(Sender: TObject;
  Field: TField; State: TGridDrawState; Highlight: Boolean; AFont: TFont;
  ABrush: TBrush);
begin
  if (sqlProstoriProstaOd.AsDateTime = PDatumOd) AND
     (sqlProstoriProstaDo.AsDateTime = PDatumDo)  then begin
    if not Highlight then
      AFont.Color := clGreen;

    AFont.Style := [fsBold,fsUnderline];
  end;
end;

end.
