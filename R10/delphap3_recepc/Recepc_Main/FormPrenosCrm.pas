unit FormPrenosCrm;

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, ComCtrls, StdCtrls, Buttons, ExtCtrls, Mask, MipsComp, Db,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmPrenosCRM = class(TForm)
    pnlButtons: TPanel;
    btnCancel: TBitBtn;
    StatusBar1: TStatusBar;
    BitBtn1: TBitBtn;
    Panel1: TPanel;
    Label1: TLabel;
    Edit1: TEdit;
    Label2: TLabel;
    Edit2: TEdit;
    Label3: TLabel;
    Edit3: TEdit;
    Label4: TLabel;
    Panel2: TPanel;
    Edit4: TEdit;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Edit5: TEdit;
    Label8: TLabel;
    Edit6: TEdit;
    Label9: TLabel;
    Edit7: TEdit;
    Label10: TLabel;
    Edit8: TEdit;
    Panel3: TPanel;
    Label11: TLabel;
    edZnesek: TMaskEdit;
    tocke: TFDStoredProc;
    Panel4: TPanel;
    Label12: TLabel;
    edOdbitek: TMaskEdit;
    procedure edZnesekExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
    ID_operacija : integer;
    st_g1,st_g2 : double;
    drzava:integer;
    Naziv1,Naziv2,naslov,kraj,rojen,opomba,spol:string;
    Nivo1,Nivo2, Tekst : string;
    Stanje1,Stanje2 : double;
    MejniZnesek,Znesek : Double;
    function PrenosOK : boolean;
  public
    { Public declarations }
    procedure PrenosTockMedGosti(ID : integer);
  end;

var
  frmPrenosCRM: TfrmPrenosCRM;

implementation

uses
  UnitListeREC, UnitPrevod, Global_params, Globals, DataKronologija, AppGlob, 
  FormOpombeCrmGost, FormQR_CrmIzjava;

{$R *.DFM}

function TfrmPrenosCRM.PrenosOK : boolean;
var
  Sedaj : TDateTime;
  TekstOp : string;
begin
  Result := false;

  Sedaj := Now;

  if PrenosCRM_S_id_prm <> 0 then
    try

      tocke.ParamByName('CRMID').Value := Trunc(st_g1);
      tocke.ParamByName('ZNESEK').AsFloat := -Znesek;
      tocke.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
      tocke.ParamByName('PODROCJE').Value := 1;
      tocke.ParamByName('RACUN_ID').Value := -100;
      tocke.ParamByName('DATUM_RACUNA').AsDatetime := Sedaj;
      tocke.ParamByName('STORITEV_ID').Value := PrenosCRM_S_id_prm;
      tocke.ParamByName('VRSTA_STORITVE').Value := 5;
      tocke.ParamByName('RACUN_ZAP').Value := 0;
      tocke.ParamByName('SIMULACIJA').Value:=0;
      tocke.ExecProc;

      if (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0) then begin
        tocke.ParamByName('ZNESEK').AsFloat := -PrenosCRM_odbitek_prm;
        tocke.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
        tocke.ParamByName('PODROCJE').Value := 1;
        tocke.ParamByName('RACUN_ID').Value := -100;
        tocke.ParamByName('DATUM_RACUNA').AsDatetime := Sedaj;
        tocke.ParamByName('STORITEV_ID').Value := PrenosCRM_odbitek_id_prm;
        tocke.ParamByName('VRSTA_STORITVE').Value := 5;
        tocke.ParamByName('RACUN_ZAP').Value := 0;
        tocke.ParamByName('SIMULACIJA').Value:=0;
        tocke.ExecProc;
      end;

      tocke.ParamByName('CRMID').Value := Trunc(st_g2);
      tocke.ParamByName('ZNESEK').AsFloat := Znesek;
      tocke.ParamByName('STR_MESTO_ID').Value := Globals.TekociObrat;
      tocke.ParamByName('PODROCJE').Value := 1;
      tocke.ParamByName('RACUN_ID').Value := -100;
      tocke.ParamByName('DATUM_RACUNA').AsDatetime := Sedaj;
      tocke.ParamByName('STORITEV_ID').Value := PrenosCRM_S_id_prm;
      tocke.ParamByName('VRSTA_STORITVE').Value := 5;
      tocke.ParamByName('RACUN_ZAP').Value := 0;
      tocke.ParamByName('SIMULACIJA').Value:=0;
      tocke.ExecProc;

      if (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0) then begin
        TekstOp := 'Operacija ''PRENOS KAPLJIC IZVEN DRUŽINE'': '+
                   ' Gost: '+ Naziv1 + '  (št. kartice: '+FloatToStr(st_g1)+') - '+
                 'na gosta:'+ Naziv2 + '  (št. kartice: '+FloatToStr(st_g2)+' - '+
                ' vrednost '+ FormatFloat('###,###,##0.00',Znesek) +
                 ' odbitek '+ FormatFloat('###,###,##0.00',PrenosCRM_odbitek_prm);
      end
      else
        TekstOp := 'Operacija ''PRENOS KAPLJIC'': '+
                   ' Gost: '+ Naziv1 + '  (št. kartice: '+FloatToStr(st_g1)+') - '+
                 'na gosta:'+ Naziv2 + '  (št. kartice: '+FloatToStr(st_g2)+' - '+
                ' vrednost '+ FormatFloat('###,###,##0.00',Znesek);


      try
        if frmOpombeCRMGost = nil then begin
           frmOpombeCRMGost:=TfrmOpombeCRMGost.create(self);
           Prevedi_formo(11, frmOpombeCRMGost);
        end;

        frmOpombeCRMGost.VpisiOpombeCRMGosta(st_g1, TekstOp);
        frmOpombeCRMGost.VpisiOpombeCRMGosta(st_g2, TekstOp);
      finally
        frmOpombeCRMGost.Free;
        frmOpombeCRMGost:=Nil;
      end;

      if (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0) then
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'Prenos kapljic izven družine -PZ G:'+FloatToStr(st_g1)+' -'+Naziv1 +
                                                                                   ' -  na gosta -PZ G:'+FloatToStr(st_g2)+' -'+Naziv2 +
                                                                                   ' vrednost '+FormatFloat('###,###,##0.00',Znesek) +
                                                                                   ' odbitek '+ FormatFloat('###,###,##0.00',PrenosCRM_odbitek_prm))
      else
        dmKronologija.VpisiKronologijo(Globals.TekociObrat,AppGlob.Uporabnik,now,'Prenos kapljic -PZ G:'+FloatToStr(st_g1)+' -'+Naziv1 +
                                                                                   ' -  na gosta -PZ G:'+FloatToStr(st_g2)+' -'+Naziv2 +
                                                                                   ' vrednost '+FormatFloat('###,###,##0.00',Znesek));
      Result := true;

    except
      on E:exception do
        Showmessage('NAPAKA CRM:' + E.message);
    end;
end;

procedure TfrmPrenosCRM.PrenosTockMedGosti(ID : integer);
begin
  ID_operacija := ID;

  Panel4.Visible := (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0);

  if ListaCRM_Gostov(st_g1,Naziv1,naslov,kraj,rojen,opomba,drzava,spol) then begin

    if JeCRM_Gost(st_g1, Nivo1, Stanje1) AND (Stanje1 > 0) then begin

      if ListaCRM_Gostov(st_g2,Naziv2,naslov,kraj,rojen,opomba,drzava,spol) then begin

        if JeCRM_Gost(st_g2, Nivo2, Stanje2) then begin

          Edit1.Text := Naziv1;
          Edit2.Text := FloatToStr(st_g1);
          Edit3.Text := Nivo1;
          Edit4.Text := FormatFloat('##,###,##0.00', Stanje1);

          Edit5.Text := Naziv2;
          Edit6.Text := FloatToStr(st_g2);
          Edit7.Text := Nivo2;
          Edit8.Text := FormatFloat('##,###,##0.00', Stanje2);

          if (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0) then begin

            Znesek := Stanje1 - PrenosCRM_odbitek_prm;
            MejniZnesek := Stanje1 - PrenosCRM_odbitek_prm;

            edOdbitek.Text := FormatFloat('###,###,##0.00',PrenosCRM_odbitek_prm);

          end
          else begin
            Znesek := Stanje1;
            MejniZnesek := Stanje1;
          end;

          edZnesek.Text := FormatFloat('###,###,##0.00',Znesek);

          ActiveControl := edZnesek;

          if ShowModal = mrOK then begin


            try
              if frmCrmIzjava = nil then begin
                 frmCrmIzjava:=TfrmCrmIzjava.create(self);
              end;

              if (ID_operacija=1) AND (PrenosCRM_odbitek_prm<>0) then
                frmCrmIzjava.TiskajIzjavo(5, JS_Gosta(st_g1), VarArrayOf([Naziv1,st_g1,date,Znesek,Naziv2,PrenosCRM_odbitek_prm]))
              else
                frmCrmIzjava.TiskajIzjavo(4, JS_Gosta(st_g1), VarArrayOf([Naziv1,st_g1,date,Znesek,Naziv2]));

            finally
              frmCrmIzjava.Free;
              frmCrmIzjava:=Nil;
            end;

            Application.ProcessMessages;

            if MessageDlg('Potrdi prenos kapljic med gosti v vrednosti: '+FormatFloat('##,###,##0.00', Znesek)+'     ',mtConfirmation,[mbYes,mbNo],0)=mrYes then begin

              if PrenosOK then
                MessageDlg('Postopek je zakljuèen!',mtInformation,[mbOk],0)
              else
                MessageDlg('NAPAKA v postopeku!',mtError,[mbOk],0);

            end;
          end;


        end
        else
          MessageDlg('NAPAKA v postopeku!',mtError,[mbOk],0);
      end;
    end
    else
      MessageDlg('NAPAKA - '+PrevedenTekst('stanje kapljic: ')+FormatFloat('##,###,##0.00', Stanje1)+ ' je prenizka vrednost!',mtError,[mbOk],0);
  end;
end;

function BrisiZnakeIzNiza(Niz : string) : string;
var
  I : integer;
begin
  repeat
    I := Pos('.',Niz);
    if I>0 then
      System.Delete(Niz,I,1);
  until I=0;

  Result := Niz;
end;

procedure TfrmPrenosCRM.edZnesekExit(Sender: TObject);
begin
  try
    Znesek := StrToFloat(BrisiZnakeIzNiza(edZnesek.Text));
    edZnesek.Text := FormatFloat('###,###,##0.00',Znesek);

    if (Znesek = 0) OR (Znesek > MejniZnesek) then begin
      edZnesek.Text := FormatFloat('###,###,##0.00',MejniZnesek);
      Znesek := MejniZnesek;
      ActiveControl := edZnesek;
    end;

  except
    edZnesek.Text := FormatFloat('###,###,##0.00',MejniZnesek);
    Znesek := MejniZnesek;
    ActiveControl := edZnesek;
    MessageDlg('Vnešeni niz znakov ni pravilna vrednost!',mtError,[mbOk],0);
  end;
end;

procedure TfrmPrenosCRM.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #13 then begin                        { if it's an enter key }
    Key := #0;                                   { eat enter key }
    Perform(WM_NEXTDLGCTL, 0, 0);                { move to next control }
  end;
end;

end.
