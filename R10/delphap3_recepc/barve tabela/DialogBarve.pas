unit DialogBarve;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Grids, StdCtrls, Menus, DB, Buttons, BazeROS, DBClient, ExtCtrls;

const ImeTabeleBarve='EventBarve';
      ImeBaze='DBRECEPC';

      TableNastavitveName='EVENTNASTAVITVE';
      database_ime='DBRECEPC';

      penwidth=2; //ŠIRINA OBROBE
(*
      POLJA TABELE EVENTNASTAVITVE
        SKUPINA
        ZAP_ST
        N15_1            FONT_SIZE
        N15_2            FONT_COLOR
        S255_1           FONT_STYLE
        N15_3            BARVA_FILL
        N15_4            BARVA_ROB
        KOMENTAR
        IZPIS
*)


type TLastnosti = record
        Opis:string[100];
        Komentar:string[100];
        Font:TFont;
        FillRectC:Tcolor;
        RectangleC:TColor;
end;

const ZapisovBarv=5;

type TVseBarve =record
       Barve:array[0..ZapisovBarv+1] of TLastnosti;
       Aktivno:TColor;//okvir
  //1..opis
  //2..barva celice
  //3..barva obrobe
  //4..font
  //5..style


end;



type
  TDlgBarveTabela = class(TForm)
    grdB: TDrawGrid;
    FontDialog1: TFontDialog;
    ColorDialog1: TColorDialog;
    clr: TColorDialog;
    fnt: TFontDialog;
    PopupMenu1: TPopupMenu;
    Obroba1: TMenuItem;
    FillRect1: TMenuItem;
    Font1: TMenuItem;
    Aktivno1: TMenuItem;
    pnlGumbi: TPanel;
    btnShraniFile: TBitBtn;
    dlgSaveFile: TSaveDialog;
    btnShraniVBazo: TButton;
    dlgOpen: TOpenDialog;
    btnOdpriFile: TBitBtn;
    btnPonastavi: TButton;
    btnBeriIzBaze: TButton;
    procedure grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
      Rect: TRect; State: TGridDrawState);


    procedure Obroba1Click(Sender: TObject);
    procedure FillRect1Click(Sender: TObject);
    procedure Font1Click(Sender: TObject);
    procedure grdBMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure grdBKeyPress(Sender: TObject; var Key: Char);
    procedure btnShraniFileClick(Sender: TObject);
    procedure btnOdpriFileClick(Sender: TObject);
    procedure Aktivno1Click(Sender: TObject);
    procedure grdBClick(Sender: TObject);
    procedure btnShraniVBazoClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure btnPonastaviClick(Sender: TObject);
    procedure PopupMenu1Popup(Sender: TObject);
    procedure btnBeriIzBazeClick(Sender: TObject);
  private
    Function Beri_TabelaNastavitve:boolean;
//    Function Beri_Z_DEFINICIJE2VseBarve:boolean;
//    Function NarediTabeloZ_DEFINICIJE:boolean;
    Procedure Inicializiraj;
//    Procedure ZapisiVBazo(pVseBarve:TVseBarve);
    Procedure ZapisiVTabeloNastavitve(pVseBarve:TVseBarve);
    { Private declarations }
  public
    { Public declarations }
  end;



var
  DlgBarveTabela: TDlgBarveTabela;
  VseBarve: TVseBarve;


implementation

uses
  FormEventShort, APPGlob, DataSQL, FireDAC.Stan.Intf, FireDAC.Stan.Option, 
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, 
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, 
  FireDAC.Comp.Client;

{$R *.dfm}

Procedure TDlgBarveTabela.Inicializiraj;
var i,j,x,y:integer;
          Function StatusOpis(piStatus:Integer):String;
          Begin
            try
            i:=pos(#9,frmEventShort.cbfaza.Items[piStatus]);
            Result:=copy(frmEventShort.cbfaza.Items[piStatus],1,i-1);
            except
              Result:='';
            end;
          End;

Begin
  with VseBarve  do
  begin

    Aktivno:=clBlack;
    Barve[0].Font:=TFont.Create;
    Barve[0].Opis:='Aktivna celica';
    Barve[0].Komentar:='BARVE';
    Barve[0].Font.color:=clBlack;
    Barve[0].FillRectC:=clAqua;
    Barve[0].RectangleC:=clBlue;


    Barve[1].Font:=TFont.Create;
    Barve[1].Opis:=StatusOpis(0);
    Barve[1].Komentar:='BARVE';
    Barve[1].Font.color:=clBlack;
    Barve[1].FillRectC:=clWhite;
    Barve[1].RectangleC:=clGreen;




    Barve[2].Font:=TFont.Create;
    Barve[2].Opis:=StatusOpis(1);
    Barve[2].Komentar:='BARVE';
    Barve[2].Font.color:=clBlack;
    Barve[2].FillRectC:=clLime;
    Barve[2].RectangleC:=clGreen;

    Barve[3].Font:=TFont.Create;
    Barve[3].Opis:=StatusOpis(2);
    Barve[3].Komentar:='BARVE';
    Barve[3].Font.color:=clBlack;
    Barve[3].FillRectC:=clYellow;
    Barve[3].RectangleC:=clGreen;

    Barve[4].Font:=TFont.Create;
    Barve[4].Opis:=StatusOpis(3);
    Barve[4].Komentar:='BARVE';
    Barve[4].Font.color:=clBlack;
    Barve[4].FillRectC:=clGreen;
    Barve[4].RectangleC:=clBlack;



    Barve[5].Font:=TFont.Create;
    Barve[5].Opis:=StatusOpis(4);
    Barve[5].Komentar:='BARVE';
    Barve[5].Font.color:=clBlack;
    Barve[5].FillRectC:=clred;
    Barve[5].RectangleC:=clBlack;


  end;
End;


procedure TDlgBarveTabela.grdBDrawCell(Sender: TObject; ACol, ARow: Integer;
  Rect: TRect; State: TGridDrawState);
begin

  with grdB.canvas do
  begin
    Pen.Width:=penwidth;
    Font.Name:=vsebarve.Barve[ARow].Font.Name;
    Font.Style:=vsebarve.Barve[ARow].Font.Style;
    Font.Color:=vsebarve.Barve[ARow].Font.Color;
    Font.Size:=vsebarve.Barve[ARow].Font.Size;


//    if Barve[ARow].barvaRect<>nil then
    begin
      Brush.Color:=vsebarve.Barve[ARow].FillRectC  ;
      if ARow=grdB.Row then Pen.Color:=vsebarve.Aktivno
                       else Pen.Color:=vsebarve.Barve[ARow].RectangleC ;
      FillRect(rect);
      Rectangle(rect);
    end;

    TextOut(Rect.Left+2 ,Rect.Top+2 ,vsebarve.Barve[Arow].Opis );

  end;

end;




procedure TDlgBarveTabela.Obroba1Click(Sender: TObject);
begin
  clr.Execute;
  vsebarve.Barve[grdB.Row].RectangleC:=clr.Color;

end;

procedure TDlgBarveTabela.FillRect1Click(Sender: TObject);
begin
  clr.Execute;
  vsebarve.Barve[grdB.Row].FillRectC :=clr.Color;

end;

procedure TDlgBarveTabela.Font1Click(Sender: TObject);
var fontDlg:TFontDialog;
begin
  fontDlg:=TFontDialog.Create(self);
  fontDlg.Font:=vsebarve.Barve[grdB.Row].Font;



  fontDlg.Execute;
  vsebarve.Barve[grdB.Row].Font :=fontDlg.Font;
end;

(*
Function TDlgBarveTabela.NarediTabeloZ_DEFINICIJE:boolean;
var lSQL:TFDQuery;
Begin
  result:=false;
  lSQL:=TFDQuery.Create(self);
 
  TRY
    with lSQL do
    begin
      ConnectionName:=ImeBaze;
      SQL.Clear;

      SQL.Add('CREATE TABLE '+ImeTabeleBarve);
      SQL.Add('(');
      SQL.Add('  IZPIS       VARCHAR2(100),');
      SQL.Add('  FONT_SIZE   NUMBER(2),');
      SQL.Add('  FONT_COLOR  NUMBER(11),');
      SQL.Add('  FONT_STYLE  VARCHAR2(255),');
      SQL.Add('  BARVA_FILL  NUMBER(11),');
      SQL.Add('  BARVA_ROB   NUMBER(11),');
      SQL.Add('  KOMENTAR    VARCHAR2(100),');
      SQL.Add('  ZAP_ST      NUMBER(7)');
      SQL.Add(')');
      ExecSQL;

      result:=true;
    end;

  except
    result:=false;
  end;

    lsql.Free;
end;
*)


procedure TDlgBarveTabela.grdBMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var c,r:integer;
begin

  grdB.MouseToCell(x,y,c,r);
  grdB.Row:=R;
end;

procedure TDlgBarveTabela.grdBKeyPress(Sender: TObject; var Key: Char);
begin
  if ord(key)=27 then close;
end;

(*
Procedure TDlgBarveTabela.ZapisiVBazo(pVseBarve:TVseBarve);
var i,j:integer;
    lSQL:TFDQuery;
    lsFontStyle:string;
Begin
  lSQL:=TFDQuery.create(self);
  try
    lSQL.ConnectionName:=ImeBaze;

    for i:=0 to ZapisovBarv do
    with LSQL do
    with Vsebarve do
    begin
      SQL.Clear;

      SQL.Add('update '+ImeTabeleBarve+' set');
      SQL.Add(' IZPIS='''+Barve[i].Opis+''', ');
      SQL.Add(' FONT_SIZE='''+inttostr(Barve[i].Font.Size)+''', ');
      SQL.Add(' FONT_COLOR='''+inttostr(Barve[i].Font.Color)+''', ');

      lsFontStyle:='';

      if fsBold in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsBold,';
      if fsItalic	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsItalic,';
      if fsUnderline in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsUnderline,';
      if fsStrikeOut	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsStrikeOut,';

      if length(lsFontStyle)=0 then lsFontStyle:=' ';
      SQL.Add(' FONT_STYLE='''+lsFontStyle+''', ');
      SQL.Add(' BARVA_FILL='''+inttostr(Barve[i].FillRectC)+''', ');
      SQL.Add(' BARVA_ROB='''+inttostr(Barve[i].RectangleC)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(i+1)+'''');


      LSQL.ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        if lsFontStyle='' then lsFontStyle:=' ';
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(i+1)+','''+ Barve[i].Opis+''','+inttostr(Barve[i].Font.Size)+','+inttostr(Barve[i].Font.Color)+','''+lsFontStyle+''','+inttostr(Barve[i].FillRectC)+','+inttostr(Barve[i].RectangleC)  +','+ '''Komentar'''+ '  ) ');
        ExecSQL;
      end;


    end;//for i with

    with LSQL do   //aktivna celica
    with Vsebarve do
    begin
      SQL.Clear;
      SQL.Add('update '+ImeTabeleBarve+' set');
      SQL.Add(' BARVA_ROB='''+inttostr(Aktivno)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(99)+'''');
      ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(99)+','''+ 'Aktivna obroba'+''','+inttostr(0)+','+inttostr(0)+','+''' prazno '''+','+inttostr(0)+','+inttostr(aktivno)  +','+ '''Komentar'''+ '  ) ');
        ExecSQL;
      end;
    end;

    btnShraniVBazo.Tag:=1;//ZAPIS V BAZO JE BIL
  finally
    lsql.free;
  end;
End;
*)
procedure TDlgBarveTabela.btnShraniFileClick(Sender: TObject);
var f:file of TVseBarve;
begin
 try
  dlgSaveFile.Filter:='*.dat';
  dlgSaveFile.Execute;
  if length(dlgSaveFile.FileName)=0 then exit;
  assignFile(f,dlgSaveFile.FileName+'.dat');
  rewrite(f);

  Write(f,vsebarve);
  closefile(f);
 finally
  grdb.SetFocus;
 end;
end;

procedure TDlgBarveTabela.btnOdpriFileClick(Sender: TObject);
var f:file of TVseBarve;
   x1:TVseBarve;
begin
 try
  dlgSaveFile.Filter:='*.dat';
  dlgOpen.Execute;
  if length(dlgOpen.FileName)=0 then exit;
  assignFile(f,dlgOpen.FileName);
  reset(f);
  Read(f,x1);
  closefile(f);
  vseBarve:=x1;
 finally
  grdb.SetFocus;
  grdB.Repaint;
 end;
end;


procedure TDlgBarveTabela.Aktivno1Click(Sender: TObject);
begin
  clr.Execute;
  VseBarve.Aktivno:=clr.Color;

end;

procedure TDlgBarveTabela.grdBClick(Sender: TObject);
begin
  grdB.Repaint ;
end;

procedure TDlgBarveTabela.btnShraniVBazoClick(Sender: TObject);
begin
  ZapisiVTabeloNastavitve(VseBarve);
//  ZapisiVBazo(VseBarve);


end;


Function PretvoriBarve2Nastavitve:Integer;
//result: -1..napaka,0..že obstajala,1..uspešno tabela, 2 uspešno tabela in prepis podatkov
var
//  lTabela:TFDTable;
  lSQL,lSQL1:TFDQuery;
  LOK:boolean;
Begin
  result:=0;

  lSQL:=TFDQuery.Create(NIL);
  lSQL1:=TFDQuery.Create(NIL);


  lSQL.ConnectionName:=database_ime;
  lSQL1.ConnectionName:=database_ime;


  try   //pogleda èe obstaja tabela
    dmSQl.query('select * from EventNastavitve',database_ime);
  except
    result:=-1;
  end;

  if (result=-1) then
  with lSQL do
  try
    Close;
    SQL.Clear;
    if ORACLE then
      sql.Text:='    CREATE TABLE EVENTNASTAVITVE'+#13+
                '('+#13+
                '  SKUPINA   NUMBER(7)                           NOT NULL,'+#13+
                '  ZAP_ST    NUMBER(15),'+#13+
                '  N15_1     NUMBER(15,2),'+#13+
                '  N15_2     NUMBER(15),'+#13+
                '  N15_3     NUMBER(15),'+#13+
                '  N15_4     NUMBER(15),'+#13+
                '  S255_1    VARCHAR2(255 BYTE),'+#13+
                '  KOMENTAR  VARCHAR2(100 BYTE),'+#13+
                '  IZPIS     VARCHAR2(100 BYTE)'+#13+
                ')'
    else
      sql.Text:='    CREATE TABLE EVENTNASTAVITVE'+#13+
                '('+#13+
                '  SKUPINA   float(7)                           NOT NULL,'+#13+
                '  ZAP_ST    float(15),'+#13+
                '  N15_1     float(15),'+#13+
                '  N15_2     float(15),'+#13+
                '  N15_3     float(15),'+#13+
                '  N15_4     float(15),'+#13+
                '  S255_1    varchar(255),'+#13+
                '  KOMENTAR  varchar(100),'+#13+
                '  IZPIS     varchar(100)'+#13+
                ')';
    ExecSQL;
    result:=1;
    try CommitUpdates; except end;
  except
    result:=-1;
  end;

     //kreirana    že obstajala
  if (result=1) or (result=0) then
  try//potrebno je prepisati podatke iz Barve v Nastavitve

    lSQL.Close;
    lSQL.SQL.Clear;
    lSQL.SQL.Add(' select ''1'' SKUPINA, ZAP_ST, FONT_SIZE N15_1,FONT_COLOR N15_2, '+#13+
             '            FONT_STYLE S255_1,  BARVA_FILL N15_3, BARVA_ROB N15_4,' +#13+
             '            IZPIS, KOMENTAR '+#13+
             '      from '+ImeTabeleBarve);
    lSQL.Open;   lsql.first;
    while not LSQL.Eof do
    begin
      lSQl1.close;      lsql1.sql.clear;
      LSQL1.SQL.Text:='SELECT * FROM '+TableNastavitveName+
                      ' WHERE SKUPINA=1 '+
                      ' AND ZAP_ST='+Lsql.FIEldbyname('ZAP_ST').AsString;
      lSQL1.Open;

      if (lSQL1.RecordCount<1) then//ni še te vrstice
      begin
        lSQL1.close;
        lSQL1.sqL.Text:='insert into '+TableNastavitveName+
                    '       (ZAP_ST,SKUPINA,KOMENTAR,IZPIS,'+
                    '         N15_1,N15_2,N15_3,N15_4,S255_1)'+
                    '   values('+
                            AnsiQuotedStr(lSQl.FieldByName('ZAP_ST').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('SKUPINA').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('KOMENTAR').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('IZPIS').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_1').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_2').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_3').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('N15_4').AsString,#39)+', '+
                            AnsiQuotedStr(lSQl.FieldByName('S255_1').AsString,#39)+') ';
        lSQL1.ExecSQL;
      end
      else begin
        //èe vrstica obstaja ne spreminja
      end;

      lsqL.Next;
    end;

    lSQL1.Close;
    lSQL.Close;

    result:=2;
  except
    result:=result;
  end;

  FreeAndNil(lSQL);
  FreeAndNil(lSQL1);
End;

procedure TDlgBarveTabela.FormCreate(Sender: TObject);
var x:TFDTable;
    lok:boolean;
    liOdg:INteger;
begin

  liOdg:=PretvoriBarve2Nastavitve;
  if (liOdg=2) or (liOdg=0) then
  begin//beri iz nove tabele
    lok:=Beri_TabelaNastavitve;
  end;
(*
  if liOdg<0 then //beri iz stare tabele
  try
    try
      lok:=Beri_Z_DEFINICIJE2VseBarve;
      if not LOK then
      begin
        NarediTabeloZ_DEFINICIJE;
        Inicializiraj;
        ZapisiVBazo(vseBarve);
      end;
    except
        NarediTabeloZ_DEFINICIJE;
        Inicializiraj;
        ZapisiVBazo(vseBarve);
    end;
  finally
    grdB.RowCount :=ZapisovBarv+1;
  end;
*)  
end;

procedure TDlgBarveTabela.btnPonastaviClick(Sender: TObject);
begin
  Inicializiraj;
  GRDb.Repaint;
end;
(*
function TDlgBarveTabela.Beri_Z_DEFINICIJE2VseBarve: boolean;
var lSQL:TFDQuery;
    lvseBarve:TVseBarve;
    i,j:integer;
    ls,ls1:string;
begin
  lSQL:=TFDQuery.Create(self);
  result:=false;


  try
    with lSQL do
    begin
      ConnectionName:=ImeBaze;
      SQL.Clear;
      SQL.Add('select ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR from '+ImeTabeleBarve);
      SQL.Add(' order by ZAP_ST asc');
      Open;
      First;
      i:=0;
      if lSQL.RecordCount<ZapisovBarv+2 then
      begin Inicializiraj; exit; end;


      while not Eof do //prepiši v record vsebarve
      with lvseBarve do
      begin

        Barve[i].Opis:=FieldByName('IZPIS').AsString;
        Barve[i].Font:=TFont.Create;
        Barve[i].Font.Color:=FieldByName('FONT_COLOR').AsInteger;
        Barve[i].Font.Size:=FieldByName('FONT_SIZE').AsInteger;

        ls:=FieldByName('FONT_STYLE').AsString;
        IF length(ls)>0 then
          begin
            if (POS('fsBold',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsBold];
            if (POS('fsItalic',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsItalic];
            if (POS('fsUnderline',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsUnderline];
            if (POS('fsStrikeOut',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsStrikeOut];
          end;



        Barve[i].FillRectC:=FieldByName('BARVA_FILL').AsInteger;
        Barve[i].RectangleC:=FieldByName('BARVA_ROB').AsInteger;

        Next;  inc(i);
        if i> length(vseBarve.Barve)  then break;
      end;//while
    end;//with
    vseBarve:=lvseBarve;
    vseBarve.Aktivno:=lVseBarve.barve[0].RectangleC;

    result:=true;
  finally
    lSQL.Free;
  end;
end;
*)
procedure TDlgBarveTabela.PopupMenu1Popup(Sender: TObject);
begin
exit;
  case grdB.Row of
    0:  begin
          PopupMenu1.Items[3].Enabled:=true;
          PopupMenu1.Items[0].Enabled:=true;
        end;
(*
    9:  begin //zaklenjeno
          PopupMenu1.Items[0].Enabled:=false;
          PopupMenu1.Items[3].Enabled:=true;
        end;
*)        
    else begin
          PopupMenu1.Items[0].Enabled:=false;
          PopupMenu1.Items[3].Enabled:=false;
    end;

  end;
end;

procedure TDlgBarveTabela.btnBeriIzBazeClick(Sender: TObject);
begin
//  if not Beri_Z_DEFINICIJE2VseBarve then
  if not Beri_TabelaNastavitve then
    MessageDlg('Napaka pri branju podatkov iz baze! Uporabite ponastavitev!', mtConfirmation, [mbOK], 0)
                                    else
    grdB.Repaint;
end;

function TDlgBarveTabela.Beri_TabelaNastavitve: boolean;
var lSQL:TFDQuery;
    lvseBarve:TVseBarve;
    i,j:integer;
    ls,ls1:string;
begin
  lSQL:=TFDQuery.Create(self);
  result:=false;


  try

    begin
      LSQL.ConnectionName:=database_ime;
      LSQL.Close;
      LSQL.SQL.Clear;
//      SQL.Add('select ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR from '+ImeTabeleBarve);
      LSQL.SQL.Add('select ZAP_ST, IZPIS, N15_1 FONT_SIZE, N15_2 FONT_COLOR,'+#13+
              '       S255_1 FONT_STYLE, N15_3 BARVA_FILL,N15_4 BARVA_ROB, KOMENTAR '+#13+
              ' from '+TableNastavitveName+#13+
              ' WHERE SKUPINA=1'+#13+
              ' order by ZAP_ST asc');
      LSQL.Open;
      LSQL.First;
      i:=0;
      if lSQL.RecordCount<ZapisovBarv+2 then
      begin Inicializiraj; exit; end;

      with LSQL do
      while not Eof do //prepiši v record vsebarve
      with lvseBarve do
      begin

        Barve[i].Opis:=FieldByName('IZPIS').AsString;
        Barve[i].Font:=TFont.Create;
        Barve[i].Font.Color:=FieldByName('FONT_COLOR').AsInteger;
        Barve[i].Font.Size:=FieldByName('FONT_SIZE').AsInteger;

        ls:=FieldByName('FONT_STYLE').AsString;
        IF length(ls)>0 then
          begin
            if (POS('fsBold',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsBold];
            if (POS('fsItalic',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsItalic];
            if (POS('fsUnderline',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsUnderline];
            if (POS('fsStrikeOut',LS)>0) then Barve[i].Font.Style:=Barve[i].Font.Style+[fsStrikeOut];
          end;



        Barve[i].FillRectC:=FieldByName('BARVA_FILL').AsInteger;
        Barve[i].RectangleC:=FieldByName('BARVA_ROB').AsInteger;

        Next;  inc(i);
        if i> length(vseBarve.Barve)  then break;
      end;//while
    end;//with
    vseBarve:=lvseBarve;
    vseBarve.Aktivno:=lVseBarve.barve[0].RectangleC;

    result:=true;
  finally
    lSQL.Free;
  end;


end;

procedure TDlgBarveTabela.ZapisiVTabeloNastavitve(pVseBarve: TVseBarve);
var i,j:integer;
    lSQL:TFDQuery;
    lsFontStyle:string;
Begin
  lSQL:=TFDQuery.create(self);
  try
    lSQL.ConnectionName:=database_ime;

    for i:=0 to ZapisovBarv do
    with LSQL do
    with Vsebarve do
    begin
      SQL.Clear;

      SQL.Add('update '+TableNastavitveName+' set');
      SQL.Add(' IZPIS='''+Barve[i].Opis+''', ');
      SQL.Add(' N15_1='''+inttostr(Barve[i].Font.Size)+''', ');//FONT_SIZE
      SQL.Add(' N15_2='''+inttostr(Barve[i].Font.Color)+''', ');//FONT_COLOR

      lsFontStyle:='';

      if fsBold in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsBold,';
      if fsItalic	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsItalic,';
      if fsUnderline in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsUnderline,';
      if fsStrikeOut	 in Barve[i].Font.Style then lsFontStyle:=lsFontStyle+'fsStrikeOut,';

      if length(lsFontStyle)=0 then lsFontStyle:=' ';
      SQL.Add(' S255_1='''+lsFontStyle+''', ');//FONT_STYLE
      SQL.Add(' N15_3='''+inttostr(Barve[i].FillRectC)+''', ');//BARVA_FILL
      SQL.Add(' N15_4='''+inttostr(Barve[i].RectangleC)+'''');//BARVA_ROB
      SQL.Add(' where ZAP_ST='''+inttostr(i+1)+'''');
      SQL.Add(' and SKUPINA=1');



      LSQL.ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        if lsFontStyle='' then lsFontStyle:=' ';
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, N15_1, N15_2, S255_1, N_15_3,N15_4, KOMENTAR, SKUPINA)');
        SQL.Add('VALUES (' +inttostr(i+1)+','''+ Barve[i].Opis+''','+inttostr(Barve[i].Font.Size)+','+inttostr(Barve[i].Font.Color)+','''+lsFontStyle+''','+inttostr(Barve[i].FillRectC)+','+inttostr(Barve[i].RectangleC)  +','+ ''+Barve[i].Komentar+''+ ' ,1 ) ');
        ExecSQL;
      end;


    end;//for i with

    with LSQL do   //aktivna celica
    with Vsebarve do
    begin
      SQL.Clear;
      SQL.Add('update '+ImeTabeleBarve+' set');
      SQL.Add(' BARVA_ROB='''+inttostr(Aktivno)+'''');
      SQL.Add(' where ZAP_ST='''+inttostr(99)+'''');
      ExecSQL;
      if lsql.RowsAffected=0 then
      begin
        SQL.Clear;
        SQL.Add('insert into '+ImeTabeleBarve+' (ZAP_ST, IZPIS, FONT_SIZE, FONT_COLOR, FONT_STYLE, BARVA_FILL,BARVA_ROB, KOMENTAR)');
        SQL.Add('VALUES (' +inttostr(99)+','''+ 'Aktivna obroba'+''','+inttostr(0)+','+inttostr(0)+','+''' prazno '''+','+inttostr(0)+','+inttostr(aktivno)  +','+ '''Komentar'''+ '  ) ');
        ExecSQL;
      end;
    end;

    btnShraniVBazo.Tag:=1;//ZAPIS V BAZO JE BIL
  finally
    lsql.free;
  end;


end;

initialization

finalization

end.
