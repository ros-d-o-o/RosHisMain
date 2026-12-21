unit FormStatSobe;
{ FUJ }

interface

uses
  Windows, Variants, Messages, SysUtils, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, DBGrids, StdCtrls, Buttons, ExtCtrls, ComCtrls, DB, 
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, 
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, 
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmStatSobe = class(TForm)
    StatusBar1: TStatusBar;
    Panel1: TPanel;
    BitBtn1: TBitBtn;
    btnCancel: TBitBtn;
    grdProstori: TDBGrid;
    Panel2: TPanel;
    sqlProstori: TFDQuery;
    dsProstori: TDataSource;
    sqlProstoriPROSTOR_ID: TFloatField;
    sqlProstoriNAZIV: TStringField;
    sqlProstoriNADSTROPJE: TFloatField;
    sqlProstoriRAJON: TStringField;
    sqlProstoriOPIS_LEGE: TStringField;
    sqlProstoriOPREMA: TStringField;
    Label3: TLabel;
    Panel3: TPanel;
    edSearch: TEdit;
    rgRazvrsti: TRadioGroup;
    Label1: TLabel;
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure grdProstoriDblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edSearchChange(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure CheckBox1Click(Sender: TObject);
    procedure grdProstoriDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure rgRazvrstiExit(Sender: TObject);
  private
    { Private declarations }
    PObrat,PVrsta:Integer;
    procedure PostaviPregled;
    procedure PostaviOznaceneSobe;
  public
    { Public declarations }
    procedure OcistiVseSobe(Obrat,Vrsta : integer);
  end;

var
  frmStatSobe: TfrmStatSobe;

implementation

uses
  Global_params, DataSQL, UnitPrevod, UnitKonvertSQL, DataKronologija, Appglob, FormStylesRcp;


{$R *.DFM}

procedure TfrmStatSobe.PostaviOznaceneSobe;
var
  Tekst,SeznamSob : string;
  I : integer;
begin
   with grdProstori, grdProstori.datasource.dataset do begin
     if SelectedRows.Count > 0 then begin

       SeznamSob := '';
       for I:= 0 to SelectedRows.Count-1 do begin
         GotoBookmark(TBookmark(SelectedRows.items[i]));

         if I>0 then
           SeznamSob := SeznamSob + ',';

         SeznamSob := SeznamSob + IntToStr(sqlProstoriPROSTOR_ID.AsInteger);

       end;

       if Prevedi_prm then
         Tekst := 'Potvrdi promjenu statusa ODABRANIH soba : NEÈISTE --> SLOBODNE !'
       else
         Tekst := 'Potrdi spremembo statusa OZNAÈENIH sob : NEOÈIŠÈENE --> PROSTE !';

       if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
         if Zasedena_StatusSobe_prm then
           dmsql.exec(KonvertSQL.Prevedi_SQL(
                      'update PROSTOR set STATUS_PROSTOR = decode(PROSTOR.STATUS_PROSTOR,1,PROSTOR.STATUS_PROSTOR,0) '+
                                       ' ,STATUS_Z = decode(PROSTOR.STATUS_PROSTOR,1,PROSTOR.STATUS_PROSTOR,0) '+
                       'where ((PROSTOR.STATUS_PROSTOR=2) OR '+
                              '(PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.STATUS_Z<>PROSTOR.STATUS_PROSTOR)) '+
                       '  and OBRAT_ID='+IntToStr(PObrat) +
                       '  and PROSTOR_ID in ('+SeznamSob+')'), 'dbRecepc')
         else
           dmsql.exec('update PROSTOR set STATUS_PROSTOR=0, STATUS_Z=0 where STATUS_PROSTOR=2 '+
                       '  and OBRAT_ID='+IntToStr(PObrat) +
                       '  and PROSTOR_ID in ('+SeznamSob+')', 'dbRecepc');

        dmKronologija.VpisiKronologijo(PObrat,AppGlob.Uporabnik,Now,
                           'SPREMEMBA STATUS SOB --> PROSTA' +
                           ' - Sobe:' + SeznamSob);

       end;
     end
     else begin

       if Prevedi_prm then
         Tekst := 'Potvrdi promjenu statusa SVIH soba : NEÈISTE --> SLOBODNE !'
       else
         Tekst := 'Potrdi spremembo statusa VSEH sob : NEOÈIŠÈENE --> PROSTE !';

       if MessageDlg(PrevedenTekst(Tekst),mtConfirmation,[mbYes,mbNo],0)=mrYes then begin
         if Zasedena_StatusSobe_prm then
           dmsql.exec(KonvertSQL.Prevedi_SQL(
                      'update PROSTOR set STATUS_PROSTOR = decode(PROSTOR.STATUS_PROSTOR,1,PROSTOR.STATUS_PROSTOR,0) '+
                                       ' ,STATUS_Z = decode(PROSTOR.STATUS_PROSTOR,1,PROSTOR.STATUS_PROSTOR,0) '+
                       'where ((PROSTOR.STATUS_PROSTOR=2) OR '+
                              '(PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.STATUS_Z<>PROSTOR.STATUS_PROSTOR)) '+
                        ' and PROSTOR.VRSTA_PROSTORA <= '+IntToStr(PVrsta) +
                        ' and OBRAT_ID='+IntToStr(PObrat)), 'dbRecepc')
         else
           dmsql.exec('update PROSTOR set STATUS_PROSTOR=0, STATUS_Z=0 where STATUS_PROSTOR=2 '+
                       ' and PROSTOR.VRSTA_PROSTORA <= '+IntToStr(PVrsta) +
                       ' and OBRAT_ID='+IntToStr(PObrat), 'dbRecepc');

        dmKronologija.VpisiKronologijo(PObrat,AppGlob.Uporabnik,Now,
                           'SPREMEMBA STATUS VSEH SOB --> PROSTA');

       end;
     end;
   end;
end;

procedure TfrmStatSobe.OcistiVseSobe(Obrat,Vrsta : integer);
begin
  PObrat := Obrat;
  PVrsta := Vrsta;

  rgRazvrsti.ItemIndex := 0;
  Label1.Caption := 'Sprememba statusa VSEM sobam';

  PostaviPregled;

  if ShowModal=mrOk then
    PostaviOznaceneSobe;

  sqlProstori.Close;
end;

procedure TfrmStatSobe.PostaviPregled;
begin
  sqlProstori.Close;

  sqlProstori.SQL.Text := 'select PROSTOR.PROSTOR_ID, TIP_PROSTOR.NAZIV, PROSTOR.NADSTROPJE, '+
                                 'PROSTOR.RAJON, PROSTOR.OPIS_LEGE, PROSTOR.OPREMA '+
                          'from PROSTOR, TIP_PROSTOR '+
                          'where PROSTOR.VRSTA_PROSTORA = TIP_PROSTOR.VRSTA_PROSTORA '+
                           ' and PROSTOR.TIP_PROSTOR_ID = TIP_PROSTOR.TIP_PROSTOR_ID '+
                           ' and PROSTOR.VRSTA_PROSTORA <= :Vrsta '+
                           ' and PROSTOR.OBRAT_ID = :Obrat ';
  if Zasedena_StatusSobe_prm then
    sqlProstori.SQL.Text := sqlProstori.SQL.Text + 'and ((PROSTOR.STATUS_PROSTOR=2) OR '+
                                                        '(PROSTOR.STATUS_PROSTOR=1 AND PROSTOR.STATUS_Z<>PROSTOR.STATUS_PROSTOR)) '
  else
    sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' and PROSTOR.STATUS_PROSTOR=2 ';


  if rgRazvrsti.ItemIndex = 1 then
    sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR.NADSTROPJE, PROSTOR.PROSTOR_ID'
  else if rgRazvrsti.ItemIndex = 2 then
    sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR.RAJON, PROSTOR.PROSTOR_ID'
  else
    sqlProstori.SQL.Text := sqlProstori.SQL.Text + ' ORDER BY PROSTOR.PROSTOR_ID';

  sqlProstori.paramByName('Obrat').AsInteger:=PObrat;
  sqlProstori.paramByName('Vrsta').AsInteger:=PVrsta;
  sqlProstori.Open;
end;


procedure TfrmStatSobe.FormKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmStatSobe.grdProstoriDblClick(Sender: TObject);
begin
  ModalResult := mrOk;
end;

procedure TfrmStatSobe.FormShow(Sender: TObject);
begin
  edSearch.Text := '';
  ActiveControl := grdProstori;
end;

procedure TfrmStatSobe.edSearchChange(Sender: TObject);
begin
  if Trim(edSearch.Text)='' then Exit;
  sqlProstori.Locate('PROSTOR_ID',StrToIntDef(Trim(edSearch.Text),0),[]);
end;

procedure TfrmStatSobe.FormKeyPress(Sender: TObject; var Key: Char);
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

procedure TfrmStatSobe.CheckBox1Click(Sender: TObject);
begin
  PostaviPregled;
end;

procedure TfrmStatSobe.grdProstoriDrawColumnCell(Sender: TObject;
  const Rect: TRect; DataCol: Integer; Column: TColumn;
  State: TGridDrawState);
begin
  with grdProstori, grdProstori.datasource.dataset do begin
    if SelectedRows.Count > 0 then
      Label1.Caption := 'Sprememba statusa OZNAÈENIM sobam'
    else
      Label1.Caption := 'Sprememba statusa VSEM sobam';
  end;
end;

procedure TfrmStatSobe.rgRazvrstiExit(Sender: TObject);
begin
  PostaviPregled;
end;

end.
