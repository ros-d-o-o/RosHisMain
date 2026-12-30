// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'fmx.HtPreviewFrame.pas' rev: 33.00 (Windows)

#ifndef Fmx_HtpreviewframeHPP
#define Fmx_HtpreviewframeHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Types.hpp>
#include <System.UITypes.hpp>
#include <System.Classes.hpp>
#include <System.Variants.hpp>
#include <System.Math.hpp>
#include <System.ImageList.hpp>
#include <FMX.Types.hpp>
#include <FMX.Controls.hpp>
#include <FMX.Graphics.hpp>
#include <FMX.Forms.hpp>
#include <FMX.Dialogs.hpp>
#include <FMX.Ani.hpp>
#include <FMX.Layouts.hpp>
#include <FMX.Gestures.hpp>
#include <FMX.TextLayout.hpp>
#include <FMX.Menus.hpp>
#include <FMX.Edit.hpp>
#include <FMX.ImgList.hpp>
#include <FMX.Printer.hpp>
#include <FMX.StdCtrls.hpp>
#include <fmx.fhtmldraw.hpp>
#include <FMX.TabControl.hpp>
#include <FMX.Controls.Presentation.hpp>
#include <fmx.fhtmlgraph.hpp>
#include <Winapi.ShellAPI.hpp>
#include <fmx.fhtmlcomp.hpp>
#include <htmlpars.hpp>
#include <fmx.fhttables.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>
#include <fmx.htcanvasfmx.hpp>
#include <htcanvas.hpp>
#include <htxml.hpp>

//-- user supplied -----------------------------------------------------------

namespace Fmx
{
namespace Htpreviewframe
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS THtPreviewFrameFMX;
//-- type declarations -------------------------------------------------------
class PASCALIMPLEMENTATION THtPreviewFrameFMX : public Fmx::Forms::TFrame
{
	typedef Fmx::Forms::TFrame inherited;
	
__published:
	Fmx::Stdctrls::TPanel* pnlMain;
	Fmx::Imglist::TImageList* ImageList1;
	Fmx::Stdctrls::TPanel* Panel1;
	Fmx::Tabcontrol::TTabControl* TabControl1;
	Fmx::Tabcontrol::TTabItem* TabItem1;
	Fmx::Stdctrls::TSplitter* Splitter1;
	Fmx::Stdctrls::TPanel* Panel2;
	Fmx::Fhtmlcomp::THtPanel* VRuler;
	Fmx::Fhtmlcomp::THtPanel* HRuler;
	Fmx::Fhtmlcomp::THtPanel* PreviewPanel;
	Fmx::Fhtmlcomp::THtPanel* ThumbPanel;
	Fmx::Stdctrls::TToolBar* ToolBar1;
	Fmx::Printer::TPageSetupDialog* PageSetupDialog1;
	Fmx::Stdctrls::TSpeedButton* PrintBtn;
	Fmx::Stdctrls::TSpeedButton* SaveAsBtn;
	Fmx::Stdctrls::TSpeedButton* ScaletoFitBtn;
	Fmx::Stdctrls::TLabel* PAgeCountLabel;
	Fmx::Edit::TEdit* PageEdit;
	Fmx::Stdctrls::TSpeedButton* PrevPageBtn;
	Fmx::Stdctrls::TSpeedButton* EmailBtn;
	Fmx::Stdctrls::TSpeedButton* BrowserBtn;
	Fmx::Stdctrls::TSpeedButton* CopyBtn;
	Fmx::Stdctrls::TSpeedButton* FindBtn;
	Fmx::Stdctrls::TSpeedButton* SplitViewBtn;
	Fmx::Menus::TPopupMenu* SaveAsMenu;
	Fmx::Menus::TMenuItem* SaveAsHTML;
	Fmx::Menus::TMenuItem* SaveAsPDF;
	Fmx::Menus::TMenuItem* SaveAsCSV;
	Fmx::Stdctrls::TSpeedButton* ZoomBoxBtn;
	Fmx::Stdctrls::TSpeedButton* NextPageBtn;
	Fmx::Menus::TPopupMenu* ZoomMenu;
	Fmx::Menus::TMenuItem* ZoomItem;
	Fmx::Menus::TMenuItem* MenuItem2;
	Fmx::Menus::TMenuItem* MenuItem3;
	Fmx::Menus::TMenuItem* Z100;
	Fmx::Menus::TMenuItem* MenuItem5;
	Fmx::Menus::TMenuItem* MenuItem6;
	Fmx::Menus::TMenuItem* MenuItem7;
	Fmx::Menus::TMenuItem* MenuItem8;
	Fmx::Menus::TMenuItem* MenuItem9;
	Fmx::Menus::TMenuItem* MenuItem10;
	Fmx::Menus::TMenuItem* MenuItem11;
	Fmx::Printer::TPrintDialog* PrintDialog1;
	Fmx::Dialogs::TSaveDialog* SaveDialog;
	Fmx::Stdctrls::TSpeedButton* PageSetupBtn;
	Fmx::Stdctrls::TSpeedButton* ViewModeBtn;
	Fmx::Menus::TPopupMenu* ModeMenu;
	Fmx::Menus::TMenuItem* PagesMode;
	Fmx::Menus::TMenuItem* ColumnsMode;
	Fmx::Menus::TMenuItem* ContinuousModeItem;
	void __fastcall FormKeyDown(System::TObject* Sender, System::Word &Key, System::WideChar &KeyChar, System::Classes::TShiftState Shift);
	void __fastcall NextPageBtnClick(System::TObject* Sender);
	void __fastcall PageSetupBtnClick(System::TObject* Sender);
	Htcanvas::THtImage* __fastcall PreviewPanelGetImageObject(Fmx::Fhtmldraw::THtDocument* Sender, const System::UnicodeString Url, Fmx::Fhtmldraw::TElement* Element);
	void __fastcall VRulerPaint(System::TObject* Sender, Fmx::Graphics::TCanvas* Canvas, const System::Types::TRectF &ARect);
	void __fastcall HRulerPaint(System::TObject* Sender, Fmx::Graphics::TCanvas* Canvas, const System::Types::TRectF &ARect);
	void __fastcall SaveAsBtnClick(System::TObject* Sender);
	void __fastcall ZoomItemClick(System::TObject* Sender);
	void __fastcall ZoomBoxBtnClick(System::TObject* Sender);
	void __fastcall SplitViewBtnClick(System::TObject* Sender);
	void __fastcall PrintBtnClick(System::TObject* Sender);
	void __fastcall SaveAsHTMLClick(System::TObject* Sender);
	void __fastcall SaveAsCSVClick(System::TObject* Sender);
	void __fastcall BrowserBtnClick(System::TObject* Sender);
	void __fastcall CopyBtnClick(System::TObject* Sender);
	void __fastcall ViewModeBtnClick(System::TObject* Sender);
	void __fastcall PagesModeClick(System::TObject* Sender);
	void __fastcall PreviewPanelMouseWheel(System::TObject* Sender, System::Classes::TShiftState Shift, int WheelDelta, bool &Handled);
	void __fastcall PreviewPanelElementClick(Fmx::Fhtmldraw::TElement* Sender);
	void __fastcall PrevPageBtnClick(System::TObject* Sender);
	void __fastcall ThumbPanelElementClick(Fmx::Fhtmldraw::TElement* Sender);
	
private:
	System::UnicodeString Report;
	System::UnicodeString MarginStyle;
	System::UnicodeString AdditionalStyle;
	int Zoom;
	Fmx::Fhtmldraw::THtDocument* PrintDoc;
	Htmlcss::TCSSOrientation Orientation;
	Htmlcss::TCSSOrientation MultipageOrientation;
	System::UnicodeString PageSize;
	int HPages;
	int VPages;
	int SelectedCount;
	bool ColumnMode;
	bool ContinuousMode;
	int DPI;
	int ColumnPageWidth;
	void __fastcall GeneratePreview();
	void __fastcall ColumnChangePage(bool Next, int SetPage = 0xffffffff);
	void __fastcall DrawVRuler(Fmx::Graphics::TCanvas* Canvas, const System::Types::TRectF &R, int PageOffset, float Offset, float Scale, int DPI, float Mouse);
	void __fastcall DrawHRuler(Fmx::Graphics::TCanvas* Canvas, const System::Types::TRectF &R, int PageOffset, float Offset, float Scale, int DPI, float Mouse);
	
public:
	__fastcall virtual THtPreviewFrameFMX(System::Classes::TComponent* AOwner);
	__fastcall virtual ~THtPreviewFrameFMX();
	void __fastcall Prepare(const System::UnicodeString AReport, Fmx::Fhtmldraw::THtDocument* ASourceDoc = (Fmx::Fhtmldraw::THtDocument*)(0x0), const System::UnicodeString AAdditionalStyle = System::UnicodeString());
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE THtPreviewFrameFMX* HtPreviewFrameFMX;
extern DELPHI_PACKAGE void __fastcall ShowHtPrintPreview(Fmx::Fhtmldraw::THtDocument* ADocument, const System::UnicodeString AStyles = System::UnicodeString(), const System::UnicodeString ACaption = L"Print Preview", int AWidth = 0x4b0, int AHeight = 0x320)/* overload */;
extern DELPHI_PACKAGE void __fastcall ShowHtPrintPreview(const System::UnicodeString AReport, const System::UnicodeString AStyles = System::UnicodeString(), const System::UnicodeString ACaption = L"Print Preview", int AWidth = 0x4b0, int AHeight = 0x320)/* overload */;
}	/* namespace Htpreviewframe */
}	/* namespace Fmx */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX_HTPREVIEWFRAME)
using namespace Fmx::Htpreviewframe;
#endif
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_FMX)
using namespace Fmx;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// Fmx_HtpreviewframeHPP
