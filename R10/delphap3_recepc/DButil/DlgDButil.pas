unit DlgDButil;

interface



uses
  Windows, SysUtils, Classes, Messages, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ComCtrls, ExtCtrls, DB, Dialogs, Wwfltdlg, Wwdatsrc, Wwtable, Grids, 
  Wwkeycb, Wwdbigrd, Wwdbgrid, DBCtrls, Mask;

type
  TDBdlg = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    TabDatabase: TPageControl;
    DBPage: TTabSheet;
    PrenosPage: TTabSheet;
    BrowsePage: TTabSheet;
    OKBtn: TButton;
    CancelBtn: TButton;
    HelpBtn: TButton;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    ComboAlias1: TComboBox;
    ComboTabele1: TComboBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    ComboAlias2: TComboBox;
    Label4: TLabel;
    ComboTabele2: TComboBox;
    Kriterij1: TwwFilterDialog;
    Kriterij2: TwwFilterDialog;
    Tbl1: TwwTable;
    Tbl2: TwwTable;
    DSTbl1: TwwDataSource;
    DSTbl2: TwwDataSource;
    OKBtn1: TButton;
    OKBtn2: TButton;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    DBGridTbl1: TwwDBGrid;
    DBGridTbl2: TwwDBGrid;
    DBNavigator1: TDBNavigator;
    DBNavigator2: TDBNavigator;
    ButtonPrimary: TSpeedButton;
    ButtonSecondary: TSpeedButton;
    GroupBoxPrimary: TGroupBox;
    ListDB1: TListBox;
    GroupBoxSecondary: TGroupBox;
    ListDB2: TListBox;
    GroupBoxIzbrano: TGroupBox;
    ListMerge: TListBox;
    ButtonDodaj: TButton;
    GroupBoxMetode: TGroupBox;
    ButtonK2: TButton;
    ButtonBrisi: TButton;
    ButtonK1: TButton;
    ButtonBrisiKom: TButton;
    Button2: TButton;
    Button3: TButton;
    ButtonBrisiTbl1: TButton;
    ButtonBrisiTbl2: TButton;
    ButtonPrenos: TButton;
    Label5: TLabel;
    Label6: TLabel;
    ListOperand: TListBox;
    ButtonDodatek: TButton;
    Button4: TButton;
    ButtonDodajvse: TButton;
    IncSearch1: TwwIncrementalSearch;
    KeyCombo1: TwwKeyCombo;
    IncSearch2: TwwIncrementalSearch;
    KeyCombo2: TwwKeyCombo;
    Rezultat: TTabSheet;
    ListErrorBox: TListBox;
    Label7: TLabel;
    MemoSummary: TMemo;
    Label8: TLabel;
    Label9: TLabel;
    SaveSummary: TSpeedButton;
    SaveError: TSpeedButton;
    SaveDialog1: TSaveDialog;
    SaveDialog2: TSaveDialog;
    SpeedButton10: TSpeedButton;
    Button1Exp: TButton;
    Button2Exp: TButton;
    Button1Imp: TButton;
    Button2Imp: TButton;
    OpenDialog1: TOpenDialog;
    OpenDialog2: TOpenDialog;
    EditPogoj1: TEdit;
    EditPogoj2: TEdit;
    procedure ComboAlias1Enter(Sender: TObject);
    procedure ComboTabele1Enter(Sender: TObject);
    procedure ComboAlias1Exit(Sender: TObject);
    procedure ComboAlias2Enter(Sender: TObject);
    procedure ComboAlias2Exit(Sender: TObject);
    procedure ComboTabele2Enter(Sender: TObject);
    procedure ComboTabele1Exit(Sender: TObject);
    procedure ComboTabele2Exit(Sender: TObject);
    procedure OKBtn1Click(Sender: TObject);
    procedure OKBtn2Click(Sender: TObject);
    procedure ButtonPrimaryClick(Sender: TObject);
    procedure ButtonSecondaryClick(Sender: TObject);
    procedure ButtonDodajClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ButtonBrisiClick(Sender: TObject);
    procedure ButtonBrisiKomClick(Sender: TObject);
    procedure ButtonK1Click(Sender: TObject);
    procedure ButtonK2Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure OKBtnClick(Sender: TObject);
    procedure PrenosPageEnter(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure ButtonDodatekClick(Sender: TObject);
    procedure ListOperandExit(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure ButtonPrenosClick(Sender: TObject);
    procedure ButtonDodajvseClick(Sender: TObject);
    procedure CancelBtnClick(Sender: TObject);
    procedure ButtonBrisiTbl1Click(Sender: TObject);
    procedure ButtonBrisiTbl2Click(Sender: TObject);
    procedure SpeedButton10Click(Sender: TObject);
    procedure SaveSummaryClick(Sender: TObject);
    procedure SaveErrorClick(Sender: TObject);
    procedure Button1ExpClick(Sender: TObject);
    procedure Button2ExpClick(Sender: TObject);
    procedure Button1ImpClick(Sender: TObject);
    procedure Button2ImpClick(Sender: TObject);
    procedure DBPageExit(Sender: TObject);
    procedure BrowsePageEnter(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DBdlg: TDBdlg;
  Listmergei: Tstringlist;
  Alias1, Alias2 : String;
  Tabela1, Tabela2 : String;
  St, stdel1, stdel2: Integer; {števec povezav}
  PogojPrimary, PogojSecondary : Integer;
  Pogoj : String;
  Operacija : Integer;
  
implementation

uses
  ImpExp, FireDAC.Comp.Client, FireDAC.Stan.Error;

{$R *.DFM}

{
polje dodamo ==> :
1. shrani staro v neko novo strukturo
2. sprazni staro tabelo, dodaj polje, dodaj kljuè
3. kreiraj (doloèi) novo)
4. prenesi
5. funkcija za pretvorbo polja npr. tip_partner secondary ==> primary


}
procedure TDBdlg.ComboAlias1Enter(Sender: TObject);
begin
//  IF Tbl1.active then tbl1.active:=False;
  FDManager.GetConnectionDefNames(ComboAlias1.Items);
end;

procedure TDBdlg.ComboTabele1Enter(Sender: TObject);
var driver : string;
begin
//The GetTableNames method clears List and then adds to it the names of all the tables in the database referenced by ConnectionName. The Pattern parameter will limit the table names to those matching Pattern.
//For SQL servers, set SystemTables to True to obtain system tables in addition to user tables. For desktop (non-SQL) databases, set Extensions to True to include file-name extensions in the table names.
  IF Tbl1.active then tbl1.active:=False;
  driver:=FDManager.GetAliasDriverName(Alias1);
  if driver = 'STANDARD' THEN
    FDManager.GetTableNames(Alias1,'*.db',False, False, ComboTabele1.Items)
  ELSE
    FDManager.GetTableNames(Alias1,'',False, TRUE, ComboTabele1.Items);

end;

procedure TDBdlg.ComboAlias1Exit(Sender: TObject);
begin
  Alias1:=ComboAlias1.Text;
end;

procedure TDBdlg.ComboAlias2Enter(Sender: TObject);
begin
  IF Tbl2.active then tbl2.active:=False;
  FDManager.GetConnectionDefNames(ComboAlias2.Items);
end;

procedure TDBdlg.ComboAlias2Exit(Sender: TObject);
begin
  Alias2:=ComboAlias2.Text;
end;

procedure TDBdlg.ComboTabele2Enter(Sender: TObject);
var driver : string;
begin
  IF Tbl2.active then tbl2.active:=False;
  driver:=FDManager.GetAliasDriverName(Alias2);
  if driver = 'STANDARD' THEN
    FDManager.GetTableNames(Alias2,'*.db',False, False, ComboTabele2.Items)
  ELSE
    FDManager.GetTableNames(Alias2,'',False, TRUE, ComboTabele2.Items);

end;

procedure TDBdlg.ComboTabele1Exit(Sender: TObject);
begin
  Tabela1:=ComboTabele1.text;
end;

procedure TDBdlg.ComboTabele2Exit(Sender: TObject);
begin
  Tabela2:=ComboTabele2.text;
end;

procedure TDBdlg.OKBtn1Click(Sender: TObject);
begin
{inicializacija tabel}
  if tbl1.Active then  tbl1.Active:=False;
  Tbl1.ConnectionName:=Alias1;
  Tbl1.TableName:=Tabela1;
  Tbl1.Active:=True;
  dbgridtbl1.DataSource:=DSTbl1;
  GroupBox3.Caption:=' DB Primary - '+ComboTabele1.Text;
  IncSearch1.Datasource:=DSTbl1;
  keyCombo1.Datasource:=DSTbl1;
  if tbl2.TableName='' then  Begin
    Tbl2.ConnectionName:=Alias1;
    Tbl2.TableName:=Tabela1;
    Tbl2.Active:=True;
    dbgridtbl2.DataSource:=DSTbl2;
    GroupBox4.Caption:=' DB Secondary - '+ComboTabele2.Text;
    IncSearch2.Datasource:=DSTbl2;
    keyCombo2.Datasource:=DSTbl2;
  end;
end;

procedure TDBdlg.OKBtn2Click(Sender: TObject);
begin
try
  if tbl2.Active then  tbl2.Active:=False;
  if tabela2 = '' then
     abort;
  Tbl2.ConnectionName:=Alias2;
  Tbl2.TableName:=Tabela2;
  Tbl2.Active:=True;
  dbgridtbl2.DataSource:=DSTbl2;
  GroupBox4.Caption:=' DB Secondary - '+ComboTabele2.Text;
  IncSearch2.Datasource:=DSTbl2;
  keyCombo2.Datasource:=DSTbl2;
  if tbl1.TableName='' then  Begin
    Tbl1.ConnectionName:=Alias1;
    Tbl1.TableName:=Tabela1;
    Tbl1.Active:=True;
    dbgridtbl1.DataSource:=DSTbl1;
    GroupBox3.Caption:=' DB Primary - '+ComboTabele1.Text;
    IncSearch1.Datasource:=DSTbl1;
    keyCombo1.Datasource:=DSTbl1;
  end;

except
end;
end;

procedure TDBdlg.ButtonPrimaryClick(Sender: TObject);
begin
  ActiveControl:=DBGridTbl1;
end;

procedure TDBdlg.ButtonSecondaryClick(Sender: TObject);
begin
  ActiveControl:=DBGridTbl2;
end;

procedure TDBdlg.ButtonDodajClick(Sender: TObject);
begin
{Dodajamo imena povezanih polj}
  listmerge.items.Add(ListDB1.Items[ListDB1.itemIndex]+'->'+ListDB2.Items[ListDB2.itemIndex]);
  listmergei.Add(IntToStr(ListDB1.ItemIndex)+','+IntToStr(ListDB2.itemIndex)+'!');
  st:=st+1;
end;

procedure TDBdlg.FormShow(Sender: TObject);
begin
  Listmergei:=Tstringlist.create;
  TabDatabase.ActivePage:=DBPage;
end;

procedure TDBdlg.ButtonBrisiClick(Sender: TObject);
begin
{Brisanje list}
  st:=0;
  Listmerge.clear;
  Listmergei.clear;
end;

procedure TDBdlg.ButtonBrisiKomClick(Sender: TObject);
begin
  st:=st-1;
  Listmerge.Items.Delete(Listmerge.ItemIndex);
end;

procedure TDBdlg.ButtonK1Click(Sender: TObject);
begin
  Kriterij1.execute;
  Kriterij1.ApplyFilter;
end;

procedure TDBdlg.ButtonK2Click(Sender: TObject);
begin
  Kriterij2.execute;
  Kriterij2.ApplyFilter;
end;

procedure TDBdlg.FormKeyPress(Sender: TObject; var Key: Char);
begin
//  if key = #27 then close;
  if Key = #13 then                              { if it's an enter key }
    if (ActiveControl is TDBMemo) then
      { nic }
    else if not (ActiveControl is TwwDBGrid) then       { if not on a TDBGrid }
      begin
        Key := #0;                                 { eat enter key }
        Perform(WM_NEXTDLGCTL, 0, 0);              { move to next control }
      end

end;


procedure TDBdlg.OKBtnClick(Sender: TObject);
begin
  TabDatabase.ActivePage:=PrenosPage;
end;

procedure TDBdlg.PrenosPageEnter(Sender: TObject);
begin
try
  IF Tbl1.active then
     Tbl1.GetFieldNames(ListDB1.Items);
  IF Tbl2.active then
     Tbl2.GetFieldNames(ListDB2.Items);
EXCEPT
end;

end;

procedure TDBdlg.Button2Click(Sender: TObject);
begin
  Tbl1.onFilter:=nil;
  Tbl1.refresh;
  Tbl1.Active:=False;
end;

procedure TDBdlg.Button3Click(Sender: TObject);
begin
  Tbl2.onFilter:=nil;
  Tbl2.refresh;
  Tbl2.Active:=False;
end;

procedure TDBdlg.ButtonDodatekClick(Sender: TObject);
begin
  EditPogoj1.Text:=ListDB1.Items[ListDB1.ItemIndex];
  {tip polja}
  ActiveControl:=ListOperand;
end;

procedure TDBdlg.ListOperandExit(Sender: TObject);
begin
  {Operacija  }
  Operacija:=ListOperand.ItemIndex;{operacija <, =,..}
end;

procedure TDBdlg.Button4Click(Sender: TObject);
begin
  Kriterij1.clearFilter;
  ListErrorBox.Clear;
  Kriterij2.clearFilter;
  Tbl1.wwFilter.clear;
  Tbl2.wwFilter.clear;
  Tbl1.onFilter:=nil;
  Tbl1.refresh;
  Tbl2.onFilter:=nil;
  Tbl2.refresh;
end;

Function NajdiTip(field1 : Tfield; field2 : Tfield) : Integer;
Begin
Result:=10;
If (field2.Datatype = field1.DataType) then begin
   result:=0;
   exit;
end;
If (field2.Datatype = ftFloat) and (field1.DataType = ftInteger) then result:=1;
If (field2.Datatype = ftFloat) and (field1.Datatype = ftSmallInt) then result:=1;
If (field2.Datatype = ftFloat) and (field1.Datatype = ftWord) then result:=1;
If (field2.Datatype = ftInteger) and (field1.Datatype = ftFloat) then result:=2;
If (field2.Datatype = ftString) and ((field1.Datatype = ftFloat) or (field1.Datatype = ftInteger)) then result:=3;
If (field1.Datatype = ftString) and ((field2.Datatype = ftFloat) or (field2.Datatype = ftInteger)) then result:=4;
If (field2.Datatype = ftDateTime) and ((field1.Datatype = ftDate) or (field1.Datatype = ftDateTime)) then result:=5;
If (field2.Datatype = ftDate) and ((field1.Datatype = ftDate) or (field1.Datatype = ftDateTime)) then result:=5;
If (field2.Datatype = ftTime) and ((field1.Datatype = ftTime) or (field1.Datatype = ftDateTime)) then result:=5;
If (field2.Datatype = ftString) and (field1.Datatype = ftUnknown) then result:=6;

End;

procedure TDBdlg.ButtonPrenosClick(Sender: TObject);
var i,j, DataTip, stn, stz :Integer;
    pom, prvi, drugi :string;
    napaka, Rprvi, Rzadnji: String;
    dalje : Boolean;

begin
  inherited;
  stn:=0;
  stz:=0;
  if MessageDlg('Ali Prenesemo ? ', mtInformation, [mbOK, mbNo], 1) = mrOK then
  Begin
     MemoSummary.Clear;
     Tbl1.First;
     Tbl1.DisableControls;
     Tbl2.DisableControls;
     while not Tbl1.eof do Begin
     dalje:=False;
     case operacija of {ali je dodatni pogoj, in èe je >,<, =. .. }
          0: dalje:=True; {ni dodatnega pogoja}
          1: begin
             if (Tbl1.Fieldbyname(EditPogoj1.Text).asstring < EditPogoj2.Text) then
                 dalje:=True;
             end;
          2: Begin
             if (Tbl1.Fieldbyname(EditPogoj1.Text).asstring <= EditPogoj2.Text) then
                 dalje:=True;
             end;
          3: Begin
             if (Tbl1.Fieldbyname(EditPogoj1.Text).asstring = EditPogoj2.Text) then
                 dalje:=True;
             End;
          4: Begin
             if (Tbl1.Fieldbyname(EditPogoj1.Text).asstring >= EditPogoj2.Text) then
                 dalje:=True;
             End;
          5: Begin
             if (Tbl1.Fieldbyname(EditPogoj1.Text).asstring > EditPogoj2.Text) then
                 dalje:=True;
             End;
     end; {case}
           if dalje then
           begin
           Tbl2.Append;
           for i:= 0 to st-1 do {za vsa polja povezave}
           begin
             pom:=listmerge.Items[i];
             j:=1;
             prvi:='';
             while (pom[j] <> '-') and (pom[j+1] <> '>') do
             begin {dobimo prvi indeks do vejice}
               prvi:=prvi+pom[j];
               inc(j);
             end;{gremo ven z >}
             inc(j);  {}
             inc(j);  {preskoèim lastne znake}
             {pa še drugi del}
             drugi:='';
             while j <= Length(pom) do
             begin {dobimo drugi indeks do klicaja}
               //if pom[j] in ['0'..'9'] then
               drugi:=drugi+pom[j];
               inc(j);
             end;{gremo ven }
             {Prireditev :
               - najprej kontrola tipov}
             DataTip:=NajdiTip(Tbl2.Fieldbyname(drugi),Tbl1.Fieldbyname(prvi));
             case DataTip of {!! pazimo pri kljuèih !! zadeva je zelo omejena !- èe je string z A001 - PFDe !!}
             0: Tbl2[drugi]:=Tbl1[prvi]; {vse je OK}
             1: Begin {prvi je Float drugi pa Integer}
                 Tbl2.FieldbyName(drugi).AsInteger:=Tbl1.FieldByName(prvi).AsInteger;
                End;
             2: Begin {prvi je Integer drugi pa Float}
                 Tbl2.FieldbyName(drugi).AsInteger:=Tbl1.FieldByName(prvi).AsInteger;
                End;
             3: Begin {prvi je String drugi pa Integer/Float}
                 Tbl2.FieldbyName(drugi).AsString:=Tbl1.FieldByName(prvi).AsString;
                End;
             4: Begin {prvi je Integer/Float drugi pa String }
                 Tbl2.FieldbyName(drugi).AsInteger:=Tbl1.FieldByName(prvi).AsInteger;
                End;
             5: Begin {prvi je Date Time drugi pa Date  }
                 Tbl2.FieldbyName(drugi).AsDateTime:=Tbl1.FieldByName(prvi).AsDateTime;
                End;
             6: Begin {prvi je string drugi pa xx -posebni primer }
                 Tbl2.FieldbyName(drugi).AsString:=Tbl1.FieldByName(prvi).AsString;
                End;
             10: Begin End;
             end;{case}
           end;
           try
             Tbl2.Post;
             Inc(stz);
             if Rprvi='' then Rprvi:=Tbl1.Fields[0].asstring;
             Rzadnji:=Tbl1.Fields[0].asstring;
           except
           on EFDDBEngineException do
             Begin
               napaka:=Tbl1.Fields[0].asstring;
               ListErrorBox.Items.Add('Napaka št. '+IntTostr(stn)+' !'+' pri '+napaka);
               Inc(Stn);
               Dec(stz);
               Tbl2.Cancel; {èe ne gre paè ne gre}
             end;
           end;
           end;
           Tbl1.next
     end;

  Tbl1.EnableControls;
  Tbl2.EnableControls;
  MemoSummary.Lines.Add('Povzetek obdelav za tabelo '+ComboTabele1.Text+' '+ComboTabele2.Text+' :' );
  MemoSummary.Lines.Add('  ' );
  MemoSummary.Lines.Add('Zaèetni zapis              : '+Rprvi);
  MemoSummary.Lines.Add('Konèni  zapis              : '+Rzadnji);
  MemoSummary.Lines.Add('Število brisanih v '+ComboTabele1.Text+' : '+IntTostr(stdel1));
  MemoSummary.Lines.Add('Število brisanih v '+ComboTabele2.Text+' : '+IntTostr(stdel2));
  MemoSummary.Lines.Add('Število prenešenih zapisov : '+IntTostr(stz));
  MemoSummary.Lines.Add('Število napak pri prenosu  : '+IntTostr(stn));
  MemoSummary.Lines.Add('  ' );
  MemoSummary.Lines.Add(DateTimeTostr(now));
  End;

end;

procedure TDBdlg.ButtonDodajvseClick(Sender: TObject);
var i,j: Integer;
begin
if ListDB1.items.count > ListDB2.items.count then j:=ListDB1.items.count-1
else j:=ListDB2.items.count-1;
st:=0;
listmerge.items.clear;
listmergei.clear;
for i:=0 to j do
begin
  listmerge.items.Add(ListDB1.Items[i]+'->'+ListDB2.Items[i]);
  listmergei.Add(IntToStr(i)+','+IntToStr(i)+'!');
  st:=st+1;
end;

end;

procedure TDBdlg.CancelBtnClick(Sender: TObject);
begin
  DbDlg.close;
end;

procedure TDBdlg.ButtonBrisiTbl1Click(Sender: TObject);
begin
{Brisanje po kriteriju}
if MessageDlg('Ali Brišemo Vse po izboru iz 1 tabele ? ', mtInformation, [mbOK, mbNo], 1) = mrOK then
begin
Tbl1.First;
stdel1:=0;
MemoSummary.Clear;
MemoSummary.Lines.Add('Brisanje v '+ComboTabele1.Text+' : ');
MemoSummary.Lines.Add('  ' );
While not (Tbl1.Eof=Tbl1.Bof) do Begin
   tbl1.delete;
   tbl1.first;
   Inc(stdel1);
End;{while}
MemoSummary.Lines.Add('Število brisanih v '+ComboTabele1.Text+' : '+IntTostr(stdel1));
MemoSummary.Lines.Add('  ' );
MemoSummary.Lines.Add(DateTimeTostr(now));
end;{if}
End;

procedure TDBdlg.ButtonBrisiTbl2Click(Sender: TObject);
begin
if MessageDlg('Ali Brišemo Vse po izboru iz 2 Tabele? ', mtInformation, [mbOK, mbNo], 1) = mrOK then
begin
Tbl2.First;
stdel2:=0;
MemoSummary.Clear;
MemoSummary.Lines.Add('Brisanje v '+ComboTabele2.Text+' : ');
MemoSummary.Lines.Add('  ' );
While not (Tbl2.Eof=Tbl2.Bof) do Begin
   tbl2.delete;
   tbl2.first;
   Inc(stdel2);
End;{while}
MemoSummary.Lines.Add('Število brisanih v '+ComboTabele2.Text+' : '+IntTostr(stdel2));
MemoSummary.Lines.Add('  ' );
MemoSummary.Lines.Add(DateTimeTostr(now));
end;{if}

end;

procedure TDBdlg.SpeedButton10Click(Sender: TObject);
begin
  MemoSummary.SelectAll;
  MemoSummary.CopyToClipBoard;
end;

procedure TDBdlg.SaveSummaryClick(Sender: TObject);
begin
  SaveDialog1.execute;
  MemoSummary.Lines.SaveToFile(SaveDialog1.Filename);
end;

procedure TDBdlg.SaveErrorClick(Sender: TObject);
begin
   SaveDialog2.execute;
   ListErrorBox.Items.SaveToFile(SaveDialog2.Filename);
end;

procedure TDBdlg.Button1ExpClick(Sender: TObject);
begin
  SaveDialog1.Filename:=ComboTabele1.Text+'.txt';
  SaveDialog1.Execute;
  Izvozi(DSTbl1.Dataset,SaveDialog1.Filename,0);
end;

procedure TDBdlg.Button2ExpClick(Sender: TObject);
begin
  SaveDialog2.Filename:=ComboTabele2.Text+'.txt';
  SaveDialog2.Execute;
  Izvozi(DSTbl2.Dataset,SaveDialog2.Filename,0);
end;

procedure TDBdlg.Button1ImpClick(Sender: TObject);
begin
  OpenDialog1.Filename:=ComboTabele1.Text+'.txt';
  OpenDialog1.Execute;
  Uvozi(DSTbl1.Dataset,OpenDialog1.Filename,0, True);
end;

procedure TDBdlg.Button2ImpClick(Sender: TObject);
begin
  OpenDialog2.Filename:=ComboTabele2.Text+'.txt';
  OpenDialog2.Execute;
  Uvozi(DSTbl2.Dataset,OpenDialog2.Filename,0, True);
end;

procedure TDBdlg.DBPageExit(Sender: TObject);
begin
  if not tbl2.active then Begin
     DBGridTbl2.Enabled:=False;
     IncSearch2.Enabled:=False;
     KeyCombo2.Enabled:=False;
  end;
end;

procedure TDBdlg.BrowsePageEnter(Sender: TObject);
begin
  if not tbl2.active then Begin
     DBGridTbl2.Enabled:=False;
     IncSearch2.Enabled:=False;
     KeyCombo2.Enabled:=False;
  end;

end;

end.

