// CodeGear C++Builder
// Copyright (c) 1995, 2017 by Embarcadero Technologies, Inc.
// All rights reserved

// (DO NOT EDIT: machine generated header) 'htscriptparse.pas' rev: 33.00 (Windows)

#ifndef HtscriptparseHPP
#define HtscriptparseHPP

#pragma delphiheader begin
#pragma option push
#pragma option -w-      // All warnings off
#pragma option -Vx      // Zero-length empty class member 
#pragma pack(push,8)
#include <System.hpp>
#include <SysInit.hpp>
#include <System.Classes.hpp>
#include <System.SysUtils.hpp>
#include <Winapi.Windows.hpp>
#include <System.Contnrs.hpp>
#include <System.Types.hpp>
#include <System.StrUtils.hpp>
#include <System.ObjAuto.hpp>
#include <System.Rtti.hpp>
#include <System.UITypes.hpp>
#include <System.Generics.Collections.hpp>
#include <System.TypInfo.hpp>
#include <htmlpars.hpp>
#include <htutils.hpp>
#include <htxml.hpp>
#include <htdictionary.hpp>
#include <System.Generics.Defaults.hpp>

//-- user supplied -----------------------------------------------------------

namespace Htscriptparse
{
//-- forward type declarations -----------------------------------------------
struct TScriptToken;
class DELPHICLASS THtBreakpoints;
class DELPHICLASS THtScriptUnit;
class DELPHICLASS TScriptTokenizer;
struct TFuncParam;
class DELPHICLASS TExVariable;
class DELPHICLASS TExVariables;
class DELPHICLASS TScriptFunc;
class DELPHICLASS THtScriptEnumerator;
class DELPHICLASS THtProcList;
class DELPHICLASS THtClassList;
class DELPHICLASS THtConstList;
class DELPHICLASS TScriptClass;
struct TExItem;
class DELPHICLASS THtRTTIMethod;
class DELPHICLASS TScriptExpression;
class DELPHICLASS TScriptStatement;
class DELPHICLASS THtConsole;
class DELPHICLASS THtBreakpoint;
class DELPHICLASS THtScriptParser;
class DELPHICLASS THtScriptGlobal;
class DELPHICLASS THtScriptDebuggerVisualizer;
class DELPHICLASS THtScriptDebuggerObjectVisualizer;
class DELPHICLASS THtScriptDebuggerStringListVisualizer;
class DELPHICLASS THtScriptDebuggerColorVisualizer;
class DELPHICLASS THtScriptDebuggerBooleanVisualizer;
__interface DELPHIINTERFACE IHtDebuggerWindow;
typedef System::DelphiInterface<IHtDebuggerWindow> _di_IHtDebuggerWindow;
class DELPHICLASS THtScriptDebugger;
class DELPHICLASS THtDefaultScriptDebugger;
class DELPHICLASS EHtScriptException;
class DELPHICLASS THtRecordWrapper;
//-- type declarations -------------------------------------------------------
enum DECLSPEC_DENUM TExOperation : unsigned char { eoNone, eoPlus, eoMinus, eoMul, eoDiv, eoDivInt, eoMod, eoAnd, eoOr, eoXor, eoShl, eoShr, eoEq, eoNotEQ, eoAbove, eoAboveEq, eoLess, eoLessEq, eoIndex, eoIs, eoIn, eoNotIn, eoNot, eoRef, eoAddress, eoUnarMinus, eoRange };

enum DECLSPEC_DENUM TScriptTokenType : unsigned char { ttReserved, ttDelimiter, ttParamdiv, ttAssign, ttOperation, ttRange, ttBool, ttBoolOp, ttVar, ttStr, ttNum, ttInt, ttBracket, ttCloseBr, ttSquare, ttCloseSquare, ttFunc, ttRef, ttAddress, ttBoolValue, ttVarType, ttTypePref, ttMethod, ttComment, ttSpace };

typedef System::Set<TScriptTokenType, TScriptTokenType::ttReserved, TScriptTokenType::ttSpace> TScriptTokenTypes;

enum DECLSPEC_DENUM TReservedType : unsigned char { rtNone, rtAbstract, rtArray, rtClass, rtObject, rtBegin, rtBreak, rtCase, rtConst, rtContinue, rtEnd, rtExcept, rtVar, rtExit, rtElse, rtFor, rtFinally, rtFunc, rtIf, rtThen, rtTry, rtRaise, rtProc, rtWhile, rtTo, rtDownto, rtDo, rtRepeat, rtUntil, rtOf, rtOn, rtProgram, rtUnit, rtUses, rtInterface, rtImplementation, rtInitialization, rtExternal, rtConstructor, rtDestructor, rtOverload, rtOverride, rtPrivate, rtProtected, rtPublic, rtPublished, rtVirtual, rtStatic, rtRecord, rtType, rtProperty, rtParallel };

struct DECLSPEC_DRECORD TScriptToken
{
public:
	TScriptTokenType TokenType;
	System::UnicodeString Name;
	System::UnicodeString OriginalName;
	int StartPos;
	int EndPos;
	int Line;
	TReservedType ReservedType;
	System::Extended AsNumber;
	__int64 AsInt64;
};


typedef TScriptToken *PScriptToken;

enum DECLSPEC_DENUM THtTokenizerParseBlock : unsigned char { tpbMain, tpbInterface, tpbImplementation, tpbInitialization, tpbFinalization };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtBreakpoints : public System::Contnrs::TObjectList
{
	typedef System::Contnrs::TObjectList inherited;
	
public:
	THtBreakpoint* operator[](int Index) { return this->Breakpoints[Index]; }
	
private:
	HIDESBASE THtBreakpoint* __fastcall GetItem(int Index);
	
public:
	int __fastcall BreakpointIndex(const System::UnicodeString AUnitName, int ALine)/* overload */;
	int __fastcall BreakpointIndex(const System::UnicodeString AScriptID, const System::UnicodeString AUnitName, int ALine)/* overload */;
	bool __fastcall HasBreakpointAt(const System::UnicodeString AUnitName, int ALine)/* overload */;
	bool __fastcall HasBreakpointAt(const System::UnicodeString AScriptID, const System::UnicodeString AUnitName, int ALine)/* overload */;
	void __fastcall ToggleBreakpoint(const System::UnicodeString AUnitName, int ALine)/* overload */;
	void __fastcall ToggleBreakpoint(const System::UnicodeString AScriptID, const System::UnicodeString AUnitName, int ALine)/* overload */;
	__property THtBreakpoint* Breakpoints[int Index] = {read=GetItem/*, default*/};
public:
	/* TObjectList.Create */ inline __fastcall THtBreakpoints()/* overload */ : System::Contnrs::TObjectList() { }
	/* TObjectList.Create */ inline __fastcall THtBreakpoints(bool AOwnsObjects)/* overload */ : System::Contnrs::TObjectList(AOwnsObjects) { }
	
public:
	/* TList.Destroy */ inline __fastcall virtual ~THtBreakpoints() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptUnit : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	System::UnicodeString __fastcall GetLine(int Line);
	THtBreakpoint* __fastcall GetBreakpoint(int Index);
	int __fastcall GetBreakpointCount();
	void __fastcall SetUnitName(const System::UnicodeString Value);
	
protected:
	System::UnicodeString FUnitName;
	System::UnicodeString fUnitNameLower;
	System::DynamicArray<System::Byte> fCodeLines;
	Htdictionary::THtIdObjectDictionary* fBreakpoints;
	
public:
	bool Processed;
	System::UnicodeString UnitText;
	__fastcall virtual ~THtScriptUnit();
	THtBreakpoint* __fastcall AddBreakPoint(int ALine, int APassCount = 0x0, const System::UnicodeString ACondition = System::UnicodeString());
	THtBreakpoint* __fastcall GetBreakpointAt(int ALine);
	bool __fastcall HasBreakpointAt(int ALine);
	bool __fastcall HasCodeAt(int ALine);
	void __fastcall RemoveBreakpoint(int ALine);
	void __fastcall ToggleBreakpoint(int ALine);
	System::DynamicArray<System::Byte> __fastcall GetLinesAttributes();
	__property THtBreakpoint* Breakpoints[int Index] = {read=GetBreakpoint};
	__property int BreakpointCount = {read=GetBreakpointCount, nodefault};
	__property System::UnicodeString Lines[int Line] = {read=GetLine};
	__property System::UnicodeString ScriptUnitName = {read=FUnitName, write=SetUnitName};
public:
	/* TObject.Create */ inline __fastcall THtScriptUnit() : System::TObject() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TScriptTokenizer : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	Htmlpars::TStringParser* SP;
	TScriptTokenType LastTokenType;
	THtScriptParser* fParser;
	void __fastcall ReadString();
	void __fastcall ReadComment();
	void __fastcall ReadIdent();
	void __fastcall ReadSpace();
	void __fastcall Error(const System::UnicodeString s);
	void __fastcall ErrorFmt(const System::UnicodeString s, System::TVarRec *Params, const int Params_High);
	void __fastcall ErrorFmt2(const System::UnicodeString s);
	
public:
	TScriptToken Token;
	TScriptToken LastToken;
	bool Empty;
	int Line;
	THtTokenizerParseBlock ParseBlock;
	bool IsTemp;
	THtScriptUnit* ScriptUnit;
	__fastcall TScriptTokenizer(const System::UnicodeString s);
	__fastcall virtual ~TScriptTokenizer();
	bool __fastcall NextToken();
	bool __fastcall NextNonSpace();
};


struct DECLSPEC_DRECORD TFuncParam
{
public:
	System::Word ParamType;
	TScriptClass* ParamClass;
	System::UnicodeString Name;
	bool VarFlag;
	System::Variant DefaultValue;
	TExVariable* Value;
};


typedef void __fastcall (__closure *THtGetSetVarEvent)(TExVariable* const V);

typedef THtGetSetVarEvent *PHtGetSetVarEvent;

class PASCALIMPLEMENTATION TExVariable : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	unsigned NameHash;
	THtGetSetVarEvent *fOnGetVar;
	THtGetSetVarEvent *fOnSetVar;
	bool fIsTemp;
	bool IsRecord;
	int fDataType;
	TScriptClass* fDataClass;
	System::Variant __fastcall GetValue();
	void __fastcall SetValue(const System::Variant &Value);
	void __fastcall DoGetValue();
	void __fastcall DoGetVar(System::Variant &v);
	System::TObject* __fastcall GetObject();
	void __fastcall SetObject(System::TObject* const AValue);
	void __fastcall Finalize();
	
protected:
	void __fastcall DoSetValue();
	
public:
	System::UnicodeString Name;
	System::Variant FValue;
	__fastcall virtual ~TExVariable();
	bool __fastcall IsObject();
	void __fastcall SetNull();
	__property System::Variant Value = {read=GetValue, write=SetValue};
	__property System::TObject* AsObject = {read=GetObject, write=SetObject};
	__property bool IsTemp = {read=fIsTemp, nodefault};
	__property int DataType = {read=fDataType, nodefault};
public:
	/* TObject.Create */ inline __fastcall TExVariable() : System::TObject() { }
	
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION TExVariables : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<TExVariable*> _TExVariables__1;
	
	
public:
	TExVariable* operator[](int Index) { return this->Variables[Index]; }
	
private:
	TExVariable* __fastcall GetVar(int Index);
	
protected:
	_TExVariables__1 FList;
	int fSize;
	int fCount;
	THtScriptParser* fScript;
	
public:
	__fastcall TExVariables(THtScriptParser* const AScript);
	__fastcall virtual ~TExVariables();
	TExVariable* __fastcall GetVariable(const System::UnicodeString Name, bool Add = false);
	TExVariable* __fastcall AddVariable(const System::UnicodeString Name);
	TExVariable* __fastcall AddLocalVariable(const System::UnicodeString Name, int DataType);
	__property int Count = {read=fCount, nodefault};
	__property TExVariable* Variables[int Index] = {read=GetVar/*, default*/};
};

#pragma pack(pop)

typedef System::DynamicArray<TExVariable*> TScriptStack;

typedef TScriptStack *PScriptStack;

typedef void __fastcall (*TMagicFunc)(THtScriptParser* const Sender, TScriptStack &Params, int StackTop, int ParamCount, System::Variant &Res);

typedef System::StaticArray<TFuncParam, 30> TFuncParamArray;

typedef void __fastcall (__closure *TCallPascalFunc)(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);

class PASCALIMPLEMENTATION TScriptFunc : public System::TObject
{
	typedef System::TObject inherited;
	
	
private:
	typedef System::DynamicArray<System::Variant> _TScriptFunc__1;
	
	
private:
	bool IsExternal;
	TMagicFunc MagicFunc;
	NativeUInt DllInstance;
	void *FuncPtr;
	System::TObject* ObjectPtr;
	System::UnicodeString FunName;
	System::UnicodeString fName;
	System::UnicodeString DllName;
	TScriptStatement* fBody;
	int RecursionDepth;
	TCallPascalFunc PascalCaller;
	void __fastcall CP_S_S(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CP_SS_I(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CP_E_E(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CP_D_I(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CP_I_S(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CallPascalFuncRTTI(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CallPascalFunc(TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	void __fastcall CallLocalFunc(const PScriptStack Params, int StackTop, int AParamCount, System::Variant &Res);
	System::Variant __fastcall CallDllFunc(void * FuncPtr, TScriptStack &AParams, int StackTop, int AParamCount);
	void __fastcall SetName(const System::UnicodeString Value);
	
protected:
	void *ClassPtr;
	TExVariables* LocalVars;
	_TScriptFunc__1 LocalVarsValues;
	void __fastcall Prepare();
	
public:
	THtScriptParser* Owner;
	bool AutoFreeResult;
	System::UnicodeString Declaration;
	System::UnicodeString Description;
	THtScriptUnit* ScriptUnit;
	int DeclarationLine;
	int ImplementationLine;
	bool IsPublic;
	bool IsConstructor;
	bool IsDestructor;
	bool IsMethod;
	int ParamCount;
	int MinParamCount;
	System::Word ResultType;
	TFuncParamArray Params;
	__fastcall virtual TScriptFunc(bool AIsExternal);
	__fastcall virtual ~TScriptFunc();
	void __fastcall AsNotifyEvent(System::TObject* Sender);
	void __fastcall AsCloseQueryEvent(System::TObject* Sender, bool &CanClose);
	void __fastcall AsMouseDown(System::TObject* Sender, System::Uitypes::TMouseButton Button, System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall AsMouseMove(System::TObject* Sender, System::Classes::TShiftState Shift, int X, int Y);
	void __fastcall AsMouseWheel(System::TObject* Sender, System::Classes::TShiftState Shift, int WheelDelta, const System::Types::TPoint &MousePos, bool &Handled);
	void __fastcall Run(THtScriptParser* const Sender, const PScriptStack Stack, int StackTop, int AParamCount, System::Variant &Res);
	bool __fastcall FindExpression(int ScriptPos, TScriptExpression* &Ex, int &ItemIndex);
	System::UnicodeString __fastcall AsJScript(bool BodyOnly = false);
	__property System::UnicodeString Name = {read=fName, write=SetName};
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptEnumerator : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	__fastcall virtual THtScriptEnumerator(System::TObject* const Instance) = 0 ;
	virtual bool __fastcall Next() = 0 ;
	virtual void __fastcall GetCurrent(System::Variant &Value) = 0 ;
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptEnumerator() { }
	
};

#pragma pack(pop)

typedef System::TMetaClass* CHtScriptEnumerator;

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtProcList : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	__fastcall THtProcList();
	void __fastcall AddProcedure(const System::UnicodeString Name, TScriptFunc* const Proc);
	TScriptFunc* __fastcall FindProc(const System::UnicodeString Name);
	void __fastcall GetProcedures(System::Contnrs::TObjectList* const L);
public:
	/* THtIdObjectDictionary.Destroy */ inline __fastcall virtual ~THtProcList() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtClassList : public Htdictionary::THtObjectDictionary
{
	typedef Htdictionary::THtObjectDictionary inherited;
	
public:
	System::Generics::Collections::TDictionary__2<System::TClass,TScriptClass*>* CIndex;
	__fastcall THtClassList();
	__fastcall virtual ~THtClassList();
	void __fastcall AddClass(const System::UnicodeString Name, TScriptClass* AClass);
	TScriptClass* __fastcall FindClass(const System::UnicodeString Name);
	TScriptClass* __fastcall FindbyClass(System::TClass ADelphiClass);
	void __fastcall GetClasses(System::Contnrs::TObjectList* const L);
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtConstList : public System::Generics::Collections::TObjectDictionary__2<System::UnicodeString,System::Variant>
{
	typedef System::Generics::Collections::TObjectDictionary__2<System::UnicodeString,System::Variant> inherited;
	
public:
	__fastcall THtConstList();
	void __fastcall AddConst(const System::UnicodeString Name, const System::Variant &Value);
	bool __fastcall FindConst(const System::UnicodeString Name, System::Variant &Value);
public:
	/* {System_Generics_Collections}TDictionary<System_string,System_Variant>.Destroy */ inline __fastcall virtual ~THtConstList() { }
	
};


typedef bool __fastcall (*THtGenericMethodHandler)(THtScriptParser* const Sender, System::TObject* const Instance, const System::UnicodeString MethodName, TScriptStack &Params, int StackTop, int AParamCount, bool IsSetter, System::Variant &Res);

#pragma pack(push,4)
class PASCALIMPLEMENTATION TScriptClass : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	void __fastcall SetGenericHandler(const THtGenericMethodHandler Value);
	
protected:
	THtGenericMethodHandler fGenericHandler;
	THtGenericMethodHandler fInheritedGenericHandler;
	
public:
	System::TClass ClassPtr;
	THtProcList* Methods;
	THtScriptParser* fParser;
	TScriptFunc* DefaultGetter;
	TScriptFunc* DefaultSetter;
	System::UnicodeString Name;
	System::UnicodeString Declaration;
	CHtScriptEnumerator EnumeratorClass;
	__fastcall TScriptClass(const System::UnicodeString AName, THtScriptParser* AParser);
	__fastcall virtual ~TScriptClass();
	void __fastcall RegisterProperty(const System::UnicodeString Name, const System::UnicodeString PropType, void * Getter, void * Setter, const System::UnicodeString IndexType = System::UnicodeString(), bool IsDefault = false);
	TScriptFunc* __fastcall RegisterMethod(const System::UnicodeString Declaration, void * Addr, bool AutoFreeResult = false);
	void __fastcall GetClassMethods();
	void __fastcall GetDeclarations(System::Classes::TStrings* const L, bool ClassMethods, const System::UnicodeString Filter = System::UnicodeString());
	__property THtGenericMethodHandler GenericHandler = {read=fGenericHandler, write=SetGenericHandler};
};

#pragma pack(pop)

enum DECLSPEC_DENUM TExItemType : unsigned char { xtNone, xtOperation, xtString, xtInteger, xtInt64, xtFloat, xtBoolean, xtVar, xtClass, xtFunction, xtBracket, xtProcRef, xtStatement };

typedef System::UnicodeString *phstring;

typedef void __fastcall (__closure *TOpProc)(TExOperation Op);

enum DECLSPEC_DENUM TFuncType : unsigned char { ftFunction, ftPropertyInfo, ftMethodInfo, ftMethod, ftRttiProperty, ftRTTIField, ftRTTIMethod, ftHtMethod };

struct DECLSPEC_DRECORD TExItem
{
public:
	TExItemType ItemType;
	TOpProc Proc;
	System::Types::TPoint ScriptPos;
	TExVariable* Variable;
	TScriptClass* ScriptClass;
	TScriptClass* GenericHandlerClass;
	System::TClass LastClass;
	void *Func;
	TScriptFunc* SF;
	bool IsAnonymous;
	System::Rtti::TRttiMethod* Getter;
	System::Rtti::TRttiMethod* Setter;
	TScriptTokenType TokenType;
	TScriptStatement* Statement;
	bool Nullable;
	System::UnicodeString *MethodName;
	System::UnicodeString *StringValue;
	TExOperation Operation;
	int IntValue;
	__int64 Int64Value;
	double FloatValue;
	bool BoolValue;
	TFuncType FuncType;
	int ParamCount;
};


typedef TExItem *PExItem;

typedef System::DynamicArray<TExItem> TExItems;

typedef System::DynamicArray<int> TExFunctions;

enum DECLSPEC_DENUM THtSimpleParam : unsigned char { smNone, smProc, smInteger, smInt64, smBoolean, smString, smSingle, smDouble, smExtended, smObject, smIntObject, smStringString };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtRTTIMethod : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::Rtti::TRttiMethod* Method;
	bool IsStatic;
	bool IsConstructor;
	bool IsClassMethod;
	bool HasArrayParam;
	int ParamCount;
	System::Rtti::TRttiType* ReturnType;
	System::TTypeKind ReturnKind;
	void *CodeAddress;
	System::Typinfo::TCallConv CallingConvention;
	THtSimpleParam SimpleCallerResult;
	System::DynamicArray<System::Rtti::TRttiParameter*> Params;
	__fastcall THtRTTIMethod(System::Rtti::TRttiMethod* const AMethod);
	void __fastcall DoInvoke(System::TObject* const Obj, PExItem P, const TScriptStack RunStack, int StackTop, System::Variant &Res);
	void __fastcall DoSimpleCaller(const void * Obj, const TScriptStack RunStack, int StackTop, System::Variant &Res);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtRTTIMethod() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION TScriptExpression : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::Variant operator[](const System::UnicodeString VarName) { return this->Variables[VarName]; }
	
private:
	TExItems Items;
	TExItems Stack;
	int StackLength;
	int StackCount;
	int ItemsLength;
	int ItemsCount;
	int FuncLength;
	int FuncCount;
	THtScriptParser* fParser;
	THtScriptParser* fInternalParser;
	TScriptTokenizer* Tokenizer;
	bool fCompiled;
	TScriptStack RunStack;
	TScriptStack TempStack;
	int RunStackCount;
	TExFunctions FuncStack;
	void __fastcall OpPlus(TExOperation Op);
	void __fastcall OpMinus(TExOperation Op);
	void __fastcall OpMul(TExOperation Op);
	void __fastcall OpDiv(TExOperation Op);
	void __fastcall RunOperation(TExOperation Op);
	void __fastcall CallFunc(TScriptFunc* Func, int ParamCount);
	void __fastcall SetVar(const System::UnicodeString VarName, const System::Variant &Value);
	PExItem __fastcall ItemsGrow(TExItemType ItemType);
	PExItem __fastcall StackGrow(TExItemType ItemType, TScriptTokenType ATokenType = (TScriptTokenType)(0x18));
	void __fastcall PopOne();
	void __fastcall PopUntil(TExItemType ItemType);
	void __fastcall AddStr();
	void __fastcall AddNum();
	PExItem __fastcall ItemsTop();
	void __fastcall PushFunc(bool IsMethod = false, bool Nullable = false);
	void __fastcall TokentoOperation(const TScriptToken &T, PExItem Item);
	void __fastcall PopWhilePriorityAbove(int Priority);
	System::Variant __fastcall GetVar(const System::UnicodeString VarName);
	TExVariable* __fastcall CheckIsTemp(int RunStackIndex);
	void __fastcall CallMethod(PExItem P);
	System::Variant __fastcall DoCallMethod(System::TObject* const Obj, System::Objauto::PMethodInfoHeader MH, TScriptStack &Params, int StackTop, int ParamCount);
	void __fastcall ClearRunStack(int First = 0x0);
	THtScriptParser* __fastcall GetParser();
	TExVariable* __fastcall SettoTemp(int RunStackIndex);
	void __fastcall PushArray();
	void __fastcall SetProperty(PExItem P);
	THtGetSetVarEvent __fastcall GetGetVar();
	THtGetSetVarEvent __fastcall GetSetVar();
	void __fastcall SetGetVar(const THtGetSetVarEvent Value);
	void __fastcall SetSetVar(const THtGetSetVarEvent Value);
	void __fastcall AddVariant(const System::Variant &v);
	void __fastcall PushString(const System::UnicodeString s);
	void __fastcall PushObject(System::TObject* const O);
	void __fastcall AddInt();
	System::Rtti::TRttiProperty* __fastcall FindProperty(System::TObject* const Instance, const System::UnicodeString PropName);
	System::Rtti::TRttiField* __fastcall FindField(System::TObject* const Instance, const System::UnicodeString FieldName);
	System::Rtti::TRttiIndexedProperty* __fastcall FindIndexedProperty(System::TObject* const Instance, const System::UnicodeString PropName);
	System::Rtti::TRttiMethod* __fastcall FindRTTIMethod(System::TObject* const Instance, PExItem P, int StackTop);
	
protected:
	System::Variant AssignVar;
	bool fIsAssign;
	TExOperation fAssignOperation;
	void __fastcall Parse(THtScriptParser* const AParser)/* overload */;
	
public:
	int Line;
	int ScriptPos;
	THtScriptUnit* ScriptUnit;
	__classmethod System::Variant __fastcall Evaluate(const System::UnicodeString AExpression);
	__fastcall TScriptExpression(const System::UnicodeString Text);
	__fastcall virtual ~TScriptExpression();
	void __fastcall Parse(const System::UnicodeString Text)/* overload */;
	void __fastcall Compile();
	System::UnicodeString __fastcall AsString();
	System::Variant __fastcall Calc();
	bool __fastcall Empty();
	bool __fastcall IsConstant();
	System::UnicodeString __fastcall AsJScript(const System::UnicodeString Offset, const System::UnicodeString AssignExp = System::UnicodeString());
	__property System::Variant Variables[const System::UnicodeString VarName] = {read=GetVar, write=SetVar/*, default*/};
	__property THtScriptParser* Parser = {read=GetParser};
	__property THtGetSetVarEvent OnGetVar = {read=GetGetVar, write=SetGetVar};
	__property THtGetSetVarEvent OnSetVar = {read=GetSetVar, write=SetSetVar};
public:
	/* TObject.Create */ inline __fastcall TScriptExpression() : System::TObject() { }
	
};


enum DECLSPEC_DENUM TScriptStatementType : unsigned char { stSequence, stAssign, stIf, stFor, stWhile, stRepeat, stCase, stTry, stRaise };

enum DECLSPEC_DENUM TScriptExitResult : unsigned char { erNormal, erExit, erBreak, erContinue, erRaise };

#pragma pack(push,4)
class PASCALIMPLEMENTATION TScriptStatement : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	THtScriptParser* fParser;
	
public:
	TScriptStatementType SType;
	__fastcall virtual TScriptStatement(TScriptStatementType AStatementType, THtScriptParser* const AParser);
	virtual void __fastcall Parse() = 0 ;
	virtual TScriptExitResult __fastcall Run();
	virtual void __fastcall Calc(TExVariable* const Res);
	virtual void __fastcall GetStatementsAndExpressions(System::Contnrs::TObjectList* const L);
	bool __fastcall FindExpression(int ScriptPos, TScriptExpression* &Ex, int &ItemIndex);
	virtual System::UnicodeString __fastcall AsJScript(const System::UnicodeString Offset, const System::UnicodeString ReturnVar = System::UnicodeString()) = 0 ;
public:
	/* TObject.Destroy */ inline __fastcall virtual ~TScriptStatement() { }
	
};

#pragma pack(pop)

class PASCALIMPLEMENTATION THtConsole : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	__int64 FFrequency;
	bool FIsHighResolution;
	
public:
	Htutils::TFastStringList* TimeList;
	__fastcall THtConsole();
	__fastcall virtual ~THtConsole();
	__int64 __fastcall GetTicks();
	static bool __fastcall GenericHandler(THtScriptParser* const Sender, System::TObject* const Instance, const System::UnicodeString MethodName, TScriptStack &Params, int StackTop, int AParamCount, bool IsSetter, System::Variant &Res);
};


#pragma pack(push,4)
class PASCALIMPLEMENTATION THtBreakpoint : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	System::UnicodeString ScriptID;
	System::UnicodeString ScriptUnitName;
	int Line;
	int PassCount;
	int Counter;
	System::UnicodeString Condition;
	System::UnicodeString LogMessage;
	__fastcall THtBreakpoint(const System::UnicodeString AUnitName, int ALine, int APassCount, System::UnicodeString ACondition, System::UnicodeString ALogMessage, System::UnicodeString AScriptID);
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtBreakpoint() { }
	
};

#pragma pack(pop)

enum DECLSPEC_DENUM THtScriptDebuggerMode : unsigned char { sdmNone, sdmPaused, sdmStepOver, sdmTraceInto, sdmGotoLine, sdmGotoFirstLine, sdmUntilReturn, sdmDisabled };

typedef System::DynamicArray<System::Variant> TVariantArray;

enum DECLSPEC_DENUM THtScriptOption : unsigned char { soRequireVarDeclaration, soAutoFreeComponents };

typedef System::Set<THtScriptOption, THtScriptOption::soRequireVarDeclaration, THtScriptOption::soAutoFreeComponents> THtScriptOptions;

typedef bool __fastcall (__closure *THtGetUnitEvent)(THtScriptParser* Sender, const System::UnicodeString ScriptUnitName, System::UnicodeString &UnitText);

class PASCALIMPLEMENTATION THtScriptParser : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	TScriptTokenizer* Tokenizer;
	THtProcList* ProcList;
	THtClassList* ClassList;
	THtConstList* fConstList;
	THtGetSetVarEvent fOnGetVar;
	THtGetSetVarEvent fOnSetVar;
	System::Generics::Collections::TObjectList__1<System::TObject*>* MethodList;
	THtScriptGlobal* fScriptGlobal;
	System::UnicodeString fName;
	THtScriptOptions fOptions;
	THtGetUnitEvent fOnGetUnit;
	TScriptFunc* __fastcall ProcessFuncDeclaration(bool IsGlobal = true, bool IsAnonymous = false, void * ProcPtr = (void *)(0x0));
	bool __fastcall Check(TScriptTokenTypes TokenTypes, const System::UnicodeString AMessage, bool Required = true);
	TScriptStatement* __fastcall GetStatement();
	void __fastcall CheckCurrent(TScriptTokenTypes TokenTypes, const System::UnicodeString AMessage);
	System::Variant __fastcall GetVar(const System::UnicodeString VarName);
	void __fastcall SetVar(const System::UnicodeString VarName, const System::Variant &Value);
	TScriptExpression* __fastcall GetExpression(TReservedType ExpectedAfter = (TReservedType)(0x0));
	bool __fastcall GetPaused();
	void __fastcall SetDebuggerMode(const THtScriptDebuggerMode Value);
	System::TObject* __fastcall GetObj(const System::UnicodeString ObjName);
	void __fastcall SetObj(const System::UnicodeString ObjName, System::TObject* const Value);
	void __fastcall ProcessVars();
	bool __fastcall VarInObject(const System::Variant &v1, System::TObject* const Instance);
	void __fastcall ProcessUnit(const System::UnicodeString AUnitName);
	THtScriptUnit* __fastcall GetUnit(int Index);
	int __fastcall GetUnitCount();
	void __fastcall SetProgramName(const System::UnicodeString Value);
	void * __fastcall GetHelperforVarType(int AType);
	void __fastcall GetOrdinalHelperMethods(void * HP, System::Classes::TStrings* const L, const System::UnicodeString Filter = System::UnicodeString());
	
protected:
	TScriptStatement* Tree;
	TScriptFunc* LocalFunc;
	TScriptFunc* MainLocalFunc;
	Htutils::THtObjectList* ScriptObjects;
	int fDebugLastExecutedLine;
	int fDebugLastExecutedPos;
	int fDebugRuntoLine;
	THtScriptUnit* fDebugRuntoUnit;
	THtScriptUnit* fDebugLastExecutedUnit;
	int fDebugLastStackCount;
	System::Sysutils::Exception* CurrentException;
	bool fHalt;
	System::Rtti::TRttiContext ctx;
	THtConsole* fConsole;
	Htutils::THtObjectList* fThreads;
	Htdictionary::THtObjectDictionary* fUnits;
	System::UnicodeString FProgramName;
	void __fastcall SetCodeLine(int ALine, int AType = 0x1);
	void __fastcall TokenValue(const TScriptToken &T, System::Variant &v);
	void __fastcall ProcessConst();
	TScriptFunc* __fastcall GetFunction(const System::UnicodeString Name);
	TScriptClass* __fastcall GetClass(const System::UnicodeString Name);
	System::Objauto::PMethodInfoHeader __fastcall GetMethod(System::TObject* Obj, const System::UnicodeString Name);
	TScriptFunc* __fastcall CreateMethod();
	TScriptFunc* __fastcall FindMethod(System::TClass AClass, const System::UnicodeString MethodName);
	TScriptClass* __fastcall FindGenericHandlerClass(System::TClass C);
	CHtScriptEnumerator __fastcall FindEnumerator(System::TObject* const Instance);
	void __fastcall CheckPause();
	bool __fastcall CheckBreakpoint(THtBreakpoint* const B);
	TExVariable* __fastcall GetVariable(const System::UnicodeString Name, bool Add = false, bool AllowNonDeclared = false);
	void __fastcall AddThread(System::Classes::TThread* const T);
	void __fastcall DeleteThread(System::Classes::TThread* const T);
	void __fastcall RunErrorFmt(const System::UnicodeString s, System::TVarRec *Params, const int Params_High);
	void __fastcall RunError(const System::UnicodeString s);
	void __fastcall SaveExceptionStack();
	THtScriptUnit* __fastcall GetOrCreateUnit(const System::UnicodeString AUnitName);
	
public:
	System::UnicodeString Script;
	TExVariables* Vars;
	int ExceptionLine;
	System::UnicodeString ExceptionLineText;
	System::Classes::TList* DebugStack;
	System::Classes::TList* DebugLineStack;
	System::Sysutils::Exception* ExceptionObject;
	System::UnicodeString ExceptionStack;
	THtScriptDebuggerMode fDebuggerMode;
	TScriptExpression* CurrentExpression;
	THtScriptUnit* MainUnit;
	System::UnicodeString ScriptID;
	__fastcall THtScriptParser(const System::UnicodeString s);
	__fastcall virtual ~THtScriptParser();
	__classmethod bool __fastcall IsObject(const System::Variant &Value);
	TScriptFunc* __fastcall RegisterFunc(const System::UnicodeString Declaration, void * Addr, System::TObject* AObject = (System::TObject*)(0x0), System::TClass AClass = 0x0, bool IsGlobal = true, bool Autofree = false, bool AIsMethod = false);
	TScriptFunc* __fastcall RegisterMagicFunc(const System::UnicodeString AName, const TMagicFunc Func, int AParamCount = 0xffffffff, const System::UnicodeString Declaration = System::UnicodeString());
	TScriptClass* __fastcall RegisterClass(const System::UnicodeString AConstructor, void * ConstPtr, System::TClass AClass);
	TScriptClass* __fastcall RegisterControlClass(void * ConstPtr, System::TClass AClass);
	void __fastcall RegisterConst(const System::UnicodeString Name, const System::Variant &Value);
	void __fastcall RegisterEnum(System::Typinfo::PTypeInfo EnumClass);
	void __fastcall Parse();
	void __fastcall Run();
	System::TObject* __fastcall CreateObject(System::TObject* A);
	TScriptFunc* __fastcall CreateAnonymousFunction(const System::UnicodeString Text, bool AutoFree = true, System::UnicodeString AResultType = System::UnicodeString());
	TScriptFunc* __fastcall FindFunction(const System::UnicodeString FuncName);
	System::Variant __fastcall RunFunction(TScriptFunc* const Func, const System::Variant *Params, const int Params_High)/* overload */;
	System::Variant __fastcall RunFunction(const System::UnicodeString FuncName, const System::Variant *Params, const int Params_High)/* overload */;
	System::Variant __fastcall RunFunctionIfExists(const System::UnicodeString FuncName, const System::Variant *Params, const int Params_High);
	System::Variant __fastcall RunVarFunction(TScriptFunc* const Func, TVariantArray &Params)/* overload */;
	System::Variant __fastcall RunVarFunction(const System::UnicodeString FuncName, TVariantArray &Params)/* overload */;
	void __fastcall StepOver();
	void __fastcall TraceInto();
	void __fastcall RuntoCursor(const System::UnicodeString AUnitName, int ALine);
	void __fastcall RunUntilReturn();
	void __fastcall RuntoFirstLine();
	void __fastcall Continue();
	void __fastcall Halt();
	System::Variant __fastcall Evaluate(const System::UnicodeString Expression);
	THtBreakpoint* __fastcall AddBreakPoint(const System::UnicodeString AUnitName, int ALine, int APassCount = 0x0, const System::UnicodeString ACondition = System::UnicodeString());
	void __fastcall RemoveBreakpoint(const System::UnicodeString AUnitName, int ALine);
	void __fastcall ToggleBreakpoint(const System::UnicodeString AUnitName, int ALine);
	bool __fastcall HasCodeAt(const System::UnicodeString AUnitName, int ALine);
	TExVariable* __fastcall GetDebugVariable(const System::UnicodeString Name);
	void __fastcall GetVariableCompletionAt(int ScriptPos, System::Classes::TStrings* const L, const System::UnicodeString Filter = System::UnicodeString());
	void __fastcall GetCompletionAt(int ScriptPos, System::Classes::TStrings* const L, const System::UnicodeString Filter = System::UnicodeString());
	bool __fastcall GetExpressionAt(int ScriptPos, TScriptExpression* &Ex, int &ItemIndex);
	System::UnicodeString __fastcall GetFunctionHintAt(int ScriptPos);
	int __fastcall CurrentLine();
	int __fastcall CurrentPos();
	THtScriptUnit* __fastcall CurrentUnit();
	THtScriptUnit* __fastcall UnitbyName(const System::UnicodeString AUnitName);
	System::UnicodeString __fastcall AsJScript();
	__property System::Variant Variables[const System::UnicodeString VarName] = {read=GetVar, write=SetVar};
	__property System::TObject* Objects[const System::UnicodeString ObjName] = {read=GetObj, write=SetObj};
	__property THtGetSetVarEvent OnGetVar = {read=fOnGetVar, write=fOnGetVar};
	__property THtGetSetVarEvent OnSetVar = {read=fOnSetVar, write=fOnSetVar};
	__property THtGetUnitEvent OnGetUnit = {read=fOnGetUnit, write=fOnGetUnit};
	__property bool Paused = {read=GetPaused, nodefault};
	__property THtScriptGlobal* ScriptGlobal = {read=fScriptGlobal, write=fScriptGlobal};
	__property System::UnicodeString Name = {read=fName, write=fName};
	__property THtScriptDebuggerMode DebuggerMode = {read=fDebuggerMode, write=SetDebuggerMode, nodefault};
	__property THtScriptOptions Options = {read=fOptions, write=fOptions, nodefault};
	__property THtProcList* Procedures = {read=ProcList};
	__property int UnitCount = {read=GetUnitCount, nodefault};
	__property THtScriptUnit* Units[int Index] = {read=GetUnit};
	__property System::UnicodeString ProgramName = {read=FProgramName, write=SetProgramName};
};


class PASCALIMPLEMENTATION THtScriptGlobal : public THtScriptParser
{
	typedef THtScriptParser inherited;
	
protected:
	TScriptClass* fTObject;
	TScriptFunc* fFreeMethod;
	void *StringHelper;
	void *IntegerHelper;
	void *SingleHelper;
	void *DoubleHelper;
	virtual void __fastcall RegisterInternals();
	virtual void __fastcall RegisterOrdinalHelpers();
	virtual void __fastcall RegisterMagicFunctions();
	virtual void __fastcall RegisterHtFunctions();
	virtual void __fastcall RegisterMathFunctions();
	virtual void __fastcall RegisterSystemFunctions();
	virtual void __fastcall RegisterSysUtilsFunctions();
	virtual void __fastcall RegisterClassesFunctions();
	virtual void __fastcall RegisterContainers();
	virtual void __fastcall RegisterDateUtilsFunctions();
	
public:
	virtual void __fastcall RegisterAll();
public:
	/* THtScriptParser.Create */ inline __fastcall THtScriptGlobal(const System::UnicodeString s) : THtScriptParser(s) { }
	/* THtScriptParser.Destroy */ inline __fastcall virtual ~THtScriptGlobal() { }
	
};


enum DECLSPEC_DENUM THtConsoleMessageType : unsigned char { cmtNone, cmtLog, cmtInfo, cmtWarn, cmtError };

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebuggerVisualizer : public System::TObject
{
	typedef System::TObject inherited;
	
public:
	virtual System::UnicodeString __fastcall GetVariableValue(TExVariable* const EV, int Level = 0x0);
	virtual System::UnicodeString __fastcall GetFieldValue(System::Rtti::TRttiField* const F, System::TObject* Value);
public:
	/* TObject.Create */ inline __fastcall THtScriptDebuggerVisualizer() : System::TObject() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebuggerVisualizer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebuggerObjectVisualizer : public THtScriptDebuggerVisualizer
{
	typedef THtScriptDebuggerVisualizer inherited;
	
public:
	virtual System::UnicodeString __fastcall GetVariableValue(TExVariable* const EV, int Level = 0x0);
public:
	/* TObject.Create */ inline __fastcall THtScriptDebuggerObjectVisualizer() : THtScriptDebuggerVisualizer() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebuggerObjectVisualizer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebuggerStringListVisualizer : public THtScriptDebuggerVisualizer
{
	typedef THtScriptDebuggerVisualizer inherited;
	
public:
	virtual System::UnicodeString __fastcall GetFieldValue(System::Rtti::TRttiField* const F, System::TObject* Value);
	virtual System::UnicodeString __fastcall GetVariableValue(TExVariable* const EV, int Level = 0x0);
public:
	/* TObject.Create */ inline __fastcall THtScriptDebuggerStringListVisualizer() : THtScriptDebuggerVisualizer() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebuggerStringListVisualizer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebuggerColorVisualizer : public THtScriptDebuggerVisualizer
{
	typedef THtScriptDebuggerVisualizer inherited;
	
public:
	virtual System::UnicodeString __fastcall GetFieldValue(System::Rtti::TRttiField* const F, System::TObject* Value);
public:
	/* TObject.Create */ inline __fastcall THtScriptDebuggerColorVisualizer() : THtScriptDebuggerVisualizer() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebuggerColorVisualizer() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebuggerBooleanVisualizer : public THtScriptDebuggerVisualizer
{
	typedef THtScriptDebuggerVisualizer inherited;
	
public:
	virtual System::UnicodeString __fastcall GetFieldValue(System::Rtti::TRttiField* const F, System::TObject* Value);
public:
	/* TObject.Create */ inline __fastcall THtScriptDebuggerBooleanVisualizer() : THtScriptDebuggerVisualizer() { }
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebuggerBooleanVisualizer() { }
	
};

#pragma pack(pop)

__interface IHtDebuggerWindow  : public System::IInterface 
{
	virtual void __fastcall OnConsoleLog(const System::UnicodeString ScriptID, THtConsoleMessageType MessageType, const System::UnicodeString s) = 0 ;
	virtual void __fastcall OnScriptDestroy(const System::UnicodeString ScriptID) = 0 ;
	virtual void __fastcall SelectUnit(const System::UnicodeString ScriptUnitName) = 0 ;
	virtual void __fastcall SetLine(int LineIndex) = 0 ;
	virtual void __fastcall SetException(const System::UnicodeString ExceptionClass, const System::UnicodeString ExceptionMessage) = 0 ;
	virtual void __fastcall UpdateState() = 0 ;
	virtual bool __fastcall DebugEnabled() = 0 ;
	virtual void __fastcall SetEditorCount(int ACount) = 0 ;
	virtual void __fastcall SetEditor(int Index, const System::UnicodeString ScriptUnitName, const System::UnicodeString UnitText) = 0 ;
	virtual void __fastcall ProcessMessages() = 0 ;
};

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtScriptDebugger : public System::TObject
{
	typedef System::TObject inherited;
	
private:
	static THtBreakpoints* __fastcall GetGlobalBreakpoints();
	
protected:
	_di_IHtDebuggerWindow FWindow;
	
public:
	System::Sysutils::Exception* CurrentException;
	__fastcall virtual THtScriptDebugger(_di_IHtDebuggerWindow AWindow);
	virtual void __fastcall OnCreate(THtScriptParser* Sender);
	virtual void __fastcall OnDestroy(THtScriptParser* Sender);
	virtual void __fastcall OnRun(THtScriptParser* Sender);
	virtual void __fastcall OnRunFunction(THtScriptParser* Sender, TScriptFunc* ScriptFunc, const System::Variant *Params, const int Params_High);
	virtual void __fastcall OnStop(THtScriptParser* Sender);
	virtual void __fastcall OnPause(THtScriptParser* Sender);
	virtual void __fastcall OnResume(THtScriptParser* Sender);
	virtual void __fastcall OnException(THtScriptParser* Sender, System::Sysutils::Exception* E);
	virtual void __fastcall ProcessMessages(THtScriptParser* Sender);
	virtual void __fastcall OnConsoleLog(THtScriptParser* const Sender, THtConsoleMessageType MessageType, const System::UnicodeString s);
	virtual bool __fastcall Paused() = 0 ;
	virtual System::DynamicArray<System::Byte> __fastcall GetLinesAttributes(const System::UnicodeString ScriptUnitName) = 0 ;
	virtual void __fastcall ToggleBreakpoint(const System::UnicodeString ScriptUnitName, int Line) = 0 ;
	virtual Htxml::THtXMLNode* __fastcall GetBreakpoints() = 0 ;
	virtual void __fastcall SetBreakpoint(const System::UnicodeString ScrioptUnitName, int Line, int PassCount = 0x0, const System::UnicodeString Condition = System::UnicodeString(), const System::UnicodeString ScriptID = System::UnicodeString()) = 0 ;
	virtual System::UnicodeString __fastcall GetDebugVariable(const System::UnicodeString s) = 0 ;
	virtual System::UnicodeString __fastcall GetDebugObject(const __int64 ObjectAddr, int Level = 0x0) = 0 ;
	virtual void __fastcall ContinueExecution() = 0 ;
	virtual void __fastcall RuntoCursor(const System::UnicodeString ScriptUnitName, int Line) = 0 ;
	virtual void __fastcall RunUntilReturn() = 0 ;
	virtual void __fastcall StepOver() = 0 ;
	virtual void __fastcall TraceInto() = 0 ;
	virtual System::UnicodeString __fastcall Evaluate(const System::UnicodeString AExpresstion) = 0 ;
	virtual void __fastcall GetStack(System::Classes::TStrings* L) = 0 ;
	__classmethod void __fastcall RegisterVisualizer(const System::UnicodeString TypeName, THtScriptDebuggerVisualizer* const Value);
	__classmethod THtScriptDebuggerVisualizer* __fastcall GetVariableVisualizer(TExVariable* const EV);
	__classmethod THtScriptDebuggerVisualizer* __fastcall GetTypeVisualizer(const System::UnicodeString TypeName);
	__property _di_IHtDebuggerWindow Window = {read=FWindow, write=FWindow};
	/* static */ __property THtBreakpoints* GlobalBreakpoints = {read=GetGlobalBreakpoints};
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtScriptDebugger() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtDefaultScriptDebugger : public THtScriptDebugger
{
	typedef THtScriptDebugger inherited;
	
protected:
	THtScriptParser* fScript;
	bool FInEvaluation;
	
public:
	virtual void __fastcall OnCreate(THtScriptParser* Sender);
	virtual void __fastcall OnDestroy(THtScriptParser* Sender);
	virtual void __fastcall OnRun(THtScriptParser* Sender);
	virtual void __fastcall OnRunFunction(THtScriptParser* Sender, TScriptFunc* ScriptFunc, const System::Variant *Params, const int Params_High);
	virtual void __fastcall OnStop(THtScriptParser* Sender);
	virtual void __fastcall OnPause(THtScriptParser* Sender);
	virtual void __fastcall OnResume(THtScriptParser* Sender);
	virtual void __fastcall OnException(THtScriptParser* Sender, System::Sysutils::Exception* E);
	virtual void __fastcall ProcessMessages(THtScriptParser* Sender);
	virtual void __fastcall OnConsoleLog(THtScriptParser* const Sender, THtConsoleMessageType MessageType, const System::UnicodeString s);
	virtual System::DynamicArray<System::Byte> __fastcall GetLinesAttributes(const System::UnicodeString ScriptUnitName);
	virtual bool __fastcall Paused();
	virtual void __fastcall ToggleBreakpoint(const System::UnicodeString ScriptUnitName, int Line);
	virtual void __fastcall SetBreakpoint(const System::UnicodeString ScriptUnitName, int Line, int PassCount = 0x0, const System::UnicodeString Condition = System::UnicodeString(), const System::UnicodeString ScriptID = System::UnicodeString());
	virtual Htxml::THtXMLNode* __fastcall GetBreakpoints();
	virtual System::UnicodeString __fastcall GetDebugVariable(const System::UnicodeString VarName);
	virtual System::UnicodeString __fastcall GetDebugObject(const __int64 ObjectAddr, int Level = 0x0);
	virtual void __fastcall ContinueExecution();
	virtual void __fastcall RuntoCursor(const System::UnicodeString AUnitName, int Line);
	virtual void __fastcall RunUntilReturn();
	virtual void __fastcall StepOver();
	virtual void __fastcall TraceInto();
	virtual System::UnicodeString __fastcall Evaluate(const System::UnicodeString AExpresstion);
	virtual void __fastcall GetStack(System::Classes::TStrings* L);
public:
	/* THtScriptDebugger.Create */ inline __fastcall virtual THtDefaultScriptDebugger(_di_IHtDebuggerWindow AWindow) : THtScriptDebugger(AWindow) { }
	
public:
	/* TObject.Destroy */ inline __fastcall virtual ~THtDefaultScriptDebugger() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION EHtScriptException : public System::Sysutils::Exception
{
	typedef System::Sysutils::Exception inherited;
	
public:
	THtScriptParser* Sender;
	int SourcePos;
	int Line;
	System::UnicodeString ScriptUnit;
	System::UnicodeString LastLineText;
	System::UnicodeString ExceptionStack;
public:
	/* Exception.Create */ inline __fastcall EHtScriptException(const System::UnicodeString Msg) : System::Sysutils::Exception(Msg) { }
	/* Exception.CreateFmt */ inline __fastcall EHtScriptException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High) : System::Sysutils::Exception(Msg, Args, Args_High) { }
	/* Exception.CreateRes */ inline __fastcall EHtScriptException(NativeUInt Ident)/* overload */ : System::Sysutils::Exception(Ident) { }
	/* Exception.CreateRes */ inline __fastcall EHtScriptException(System::PResStringRec ResStringRec)/* overload */ : System::Sysutils::Exception(ResStringRec) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtScriptException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High) { }
	/* Exception.CreateResFmt */ inline __fastcall EHtScriptException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High) { }
	/* Exception.CreateHelp */ inline __fastcall EHtScriptException(const System::UnicodeString Msg, int AHelpContext) : System::Sysutils::Exception(Msg, AHelpContext) { }
	/* Exception.CreateFmtHelp */ inline __fastcall EHtScriptException(const System::UnicodeString Msg, const System::TVarRec *Args, const int Args_High, int AHelpContext) : System::Sysutils::Exception(Msg, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtScriptException(NativeUInt Ident, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, AHelpContext) { }
	/* Exception.CreateResHelp */ inline __fastcall EHtScriptException(System::PResStringRec ResStringRec, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtScriptException(System::PResStringRec ResStringRec, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(ResStringRec, Args, Args_High, AHelpContext) { }
	/* Exception.CreateResFmtHelp */ inline __fastcall EHtScriptException(NativeUInt Ident, const System::TVarRec *Args, const int Args_High, int AHelpContext)/* overload */ : System::Sysutils::Exception(Ident, Args, Args_High, AHelpContext) { }
	/* Exception.Destroy */ inline __fastcall virtual ~EHtScriptException() { }
	
};

#pragma pack(pop)

#pragma pack(push,4)
class PASCALIMPLEMENTATION THtRecordWrapper : public System::TObject
{
	typedef System::TObject inherited;
	
protected:
	System::Typinfo::TTypeInfo *TypeInfo;
	void *Data;
	
public:
	void __fastcall Wrap(const System::Rtti::TValue &V);
	bool __fastcall GenericHandler(THtScriptParser* const Sender, System::TObject* const Instance, const System::UnicodeString MethodName, TScriptStack &Params, int StackTop, int AParamCount, System::Variant &Res);
	__fastcall virtual ~THtRecordWrapper();
public:
	/* TObject.Create */ inline __fastcall THtRecordWrapper() : System::TObject() { }
	
};

#pragma pack(pop)

//-- var, const, procedure ---------------------------------------------------
static const System::Int8 MaxParamCount = System::Int8(0x1e);
static const System::Int8 varNativeInt = System::Int8(0x3);
static const System::Int8 varHtObject = System::Int8(0x16);
static const System::Int8 varHtRange = System::Int8(0x17);
static const System::Word varNativeString = System::Word(0x102);
extern DELPHI_PACKAGE THtScriptGlobal* HtScriptGlobal;
extern DELPHI_PACKAGE THtScriptDebugger* HtScriptDebuggerGlobal;
extern DELPHI_PACKAGE bool __fastcall VarIsClearOrNull(const System::Variant &v);
extern DELPHI_PACKAGE System::TObject* __fastcall Variant2ObjectSafe(const System::Variant &V);
extern DELPHI_PACKAGE System::TObject* __fastcall Variant2Object(const System::Variant &V);
extern DELPHI_PACKAGE System::Variant __fastcall Object2Variant(System::TObject* const Instance);
extern DELPHI_PACKAGE bool __fastcall VariantObjectAssigned(const System::Variant &V);
}	/* namespace Htscriptparse */
#if !defined(DELPHIHEADER_NO_IMPLICIT_NAMESPACE_USE) && !defined(NO_USING_NAMESPACE_HTSCRIPTPARSE)
using namespace Htscriptparse;
#endif
#pragma pack(pop)
#pragma option pop

#pragma delphiheader end.
//-- end unit ----------------------------------------------------------------
#endif	// HtscriptparseHPP
