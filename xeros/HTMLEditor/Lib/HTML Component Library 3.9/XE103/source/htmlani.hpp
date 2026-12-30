// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htmlani.pas' rev: 33.00 (Windows)

#ifndef HtmlaniHPP
#define HtmlaniHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <Winapi.Windows.hpp>
#include <Winapi.Messages.hpp>
#include <System.Classes.hpp>
#include <htutils.hpp>
#include <htmlcss.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htmlani
{
//-- forward type declarations -----------------------------------------------
class DELPHICLASS TAbstractAnimation;
class DELPHICLASS TAnimatedProperty;
class DELPHICLASS TAnimatedColor;
class DELPHICLASS TAnimatedInt;
class DELPHICLASS TAnimatedFloat;
class DELPHICLASS TAnimatedImage;
class DELPHICLASS TAnimatedElement;
class DELPHICLASS TBaseAnimationThread;
//-- type declarations -------------------------------------------------------
#pragma pack(push,4)
class PASCALIMPLEMENTATION TAbstractAnimation : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::TObject* Element;
	bool NeedRecalc;
	bool ChangeStyle;
	Htmlcss::TCSSTiming Timing;
	System::TObject* Transition;
	virtual bool __fastcall Active() = 0 ;
	virtual bool __fastcall NextStep(int StepTime) = 0 ;
	virtual bool __fastcall SameProperty(TAbstractAnimation* A) = 0 ;
	virtual bool __fastcall Same(TAbstractAnimation* A) = 0 ;
	virtual bool __fastcall IsProperty(void * Prop) = 0 ;
	virtual System::Variant __fastcall TargetValue() = 0 ;
	virtual System::UnicodeString __fastcall AsString();
public:
	/* TObject.Create */ inline __fastcall TAbstractAnimation() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAbstractAnimation() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION TAnimatedProperty : public TAbstractAnimation
{
	typedef TAbstractAnimation inherited;
	
public:
	int AllTime;
	int Steps;
	int Delay;
	int StartDelay;
	float Position;
	virtual bool __fastcall Active();
	virtual bool __fastcall StepValue(int AllSteps) = 0 ;
public:
	/* TObject.Create */ inline __fastcall TAnimatedProperty() : TAbstractAnimation() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedProperty() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TAnimatedColor : public TAnimatedProperty
{
	typedef TAnimatedProperty inherited;
	
public:
	unsigned StartValue;
	unsigned EndValue;
	unsigned *Value;
	int TimeSum;
	Htmlcss::TColorSetter Setter;
	void __fastcall Start(unsigned AStartValue, unsigned AEndValue, int ATime, int ADelay, void * AValue);
	virtual bool __fastcall NextStep(int StepTime);
	virtual bool __fastcall StepValue(int AllSteps);
	void __fastcall SetValue(const unsigned AValue);
	virtual bool __fastcall SameProperty(TAbstractAnimation* A);
	virtual bool __fastcall Same(TAbstractAnimation* A);
	virtual bool __fastcall IsProperty(void * Prop);
	virtual System::Variant __fastcall TargetValue();
public:
	/* TObject.Create */ inline __fastcall TAnimatedColor() : TAnimatedProperty() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedColor() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TAnimatedInt : public TAnimatedProperty
{
	typedef TAnimatedProperty inherited;
	
public:
	int StartValue;
	int EndValue;
	int *Value;
	void __fastcall Start(int AStartValue, int AEndValue, int ATime, int ADelay, void * AValue);
	virtual bool __fastcall NextStep(int StepTime);
	virtual bool __fastcall StepValue(int AllSteps);
	virtual bool __fastcall Same(TAbstractAnimation* A);
	virtual bool __fastcall SameProperty(TAbstractAnimation* A);
	virtual bool __fastcall IsProperty(void * Prop);
	virtual System::Variant __fastcall TargetValue();
public:
	/* TObject.Create */ inline __fastcall TAnimatedInt() : TAnimatedProperty() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedInt() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TAnimatedFloat : public TAnimatedProperty
{
	typedef TAnimatedProperty inherited;
	
public:
	float StartValue;
	float EndValue;
	int TimeSum;
	float *Value;
	Htmlcss::TFloatSetter Setter;
	void __fastcall Start(float AStartValue, float AEndValue, int ATime, int ADelay, void * AValue);
	virtual bool __fastcall NextStep(int StepTime);
	virtual bool __fastcall StepValue(int AllSteps);
	void __fastcall SetValue(float AValue);
	virtual bool __fastcall Same(TAbstractAnimation* A);
	virtual bool __fastcall SameProperty(TAbstractAnimation* A);
	virtual bool __fastcall IsProperty(void * Prop);
	virtual System::Variant __fastcall TargetValue();
	virtual System::UnicodeString __fastcall AsString();
public:
	/* TObject.Create */ inline __fastcall TAnimatedFloat() : TAnimatedProperty() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedFloat() { }
	
};


typedef bool __fastcall (__closure *TNextFrameProc)(int StepTime);

class PASCALIMPLEMENTATION TAnimatedImage : public TAbstractAnimation
{
	typedef TAbstractAnimation inherited;
	
public:
	TNextFrameProc NextFrameProc;
	virtual bool __fastcall Active();
	virtual bool __fastcall NextStep(int StepTime);
	virtual bool __fastcall Same(TAbstractAnimation* A);
	virtual bool __fastcall SameProperty(TAbstractAnimation* A);
	virtual bool __fastcall IsProperty(void * Prop);
public:
	/* TObject.Create */ inline __fastcall TAnimatedImage() : TAbstractAnimation() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedImage() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TAnimatedElement : public TAbstractAnimation
{
	typedef TAbstractAnimation inherited;
	
public:
	virtual bool __fastcall Active();
	virtual bool __fastcall NextStep(int StepTime);
	virtual bool __fastcall Same(TAbstractAnimation* A);
	virtual bool __fastcall SameProperty(TAbstractAnimation* A);
	virtual bool __fastcall IsProperty(void * Prop);
	virtual System::Variant __fastcall TargetValue();
public:
	/* TObject.Create */ inline __fastcall TAnimatedElement() : TAbstractAnimation() { }
	/* TObject.Destroy */ inline __fastcall virtual ~TAnimatedElement() { }
	
};

#pragma pack(pop)

typedef void __fastcall (__closure *THtAnimationProc)(int Step);

class PASCALIMPLEMENTATION TBaseAnimationThread : public System::Classes::TThread
{
	typedef System::Classes::TThread inherited;
	
private:
	System::Classes::TList* Unr;
	System::Classes::TList* Unp;
	System::Classes::TThreadList* Docs;
	System::Classes::TThreadList* Procs;
	void __fastcall Repaint();
	
protected:
	virtual bool __fastcall AnimateDoc(System::TObject* const Doc, int AStep, /* out */ bool &NeedRepaint) = 0 ;
	virtual void __fastcall RepaintDoc(System::TObject* const Doc) = 0 ;
	
public:
	int Step;
	__int64 QPFrequency;
	bool Disabled;
	__fastcall virtual TBaseAnimationThread();
	void __fastcall RegisterDoc(System::TObject* const Doc);
	void __fastcall UnregisterDoc(System::TObject* const Doc);
	__fastcall virtual ~TBaseAnimationThread();
	virtual void __fastcall Execute();
	void __fastcall Subscribe(const THtAnimationProc Proc);
	void __fastcall Unsubscribe(const THtAnimationProc Proc);
};


//-- var, const, procedure ---------------------------------------------------
static const System::Word WM_HTANIMATE = System::Word(0x401);
extern DELPHI_PACKAGE float __fastcall CalcEase(float StartPos, float EndPos, float Position, Htmlcss::TCSSTiming EaseType);
}	/* namespace Htmlani */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTMLANI)
using namespace Htmlani;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtmlaniHPP
