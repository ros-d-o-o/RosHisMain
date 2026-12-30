// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htqrcode.pas' rev: 33.00 (Windows)

#ifndef HtqrcodeHPP
#define HtqrcodeHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htqrcode
{
//-- forward type declarations -----------------------------------------------
__interface DELPHIINTERFACE IQrSegment;
typedef System::DelphiInterface<IQrSegment> _di_IQrSegment;
__interface DELPHIINTERFACE IQrCode;
typedef System::DelphiInterface<IQrCode> _di_IQrCode;
class DELPHICLASS TQrCode;
class DELPHICLASS TQRCodeElement;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TQRCodeEcc : unsigned char { eccMedium, eccLow, eccHigh, eccQuartile };

typedef System::DynamicArray<int> TQRCodeGenLibInt32Array;

typedef System::DynamicArray<TQRCodeGenLibInt32Array> TQRCodeGenLibMatrixInt32Array;

enum DECLSPEC_DENUM TQrSegmentMode : unsigned char { qsmNumeric = 1, qsmAlphaNumeric, qsmByte = 4, qsmKanji = 8, qsmEci = 7 };

__interface  INTERFACE_UUID("{2447C529-F7E7-4E6C-B21F-81E2455DA8B6}") IQrSegment  : public System::IInterface 
{
	virtual TQrSegmentMode __fastcall GetMode() = 0 ;
	__property TQrSegmentMode Mode = {read=GetMode};
	virtual int __fastcall GetNumChars() = 0 ;
	__property int NumChars = {read=GetNumChars};
	virtual int __fastcall GetBitLength() = 0 ;
	__property int BitLength = {read=GetBitLength};
	virtual TQRCodeGenLibInt32Array __fastcall GetData() = 0 ;
	__property TQRCodeGenLibInt32Array Data = {read=GetData};
};

typedef System::DynamicArray<_di_IQrSegment> TQRSegmentArray;

__interface  INTERFACE_UUID("{BD801EA2-0A27-46B0-B1CB-0AD8A3EC71AE}") IQrCode  : public System::IInterface 
{
	virtual int __fastcall GetVersion() = 0 ;
	__property int Version = {read=GetVersion};
	virtual int __fastcall GetSize() = 0 ;
	__property int Size = {read=GetSize};
	virtual int __fastcall GetMask() = 0 ;
	__property int Mask = {read=GetMask};
	virtual TQRCodeGenLibInt32Array __fastcall GetModules() = 0 ;
	__property TQRCodeGenLibInt32Array Modules = {read=GetModules};
	virtual bool __fastcall GetModule(int Ax, int Ay) = 0 ;
	virtual System::UnicodeString __fastcall ToSvgString(unsigned ABorder, int AWidth, const System::UnicodeString AClass = System::UnicodeString(), const System::UnicodeString AStyle = System::UnicodeString()) = 0 ;
};

#pragma pack(push,4)
class PASCALIMPLEMENTATION TQrCode : public System::TInterfacedObject
{
	typedef System::TInterfacedObject inherited;
	
public:
	int FVersion;
	int FSize;
	int FMask;
	TQRCodeEcc FErrorCorrectionLevel;
	TQRCodeGenLibInt32Array FModules;
	unsigned FBackgroundColor;
	unsigned FForegroundColor;
	int __fastcall GetVersion();
	int __fastcall GetSize();
	int __fastcall GetMask();
	TQRCodeGenLibInt32Array __fastcall GetModules();
	void __fastcall DrawFormatBits(int AMask);
	void __fastcall SetModule(int Ax, int Ay, int ABlack);
	System::DynamicArray<System::Byte> __fastcall AddEccAndInterleave(const System::DynamicArray<System::Byte> AData);
	void __fastcall DrawCodeWords(const TQRCodeGenLibInt32Array ADataOutputBitIndexes, const System::DynamicArray<System::Byte> AAllCodewords);
	void __fastcall ApplyMask(const TQRCodeGenLibInt32Array AMask);
	int __fastcall HandleConstructorMasking(const TQRCodeGenLibMatrixInt32Array AMasks, int AMask);
	int __fastcall GetPenaltyScore();
	void __fastcall ValidateImageDimensions(int AScale, int ABorder);
	__classmethod int __fastcall GetNumDataCodeWords(int AVersion, TQRCodeEcc AEcl);
	bool __fastcall GetModule(int Ax, int Ay);
	__fastcall TQrCode(int AVersion, TQRCodeEcc AEcl, const System::DynamicArray<System::Byte> ADataCodewords, int AMask);
	__property int Version = {read=GetVersion, nodefault};
	__property int Size = {read=GetSize, nodefault};
	__property int Mask = {read=GetMask, nodefault};
	__property TQRCodeGenLibInt32Array Modules = {read=GetModules};
	__property unsigned BackgroundColor = {read=FBackgroundColor, write=FBackgroundColor, nodefault};
	__property unsigned ForegroundColor = {read=FForegroundColor, write=FForegroundColor, nodefault};
	System::UnicodeString __fastcall ToSvgString(unsigned ABorder, int AWidth, const System::UnicodeString AClass = System::UnicodeString(), const System::UnicodeString AStyle = System::UnicodeString());
	__classmethod _di_IQrCode __fastcall EncodeText(const System::UnicodeString AText, TQRCodeEcc AEcl, System::Sysutils::TEncoding* const AEncoding);
	__classmethod _di_IQrCode __fastcall EncodeBinary(const System::DynamicArray<System::Byte> AData, TQRCodeEcc AEcl);
	__classmethod _di_IQrCode __fastcall EncodeSegments(const TQRSegmentArray ASegs, TQRCodeEcc AEcl)/* overload */;
	__classmethod _di_IQrCode __fastcall EncodeSegments(const TQRSegmentArray ASegs, TQRCodeEcc AEcl, int AMinVersion, int AMaxVersion, int AMask, bool ABoostEcl)/* overload */;
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TQrCode() { }
	
private:
	void *__IQrCode;	// IQrCode 
	
public:
	#if defined(MANAGED_INTERFACE_OPERATORS)
	// {BD801EA2-0A27-46B0-B1CB-0AD8A3EC71AE}
	operator _di_IQrCode()
	{
		_di_IQrCode intf;
		this->GetInterface(intf);
		return intf;
	}
	#else
	operator IQrCode*(void) { return (IQrCode*)&__IQrCode; }
	#endif
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION DECLSPEC_DRTTI TQRCodeElement : public Htmlpars::THtmlNode
{
	typedef Htmlpars::THtmlNode inherited;
	
public:
	virtual void __fastcall FastInnerHTML(Htutils::TFastString* const FS);
public:
	/* THtmlNode.Create */ inline __fastcall virtual TQRCodeElement()/* overload */ : Htmlpars::THtmlNode() { }
	/* THtmlNode.Create */ inline __fastcall TQRCodeElement(const System::UnicodeString ATag)/* overload */ : Htmlpars::THtmlNode(ATag) { }
	
public:
	/* THtNode.Destroy */ inline __fastcall virtual ~TQRCodeElement() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
extern DELPHI_PACKAGE System::ResourceString _SValueOutOfRange;
#define Htqrcode_SValueOutOfRange System::LoadResourceString(&Htqrcode::_SValueOutOfRange)
extern DELPHI_PACKAGE System::ResourceString _SScaleOrBorderTooLarge;
#define Htqrcode_SScaleOrBorderTooLarge System::LoadResourceString(&Htqrcode::_SScaleOrBorderTooLarge)
extern DELPHI_PACKAGE System::ResourceString _SMaskOutOfRange;
#define Htqrcode_SMaskOutOfRange System::LoadResourceString(&Htqrcode::_SMaskOutOfRange)
extern DELPHI_PACKAGE System::ResourceString _SInvalidState;
#define Htqrcode_SInvalidState System::LoadResourceString(&Htqrcode::_SInvalidState)
extern DELPHI_PACKAGE System::ResourceString _SInvalidValue;
#define Htqrcode_SInvalidValue System::LoadResourceString(&Htqrcode::_SInvalidValue)
extern DELPHI_PACKAGE System::ResourceString _SDataTooLong;
#define Htqrcode_SDataTooLong System::LoadResourceString(&Htqrcode::_SDataTooLong)
extern DELPHI_PACKAGE System::ResourceString _SVersionOutOfRange;
#define Htqrcode_SVersionOutOfRange System::LoadResourceString(&Htqrcode::_SVersionOutOfRange)
extern DELPHI_PACKAGE System::ResourceString _SDegreeOutOfRange;
#define Htqrcode_SDegreeOutOfRange System::LoadResourceString(&Htqrcode::_SDegreeOutOfRange)
extern DELPHI_PACKAGE System::ResourceString _SECIAssignmentOutOfRange;
#define Htqrcode_SECIAssignmentOutOfRange System::LoadResourceString(&Htqrcode::_SECIAssignmentOutOfRange)
extern DELPHI_PACKAGE System::ResourceString _SUnEncodableCharacters;
#define Htqrcode_SUnEncodableCharacters System::LoadResourceString(&Htqrcode::_SUnEncodableCharacters)
extern DELPHI_PACKAGE System::ResourceString _SNonNumericCharacters;
#define Htqrcode_SNonNumericCharacters System::LoadResourceString(&Htqrcode::_SNonNumericCharacters)
extern DELPHI_PACKAGE System::ResourceString _SSegmentInstanceNil;
#define Htqrcode_SSegmentInstanceNil System::LoadResourceString(&Htqrcode::_SSegmentInstanceNil)
extern DELPHI_PACKAGE System::ResourceString _SBitBufferNotInitialized;
#define Htqrcode_SBitBufferNotInitialized System::LoadResourceString(&Htqrcode::_SBitBufferNotInitialized)
extern DELPHI_PACKAGE System::ResourceString _SMaximumLengthReached;
#define Htqrcode_SMaximumLengthReached System::LoadResourceString(&Htqrcode::_SMaximumLengthReached)
extern DELPHI_PACKAGE System::ResourceString _SLastWordError;
#define Htqrcode_SLastWordError System::LoadResourceString(&Htqrcode::_SLastWordError)
extern DELPHI_PACKAGE System::ResourceString _SInvalidDataContent;
#define Htqrcode_SInvalidDataContent System::LoadResourceString(&Htqrcode::_SInvalidDataContent)
}	/* namespace Htqrcode */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTQRCODE)
using namespace Htqrcode;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtqrcodeHPP
