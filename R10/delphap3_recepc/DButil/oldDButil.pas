unit DlgDButil;

interface



uses
  Windows, SysUtils, Classes, Messages, Graphics, Forms, Controls, StdCtrls, 
  Buttons, ComCtrls, ExtCtrls, DB, Dialogs, Wwfltdlg, Wwdatsrc, Wwtable, Grids, 
  Wwkeycb, Wwdbigrd, Wwdbgrid, DBCtrls, Mask, MipsComp, Vcl.Mask;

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
    SpeedButton1: TSpeedButton;
    SpeedButton2: TSpeedButton;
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
    EditPogoj1: TMaskEdit;
    Label5: TLabel;
    EditPogoj2: TMaskEdit;
    Label6: TLabel;
    ListOperand: TListBox;
    ButtonDodatek: TButton;
    CheckNumeric: TCheckBox;
    Button4: TButton;
    ButtonDodajvse: TButton;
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
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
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
    procedure EditPogoj2Exit(Sender: TObject);
    procedure CheckNumericExit(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure ButtonPrenosClick(Sender: TObject);
    procedure ButtonDodajvseClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DBdlg: TDBdlg;
  Listmergei : Tstringlist;
  Alias1, Alias2 : String;
  Tabela1, Tabela2 : String;
  St: Integer; {števec povezav}
  PogojPrimary, PogojSecondary : Integer;
  Operacija : String;

implementation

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
  FDManager.GetConnectionDefNames(ComboAlias1.Items);
end;

procedure TDBdlg.ComboTabele1Enter(Sender: TObject);
var driver : string;
begin
//The GetTableNames method clears List and then adds to it the names of all the tables in the database referenced by ConnectionName. The Pattern parameter will limit the table names to those matching Pattern.
//For SQL servers, set SystemTables to True to obtain system tables in addition to user tables. For desktop (non-SQL) databases, set Extensions to True to include file-name extensions in the table names.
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
  FDManager.GetConnectionDefNames(ComboAlias2.Items);
end;

procedure TDBdlg.ComboAlias2Exit(Sender: TObject);
begin
  Alias2:=ComboAlias2.Text;
end;

procedure TDBdlg.ComboTabele2Enter(Sender: TObject);
var driver : string;
begin
  driver:=FDManager.GetAliasDriverName(Alias1);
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
  Tbl1.ConnectionName:=Alias1;
  Tbl1.TableName:=Tabela1;
  Tbl1.Active:=True;
end;

procedure TDBdlg.OKBtn2Click(Sender: TObject);
begin
  Tbl2.ConnectionName:=Alias2;
  Tbl2.TableName:=Tabela2;
  Tbl2.Active:=True;
end;

procedure TDBdlg.SpeedButton1Click(Sender: TObject);
begin
  ActiveControl:=DBGridTbl1;
end;

procedure TDBdlg.SpeedButton2Click(Sender: TObject);
begin
  ActiveControl:=DBGridTbl2;
end;

procedure TDBdlg.ButtonDodajClick(Sender: TObject);
begin
{Dodajamo imena povezanih polj}
  listmerge.items.Add(ListDB1.Items[ListDB2.itemIndex]+'->'+ListDB2.Items[ListDB2.itemIndex]);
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
  Tbl1.GetFieldNames(ListDB1.Items);
  Tbl2.GetFieldNames(ListDB2.Items);
finally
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
  EditPogoj1.EditText:=ListDB1.Items[ListDB1.ItemIndex];
  PogojPrimary:=ListDB1.ItemIndex; {števec polja Primary}
  if not checkNumeric.Checked then {pogoj 2 je polje}
  Begin
       EditPogoj2.EditText:=ListDB2.Items[ListDB2.ItemIndex];
       PogojSecondary:=ListDB2.ItemIndex; {števec polja secondary}
  End;
  ActiveControl:=ListOperand;
end;

procedure TDBdlg.ListOperandExit(Sender: TObject);
begin
  {Operacija  }
  Operacija:=ListOperand.Items[ListOperand.ItemIndex];{operacija <, =,..}
end;

procedure TDBdlg.EditPogoj2Exit(Sender: TObject);
begin
  if checkNumeric.Checked then {pogoj 2 je vrednost}
  Begin
       PogojSecondary:=999; {vrednost je številèna ==> upoštevamo EditPogoj2.edittext}
  End;

end;

procedure TDBdlg.CheckNumericExit(Sender: TObject);
begin
  if checkNumeric.Checked then EditPogoj2.ReadOnly:=False
  else EditPogoj2.ReadOnly:=True;
end;

procedure TDBdlg.Button4Click(Sender: TObject);
begin
  Kriterij1.clearFilter;
  Kriterij2.clearFilter;
  Tbl1.wwFilter.clear;
  Tbl2.wwFilter.clear;
  Tbl1.onFilter:=nil;
  Tbl1.refresh;
  Tbl2.onFilter:=nil;
  Tbl2.refresh;
end;

procedure TDBdlg.ButtonPrenosClick(Sender: TObject);
var i,j,x,y:Integer;
    pom, prvi, drugi:string;

begin
  inherited;
  if MessageDlg('Ali Prenesemo ? ', mtInformation, [mbYes, mbNo], 0) = mrYes then
  Begin
     Tbl1.First;
     Tbl1.DisableControls;
     Tbl2.DisableControls;
     while not Tbl1.eof do Begin
           Tbl2.Append;
           {decode Listmerge}
           for i:= 0 to st-1 do {za vsa polja povezave}
           begin
             pom:=listmergei[i];
             j:=0;
             prvi:='';
             while pom[j] <> ',' do
             begin {dobimo prvi indeks do vejice}
               if pom[j] in ['0'..'9'] then prvi:=prvi+pom[j];
               inc(j);
             end;{gremo ven z vejico}
             inc(j);
             {pa še drugi del}
             drugi:='';
             while pom[j] <> '!' do
             begin {dobimo drugi indeks do klicaja}
               if pom[j] in ['0'..'9'] then drugi:=drugi+pom[j];
               inc(j);
             end;{gremo ven }
             x:=StrToInt(prvi);
             y:=StrToInt(drugi);
             Tbl2.Fields[x]:=Tbl1.Fields[y];
           end;
           Tbl2.Post;
           Tbl1.next
     end;
  Tbl1.EnableControls;
  Tbl2.EnableControls;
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

end.

