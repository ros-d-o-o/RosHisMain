// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htrtf.pas' rev: 33.00 (Windows)

#ifndef HtrtfHPP
#define HtrtfHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.SysUtils.hpp>
#include <System.Classes.hpp>
#include <System.IniFiles.hpp>
#include <System.ZLib.hpp>
#include <htutils.hpp>
#include <htmlpars.hpp>
#include <htmlcss.hpp>
#include <htxml.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htrtf
{
//-- forward type declarations -----------------------------------------------
struct TRTFToken;
class DELPHICLASS TRTFTokenizer;
class DELPHICLASS TRTFFont;
class DELPHICLASS TRTFSection;
class DELPHICLASS TRTFStackItem;
class DELPHICLASS TRTFStack;
struct TRTFPara;
struct TRTFTable;
class DELPHICLASS TRTFParser;
class DELPHICLASS TDOCXNumbering;
struct TZipHeader;
struct TZipHeaderEnd;
class DELPHICLASS TZipFile;
class DELPHICLASS TXZDecompressionStream;
class DELPHICLASS TDOCXConverter;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TRTFTokenType : unsigned char { rtGroupStart, rtGroupEnd, rtString, rtUString, rtControlword, rtControlSymbol, rtCRLF, rtSemicolon };

struct DECLSPEC_DRECORD TRTFToken
{
public:
	TRTFTokenType CType;
	System::UnicodeString Name;
	int Param;
	int StartPos;
	int EndPos;
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TRTFTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htmlpars::TStringParser* SP;
	int OpenCount;
	int CodePage;
	void __fastcall Next(TRTFTokenType TT);
	void __fastcall ReadControl();
	void __fastcall ReadString();
	
public:
	bool Empty;
	TRTFToken Token;
	__fastcall TRTFTokenizer(const System::UnicodeString s);
	__fastcall virtual ~TRTFTokenizer();
	bool __fastcall NextToken();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TRTFFont : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString FontName;
	int Codepage;
public:
	/* TObject.Create */ inline __fastcall TRTFFont() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TRTFFont() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TRTFSection : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::UnicodeString __fastcall GetValue(const System::UnicodeString PropName);
	
protected:
	System::Classes::TStringList* SL;
	
public:
	__fastcall TRTFSection();
	__fastcall virtual ~TRTFSection();
	void __fastcall Clear();
	void __fastcall Assign(TRTFSection* const Source);
	void __fastcall AddProperty(const System::UnicodeString PropName, const System::UnicodeString PropValue);
	System::UnicodeString __fastcall AsString();
	__property System::UnicodeString Values[const System::UnicodeString PropName] = {read=GetValue};
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TRTFStackItem : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	TRTFSection* Para;
	TRTFSection* Section;
	int CodePage;
	__fastcall TRTFStackItem(TRTFSection* const APara, TRTFSection* const ASection, int ACodePage);
	__fastcall virtual ~TRTFStackItem();
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TRTFStack : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htutils::THtObjectList* L;
	
public:
	__fastcall TRTFStack();
	__fastcall virtual ~TRTFStack();
	void __fastcall Push(TRTFSection* APara, TRTFSection* ASection, int ACodePage);
	void __fastcall Pop(TRTFSection* APAra, TRTFSection* ASection, int &ACodePage);
};

#pragma pack(pop)

struct DECLSPEC_DRECORD TRTFPara
{
public:
	bool InTable;
};


enum DECLSPEC_DENUM TTableState : unsigned char { stNone, stTable, stRow, stCell };

struct DECLSPEC_DRECORD TRTFTable
{
public:
	TTableState State;
	bool LastRow;
	bool CellEnd;
	System::StaticArray<int, 4> CellBorder;
	System::UnicodeString CellWidth;
	System::UnicodeString BGColor;
	int CellColSpan;
	void __fastcall Reset();
	System::UnicodeString __fastcall CellBorderStyle();
};


typedef System::DynamicArray<System::Byte> _dt_Htrtf_1;
typedef void __fastcall (__closure *TRTFPrepareImageEvent)(System::TObject* Sender, _dt_Htrtf_1 &PictData, System::UnicodeString &Ext, int Width, int Height);

class PASCALIMPLEMENTATION TRTFParser : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<unsigned> _TRTFParser__1;
	
	
private:
	_TRTFParser__1 ColorTable;
	System::Classes::TStringList* FontTable;
	Htutils::TFastStringList* Styles;
	bool ParaHasText;
	int ImageIndex;
	bool fEmbedImages;
	TRTFPrepareImageEvent fOnPrepareImage;
	bool __fastcall ProcessControlWord();
	void __fastcall ProcessControlSymbol();
	void __fastcall ReadColorTable();
	void __fastcall ReadFontTable();
	void __fastcall ReadFont();
	void __fastcall SkipGroup();
	void __fastcall ReadGroup();
	void __fastcall ReadStyles();
	void __fastcall ReadStyle();
	void __fastcall ReadShape();
	void __fastcall Write(const System::UnicodeString s);
	void __fastcall NewPara(bool DoReset, bool ForcePara = false);
	int __fastcall ReadBorder();
	int __fastcall FindCodePage(int Lang);
	System::UnicodeString __fastcall LangDecode(const System::UnicodeString s);
	int __fastcall FindCharset(int Charset);
	void __fastcall FlushSectiontext();
	void __fastcall _SetCodePage(const int Value);
	
protected:
	int DefFont;
	TRTFPara Para;
	System::UnicodeString SectionText;
	System::Classes::TStringList* ParaText;
	TRTFTable Table;
	System::StaticArray<int, 4> BodyMargins;
	int fCodePage;
	int fDocCodePage;
	bool fIsFontCodepage;
	bool fRTL;
	System::UnicodeString BottomHTML;
	System::Classes::TStringList* DefaultParaStyles;
	bool InPard;
	TRTFStack* Stack;
	TRTFSection* ParaStyle;
	TRTFSection* SectionStyle;
	void __fastcall PushStyles();
	void __fastcall PopStyles();
	void __fastcall AddSectionProperty(const System::UnicodeString PropName, const System::UnicodeString PropValue);
	
public:
	TRTFTokenizer* Tokenizer;
	Htutils::TFastString* OutStream;
	System::UnicodeString RTFCharacterSet;
	System::UnicodeString RootDirectory;
	__fastcall TRTFParser(const System::UnicodeString s);
	__fastcall virtual ~TRTFParser();
	void __fastcall Parse();
	System::UnicodeString __fastcall Style();
	__property bool EmbedImages = {read=fEmbedImages, write=fEmbedImages, nodefault};
	__property TRTFPrepareImageEvent OnPrepareImage = {read=fOnPrepareImage, write=fOnPrepareImage};
	__property int CodePage = {read=fCodePage, write=_SetCodePage, nodefault};
	__classmethod System::UnicodeString __fastcall ConvertFile(const System::UnicodeString FileName, TRTFPrepareImageEvent PrepareImage = 0x0);
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TDOCXNumbering : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htxml::THtXMLNode* Node;
	Htxml::THtXMLNode* Base;
	System::Classes::TStringList* List;
	System::StaticArray<int, 21> Values;
	System::StaticArray<Htmlcss::TListStyleType, 21> ListTypes;
	System::StaticArray<Htxml::THtXMLNode*, 21> ParaStyles;
	
public:
	__fastcall TDOCXNumbering(Htxml::THtXMLNode* const ANode, System::Classes::TStringList* const AList);
	void __fastcall Process(int ALevel);
	System::UnicodeString __fastcall AsString(int ALevel);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TDOCXNumbering() { }
	
};

#pragma pack(pop)

#pragma pack(push,1)
struct DECLSPEC_DRECORD TZipHeader
{
public:
	System::Word MadeByVersion;
	System::Word RequiredVersion;
	System::Word Flag;
	System::Word CompressionMethod;
	unsigned ModifiedDateTime;
	unsigned CRC32;
	unsigned CompressedSize;
	unsigned UncompressedSize;
	System::Word FileNameLength;
	System::Word ExtraFieldLength;
	System::Word FileCommentLength;
	System::Word DiskNumberStart;
	System::Word InternalAttributes;
	unsigned ExternalAttributes;
	unsigned LocalHeaderOffset;
	System::DynamicArray<System::Byte> FileName;
	System::DynamicArray<System::Byte> ExtraField;
	System::DynamicArray<System::Byte> FileComment;
};
#pragma pack(pop)


typedef TZipHeader *PZipHeader;

#pragma pack(push,1)
struct DECLSPEC_DRECORD TZipHeaderEnd
{
public:
	System::Word DiskNumber;
	System::Word CentralDirStartDisk;
	System::Word NumEntriesThisDisk;
	System::Word CentralDirEntries;
	unsigned CentralDirSize;
	unsigned CentralDirOffset;
	System::Word CommentLength;
};
#pragma pack(pop)


class PASCALIMPLEMENTATION TZipFile : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TZipHeader> _TZipFile__1;
	
	
protected:
	__int64 FEndFileData;
	_TZipFile__1 Files;
	System::Classes::TStream* FStream;
	System::DynamicArray<System::Byte> FComment;
	__int64 FStartFileData;
	void __fastcall ReadHeader();
	bool __fastcall LocateHeaderEnd(TZipHeaderEnd &Header);
	void __fastcall ReadLocalHeader(int Index, /* out */ System::Classes::TStream* &Stream, /* out */ TZipHeader &LocalHeader);
	
public:
	void __fastcall Open(System::Classes::TStream* ZipStream);
	int __fastcall Indexof(const System::UnicodeString FileName);
	void __fastcall Read(const System::UnicodeString FileName, /* out */ System::DynamicArray<System::Byte> &Bytes);
public:
	/* TObject.Create */ inline __fastcall TZipFile() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TZipFile() { }
	
};


class PASCALIMPLEMENTATION TXZDecompressionStream : public System::Zlib::TCustomZStream
{
	typedef System::Zlib::TCustomZStream inherited;
	
protected:
	System::Zlib::z_stream FZStream;
	System::DynamicArray<System::Byte> FBuffer;
	System::Classes::TStream* FStream;
	__int64 FStreamPos;
	
public:
	__fastcall virtual TXZDecompressionStream(System::Classes::TStream* source, int WindowBits);
	__fastcall virtual ~TXZDecompressionStream();
	virtual int __fastcall Read(void *buffer, int count)/* overload */;
	virtual int __fastcall Write(const void *Buffer, int Count)/* overload */;
	/* Hoisted overloads: */
	
public:
	inline int __fastcall  Read(System::DynamicArray<System::Byte> Buffer, int Offset, int Count){ return System::Classes::TStream::Read(Buffer, Offset, Count); }
	inline int __fastcall  Read(System::DynamicArray<System::Byte> &Buffer, int Count){ return System::Classes::TStream::Read(Buffer, Count); }
	inline int __fastcall  Write(const System::DynamicArray<System::Byte> Buffer, int Offset, int Count){ return System::Classes::TStream::Write(Buffer, Offset, Count); }
	inline int __fastcall  Write(const System::DynamicArray<System::Byte> Buffer, int Count){ return System::Classes::TStream::Write(Buffer, Count); }
	
};


class PASCALIMPLEMENTATION TDOCXConverter : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htxml::THtXMLNode* fDoc;
	Htxml::THtXMLNode* fStyles;
	Htxml::THtXMLNode* fRels;
	Htxml::THtXMLNode* fNumbers;
	System::Classes::TStream* fInStream;
	Htutils::TFastString* fOut;
	System::UnicodeString fTagClass;
	System::UnicodeString fCellBorder;
	System::UnicodeString fCellPaddings;
	System::UnicodeString fColSpan;
	System::UnicodeString fNumID;
	System::UnicodeString fNumLevel;
	bool fRowIsHeader;
	bool fRowSpanStart;
	bool fRowSpanContinue;
	System::UnicodeString fParaStart;
	System::UnicodeString fParaEnd;
	System::UnicodeString fParaIdent;
	System::UnicodeString fDefaultParaStyle;
	System::UnicodeString fBodyStyle;
	Htxml::THtXMLNode* fDefTableStyle;
	System::UnicodeString fLastSpanStyle;
	System::Classes::TStringList* fNumList;
	bool fHasHeader;
	bool fHasFooter;
	TZipFile* fZip;
	int fPageNum;
	System::UnicodeString TextFrameProps;
	System::Inifiles::TStringHash* fStyleTable;
	System::UnicodeString SpecialFieldText;
	TRTFPrepareImageEvent fOnPrepareImage;
	void __fastcall ConvertNode(Htxml::THtXMLNode* const XN, System::UnicodeString &ListNum);
	System::UnicodeString __fastcall ProptoStyle(Htxml::THtXMLNode* const PN, bool UseInherited, bool IsParaDefault = false);
	System::UnicodeString __fastcall DecodeBorder(Htxml::THtXMLNode* const BN);
	System::UnicodeString __fastcall DecodeBorderSide(Htxml::THtXMLNode* const BS);
	void __fastcall DecodeStyles();
	void __fastcall DecodeStyle(Htxml::THtXMLNode* const SN);
	System::RawByteString __fastcall GetImageData(const System::UnicodeString RelID, System::UnicodeString &ImageName);
	void __fastcall AddDrawing(Htxml::THtXMLNode* const DN);
	void __fastcall DecodeColumns(Htxml::THtXMLNode* const CN);
	void __fastcall GetInheritedProps(const System::UnicodeString ID);
	void __fastcall GetTableProps(Htxml::THtXMLNode* const StyleNode);
	System::UnicodeString __fastcall DecodePadding(Htxml::THtXMLNode* const BN);
	Htxml::THtXMLNode* __fastcall ReadXMLFile(TZipFile* const AZip, const System::UnicodeString AFile);
	TDOCXNumbering* __fastcall GetNumbering(const System::UnicodeString NumID);
	System::UnicodeString __fastcall GetHeaderFooter(const System::UnicodeString RelID);
	void __fastcall AddPict(Htxml::THtXMLNode* const DN);
	void __fastcall Convert();
	Htxml::THtXMLNode* __fastcall FindStyle(const System::UnicodeString ID);
	
public:
	__fastcall TDOCXConverter();
	__fastcall virtual ~TDOCXConverter();
	void __fastcall ParseFile(const System::UnicodeString AFileName);
	void __fastcall ParseBytes(const System::DynamicArray<System::Byte> ABytes);
	void __fastcall ParseStream(System::Classes::TStream* const Stream);
	__classmethod System::UnicodeString __fastcall ConvertFile(const System::UnicodeString FileName, TRTFPrepareImageEvent AOnPrepareImage = 0x0);
	__classmethod System::UnicodeString __fastcall ConvertStream(System::Classes::TStream* const Stream);
	__property Htutils::TFastString* OutString = {read=fOut};
	__property TRTFPrepareImageEvent OnPrepareImage = {read=fOnPrepareImage, write=fOnPrepareImage};
};


//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::UnicodeString __fastcall RTFStringtoHTML(const System::UnicodeString RTFString);
extern DELPHI_PACKAGE System::UnicodeString __fastcall DocXtoHTML(const System::DynamicArray<System::Byte> DocX);
}	/* namespace Htrtf */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTRTF)
using namespace Htrtf;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtrtfHPP
