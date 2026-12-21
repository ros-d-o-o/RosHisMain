unit FrmObravnaveOracle;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs, 
  ExtCtrls, StdCtrls, Wwtable, DB, Wwquery, Wwdatsrc, Grids, Wwdbigrd, Wwdbgrid, 
  DBCtrls, Buttons, ComCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

type
  TFrmObravnavSQL = class(TForm)
    Panel1: TPanel;
    DSSQLObr: TwwDataSource;
    SQLObr: TFDQuery;
    EditiSCI: TEdit;
    Label1: TLabel;
    DBNavSQL: TDBNavigator;
    StatusBar1: TStatusBar;
    Panel3: TPanel;
    BitBtn1: TBitBtn;
    BitBtn2: TBitBtn;
    DBGridSQL: TwwDBGrid;
    SQLObrOBRAVNAVA_ID: TFloatField;
    SQLObrGOST_ID: TFloatField;
    SQLObrPRIIMEKIME: TStringField;
    SQLObrSOBA: TFloatField;
    SQLObrSTAT_OBR: TStringField;
    btnIzbiraKljuca: TSpeedButton;
    SQLObrPLACNIK: TStringField;
    procedure EditiSCIExit(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure FormShow(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIzbiraKljucaClick(Sender: TObject);
  private
    { Private declarations }
    FIzbira:integer;
    FStat_Obr:string;
    procedure preklop;
  public
    { Public declarations }
    function IzbiraObravnave(LStat_obr:string) :Boolean;
  end;

var
  FrmObravnavSQL: TFrmObravnavSQL;

implementation

uses
  DataObravnav;

{$R *.DFM}

procedure TFrmObravnavSQL.preklop;
begin
  case FIzbira of
   1 : begin
         FIzbira:=2;
         Label1.caption:='Obravnava';
       end;
   2 : begin
         FIzbira:=3;
         Label1.caption:='Soba';
       end;
   3 : begin
         FIzbira:=1;
         Label1.caption:='Naziv';
       end;
  end;
end;

procedure TFrmObravnavSQL.EditiSCIExit(Sender: TObject);
begin
  case FIzbira of
   1 : begin
         SQLObr.Close;
         SQLObr.SQL.CLEAR;
         SQLObr.SQL.ADD('SELECT OBRAVNAVA_ID,GOST_ID,PRIIMEKIME,SOBA,STAT_OBR,PLACNIK FROM OBRAVNAV WHERE STAT_OBR='+#39+FStat_obr+#39+' AND PRIIMEKIME LIKE '+#39+'%'+EDITISCI.TEXT+'%'+#39+' ORDER BY PRIIMEKIME ASC');
         sqlObr.Open;
       end;
   2 : begin
         SQLObr.Close;
         SQLObr.SQL.CLEAR;
         SQLObr.SQL.ADD('SELECT OBRAVNAVA_ID,GOST_ID,PRIIMEKIME,SOBA,STAT_OBR,PLACNIK FROM OBRAVNAV WHERE STAT_OBR='+#39+FStat_obr+#39+' AND OBRAVNAVA_ID LIKE '+#39+'%'+EDITISCI.TEXT+'%'+#39+' ORDER BY OBRAVNAVA_ID ASC');
         sqlObr.Open;
       end;
   3 : begin
         SQLObr.Close;
         SQLObr.SQL.CLEAR;
         SQLObr.SQL.ADD('SELECT OBRAVNAVA_ID,GOST_ID,PRIIMEKIME,SOBA,STAT_OBR,PLACNIK FROM OBRAVNAV WHERE STAT_OBR='+#39+FStat_obr+#39+' AND SOBA LIKE '+#39+'%'+EDITISCI.TEXT+'%'+#39+' ORDER BY SOBA ASC');
         sqlObr.Open;
       end;
  end;
end;

procedure TFrmObravnavSQL.FormKeyPress(Sender: TObject; var Key: Char);
begin
  if Key <> #13 then Exit;        { if itn's an enter key }
  with Sender as TForm do
    begin
      Key := #0;                            { eat enter key }
      if ActiveControl is TwwDBGrid then
        ModalResult := mrOk
      else
        Perform(WM_NEXTDLGCTL, 0, 0);        { move to next control }
    end;
end;

procedure TFrmObravnavSQL.FormShow(Sender: TObject);
begin
  SQLObr.SQL.CLEAR;
  SQLObr.SQL.ADD('SELECT OBRAVNAVA_ID,GOST_ID,PRIIMEKIME,SOBA,STAT_OBR,PLACNIK FROM OBRAVNAV WHERE STAT_OBR='+#39+FStat_Obr+#39+' ORDER BY PRIIMEKIME ASC');
  sqlObr.Active:=True;
  EditIsci.Clear;
  FIzbira:=1;
  Label1.caption:='Naziv';
  ActiveControl:=EditIsci;
end;

procedure TFrmObravnavSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  case key of
    VK_escape : ModalResult := mrCancel;
    VK_F7     : preklop;
  end;
end;

function TFrmObravnavSQL.IzbiraObravnave(LStat_obr:string) :Boolean;
begin
  FStat_obr:=LStat_obr;
  Result := ShowModal=mrOk;
  if Result then
    if SQLObr.BOF and SQLObr.EOF then { prazno }
      Result := False
    else begin
      Result := dmObravnav.tblObravnav.Locate('OBRAVNAVA_ID',SQLObrOBRAVNAVA_ID.asInteger,[]);
    end;
end;

procedure TFrmObravnavSQL.btnIzbiraKljucaClick(Sender: TObject);
begin
  preklop;
end;

end.
