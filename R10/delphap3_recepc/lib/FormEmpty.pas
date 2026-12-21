unit FormEmpty;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, ComCtrls, ActnList, ImgList, DB;

type
  TFormStatusProc = procedure(const Spor:string);
  TfrmEmpty = class(TForm)
    StatusBar: TStatusBar;
    pnlButtons: TPanel;
    btnOk: TButton;
    btnCancel: TButton;
    procedure btnOkClick(Sender: TObject);virtual;
    procedure btnCancelClick(Sender: TObject);virtual;
  private
    { Private declarations }
  protected
    { spremenljivke za manipulacijo dimenzij okna }
    FCurrWidth : Integer;  { tekoca sirina okna - pred Resize }

    { avtomatsko sproscanje ob zapiranju }
    FNacinUnicenja : Integer; { na kasen nacin se unici, ce je kreiran dinamicno }
    FCreator     : Pointer;   { kazalec na spremenljivko, ki nosi formo }
    FFreeOnClose : Boolean;   { ali se naj ob zapiranju forma unici }

    { stanje prikaza }
    FShowingModal : Boolean;  { ali je bil forma poklicana s show modal }

    { za ugotavljanje ali se je kaj spremenilo }
    FModified : Boolean;



    procedure DoCreate;override;
    procedure DoDestroy;override;
    procedure KeyPress(var Key: Char);override;
    procedure DoClose(var Action: TCloseAction);override;
    procedure Resize;override;
    procedure DoShow;override;

    { Inicializacija vecjezicnosti }
    procedure InitMultiLanguage;virtual;

    { shranjevanje konfiguracije forme }
    function  FormModified:Boolean;virtual;
    procedure SaveConfiguration;virtual;
    procedure LoadConfiguration;virtual;
  public
    { Public declarations }
    mojmemo:Tmemo;
    procedure ReallignControlRight(Control:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (desni rob) }
    procedure ReallignControlCenter(Control:TControl);
    { poazurira polozaj gumba glede na spremembe dimenzije okna (centrirano) }

    function Show:Integer;virtual;
    function ShowModal:Integer;override;

    procedure KreirajPoljavDlg(DS:TDataSet;
          ZacetniTop:Integer=12;ZacetniLeft:Integer=12;DodatniH: Integer=75);

    { avtomatsko sproscanje ob zapiranju }
    property NacinUnicenja : Integer read FNacinUnicenja write FNacinUnicenja; { na kasen nacin se unici, ce je kreiran dinamicno }
    { kazalec na spremenljivko, ki nosi formo }
    property Creator : Pointer read FCreator write FCreator;
    { ali se naj ob zapiranju forma unici }
    property FreeOnClose : Boolean read FFreeOnClose write FFreeOnClose;
  end;

procedure ProcessFormKeyPress(Sender: TObject;var Key: Char);

var
  FormStatus : TFormStatusProc;

implementation
uses
  AppGlob, DBCtrls, DBGrids , AppConsts, FormStylesRcp;

{$R *.DFM}

procedure ProcessFormKeyPress(Sender: TObject;var Key: Char);
begin
  if Key = #10 then
    begin
      Key := #0;
      exit;
    end
  else if Key <> #13 then
    Exit;                           { if isnt's an enter key }
  with Sender as TForm do
    if (ActiveControl is TDBLookupComboBox) and TDBLookupComboBox(ActiveControl).ListVisible then
      { nic }
//    else if (ActiveControl is TComboBox) and TComboBox(ActiveControl).ListVisible then
//      { nic }
    else if (ActiveControl is TDBMemo) then
      { nic }
    else if (ActiveControl is TMemo) then
      { nic }
    else if (ActiveControl is TDBGrid) then      { if it is a TDBGrid }
      begin
        with TDBGrid(ActiveControl) do
          if selectedindex < (fieldcount -1) then  { increment the field }
            selectedindex := selectedindex +1
          else
            selectedindex := 0;
      end
    else { if not on a TDBGrid or TDBMemo }
      begin
        Key := #0;                                 { eat enter key }
        try
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
        except
        end;
      end;
end;

procedure TfrmEmpty.DoCreate;
begin
  FCurrWidth := Width;
  InitMultilanguage;
  LoadConfiguration;
  FNacinUnicenja := PrivzetiNacinUnicenja;
  if not JeSLO then { preimenujemo Napise }
    begin
      btnOK.Caption := SGumbOK;
      btnCancel.Caption := SGumbCancel;
    end;
//  Application.ProcessMessages;
  inherited;
end;

procedure TfrmEmpty.DoDestroy;
type
  PPointer = ^Pointer;
begin
  inherited;
  UnBindMultiLanguage(Self);
  if FormModified then
    SaveConfiguration;
  if FCreator<>nil then { obstaja kreator }
    PPointer(FCreator)^ := nil;
end;

procedure TfrmEmpty.DoClose(var Action: TCloseAction);
begin
  if FFreeOnClose then
    Action := caFree;
  inherited;
end;

procedure TfrmEmpty.KeyPress(var Key: Char);
begin
  inherited;
  if Key<>#0 then
    ProcessFormKeyPress(Self,Key);
end;

procedure TfrmEmpty.Resize;
begin
  FModified := True; { ??? }
  ReallignControlCenter(btnOk);
  ReallignControlCenter(btnCancel);
  inherited;
  FCurrWidth := Width;
end;

function TfrmEmpty.Show:Integer;
begin
  FShowingModal := False;
  inherited Show;
  Result := ModalResult;
end;

function TfrmEmpty.ShowModal:Integer;
begin
  FShowingModal := True;
  Result := inherited ShowModal;
end;

procedure TfrmEmpty.ReallignControlRight(Control:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona glede na desni rob }
begin
  Control.Left := Control.Left + (Width-FCurrWidth);  { popravimo levi rob }
end;

procedure TfrmEmpty.ReallignControlCenter(Control:TControl);
{ Poravnava levega roba ob redimenzioniranju zaslona centrirano }
begin
  Control.Left := Control.Left + (Width-FCurrWidth) div 2;  { popravimo levi rob }
end;

procedure TfrmEmpty.btnOkClick(Sender: TObject);
begin
  ModalResult := mrOk;
  if not FShowingModal then
    Close;
end;

procedure TfrmEmpty.btnCancelClick(Sender: TObject);
begin
  ModalResult := mrCancel;
  if not FShowingModal then
    Close;
end;

procedure TfrmEmpty.InitMultiLanguage;
{ Inicializacija vecjezicnosti }
begin
  BindMultiLanguage(Self);
end;

function TfrmEmpty.FormModified:Boolean;
begin
  Result := False;
end;

procedure TfrmEmpty.SaveConfiguration;
begin
end;

procedure TfrmEmpty.LoadConfiguration;
begin
end;

procedure TfrmEmpty.KreirajPoljavDlg(DS:TDataSet;
      ZacetniTop:Integer=12;ZacetniLeft:Integer=12;DodatniH: Integer=75);
var
  Razmik : Integer;
  MaxLW,MaxW,LW,W,H,T,L,TextW,TextH : Integer;

procedure DodajPoljeZLabelo(T,L,W,H,Razmik:Integer;Field:TField);
var
  DBE : TWinControl;
  Lab : TLabel;
begin
  Lab := TLabel.Create(Self);
  Lab.Caption := Field.DisplayName;
  Lab.Top := T+4;
  Lab.Left := L;
  Lab.Parent := Self;
  if Field.FieldKind=fkLookup then
    begin
      DBE := TDBLookupComboBox.Create(Self);
      TDBLookupComboBox(DBE).DataField := Field.FieldName;
      Inc(W,H); { razširimo polje za gumb (poveèamo za višino) }
    end
  else if Field.DataType=ftMemo then
    begin
      DBE := TDBMemo.Create(Self);
      TDBMemo(DBE).DataField := Field.FieldName;
    end
  else if Field.DataType=ftGraphic then
    begin
      DBE := TDBImage.Create(Self);
      TDBImage(DBE).DataField := Field.FieldName;
    end
  else
    begin
      DBE := TDBEdit.Create(Self);
      TDBEdit(DBE).DataField := Field.FieldName;
    end;
  DBE.Width := W+3;
  DBE.Height := H;
  DBE.Top := T;
  DBE.Left := L+Razmik;
  DBE.Parent := Self;
end;

var
  I : Integer;
begin
  TextW := Canvas.TextWidth('0');
  TextH := Canvas.TextHeight('0');
  { DodatniH izraèunamo glede na vrsto forme }
  { ... }
  MaxLW := 0;
  MaxW  := 0;
  { doloèimo maksimalne širine }
  for I:=0 to DS.Fields.Count-1 do
    begin
      with DS.Fields[I] do
      if Visible then
        begin
//          W := IIF(DisplayWidth=0,10,DisplayWidth+1)*TextW+3;
          IF(DisplayWidth=0) then
            w:=10*TextW+3
          else
             w:=(DisplayWidth+1)*TextW+3;
          LW := Canvas.TextWidth(DisplayLabel)+3;
          if FieldKind=fkLookup then
            begin
              Inc(W,TextH);
            end;
          if W>MaxW then
            MaxW := W;
          if LW>MaxLW then
            MaxLW := LW;
        end;
    end;
  Razmik := MaxLW+4;

  { dodamo polja }
  T := ZacetniTop;
  L := ZacetniLeft;
  for I:=0 to DS.Fields.Count-1 do
    begin
      with DS.Fields[I] do
      if Visible then
        begin
          { izraèunamo višino in širino podatkovnega polja }
          if DataType=ftGraphic then
            begin
              W := 105;
              H := 105;
            end
          else
            begin
//              W := IIF(DisplayWidth=0,10,DisplayWidth+1)*TextW+3;
          IF(DisplayWidth=0) then
            w:=10*TextW+3
          else
             w:=(DisplayWidth+1)*TextW+3;

              if DataType=ftMemo then
                H := (TextH+1)*3+8
              else
                H := TextH+8;
            end;
          DodajPoljeZLabelo(T,L,W,H,Razmik,DS.Fields[I]);
          Inc(T,H+11);
        end;
    end;
  { doloèimo dimenzije okna }
  Width := 2*ZacetniLeft+Razmik+MaxW+12;
  Height := ZacetniTop+T+DodatniH;
end;

procedure TfrmEmpty.DoShow;
begin
  inherited;
  if Assigned(FormStatus) then
    FormStatus('Sh '+Self.Name+':'+Self.Caption);
end;

end.
