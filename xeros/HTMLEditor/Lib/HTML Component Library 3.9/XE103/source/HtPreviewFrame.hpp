// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'HtPreviewFrame.pas' rev: 33.00 (Windows)

#ifndef HtpreviewframeHPP
#define HtpreviewframeHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.Messages.hpp>
#include <System.SysUtils.hpp>
#include <System.Variants.hpp>
#include <System.Classes.hpp>
#include <System.Types.hpp>
#include <System.Math.hpp>
#include <Winapi.ShellAPI.hpp>
#include <htmlcomp.hpp>
#include <Vcl.Graphics.hpp>
#include <Vcl.Controls.hpp>
#include <Vcl.Forms.hpp>
#include <Vcl.Dialogs.hpp>
#include <Vcl.Menus.hpp>
#include <Vcl.StdCtrls.hpp>
#include <Vcl.ImgList.hpp>
#include <Vcl.ComCtrls.hpp>
#include <Vcl.ExtCtrls.hpp>
#include <Vcl.ToolWin.hpp>
#include <Vcl.Clipbrd.hpp>
#include <Winapi.CommDlg.hpp>
#include <Vcl.Printers.hpp>
#include <System.Win.Registry.hpp>
#include <Vcl.Themes.hpp>
#include <htmlcss.hpp>
#include <htutils.hpp>
#include <htmldraw.hpp>
#include <htmlgraph.hpp>
#include <httables.hpp>
#include <htcanvas.hpp>
#include <htxml.hpp>
#include <htresource.hpp>
#include <httextedit.hpp>
#include <htmailsend.hpp>
#include <htmailfrm.hpp>
#include <htmlpars.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htpreviewframe
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TMetaSearchRec;
class DELPHICLASS TMetaSearch;
class DELPHICLASS THtPrintPreview;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION TMetaSearchRec : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString meta;
	System::Types::TRectF R;
	int Page;
	Htmldraw::TElement* E;
public:
	/* TObject.Create */ inline __fastcall TMetaSearchRec() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TMetaSearchRec() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TMetaSearch : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	Htutils::THtObjectList* L;
	bool found;
	bool all;
	System::UnicodeString s;
	System::Types::TRectF R;
	int Page;
	__fastcall virtual TMetaSearch();
	__fastcall virtual ~TMetaSearch();
	void __fastcall Assign(TMetaSearch* Source);
	void __fastcall Add(const System::UnicodeString s1, const System::Types::TRectF &R1, int APage, Htmldraw::TElement* E = (Htmldraw::TElement*)(0x0));
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtPrintPreview : public Vcl::Forms::TFrame
{
	typedef Vcl::Forms::TFrame inherited;
	
__published:
	Vcl::Comctrls::TToolBar* ToolBar1;
	Vcl::Comctrls::TToolButton* SaveAsBtn;
	Vcl::Comctrls::TToolButton* BrowserBtn;
	Vcl::Comctrls::TToolButton* CopyBtn;
	Vcl::Comctrls::TToolButton* FindBtn;
	Vcl::Comctrls::TToolButton* PageSetupBtn;
	Vcl::Comctrls::TToolButton* PrintBtn;
	Vcl::Comctrls::TToolButton* PrevPageBtn;
	Vcl::Stdctrls::TEdit* PageEdit;
	Vcl::Comctrls::TToolButton* NextPageBtn;
	Vcl::Comctrls::TToolButton* ZoomBoxBtn;
	Vcl::Comctrls::TToolButton* CloseBtn;
	Vcl::Controls::TImageList* ImageList1;
	Vcl::Menus::TPopupMenu* ZoomMenu;
	Vcl::Menus::TMenuItem* z25;
	Vcl::Menus::TMenuItem* z50;
	Vcl::Menus::TMenuItem* z75;
	Vcl::Menus::TMenuItem* Z100;
	Vcl::Menus::TMenuItem* Z125;
	Vcl::Menus::TMenuItem* Z150;
	Vcl::Menus::TMenuItem* Z200;
	Vcl::Dialogs::TFindDialog* FindDialog;
	Vcl::Dialogs::TPrintDialog* PrintDialog;
	Vcl::Dialogs::TSaveDialog* SaveDialog;
	Vcl::Menus::TPopupMenu* SaveAsMenu;
	Vcl::Menus::TMenuItem* SaveAsHTML;
	Vcl::Menus::TMenuItem* SaveAsPDF;
	Vcl::Extctrls::TSplitter* Splitter1;
	Vcl::Comctrls::TToolButton* SplitViewBtn;
	Vcl::Menus::TMenuItem* zPageWidth;
	Vcl::Menus::TMenuItem* zFittoWindow;
	Vcl::Menus::TMenuItem* N1;
	Vcl::Menus::TMenuItem* zTwoPages;
	Vcl::Stdctrls::TLabel* PageCountLabel;
	Vcl::Comctrls::TToolButton* PagesMergingBtn;
	Vcl::Menus::TPopupMenu* PagesMenu;
	Vcl::Menus::TMenuItem* P1;
	Vcl::Menus::TMenuItem* P2;
	Vcl::Menus::TMenuItem* P4;
	Vcl::Menus::TMenuItem* P6;
	Vcl::Menus::TMenuItem* SaveAsCSV;
	Vcl::Comctrls::TToolButton* EmailBtn;
	Vcl::Extctrls::TPanel* Panel1;
	Htmlcomp::THtPanel* VRuler;
	Htmlcomp::THtPanel* HRuler;
	Htmlcomp::THtPanel* PreviewPanel;
	Vcl::Comctrls::TPageControl* PageControl1;
	Vcl::Comctrls::TTabSheet* ThumbnailsPage;
	Vcl::Comctrls::TTabSheet* SearchPage;
	Htmlcomp::THtPanel* ThumbPanel;
	Htmlcomp::THtPanel* SearchPanel;
	Vcl::Extctrls::TPanel* Panel2;
	Vcl::Stdctrls::TEdit* SearchEdit;
	Vcl::Extctrls::TTimer* SearchTimer;
	Vcl::Comctrls::TToolButton* ScaletoFitBtn;
	Vcl::Comctrls::TToolButton* ViewModeBtn;
	Vcl::Menus::TPopupMenu* ModeMenu;
	Vcl::Menus::TMenuItem* PagesModeItem;
	Vcl::Menus::TMenuItem* ColumnsModeItem;
	Vcl::Menus::TMenuItem* zContinuous;
	void __fastcall PrintBtnClick(System::TObject* Sender);
	void __fastcall SaveAsClick(System::TObject* Sender);
	void __fastcall BrowserBtnClick(System::TObject* Sender);
	void __fastcall CopyBtnClick(System::TObject* Sender);
	void __fastcall PageSetupBtnClick(System::TObject* Sender);
	void __fastcall z25Click(System::TObject* Sender);
	void __fastcall CloseBtnClick(System::TObject* Sender);
	void __fastcall FindBtnClick(System::TObject* Sender);
	void __fastcall FindDialogFind(System::TObject* Sender);
	void __fastcall PreviewPanelAfterPaint(System::TObject* Sender);
	void __fastcall SplitViewBtnClick(System::TObject* Sender);
	void __fastcall PrevPageBtnClick(System::TObject* Sender);
	void __fastcall P1Click(System::TObject* Sender);
	void __fastcall ThumbPanelElementClick(Htmldraw::TElement* Sender);
	void __fastcall FindDialogClose(System::TObject* Sender);
	void __fastcall HRulerAfterPaint(System::TObject* Sender);
	void __fastcall PreviewPanelMouseMove(System::TObject* Sender, System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall VRulerAfterPaint(System::TObject* Sender);
	void __fastcall SearchEditChange(System::TObject* Sender);
	void __fastcall SearchTimerTimer(System::TObject* Sender);
	void __fastcall SearchPanelUrlClick(Htmldraw::TElement* Sender);
	void __fastcall PreviewPanelElementClick(Htmldraw::TElement* Sender);
	void __fastcall zContinuousClick(System::TObject* Sender);
	void __fastcall PreviewPanelVScrollBarPaint(Htmlcomp::THtScrollingStyleHook* Sender, HDC DC);
	void __fastcall EmailBtnClick(System::TObject* Sender);
	void __fastcall SaveAsCSVClick(System::TObject* Sender);
	void __fastcall ScaletoFitBtnClick(System::TObject* Sender);
	void __fastcall PreviewPanelKeyDown(System::TObject* Sender, System::Word &Key, System::Classes::TShiftState Shift);
	void __fastcall PreviewPanelMouseWheel(System::TObject* Sender, System::Classes::TShiftState Shift, int WheelDelta, const System::Types::TPoint &MousePos, bool &Handled);
	void __fastcall PreviewPanelResize(System::TObject* Sender);
	
private:
	NativeUInt FDevMode;
	System::WideChar *FDevice;
	System::WideChar *FDriver;
	System::WideChar *FPort;
	TMetaSearch* SearchData;
	System::Classes::TList* SearchList;
	Htxml::THtXMLNode* LocalXML;
	bool ContinuousMode;
	int DPI;
	int ColumnPageWidth;
	void __fastcall GeneratePreview();
	void __fastcall UpdateSelectedLabel();
	void __fastcall DrawHRuler(Vcl::Graphics::TCanvas* Canvas, const System::Types::TRect &R, int PageOffset, float Offset, float Scale, int DPI, float Mouse);
	void __fastcall DrawVRuler(Vcl::Graphics::TCanvas* Canvas, const System::Types::TRect &R, int PageOffset, float Offset, float Scale, int DPI, float Mouse);
	void __fastcall SearchAll(const System::UnicodeString s);
	MESSAGE void __fastcall WMTextChanged(Winapi::Messages::TMessage &Message);
	void __fastcall SearchContinuous(const System::UnicodeString s);
	Htcanvas::THtImage* __fastcall GetImageObject(Htmldraw::THtDocument* Sender, const System::UnicodeString Url, Htmldraw::TElement* Element);
	void __fastcall ColumnChangePage(bool Next, int SetPage = 0xffffffff);
	void __fastcall LoadfromRegistry();
	void __fastcall SavetoRegistry();
	
public:
	System::UnicodeString Report;
	System::UnicodeString MarginStyle;
	System::UnicodeString AdditionalStyle;
	int Zoom;
	Htmldraw::THtDocument* PrintDoc;
	Htmlcss::TCSSOrientation Orientation;
	Htmlcss::TCSSOrientation MultipageOrientation;
	System::UnicodeString PageSize;
	int HPages;
	int VPages;
	int SelectedCount;
	bool ColumnMode;
	__fastcall virtual THtPrintPreview(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtPrintPreview();
	virtual void __fastcall CreateParams(Vcl::Controls::TCreateParams &Params);
	void __fastcall Prepare(const System::UnicodeString AReport, Htmldraw::THtDocument* ASourceDoc = (Htmldraw::THtDocument*)(0x0), const System::UnicodeString AAdditionalStyle = System::UnicodeString());
	void __fastcall SavePDF(const System::UnicodeString FileName);
	void __fastcall ClearSelection();
	System::UnicodeString __fastcall Translate(const System::UnicodeString id, const System::UnicodeString Default);
	void __fastcall LocalizeForm(Vcl::Controls::TControl* F, Htxml::THtXMLNode* XN);
public:
	/* TWinControl.CreateParented */ inline __fastcall THtPrintPreview(HWND ParentWindow) : Vcl::Forms::TFrame(ParentWindow) { }
	
};


//-- var, const, procedure ---------------------------------------------------
static const System::Word WM_TEXTCHANGED = System::Word(0x401);
extern DELPHI_PACKAGE System::ResourceString _sSelected;
#define Htpreviewframe_sSelected System::LoadResourceString(&Htpreviewframe::_sSelected)
extern DELPHI_PACKAGE void __fastcall ShowHtPrintPreview(Htmldraw::THtDocument* ADocument, const System::UnicodeString AStyles = System::UnicodeString(), const System::UnicodeString ACaption = L"Print Preview", int AWidth = 0x4b0, int AHeight = 0x320)/* overload */;
extern DELPHI_PACKAGE void __fastcall ShowHtPrintPreview(const System::UnicodeString AReport, const System::UnicodeString AStyles = System::UnicodeString(), const System::UnicodeString ACaption = L"Print Preview", int AWidth = 0x4b0, int AHeight = 0x320)/* overload */;
}	/* namespace Htpreviewframe */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTPREVIEWFRAME)
using namespace Htpreviewframe;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtpreviewframeHPP
