#include "il2cpp-config.h"

#ifndef _MSC_VER
# include <alloca.h>
#else
# include <malloc.h>
#endif


#include <cstring>
#include <string.h>
#include <stdio.h>
#include <cmath>
#include <limits>
#include <assert.h>
#include <stdint.h>

#include "codegen/il2cpp-codegen.h"
#include "il2cpp-object-internals.h"

template <typename T1>
struct VirtActionInvoker1
{
	typedef void (*Action)(void*, T1, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeObject* obj, T1 p1)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_virtual_invoke_data(slot, obj);
		((Action)invokeData.methodPtr)(obj, p1, invokeData.method);
	}
};
template <typename T1, typename T2>
struct VirtActionInvoker2
{
	typedef void (*Action)(void*, T1, T2, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeObject* obj, T1 p1, T2 p2)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_virtual_invoke_data(slot, obj);
		((Action)invokeData.methodPtr)(obj, p1, p2, invokeData.method);
	}
};
struct VirtActionInvoker0
{
	typedef void (*Action)(void*, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeObject* obj)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_virtual_invoke_data(slot, obj);
		((Action)invokeData.methodPtr)(obj, invokeData.method);
	}
};
template <typename T1>
struct GenericVirtActionInvoker1
{
	typedef void (*Action)(void*, T1, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj, T1 p1)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_virtual_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, p1, invokeData.method);
	}
};
template <typename T1, typename T2>
struct GenericVirtActionInvoker2
{
	typedef void (*Action)(void*, T1, T2, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj, T1 p1, T2 p2)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_virtual_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, p1, p2, invokeData.method);
	}
};
struct GenericVirtActionInvoker0
{
	typedef void (*Action)(void*, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_virtual_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, invokeData.method);
	}
};
template <typename T1>
struct InterfaceActionInvoker1
{
	typedef void (*Action)(void*, T1, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeClass* declaringInterface, RuntimeObject* obj, T1 p1)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_interface_invoke_data(slot, obj, declaringInterface);
		((Action)invokeData.methodPtr)(obj, p1, invokeData.method);
	}
};
template <typename T1, typename T2>
struct InterfaceActionInvoker2
{
	typedef void (*Action)(void*, T1, T2, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeClass* declaringInterface, RuntimeObject* obj, T1 p1, T2 p2)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_interface_invoke_data(slot, obj, declaringInterface);
		((Action)invokeData.methodPtr)(obj, p1, p2, invokeData.method);
	}
};
struct InterfaceActionInvoker0
{
	typedef void (*Action)(void*, const RuntimeMethod*);

	static inline void Invoke (Il2CppMethodSlot slot, RuntimeClass* declaringInterface, RuntimeObject* obj)
	{
		const VirtualInvokeData& invokeData = il2cpp_codegen_get_interface_invoke_data(slot, obj, declaringInterface);
		((Action)invokeData.methodPtr)(obj, invokeData.method);
	}
};
template <typename T1>
struct GenericInterfaceActionInvoker1
{
	typedef void (*Action)(void*, T1, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj, T1 p1)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_interface_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, p1, invokeData.method);
	}
};
template <typename T1, typename T2>
struct GenericInterfaceActionInvoker2
{
	typedef void (*Action)(void*, T1, T2, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj, T1 p1, T2 p2)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_interface_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, p1, p2, invokeData.method);
	}
};
struct GenericInterfaceActionInvoker0
{
	typedef void (*Action)(void*, const RuntimeMethod*);

	static inline void Invoke (const RuntimeMethod* method, RuntimeObject* obj)
	{
		VirtualInvokeData invokeData;
		il2cpp_codegen_get_generic_interface_invoke_data(method, obj, &invokeData);
		((Action)invokeData.methodPtr)(obj, invokeData.method);
	}
};

// AngleRange
struct AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598;
// BaseLevelManager
struct BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474;
// CameraManager
struct CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085;
// ColliderListener
struct ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8;
// ColliderListener/Callback
struct Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120;
// CountdownTimeManager
struct CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0;
// CountdownTimeManager/<>c__DisplayClass4_0
struct U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02;
// DG.Tweening.Core.DOGetter`1<UnityEngine.Vector3>
struct DOGetter_1_t6A6DB6A183AD6D7F4B2F3656C4AB9326994D8CA4;
// DG.Tweening.Core.DOSetter`1<UnityEngine.Vector3>
struct DOSetter_1_t528C4470268C88CABD1BFDF039B98D72E012AF46;
// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B;
// DG.Tweening.EaseFunction
struct EaseFunction_tAC315FE3B057AC8DA87991C785F2595F3B761691;
// DG.Tweening.Plugins.Core.ABSTweenPlugin`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct ABSTweenPlugin_3_t50462951CA2C372D1A9BC7C38C6ECC1810944678;
// DG.Tweening.Sequence
struct Sequence_tA6FA099F465933113D131DDC0EECB6A19A27BCB2;
// DG.Tweening.TweenCallback
struct TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83;
// DG.Tweening.TweenCallback`1<System.Int32>
struct TweenCallback_1_t46CB97F053453C4F41F8AE6213792813E455DDE1;
// FlutterUnityPlugin.Message
struct Message_tBE2561464816BBC7CBC208153C19DF873E7160A7;
// GameManager
struct GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89;
// GameManager/<>c__DisplayClass13_0
struct U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E;
// Line
struct Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198;
// LineManager
struct LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF;
// LineManager/OnTouchDown
struct OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E;
// Line[]
struct LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC;
// LitJson.JsonData
struct JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676;
// System.Action
struct Action_t591D2A86165F896B4B800BB5C25CE18672A55579;
// System.Action`1<System.Single>
struct Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB;
// System.AsyncCallback
struct AsyncCallback_t3F3DA3BEDAEE81DD1D24125DF8EB30E85EE14DA4;
// System.Char[]
struct CharU5BU5D_t4CC6ABF0AD71BEC97E3C2F1E9C5677E46D3A75C2;
// System.Collections.Generic.Dictionary`2/Entry<System.String,Lean.Localization.LeanLanguage>[]
struct EntryU5BU5D_t64C0E469E2C2D76C80EF8902C5D8118E616B5A3F;
// System.Collections.Generic.Dictionary`2/Entry<System.String,System.Object>[]
struct EntryU5BU5D_tED6676A6535375B72FAC3BE58CAB9DC30BE201CD;
// System.Collections.Generic.Dictionary`2/Entry<System.String,System.String>[]
struct EntryU5BU5D_t034347107F1D23C91DE1D712EA637D904789415C;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.Object,System.Object>
struct KeyCollection_t77A05A3F3F44B09228364DBF2C4AD36B5A36EDAF;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,Lean.Localization.LeanLanguage>
struct KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,System.Object>
struct KeyCollection_t9BB02C59F6A73E760F875CCD8AA6D1A1ACE61970;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,System.String>
struct KeyCollection_tC73654392B284B89334464107B696C9BD89776D9;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,Lean.Localization.LeanLanguage>
struct ValueCollection_t99B1524E55D199FAE67FB501C193CF10C96BAE45;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,System.Object>
struct ValueCollection_t059E2E9F339047F683CA7038812E624189E7F0CD;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,System.String>
struct ValueCollection_tA3B972EF56F7C97E35054155C33556C55FAAFD43;
// System.Collections.Generic.Dictionary`2<System.Object,System.Object>
struct Dictionary_2_t32F25F093828AA9F93CB11C2A2B4648FD62A09BA;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>
struct Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanToken>
struct Dictionary_2_t4B2AEB76F7BA3D2D8EC70DFB107DB93AF3AD1CA0;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation>
struct Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803;
// System.Collections.Generic.Dictionary`2<System.String,System.Object>
struct Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA;
// System.Collections.Generic.Dictionary`2<System.String,System.String>
struct Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC;
// System.Collections.Generic.IDictionary`2<System.String,LitJson.JsonData>
struct IDictionary_2_tD242EAA23356A4341B0645F25F752F2985A0CD8E;
// System.Collections.Generic.IEnumerable`1<System.Object>
struct IEnumerable_1_t2F75FCBEC68AFE08982DA43985F9D04056E2BE73;
// System.Collections.Generic.IEnumerable`1<System.String>
struct IEnumerable_1_t31EF1520A3A805598500BB6033C14ABDA7116D5E;
// System.Collections.Generic.IEqualityComparer`1<System.String>
struct IEqualityComparer_1_t1F07EAC22CC1D4F279164B144240E4718BD7E7A9;
// System.Collections.Generic.IList`1<LitJson.JsonData>
struct IList_1_tE09D78A121D440F2303D7C8C95BCF562CB4AA5A2;
// System.Collections.Generic.IList`1<System.Collections.Generic.KeyValuePair`2<System.String,LitJson.JsonData>>
struct IList_1_t4CDB5540884C8FCACCC252BFA14E955F0A8193BC;
// System.Collections.Generic.List`1<Lean.Localization.LeanLanguage>
struct List_1_tD6073257903CD026325872E0179D1916AD98B1BC;
// System.Collections.Generic.List`1<Lean.Localization.LeanLocalization>
struct List_1_t4EAAAA735D7045C8CBD97FDEF613EE5C5E95DA97;
// System.Collections.Generic.List`1<Lean.Localization.LeanPrefab>
struct List_1_t53D931E8FFA405DD7A53D2E179CAAD81CB0DED08;
// System.Collections.Generic.List`1<Line>
struct List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7;
// System.Collections.Generic.List`1<System.Object>
struct List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D;
// System.Collections.Generic.List`1<UnityEngine.Collider2D>
struct List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC;
// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>
struct List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D;
// System.Collections.Generic.List`1<UnityEngine.Vector2>
struct List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB;
// System.Delegate
struct Delegate_t;
// System.DelegateData
struct DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE;
// System.Delegate[]
struct DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86;
// System.IAsyncResult
struct IAsyncResult_t8E194308510B375B42432981AE5E7488C458D598;
// System.Int32[]
struct Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83;
// System.Object[]
struct ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A;
// System.Reflection.MethodInfo
struct MethodInfo_t;
// System.String
struct String_t;
// System.Type
struct Type_t;
// System.Void
struct Void_t22962CB4C05B1D89B55A6E1139F0E87A90987017;
// TagCollisionBox
struct TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2;
// TagTriggerBox
struct TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535;
// TempLine
struct TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF;
// Timer
struct Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D;
// Timer/TimerManager
struct TimerManager_t5D0D0EE90715B03FB92848D5582AE7FC18AF6E3F;
// TouchDownGravity
struct TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449;
// TriggerListener
struct TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF;
// TriggerListener/Callback
struct Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B;
// UnityEngine.Behaviour
struct Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8;
// UnityEngine.Camera
struct Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34;
// UnityEngine.Camera/CameraCallback
struct CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0;
// UnityEngine.Canvas
struct Canvas_tBC28BF1DD8D8499A89B5781505833D3728CF8591;
// UnityEngine.CanvasRenderer
struct CanvasRenderer_tB4D9C9FE77FD5C9C4546FC022D6E956960BC2B72;
// UnityEngine.CircleCollider2D
struct CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F;
// UnityEngine.Collider2D
struct Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379;
// UnityEngine.Collider2D[]
struct Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE;
// UnityEngine.Collision2D
struct Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D;
// UnityEngine.Component
struct Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621;
// UnityEngine.ContactPoint2D[]
struct ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32;
// UnityEngine.Events.UnityAction
struct UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4;
// UnityEngine.GameObject
struct GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F;
// UnityEngine.LineRenderer
struct LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3;
// UnityEngine.Material
struct Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598;
// UnityEngine.Mesh
struct Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C;
// UnityEngine.MonoBehaviour
struct MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429;
// UnityEngine.Object
struct Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0;
// UnityEngine.PhysicsMaterial2D
struct PhysicsMaterial2D_t3FF87BB9D39D6B4E3C081016547FBF7EA6C46937;
// UnityEngine.PolygonCollider2D
struct PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81;
// UnityEngine.RaycastHit2D[]
struct RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165;
// UnityEngine.RectTransform
struct RectTransform_t285CBD8775B25174B75164F10618F8B9728E1B20;
// UnityEngine.Renderer
struct Renderer_t0556D67DD582620D1F495627EDE30D03284151F4;
// UnityEngine.Rigidbody2D
struct Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE;
// UnityEngine.Rigidbody2D[]
struct Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206;
// UnityEngine.SpriteRenderer
struct SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F;
// UnityEngine.TextGenerator
struct TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8;
// UnityEngine.Texture2D
struct Texture2D_tBBF96AC337723E2EF156DF17E09D4379FD05DE1C;
// UnityEngine.Transform
struct Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA;
// UnityEngine.UI.CoroutineTween.TweenRunner`1<UnityEngine.UI.CoroutineTween.ColorTween>
struct TweenRunner_1_t56CEB168ADE3739A1BDDBF258FDC759DF8927172;
// UnityEngine.UI.FontData
struct FontData_t29F4568F4FB8C463AAFE6DD21FA7A812B4FF1494;
// UnityEngine.UI.MaskableGraphic/CullStateChangedEvent
struct CullStateChangedEvent_t6BC3E87DBC04B585798460D55F56B86C23B62FE4;
// UnityEngine.UI.RectMask2D
struct RectMask2D_tF2CF19F2A4FE2D2FFC7E6F7809374757CA2F377B;
// UnityEngine.UI.Text
struct Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030;
// UnityEngine.UI.VertexHelper
struct VertexHelper_t27373EA2CF0F5810EC8CF873D0A6D6C0B23DAC3F;
// UnityEngine.UIVertex[]
struct UIVertexU5BU5D_tB560F9F9269864891FCE1677971F603A08AA857A;
// UnityEngine.Vector2[]
struct Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6;
// UnityEngine.Vector3[]
struct Vector3U5BU5D_tB9EC3346CC4A0EA5447D968E84A9AC1F6F372C28;

IL2CPP_EXTERN_C RuntimeClass* Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Action_t591D2A86165F896B4B800BB5C25CE18672A55579_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Debug_t7B5FCB117E2FD63B6838BC52821B252E2BFB61C4_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Int32_t585191389E07734F19F3156FF88FB3EF4800D102_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Mathf_tFBDE6467D269BFE410605C7D806FD9991D4A89CB_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Message_tBE2561464816BBC7CBC208153C19DF873E7160A7_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Physics2D_tB21970F986016656D66D2922594F336E1EE7D5C7_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C String_t* _stringLiteral05320854DAE27E3B6A142021D569C1DFB57D44A2;
IL2CPP_EXTERN_C String_t* _stringLiteral0737C22D3BFAE812339732D14D8C7DBD6DC4E09C;
IL2CPP_EXTERN_C String_t* _stringLiteral094B0FE0E302854AF1311AFAB85B5203BA457A3B;
IL2CPP_EXTERN_C String_t* _stringLiteral234DDC49B748A7E848F6BB26C764E59181788CC0;
IL2CPP_EXTERN_C String_t* _stringLiteral30DFD6D7215C6E8CBB5CE55B972AC7CD3F1F9BAE;
IL2CPP_EXTERN_C String_t* _stringLiteral327CC558D788B37F3728BC9D55909C4975C776F5;
IL2CPP_EXTERN_C String_t* _stringLiteral33246F6A5E5B26F08DC1E527742759BD00D42603;
IL2CPP_EXTERN_C String_t* _stringLiteral3C6DE1B7DD91465D437EF415F94F36AFC1FBC8A8;
IL2CPP_EXTERN_C String_t* _stringLiteral3F2ABC39F93D5BC0EA6587F9BC39AD323C1F1B46;
IL2CPP_EXTERN_C String_t* _stringLiteral4C14F0CE65A8E2864021F3C1503E883ABA44D331;
IL2CPP_EXTERN_C String_t* _stringLiteral568D621CDAD25965101E4211878D010D5D19A910;
IL2CPP_EXTERN_C String_t* _stringLiteral5FE37C60C1373BB39CD1018F8622461FC5C0ED3F;
IL2CPP_EXTERN_C String_t* _stringLiteral63275BC39AB3E81B6ED046BF2CF9AA4DD56C3C69;
IL2CPP_EXTERN_C String_t* _stringLiteral638864D88095CD0FC855C3A3A1D07BD968247034;
IL2CPP_EXTERN_C String_t* _stringLiteral6F9B9AF3CD6E8B8A73C2CDCED37FE9F59226E27D;
IL2CPP_EXTERN_C String_t* _stringLiteral85DD22CD9C46F94E44BAD5184A7FA13F93048F18;
IL2CPP_EXTERN_C String_t* _stringLiteral884FC624B4062F3DE9BAD53D3496AF09BF8FA0F7;
IL2CPP_EXTERN_C String_t* _stringLiteral8E73C93206358A06AE392C43EA140CD6B5C44CAC;
IL2CPP_EXTERN_C String_t* _stringLiteral9FB29051F2217270A7B253A39F820310D85A78F0;
IL2CPP_EXTERN_C String_t* _stringLiteralA17C9AAA61E80A1BF71D0D850AF4E5BAA9800BBD;
IL2CPP_EXTERN_C String_t* _stringLiteralAA39DB140A17451A1BAA81A1A74ABBE9E4141C6D;
IL2CPP_EXTERN_C String_t* _stringLiteralD0A3E7F81A9885E99049D1CAE0336D269D5E47A9;
IL2CPP_EXTERN_C String_t* _stringLiteralD7C2EDACBF805A2097319E4F48CB40A353A329B2;
IL2CPP_EXTERN_C String_t* _stringLiteralDA39A3EE5E6B4B0D3255BFEF95601890AFD80709;
IL2CPP_EXTERN_C String_t* _stringLiteralE11523C5FF23FC1600ACA2D8EE5ADB542C5CE4B3;
IL2CPP_EXTERN_C String_t* _stringLiteralE653BBB61C686A338FA3A40B54B998A7D72303CD;
IL2CPP_EXTERN_C String_t* _stringLiteralEA2CD6F76C19EB6AEFA327CBC03DD6DF3BD38878;
IL2CPP_EXTERN_C String_t* _stringLiteralFA8F995F3EB418E9160D2F7DDA4FA0EF7C1E6214;
IL2CPP_EXTERN_C String_t* _stringLiteralFD08BFB6A2C9D247467C21651E67CE740FF3C47B;
IL2CPP_EXTERN_C const RuntimeMethod* Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisCamera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_mB090F51A34716700C0F4F1B08F9330C6F503DB9E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisPolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81_mD54950223AD8BD8D30B89144A0774268FEBDDC80_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mBF198078E908267FB6DA59F6242FC8F36FC06625_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisSpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F_mCC209A7A6A8D6878F0CB813ED5722A59C2262693_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponentsInChildren_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mCFADCDBC41F6871F37C0A00A2B52DF2E47AA8616_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2__ctor_m5B1C279E77422BB0B2C7B0374ECF89E3224AF62B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_get_Keys_m146B7958A978576A2A8E47C5AAF545741F3DE575_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerable_Contains_TisString_t_m5C8A6C5C6FEC3C6F86F083B239F83375A2D88E2A_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_m22A1555FDB0F6457FF0EA387EA184AF57C6E1B2A_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_m072EBC7A144A13C145931CC19EDA365861C2B438_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_m6601F0A04CB3C974464E6DF16CB74290B25BE3B3_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisCircleCollider2D_t862AED067B612149EF365A560B26406F6088641F_m69E167E0C52651A5EB35006294C40169B1CA81AE_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8_mD33B2B8523C6803347151B7674459B8DD5C0CD13_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisLine_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198_m8AA76D993C20C7FE17A98F6E6B995BD696840C66_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisTempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF_m6EA48791335DA35341CBF20D68FB8D1FAFCF1DD5_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisTriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF_mCFDFB4D4A992CD2EDF8903B2567E3B2DC830FC4B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Add_m82A87A5877505B05F22DC9DDB9CF584E466F9709_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Clear_mAB0960ECBD8A45522BA5B436791FC8E512FA167A_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_m93E5980CDE9630427E9F7EEB85448F56467A8EEA_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1__ctor_mEEF96FD367326C87DECD82025A8443C98361ECA6_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Count_mBE6020F6F0B778D7906FE47BF6F95406E704BA30_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagCollisionBox_CollisionEnter_m9A7BBF95C81F5ED5921070C1ACF3C8317ACBE153_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagTriggerBox_TriggerEnter_mF486B13FD9FE6FB81B1E91EE2B9C095A759F94B4_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagTriggerBox_TriggerExit_m1EDA17A45A2162C13F382550D9FCB108382C077E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TouchDownGravity_OnTouchDown_m2BA81690F5FDB05DCD0B2CBBED3B97285B635896_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_mBF029345F8D9254ECF3C783ACA48EE3F48462F00_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m7921A7C06E222E716E34EDF7AFE8DA66D0668543_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m70A6ECB254F8AEFD637F4761D6FB2CB0E77A2B13_RuntimeMethod_var;
IL2CPP_EXTERN_C const uint32_t AngleRange_Update_m72B882D0AEB6F8F802E981CD9371B6E65EF356DF_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_OnDestroy_m939DC8A0D92D87AEFD139DE42C1C6CABC7C47526_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CameraManager_Start_m786F6535F9E6EF6B38F4A7F23F49221C8DBDDFB9_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_Awake_m1C9639651523115CB3466C48518D0F801A9CB07D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_SetText_mF8376BA1F69005DF8B056C0B1579FEE1502F3F66_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_StartTimer_m85CBD9FFF40EE2C4D8D42BC7C8342C4B9BFEA13D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Awake_mE60F41F3186E80B2BAB293918745366D18508C0F_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Complete_m0EF5FB8EFB0D013E4CB1FC8AF3EFE6701ECD2DCB_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_NextLevel_m9189836B80E3B8121DF000F8A1C8AD292C6F8130_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Reset_mDD94C1D279493680941FA97BF942408F7811DF7D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendComplete_m1E533740971A436787CC675189EB64EF1D18F676_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendLevelTitle_m85622C8055726ABAEAA39F48A22667E6258E3E50_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendShow_mB9BEBCAF9078063808444730CA4A5DC0B179B6AD_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SetLanguage_mDAD96525480AF686E1F34EEE6A79ED3C73DE70BD_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SetLevelTipStatus_m8C2A899841D1EEAE7B830814DD6680D88E0B073A_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_StartLevel_m6AD372D3447893A5F03AAE7395A3D9060255F15D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__GenerateTip_m8D3384B2A22EB34BC150EE39D09D3DDF651E2457_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__Reset_m4A508A8BC1A273A9E5D5AD26D0C95441FEE97FA9_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__SetLanguage_m75146E164179FE074961370A1C886837EA49F940_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_ClearAll_mF916860C74EFC7F4FFFFD356D32245DDED4FCF51_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_GenerateLine_mB0413120B5BAA84080A02FFBA443125CF9D0F69F_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_GenerateTempLine_mFFF74D45ACD93158FFD85526F9861293AF08B629_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsValidDown_m431F343150CCC7F5E4BFDD093786C70AF81B77CA_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsValidMove_mFA816EED111A03F8A13C305B1B250D12AA58BAA3_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_Start_m58D2FA4EC95995EEA36FD6F27FFF997676C00FE0_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchMove_m3A05A568B3479394622A1D032DBAEC722DA2ABEA_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchUp_mE2886F878171AC21E1D546AF7A8CA6759F34DEBC_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager__ctor_mF30719A5F62AB2A6F11D651B695BE23CEEDF52A9_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_GetColliderPath_m4AC53CC18B659439A79DB1967BACF32D2A7AA69D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_Init_m498C9592AFF21841ECBDA5564944694422E1723A_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_SetCollision_m83C6B59E88F9EE117EC8BE3C047419B434F985DE_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line__ctor_mAF3C37BFF487C57695020C82AB83EA5670BEA4C9_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagCollisionBox_CollisionEnter_m9A7BBF95C81F5ED5921070C1ACF3C8317ACBE153_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagCollisionBox_Start_mF1ED5352BBA589F83C5F13482EC25B11DCD20B60_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagTriggerBox_Start_mDF2BE20BB617A4C137B3A56F6B7AC77BC511E2E5_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TempLine_Init_m279F9BE21944F7EAB783AB7239D13D96E2A8EA27_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TouchDownGravity_OnTouchDown_m2BA81690F5FDB05DCD0B2CBBED3B97285B635896_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TouchDownGravity_Start_mD8083A22D87B4DC566DA8D19E364B8C540918E33_MetadataUsageId;
struct ContactPoint2D_t7DE4097DD62E4240F4629EBB41F4BF089141E2C0 ;
struct Delegate_t_marshaled_com;
struct Delegate_t_marshaled_pinvoke;

struct DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86;
struct RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165;
struct Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206;
struct Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6;

IL2CPP_EXTERN_C_BEGIN
IL2CPP_EXTERN_C_END

#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif

// <Module>
struct  U3CModuleU3E_t6CDDDF959E7E18A6744E43B613F41CDAC780256A 
{
public:

public:
};


// System.Object


// CountdownTimeManager_<>c__DisplayClass4_0
struct  U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02  : public RuntimeObject
{
public:
	// System.Action CountdownTimeManager_<>c__DisplayClass4_0::onComplete
	Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ___onComplete_0;
	// CountdownTimeManager CountdownTimeManager_<>c__DisplayClass4_0::<>4__this
	CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * ___U3CU3E4__this_1;
	// System.Single CountdownTimeManager_<>c__DisplayClass4_0::duration
	float ___duration_2;

public:
	inline static int32_t get_offset_of_onComplete_0() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02, ___onComplete_0)); }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * get_onComplete_0() const { return ___onComplete_0; }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 ** get_address_of_onComplete_0() { return &___onComplete_0; }
	inline void set_onComplete_0(Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * value)
	{
		___onComplete_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onComplete_0), (void*)value);
	}

	inline static int32_t get_offset_of_U3CU3E4__this_1() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02, ___U3CU3E4__this_1)); }
	inline CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * get_U3CU3E4__this_1() const { return ___U3CU3E4__this_1; }
	inline CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 ** get_address_of_U3CU3E4__this_1() { return &___U3CU3E4__this_1; }
	inline void set_U3CU3E4__this_1(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * value)
	{
		___U3CU3E4__this_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___U3CU3E4__this_1), (void*)value);
	}

	inline static int32_t get_offset_of_duration_2() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02, ___duration_2)); }
	inline float get_duration_2() const { return ___duration_2; }
	inline float* get_address_of_duration_2() { return &___duration_2; }
	inline void set_duration_2(float value)
	{
		___duration_2 = value;
	}
};


// FlutterUnityPlugin.Message
struct  Message_tBE2561464816BBC7CBC208153C19DF873E7160A7  : public RuntimeObject
{
public:
	// System.Int32 FlutterUnityPlugin.Message::id
	int32_t ___id_0;
	// System.String FlutterUnityPlugin.Message::data
	String_t* ___data_1;

public:
	inline static int32_t get_offset_of_id_0() { return static_cast<int32_t>(offsetof(Message_tBE2561464816BBC7CBC208153C19DF873E7160A7, ___id_0)); }
	inline int32_t get_id_0() const { return ___id_0; }
	inline int32_t* get_address_of_id_0() { return &___id_0; }
	inline void set_id_0(int32_t value)
	{
		___id_0 = value;
	}

	inline static int32_t get_offset_of_data_1() { return static_cast<int32_t>(offsetof(Message_tBE2561464816BBC7CBC208153C19DF873E7160A7, ___data_1)); }
	inline String_t* get_data_1() const { return ___data_1; }
	inline String_t** get_address_of_data_1() { return &___data_1; }
	inline void set_data_1(String_t* value)
	{
		___data_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___data_1), (void*)value);
	}
};


// GameManager_<>c__DisplayClass13_0
struct  U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E  : public RuntimeObject
{
public:
	// GameManager GameManager_<>c__DisplayClass13_0::<>4__this
	GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * ___U3CU3E4__this_0;
	// System.String GameManager_<>c__DisplayClass13_0::levelId
	String_t* ___levelId_1;
	// UnityEngine.GameObject GameManager_<>c__DisplayClass13_0::nextLevelObj
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___nextLevelObj_2;

public:
	inline static int32_t get_offset_of_U3CU3E4__this_0() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E, ___U3CU3E4__this_0)); }
	inline GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * get_U3CU3E4__this_0() const { return ___U3CU3E4__this_0; }
	inline GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 ** get_address_of_U3CU3E4__this_0() { return &___U3CU3E4__this_0; }
	inline void set_U3CU3E4__this_0(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * value)
	{
		___U3CU3E4__this_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___U3CU3E4__this_0), (void*)value);
	}

	inline static int32_t get_offset_of_levelId_1() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E, ___levelId_1)); }
	inline String_t* get_levelId_1() const { return ___levelId_1; }
	inline String_t** get_address_of_levelId_1() { return &___levelId_1; }
	inline void set_levelId_1(String_t* value)
	{
		___levelId_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___levelId_1), (void*)value);
	}

	inline static int32_t get_offset_of_nextLevelObj_2() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E, ___nextLevelObj_2)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get_nextLevelObj_2() const { return ___nextLevelObj_2; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of_nextLevelObj_2() { return &___nextLevelObj_2; }
	inline void set_nextLevelObj_2(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		___nextLevelObj_2 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___nextLevelObj_2), (void*)value);
	}
};

struct Il2CppArrayBounds;

// System.Array


// System.Collections.Generic.Dictionary`2_KeyCollection<System.String,Lean.Localization.LeanLanguage>
struct  KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24  : public RuntimeObject
{
public:
	// System.Collections.Generic.Dictionary`2<TKey,TValue> System.Collections.Generic.Dictionary`2_KeyCollection::dictionary
	Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * ___dictionary_0;

public:
	inline static int32_t get_offset_of_dictionary_0() { return static_cast<int32_t>(offsetof(KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24, ___dictionary_0)); }
	inline Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * get_dictionary_0() const { return ___dictionary_0; }
	inline Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 ** get_address_of_dictionary_0() { return &___dictionary_0; }
	inline void set_dictionary_0(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * value)
	{
		___dictionary_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___dictionary_0), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>
struct  Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_t64C0E469E2C2D76C80EF8902C5D8118E616B5A3F* ___entries_1;
	// System.Int32 System.Collections.Generic.Dictionary`2::count
	int32_t ___count_2;
	// System.Int32 System.Collections.Generic.Dictionary`2::version
	int32_t ___version_3;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeList
	int32_t ___freeList_4;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeCount
	int32_t ___freeCount_5;
	// System.Collections.Generic.IEqualityComparer`1<TKey> System.Collections.Generic.Dictionary`2::comparer
	RuntimeObject* ___comparer_6;
	// System.Collections.Generic.Dictionary`2_KeyCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::keys
	KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_t99B1524E55D199FAE67FB501C193CF10C96BAE45 * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___buckets_0)); }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___entries_1)); }
	inline EntryU5BU5D_t64C0E469E2C2D76C80EF8902C5D8118E616B5A3F* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_t64C0E469E2C2D76C80EF8902C5D8118E616B5A3F** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_t64C0E469E2C2D76C80EF8902C5D8118E616B5A3F* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___keys_7)); }
	inline KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ___values_8)); }
	inline ValueCollection_t99B1524E55D199FAE67FB501C193CF10C96BAE45 * get_values_8() const { return ___values_8; }
	inline ValueCollection_t99B1524E55D199FAE67FB501C193CF10C96BAE45 ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_t99B1524E55D199FAE67FB501C193CF10C96BAE45 * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,System.Object>
struct  Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_tED6676A6535375B72FAC3BE58CAB9DC30BE201CD* ___entries_1;
	// System.Int32 System.Collections.Generic.Dictionary`2::count
	int32_t ___count_2;
	// System.Int32 System.Collections.Generic.Dictionary`2::version
	int32_t ___version_3;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeList
	int32_t ___freeList_4;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeCount
	int32_t ___freeCount_5;
	// System.Collections.Generic.IEqualityComparer`1<TKey> System.Collections.Generic.Dictionary`2::comparer
	RuntimeObject* ___comparer_6;
	// System.Collections.Generic.Dictionary`2_KeyCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::keys
	KeyCollection_t9BB02C59F6A73E760F875CCD8AA6D1A1ACE61970 * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_t059E2E9F339047F683CA7038812E624189E7F0CD * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___buckets_0)); }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___entries_1)); }
	inline EntryU5BU5D_tED6676A6535375B72FAC3BE58CAB9DC30BE201CD* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_tED6676A6535375B72FAC3BE58CAB9DC30BE201CD** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_tED6676A6535375B72FAC3BE58CAB9DC30BE201CD* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___keys_7)); }
	inline KeyCollection_t9BB02C59F6A73E760F875CCD8AA6D1A1ACE61970 * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_t9BB02C59F6A73E760F875CCD8AA6D1A1ACE61970 ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_t9BB02C59F6A73E760F875CCD8AA6D1A1ACE61970 * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ___values_8)); }
	inline ValueCollection_t059E2E9F339047F683CA7038812E624189E7F0CD * get_values_8() const { return ___values_8; }
	inline ValueCollection_t059E2E9F339047F683CA7038812E624189E7F0CD ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_t059E2E9F339047F683CA7038812E624189E7F0CD * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,System.String>
struct  Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_t034347107F1D23C91DE1D712EA637D904789415C* ___entries_1;
	// System.Int32 System.Collections.Generic.Dictionary`2::count
	int32_t ___count_2;
	// System.Int32 System.Collections.Generic.Dictionary`2::version
	int32_t ___version_3;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeList
	int32_t ___freeList_4;
	// System.Int32 System.Collections.Generic.Dictionary`2::freeCount
	int32_t ___freeCount_5;
	// System.Collections.Generic.IEqualityComparer`1<TKey> System.Collections.Generic.Dictionary`2::comparer
	RuntimeObject* ___comparer_6;
	// System.Collections.Generic.Dictionary`2_KeyCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::keys
	KeyCollection_tC73654392B284B89334464107B696C9BD89776D9 * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_tA3B972EF56F7C97E35054155C33556C55FAAFD43 * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___buckets_0)); }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t2B9E4FDDDB9F0A00EC0AC631BA2DA915EB1ECF83* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___entries_1)); }
	inline EntryU5BU5D_t034347107F1D23C91DE1D712EA637D904789415C* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_t034347107F1D23C91DE1D712EA637D904789415C** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_t034347107F1D23C91DE1D712EA637D904789415C* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___keys_7)); }
	inline KeyCollection_tC73654392B284B89334464107B696C9BD89776D9 * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_tC73654392B284B89334464107B696C9BD89776D9 ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_tC73654392B284B89334464107B696C9BD89776D9 * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ___values_8)); }
	inline ValueCollection_tA3B972EF56F7C97E35054155C33556C55FAAFD43 * get_values_8() const { return ___values_8; }
	inline ValueCollection_tA3B972EF56F7C97E35054155C33556C55FAAFD43 ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_tA3B972EF56F7C97E35054155C33556C55FAAFD43 * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.List`1<Line>
struct  List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7, ____items_1)); }
	inline LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* get__items_1() const { return ____items_1; }
	inline LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7_StaticFields, ____emptyArray_5)); }
	inline LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* get__emptyArray_5() const { return ____emptyArray_5; }
	inline LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(LineU5BU5D_tA9B85652F306B6A06257DFFB8D0D4842C4F474AC* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<System.Object>
struct  List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D, ____items_1)); }
	inline ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* get__items_1() const { return ____items_1; }
	inline ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D_StaticFields, ____emptyArray_5)); }
	inline ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* get__emptyArray_5() const { return ____emptyArray_5; }
	inline ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Collider2D>
struct  List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC, ____items_1)); }
	inline Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* get__items_1() const { return ____items_1; }
	inline Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC_StaticFields, ____emptyArray_5)); }
	inline Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Collider2DU5BU5D_tE7ADA0C1D125B4C684675B9A026E18C3857903AE* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>
struct  List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D, ____items_1)); }
	inline Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* get__items_1() const { return ____items_1; }
	inline Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D_StaticFields, ____emptyArray_5)); }
	inline Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Vector2>
struct  List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB, ____items_1)); }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* get__items_1() const { return ____items_1; }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB_StaticFields, ____emptyArray_5)); }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.String
struct  String_t  : public RuntimeObject
{
public:
	// System.Int32 System.String::m_stringLength
	int32_t ___m_stringLength_0;
	// System.Char System.String::m_firstChar
	Il2CppChar ___m_firstChar_1;

public:
	inline static int32_t get_offset_of_m_stringLength_0() { return static_cast<int32_t>(offsetof(String_t, ___m_stringLength_0)); }
	inline int32_t get_m_stringLength_0() const { return ___m_stringLength_0; }
	inline int32_t* get_address_of_m_stringLength_0() { return &___m_stringLength_0; }
	inline void set_m_stringLength_0(int32_t value)
	{
		___m_stringLength_0 = value;
	}

	inline static int32_t get_offset_of_m_firstChar_1() { return static_cast<int32_t>(offsetof(String_t, ___m_firstChar_1)); }
	inline Il2CppChar get_m_firstChar_1() const { return ___m_firstChar_1; }
	inline Il2CppChar* get_address_of_m_firstChar_1() { return &___m_firstChar_1; }
	inline void set_m_firstChar_1(Il2CppChar value)
	{
		___m_firstChar_1 = value;
	}
};

struct String_t_StaticFields
{
public:
	// System.String System.String::Empty
	String_t* ___Empty_5;

public:
	inline static int32_t get_offset_of_Empty_5() { return static_cast<int32_t>(offsetof(String_t_StaticFields, ___Empty_5)); }
	inline String_t* get_Empty_5() const { return ___Empty_5; }
	inline String_t** get_address_of_Empty_5() { return &___Empty_5; }
	inline void set_Empty_5(String_t* value)
	{
		___Empty_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___Empty_5), (void*)value);
	}
};


// System.ValueType
struct  ValueType_t4D0C27076F7C36E76190FB3328E232BCB1CD1FFF  : public RuntimeObject
{
public:

public:
};

// Native definition for P/Invoke marshalling of System.ValueType
struct ValueType_t4D0C27076F7C36E76190FB3328E232BCB1CD1FFF_marshaled_pinvoke
{
};
// Native definition for COM marshalling of System.ValueType
struct ValueType_t4D0C27076F7C36E76190FB3328E232BCB1CD1FFF_marshaled_com
{
};

// System.Boolean
struct  Boolean_tB53F6830F670160873277339AA58F15CAED4399C 
{
public:
	// System.Boolean System.Boolean::m_value
	bool ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Boolean_tB53F6830F670160873277339AA58F15CAED4399C, ___m_value_0)); }
	inline bool get_m_value_0() const { return ___m_value_0; }
	inline bool* get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(bool value)
	{
		___m_value_0 = value;
	}
};

struct Boolean_tB53F6830F670160873277339AA58F15CAED4399C_StaticFields
{
public:
	// System.String System.Boolean::TrueString
	String_t* ___TrueString_5;
	// System.String System.Boolean::FalseString
	String_t* ___FalseString_6;

public:
	inline static int32_t get_offset_of_TrueString_5() { return static_cast<int32_t>(offsetof(Boolean_tB53F6830F670160873277339AA58F15CAED4399C_StaticFields, ___TrueString_5)); }
	inline String_t* get_TrueString_5() const { return ___TrueString_5; }
	inline String_t** get_address_of_TrueString_5() { return &___TrueString_5; }
	inline void set_TrueString_5(String_t* value)
	{
		___TrueString_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___TrueString_5), (void*)value);
	}

	inline static int32_t get_offset_of_FalseString_6() { return static_cast<int32_t>(offsetof(Boolean_tB53F6830F670160873277339AA58F15CAED4399C_StaticFields, ___FalseString_6)); }
	inline String_t* get_FalseString_6() const { return ___FalseString_6; }
	inline String_t** get_address_of_FalseString_6() { return &___FalseString_6; }
	inline void set_FalseString_6(String_t* value)
	{
		___FalseString_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___FalseString_6), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<Line>
struct  Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0, ___list_0)); }
	inline List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * get_list_0() const { return ___list_0; }
	inline List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0, ___current_3)); }
	inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * get_current_3() const { return ___current_3; }
	inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<System.Object>
struct  Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	RuntimeObject * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD, ___list_0)); }
	inline List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * get_list_0() const { return ___list_0; }
	inline List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD, ___current_3)); }
	inline RuntimeObject * get_current_3() const { return ___current_3; }
	inline RuntimeObject ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(RuntimeObject * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<UnityEngine.Collider2D>
struct  Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E, ___list_0)); }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * get_list_0() const { return ___list_0; }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E, ___current_3)); }
	inline Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * get_current_3() const { return ___current_3; }
	inline Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<UnityEngine.Rigidbody2D>
struct  Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349, ___list_0)); }
	inline List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * get_list_0() const { return ___list_0; }
	inline List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349, ___current_3)); }
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * get_current_3() const { return ___current_3; }
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Enum
struct  Enum_t2AF27C02B8653AE29442467390005ABC74D8F521  : public ValueType_t4D0C27076F7C36E76190FB3328E232BCB1CD1FFF
{
public:

public:
};

struct Enum_t2AF27C02B8653AE29442467390005ABC74D8F521_StaticFields
{
public:
	// System.Char[] System.Enum::enumSeperatorCharArray
	CharU5BU5D_t4CC6ABF0AD71BEC97E3C2F1E9C5677E46D3A75C2* ___enumSeperatorCharArray_0;

public:
	inline static int32_t get_offset_of_enumSeperatorCharArray_0() { return static_cast<int32_t>(offsetof(Enum_t2AF27C02B8653AE29442467390005ABC74D8F521_StaticFields, ___enumSeperatorCharArray_0)); }
	inline CharU5BU5D_t4CC6ABF0AD71BEC97E3C2F1E9C5677E46D3A75C2* get_enumSeperatorCharArray_0() const { return ___enumSeperatorCharArray_0; }
	inline CharU5BU5D_t4CC6ABF0AD71BEC97E3C2F1E9C5677E46D3A75C2** get_address_of_enumSeperatorCharArray_0() { return &___enumSeperatorCharArray_0; }
	inline void set_enumSeperatorCharArray_0(CharU5BU5D_t4CC6ABF0AD71BEC97E3C2F1E9C5677E46D3A75C2* value)
	{
		___enumSeperatorCharArray_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___enumSeperatorCharArray_0), (void*)value);
	}
};

// Native definition for P/Invoke marshalling of System.Enum
struct Enum_t2AF27C02B8653AE29442467390005ABC74D8F521_marshaled_pinvoke
{
};
// Native definition for COM marshalling of System.Enum
struct Enum_t2AF27C02B8653AE29442467390005ABC74D8F521_marshaled_com
{
};

// System.Int32
struct  Int32_t585191389E07734F19F3156FF88FB3EF4800D102 
{
public:
	// System.Int32 System.Int32::m_value
	int32_t ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Int32_t585191389E07734F19F3156FF88FB3EF4800D102, ___m_value_0)); }
	inline int32_t get_m_value_0() const { return ___m_value_0; }
	inline int32_t* get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(int32_t value)
	{
		___m_value_0 = value;
	}
};


// System.IntPtr
struct  IntPtr_t 
{
public:
	// System.Void* System.IntPtr::m_value
	void* ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(IntPtr_t, ___m_value_0)); }
	inline void* get_m_value_0() const { return ___m_value_0; }
	inline void** get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(void* value)
	{
		___m_value_0 = value;
	}
};

struct IntPtr_t_StaticFields
{
public:
	// System.IntPtr System.IntPtr::Zero
	intptr_t ___Zero_1;

public:
	inline static int32_t get_offset_of_Zero_1() { return static_cast<int32_t>(offsetof(IntPtr_t_StaticFields, ___Zero_1)); }
	inline intptr_t get_Zero_1() const { return ___Zero_1; }
	inline intptr_t* get_address_of_Zero_1() { return &___Zero_1; }
	inline void set_Zero_1(intptr_t value)
	{
		___Zero_1 = value;
	}
};


// System.Nullable`1<System.Single>
struct  Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0 
{
public:
	// T System.Nullable`1::value
	float ___value_0;
	// System.Boolean System.Nullable`1::has_value
	bool ___has_value_1;

public:
	inline static int32_t get_offset_of_value_0() { return static_cast<int32_t>(offsetof(Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0, ___value_0)); }
	inline float get_value_0() const { return ___value_0; }
	inline float* get_address_of_value_0() { return &___value_0; }
	inline void set_value_0(float value)
	{
		___value_0 = value;
	}

	inline static int32_t get_offset_of_has_value_1() { return static_cast<int32_t>(offsetof(Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0, ___has_value_1)); }
	inline bool get_has_value_1() const { return ___has_value_1; }
	inline bool* get_address_of_has_value_1() { return &___has_value_1; }
	inline void set_has_value_1(bool value)
	{
		___has_value_1 = value;
	}
};


// System.Single
struct  Single_tDDDA9169C4E4E308AC6D7A824F9B28DC82204AE1 
{
public:
	// System.Single System.Single::m_value
	float ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Single_tDDDA9169C4E4E308AC6D7A824F9B28DC82204AE1, ___m_value_0)); }
	inline float get_m_value_0() const { return ___m_value_0; }
	inline float* get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(float value)
	{
		___m_value_0 = value;
	}
};


// System.Void
struct  Void_t22962CB4C05B1D89B55A6E1139F0E87A90987017 
{
public:
	union
	{
		struct
		{
		};
		uint8_t Void_t22962CB4C05B1D89B55A6E1139F0E87A90987017__padding[1];
	};

public:
};


// UnityEngine.Color
struct  Color_t119BCA590009762C7223FDD3AF9706653AC84ED2 
{
public:
	// System.Single UnityEngine.Color::r
	float ___r_0;
	// System.Single UnityEngine.Color::g
	float ___g_1;
	// System.Single UnityEngine.Color::b
	float ___b_2;
	// System.Single UnityEngine.Color::a
	float ___a_3;

public:
	inline static int32_t get_offset_of_r_0() { return static_cast<int32_t>(offsetof(Color_t119BCA590009762C7223FDD3AF9706653AC84ED2, ___r_0)); }
	inline float get_r_0() const { return ___r_0; }
	inline float* get_address_of_r_0() { return &___r_0; }
	inline void set_r_0(float value)
	{
		___r_0 = value;
	}

	inline static int32_t get_offset_of_g_1() { return static_cast<int32_t>(offsetof(Color_t119BCA590009762C7223FDD3AF9706653AC84ED2, ___g_1)); }
	inline float get_g_1() const { return ___g_1; }
	inline float* get_address_of_g_1() { return &___g_1; }
	inline void set_g_1(float value)
	{
		___g_1 = value;
	}

	inline static int32_t get_offset_of_b_2() { return static_cast<int32_t>(offsetof(Color_t119BCA590009762C7223FDD3AF9706653AC84ED2, ___b_2)); }
	inline float get_b_2() const { return ___b_2; }
	inline float* get_address_of_b_2() { return &___b_2; }
	inline void set_b_2(float value)
	{
		___b_2 = value;
	}

	inline static int32_t get_offset_of_a_3() { return static_cast<int32_t>(offsetof(Color_t119BCA590009762C7223FDD3AF9706653AC84ED2, ___a_3)); }
	inline float get_a_3() const { return ___a_3; }
	inline float* get_address_of_a_3() { return &___a_3; }
	inline void set_a_3(float value)
	{
		___a_3 = value;
	}
};


// UnityEngine.Quaternion
struct  Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357 
{
public:
	// System.Single UnityEngine.Quaternion::x
	float ___x_0;
	// System.Single UnityEngine.Quaternion::y
	float ___y_1;
	// System.Single UnityEngine.Quaternion::z
	float ___z_2;
	// System.Single UnityEngine.Quaternion::w
	float ___w_3;

public:
	inline static int32_t get_offset_of_x_0() { return static_cast<int32_t>(offsetof(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357, ___x_0)); }
	inline float get_x_0() const { return ___x_0; }
	inline float* get_address_of_x_0() { return &___x_0; }
	inline void set_x_0(float value)
	{
		___x_0 = value;
	}

	inline static int32_t get_offset_of_y_1() { return static_cast<int32_t>(offsetof(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357, ___y_1)); }
	inline float get_y_1() const { return ___y_1; }
	inline float* get_address_of_y_1() { return &___y_1; }
	inline void set_y_1(float value)
	{
		___y_1 = value;
	}

	inline static int32_t get_offset_of_z_2() { return static_cast<int32_t>(offsetof(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357, ___z_2)); }
	inline float get_z_2() const { return ___z_2; }
	inline float* get_address_of_z_2() { return &___z_2; }
	inline void set_z_2(float value)
	{
		___z_2 = value;
	}

	inline static int32_t get_offset_of_w_3() { return static_cast<int32_t>(offsetof(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357, ___w_3)); }
	inline float get_w_3() const { return ___w_3; }
	inline float* get_address_of_w_3() { return &___w_3; }
	inline void set_w_3(float value)
	{
		___w_3 = value;
	}
};

struct Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357_StaticFields
{
public:
	// UnityEngine.Quaternion UnityEngine.Quaternion::identityQuaternion
	Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  ___identityQuaternion_4;

public:
	inline static int32_t get_offset_of_identityQuaternion_4() { return static_cast<int32_t>(offsetof(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357_StaticFields, ___identityQuaternion_4)); }
	inline Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  get_identityQuaternion_4() const { return ___identityQuaternion_4; }
	inline Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357 * get_address_of_identityQuaternion_4() { return &___identityQuaternion_4; }
	inline void set_identityQuaternion_4(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  value)
	{
		___identityQuaternion_4 = value;
	}
};


// UnityEngine.Vector2
struct  Vector2_tA85D2DD88578276CA8A8796756458277E72D073D 
{
public:
	// System.Single UnityEngine.Vector2::x
	float ___x_0;
	// System.Single UnityEngine.Vector2::y
	float ___y_1;

public:
	inline static int32_t get_offset_of_x_0() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D, ___x_0)); }
	inline float get_x_0() const { return ___x_0; }
	inline float* get_address_of_x_0() { return &___x_0; }
	inline void set_x_0(float value)
	{
		___x_0 = value;
	}

	inline static int32_t get_offset_of_y_1() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D, ___y_1)); }
	inline float get_y_1() const { return ___y_1; }
	inline float* get_address_of_y_1() { return &___y_1; }
	inline void set_y_1(float value)
	{
		___y_1 = value;
	}
};

struct Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields
{
public:
	// UnityEngine.Vector2 UnityEngine.Vector2::zeroVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___zeroVector_2;
	// UnityEngine.Vector2 UnityEngine.Vector2::oneVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___oneVector_3;
	// UnityEngine.Vector2 UnityEngine.Vector2::upVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___upVector_4;
	// UnityEngine.Vector2 UnityEngine.Vector2::downVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___downVector_5;
	// UnityEngine.Vector2 UnityEngine.Vector2::leftVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___leftVector_6;
	// UnityEngine.Vector2 UnityEngine.Vector2::rightVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___rightVector_7;
	// UnityEngine.Vector2 UnityEngine.Vector2::positiveInfinityVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___positiveInfinityVector_8;
	// UnityEngine.Vector2 UnityEngine.Vector2::negativeInfinityVector
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___negativeInfinityVector_9;

public:
	inline static int32_t get_offset_of_zeroVector_2() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___zeroVector_2)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_zeroVector_2() const { return ___zeroVector_2; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_zeroVector_2() { return &___zeroVector_2; }
	inline void set_zeroVector_2(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___zeroVector_2 = value;
	}

	inline static int32_t get_offset_of_oneVector_3() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___oneVector_3)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_oneVector_3() const { return ___oneVector_3; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_oneVector_3() { return &___oneVector_3; }
	inline void set_oneVector_3(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___oneVector_3 = value;
	}

	inline static int32_t get_offset_of_upVector_4() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___upVector_4)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_upVector_4() const { return ___upVector_4; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_upVector_4() { return &___upVector_4; }
	inline void set_upVector_4(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___upVector_4 = value;
	}

	inline static int32_t get_offset_of_downVector_5() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___downVector_5)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_downVector_5() const { return ___downVector_5; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_downVector_5() { return &___downVector_5; }
	inline void set_downVector_5(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___downVector_5 = value;
	}

	inline static int32_t get_offset_of_leftVector_6() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___leftVector_6)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_leftVector_6() const { return ___leftVector_6; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_leftVector_6() { return &___leftVector_6; }
	inline void set_leftVector_6(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___leftVector_6 = value;
	}

	inline static int32_t get_offset_of_rightVector_7() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___rightVector_7)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_rightVector_7() const { return ___rightVector_7; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_rightVector_7() { return &___rightVector_7; }
	inline void set_rightVector_7(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___rightVector_7 = value;
	}

	inline static int32_t get_offset_of_positiveInfinityVector_8() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___positiveInfinityVector_8)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_positiveInfinityVector_8() const { return ___positiveInfinityVector_8; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_positiveInfinityVector_8() { return &___positiveInfinityVector_8; }
	inline void set_positiveInfinityVector_8(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___positiveInfinityVector_8 = value;
	}

	inline static int32_t get_offset_of_negativeInfinityVector_9() { return static_cast<int32_t>(offsetof(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_StaticFields, ___negativeInfinityVector_9)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_negativeInfinityVector_9() const { return ___negativeInfinityVector_9; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_negativeInfinityVector_9() { return &___negativeInfinityVector_9; }
	inline void set_negativeInfinityVector_9(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___negativeInfinityVector_9 = value;
	}
};


// UnityEngine.Vector3
struct  Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 
{
public:
	// System.Single UnityEngine.Vector3::x
	float ___x_2;
	// System.Single UnityEngine.Vector3::y
	float ___y_3;
	// System.Single UnityEngine.Vector3::z
	float ___z_4;

public:
	inline static int32_t get_offset_of_x_2() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720, ___x_2)); }
	inline float get_x_2() const { return ___x_2; }
	inline float* get_address_of_x_2() { return &___x_2; }
	inline void set_x_2(float value)
	{
		___x_2 = value;
	}

	inline static int32_t get_offset_of_y_3() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720, ___y_3)); }
	inline float get_y_3() const { return ___y_3; }
	inline float* get_address_of_y_3() { return &___y_3; }
	inline void set_y_3(float value)
	{
		___y_3 = value;
	}

	inline static int32_t get_offset_of_z_4() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720, ___z_4)); }
	inline float get_z_4() const { return ___z_4; }
	inline float* get_address_of_z_4() { return &___z_4; }
	inline void set_z_4(float value)
	{
		___z_4 = value;
	}
};

struct Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields
{
public:
	// UnityEngine.Vector3 UnityEngine.Vector3::zeroVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___zeroVector_5;
	// UnityEngine.Vector3 UnityEngine.Vector3::oneVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___oneVector_6;
	// UnityEngine.Vector3 UnityEngine.Vector3::upVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___upVector_7;
	// UnityEngine.Vector3 UnityEngine.Vector3::downVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___downVector_8;
	// UnityEngine.Vector3 UnityEngine.Vector3::leftVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___leftVector_9;
	// UnityEngine.Vector3 UnityEngine.Vector3::rightVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___rightVector_10;
	// UnityEngine.Vector3 UnityEngine.Vector3::forwardVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___forwardVector_11;
	// UnityEngine.Vector3 UnityEngine.Vector3::backVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___backVector_12;
	// UnityEngine.Vector3 UnityEngine.Vector3::positiveInfinityVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___positiveInfinityVector_13;
	// UnityEngine.Vector3 UnityEngine.Vector3::negativeInfinityVector
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___negativeInfinityVector_14;

public:
	inline static int32_t get_offset_of_zeroVector_5() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___zeroVector_5)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_zeroVector_5() const { return ___zeroVector_5; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_zeroVector_5() { return &___zeroVector_5; }
	inline void set_zeroVector_5(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___zeroVector_5 = value;
	}

	inline static int32_t get_offset_of_oneVector_6() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___oneVector_6)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_oneVector_6() const { return ___oneVector_6; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_oneVector_6() { return &___oneVector_6; }
	inline void set_oneVector_6(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___oneVector_6 = value;
	}

	inline static int32_t get_offset_of_upVector_7() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___upVector_7)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_upVector_7() const { return ___upVector_7; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_upVector_7() { return &___upVector_7; }
	inline void set_upVector_7(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___upVector_7 = value;
	}

	inline static int32_t get_offset_of_downVector_8() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___downVector_8)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_downVector_8() const { return ___downVector_8; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_downVector_8() { return &___downVector_8; }
	inline void set_downVector_8(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___downVector_8 = value;
	}

	inline static int32_t get_offset_of_leftVector_9() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___leftVector_9)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_leftVector_9() const { return ___leftVector_9; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_leftVector_9() { return &___leftVector_9; }
	inline void set_leftVector_9(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___leftVector_9 = value;
	}

	inline static int32_t get_offset_of_rightVector_10() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___rightVector_10)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_rightVector_10() const { return ___rightVector_10; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_rightVector_10() { return &___rightVector_10; }
	inline void set_rightVector_10(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___rightVector_10 = value;
	}

	inline static int32_t get_offset_of_forwardVector_11() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___forwardVector_11)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_forwardVector_11() const { return ___forwardVector_11; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_forwardVector_11() { return &___forwardVector_11; }
	inline void set_forwardVector_11(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___forwardVector_11 = value;
	}

	inline static int32_t get_offset_of_backVector_12() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___backVector_12)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_backVector_12() const { return ___backVector_12; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_backVector_12() { return &___backVector_12; }
	inline void set_backVector_12(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___backVector_12 = value;
	}

	inline static int32_t get_offset_of_positiveInfinityVector_13() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___positiveInfinityVector_13)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_positiveInfinityVector_13() const { return ___positiveInfinityVector_13; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_positiveInfinityVector_13() { return &___positiveInfinityVector_13; }
	inline void set_positiveInfinityVector_13(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___positiveInfinityVector_13 = value;
	}

	inline static int32_t get_offset_of_negativeInfinityVector_14() { return static_cast<int32_t>(offsetof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_StaticFields, ___negativeInfinityVector_14)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_negativeInfinityVector_14() const { return ___negativeInfinityVector_14; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_negativeInfinityVector_14() { return &___negativeInfinityVector_14; }
	inline void set_negativeInfinityVector_14(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___negativeInfinityVector_14 = value;
	}
};


// DG.Tweening.AxisConstraint
struct  AxisConstraint_t6929580E28515C207FCC805981F73EC49354E48A 
{
public:
	// System.Int32 DG.Tweening.AxisConstraint::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(AxisConstraint_t6929580E28515C207FCC805981F73EC49354E48A, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.Core.Enums.SpecialStartupMode
struct  SpecialStartupMode_tE272D2FEC46F4A5FC68E9A99E0093494AA4E0E49 
{
public:
	// System.Int32 DG.Tweening.Core.Enums.SpecialStartupMode::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(SpecialStartupMode_tE272D2FEC46F4A5FC68E9A99E0093494AA4E0E49, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.Ease
struct  Ease_tC8B7BB21FCD1947DD4A1DD8025D4E9C6CC01DA0E 
{
public:
	// System.Int32 DG.Tweening.Ease::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(Ease_tC8B7BB21FCD1947DD4A1DD8025D4E9C6CC01DA0E, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.LoopType
struct  LoopType_t1F864F717700724AC772E79CCF167C3C44D6EE1A 
{
public:
	// System.Int32 DG.Tweening.LoopType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(LoopType_t1F864F717700724AC772E79CCF167C3C44D6EE1A, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.TweenType
struct  TweenType_t13FCD3DFD7DD8AE49EA4A7BA70695D3936EAF71F 
{
public:
	// System.Int32 DG.Tweening.TweenType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(TweenType_t13FCD3DFD7DD8AE49EA4A7BA70695D3936EAF71F, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.UpdateType
struct  UpdateType_t0EBAB258B7D72D4959A3835E554B7958CAFDAF63 
{
public:
	// System.Int32 DG.Tweening.UpdateType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(UpdateType_t0EBAB258B7D72D4959A3835E554B7958CAFDAF63, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// Lean.Localization.LeanLocalization_DetectType
struct  DetectType_t58CD21CB56450E44F1BB48FAC0C589A7870A5823 
{
public:
	// System.Int32 Lean.Localization.LeanLocalization_DetectType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(DetectType_t58CD21CB56450E44F1BB48FAC0C589A7870A5823, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// LitJson.JsonType
struct  JsonType_tF282A524AB55B67CF7C8490105E9FE52EF0A97CD 
{
public:
	// System.Int32 LitJson.JsonType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(JsonType_tF282A524AB55B67CF7C8490105E9FE52EF0A97CD, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// OperatorType
struct  OperatorType_tD17FF124E5E0280D4A6DFC1ABF24E5D727503183 
{
public:
	// System.Int32 OperatorType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(OperatorType_tD17FF124E5E0280D4A6DFC1ABF24E5D727503183, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// System.Delegate
struct  Delegate_t  : public RuntimeObject
{
public:
	// System.IntPtr System.Delegate::method_ptr
	Il2CppMethodPointer ___method_ptr_0;
	// System.IntPtr System.Delegate::invoke_impl
	intptr_t ___invoke_impl_1;
	// System.Object System.Delegate::m_target
	RuntimeObject * ___m_target_2;
	// System.IntPtr System.Delegate::method
	intptr_t ___method_3;
	// System.IntPtr System.Delegate::delegate_trampoline
	intptr_t ___delegate_trampoline_4;
	// System.IntPtr System.Delegate::extra_arg
	intptr_t ___extra_arg_5;
	// System.IntPtr System.Delegate::method_code
	intptr_t ___method_code_6;
	// System.Reflection.MethodInfo System.Delegate::method_info
	MethodInfo_t * ___method_info_7;
	// System.Reflection.MethodInfo System.Delegate::original_method_info
	MethodInfo_t * ___original_method_info_8;
	// System.DelegateData System.Delegate::data
	DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE * ___data_9;
	// System.Boolean System.Delegate::method_is_virtual
	bool ___method_is_virtual_10;

public:
	inline static int32_t get_offset_of_method_ptr_0() { return static_cast<int32_t>(offsetof(Delegate_t, ___method_ptr_0)); }
	inline Il2CppMethodPointer get_method_ptr_0() const { return ___method_ptr_0; }
	inline Il2CppMethodPointer* get_address_of_method_ptr_0() { return &___method_ptr_0; }
	inline void set_method_ptr_0(Il2CppMethodPointer value)
	{
		___method_ptr_0 = value;
	}

	inline static int32_t get_offset_of_invoke_impl_1() { return static_cast<int32_t>(offsetof(Delegate_t, ___invoke_impl_1)); }
	inline intptr_t get_invoke_impl_1() const { return ___invoke_impl_1; }
	inline intptr_t* get_address_of_invoke_impl_1() { return &___invoke_impl_1; }
	inline void set_invoke_impl_1(intptr_t value)
	{
		___invoke_impl_1 = value;
	}

	inline static int32_t get_offset_of_m_target_2() { return static_cast<int32_t>(offsetof(Delegate_t, ___m_target_2)); }
	inline RuntimeObject * get_m_target_2() const { return ___m_target_2; }
	inline RuntimeObject ** get_address_of_m_target_2() { return &___m_target_2; }
	inline void set_m_target_2(RuntimeObject * value)
	{
		___m_target_2 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_target_2), (void*)value);
	}

	inline static int32_t get_offset_of_method_3() { return static_cast<int32_t>(offsetof(Delegate_t, ___method_3)); }
	inline intptr_t get_method_3() const { return ___method_3; }
	inline intptr_t* get_address_of_method_3() { return &___method_3; }
	inline void set_method_3(intptr_t value)
	{
		___method_3 = value;
	}

	inline static int32_t get_offset_of_delegate_trampoline_4() { return static_cast<int32_t>(offsetof(Delegate_t, ___delegate_trampoline_4)); }
	inline intptr_t get_delegate_trampoline_4() const { return ___delegate_trampoline_4; }
	inline intptr_t* get_address_of_delegate_trampoline_4() { return &___delegate_trampoline_4; }
	inline void set_delegate_trampoline_4(intptr_t value)
	{
		___delegate_trampoline_4 = value;
	}

	inline static int32_t get_offset_of_extra_arg_5() { return static_cast<int32_t>(offsetof(Delegate_t, ___extra_arg_5)); }
	inline intptr_t get_extra_arg_5() const { return ___extra_arg_5; }
	inline intptr_t* get_address_of_extra_arg_5() { return &___extra_arg_5; }
	inline void set_extra_arg_5(intptr_t value)
	{
		___extra_arg_5 = value;
	}

	inline static int32_t get_offset_of_method_code_6() { return static_cast<int32_t>(offsetof(Delegate_t, ___method_code_6)); }
	inline intptr_t get_method_code_6() const { return ___method_code_6; }
	inline intptr_t* get_address_of_method_code_6() { return &___method_code_6; }
	inline void set_method_code_6(intptr_t value)
	{
		___method_code_6 = value;
	}

	inline static int32_t get_offset_of_method_info_7() { return static_cast<int32_t>(offsetof(Delegate_t, ___method_info_7)); }
	inline MethodInfo_t * get_method_info_7() const { return ___method_info_7; }
	inline MethodInfo_t ** get_address_of_method_info_7() { return &___method_info_7; }
	inline void set_method_info_7(MethodInfo_t * value)
	{
		___method_info_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___method_info_7), (void*)value);
	}

	inline static int32_t get_offset_of_original_method_info_8() { return static_cast<int32_t>(offsetof(Delegate_t, ___original_method_info_8)); }
	inline MethodInfo_t * get_original_method_info_8() const { return ___original_method_info_8; }
	inline MethodInfo_t ** get_address_of_original_method_info_8() { return &___original_method_info_8; }
	inline void set_original_method_info_8(MethodInfo_t * value)
	{
		___original_method_info_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___original_method_info_8), (void*)value);
	}

	inline static int32_t get_offset_of_data_9() { return static_cast<int32_t>(offsetof(Delegate_t, ___data_9)); }
	inline DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE * get_data_9() const { return ___data_9; }
	inline DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE ** get_address_of_data_9() { return &___data_9; }
	inline void set_data_9(DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE * value)
	{
		___data_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___data_9), (void*)value);
	}

	inline static int32_t get_offset_of_method_is_virtual_10() { return static_cast<int32_t>(offsetof(Delegate_t, ___method_is_virtual_10)); }
	inline bool get_method_is_virtual_10() const { return ___method_is_virtual_10; }
	inline bool* get_address_of_method_is_virtual_10() { return &___method_is_virtual_10; }
	inline void set_method_is_virtual_10(bool value)
	{
		___method_is_virtual_10 = value;
	}
};

// Native definition for P/Invoke marshalling of System.Delegate
struct Delegate_t_marshaled_pinvoke
{
	intptr_t ___method_ptr_0;
	intptr_t ___invoke_impl_1;
	Il2CppIUnknown* ___m_target_2;
	intptr_t ___method_3;
	intptr_t ___delegate_trampoline_4;
	intptr_t ___extra_arg_5;
	intptr_t ___method_code_6;
	MethodInfo_t * ___method_info_7;
	MethodInfo_t * ___original_method_info_8;
	DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE * ___data_9;
	int32_t ___method_is_virtual_10;
};
// Native definition for COM marshalling of System.Delegate
struct Delegate_t_marshaled_com
{
	intptr_t ___method_ptr_0;
	intptr_t ___invoke_impl_1;
	Il2CppIUnknown* ___m_target_2;
	intptr_t ___method_3;
	intptr_t ___delegate_trampoline_4;
	intptr_t ___extra_arg_5;
	intptr_t ___method_code_6;
	MethodInfo_t * ___method_info_7;
	MethodInfo_t * ___original_method_info_8;
	DelegateData_t1BF9F691B56DAE5F8C28C5E084FDE94F15F27BBE * ___data_9;
	int32_t ___method_is_virtual_10;
};

// Timer
struct  Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D  : public RuntimeObject
{
public:
	// System.Single Timer::<duration>k__BackingField
	float ___U3CdurationU3Ek__BackingField_0;
	// System.Boolean Timer::<isLooped>k__BackingField
	bool ___U3CisLoopedU3Ek__BackingField_1;
	// System.Boolean Timer::<isCompleted>k__BackingField
	bool ___U3CisCompletedU3Ek__BackingField_2;
	// System.Boolean Timer::<usesRealTime>k__BackingField
	bool ___U3CusesRealTimeU3Ek__BackingField_3;
	// System.Action Timer::_onComplete
	Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ____onComplete_5;
	// System.Action`1<System.Single> Timer::_onUpdate
	Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * ____onUpdate_6;
	// System.Single Timer::_startTime
	float ____startTime_7;
	// System.Single Timer::_lastUpdateTime
	float ____lastUpdateTime_8;
	// System.Nullable`1<System.Single> Timer::_timeElapsedBeforeCancel
	Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  ____timeElapsedBeforeCancel_9;
	// System.Nullable`1<System.Single> Timer::_timeElapsedBeforePause
	Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  ____timeElapsedBeforePause_10;
	// UnityEngine.MonoBehaviour Timer::_autoDestroyOwner
	MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 * ____autoDestroyOwner_11;
	// System.Boolean Timer::_hasAutoDestroyOwner
	bool ____hasAutoDestroyOwner_12;

public:
	inline static int32_t get_offset_of_U3CdurationU3Ek__BackingField_0() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ___U3CdurationU3Ek__BackingField_0)); }
	inline float get_U3CdurationU3Ek__BackingField_0() const { return ___U3CdurationU3Ek__BackingField_0; }
	inline float* get_address_of_U3CdurationU3Ek__BackingField_0() { return &___U3CdurationU3Ek__BackingField_0; }
	inline void set_U3CdurationU3Ek__BackingField_0(float value)
	{
		___U3CdurationU3Ek__BackingField_0 = value;
	}

	inline static int32_t get_offset_of_U3CisLoopedU3Ek__BackingField_1() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ___U3CisLoopedU3Ek__BackingField_1)); }
	inline bool get_U3CisLoopedU3Ek__BackingField_1() const { return ___U3CisLoopedU3Ek__BackingField_1; }
	inline bool* get_address_of_U3CisLoopedU3Ek__BackingField_1() { return &___U3CisLoopedU3Ek__BackingField_1; }
	inline void set_U3CisLoopedU3Ek__BackingField_1(bool value)
	{
		___U3CisLoopedU3Ek__BackingField_1 = value;
	}

	inline static int32_t get_offset_of_U3CisCompletedU3Ek__BackingField_2() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ___U3CisCompletedU3Ek__BackingField_2)); }
	inline bool get_U3CisCompletedU3Ek__BackingField_2() const { return ___U3CisCompletedU3Ek__BackingField_2; }
	inline bool* get_address_of_U3CisCompletedU3Ek__BackingField_2() { return &___U3CisCompletedU3Ek__BackingField_2; }
	inline void set_U3CisCompletedU3Ek__BackingField_2(bool value)
	{
		___U3CisCompletedU3Ek__BackingField_2 = value;
	}

	inline static int32_t get_offset_of_U3CusesRealTimeU3Ek__BackingField_3() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ___U3CusesRealTimeU3Ek__BackingField_3)); }
	inline bool get_U3CusesRealTimeU3Ek__BackingField_3() const { return ___U3CusesRealTimeU3Ek__BackingField_3; }
	inline bool* get_address_of_U3CusesRealTimeU3Ek__BackingField_3() { return &___U3CusesRealTimeU3Ek__BackingField_3; }
	inline void set_U3CusesRealTimeU3Ek__BackingField_3(bool value)
	{
		___U3CusesRealTimeU3Ek__BackingField_3 = value;
	}

	inline static int32_t get_offset_of__onComplete_5() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____onComplete_5)); }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * get__onComplete_5() const { return ____onComplete_5; }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 ** get_address_of__onComplete_5() { return &____onComplete_5; }
	inline void set__onComplete_5(Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * value)
	{
		____onComplete_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____onComplete_5), (void*)value);
	}

	inline static int32_t get_offset_of__onUpdate_6() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____onUpdate_6)); }
	inline Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * get__onUpdate_6() const { return ____onUpdate_6; }
	inline Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB ** get_address_of__onUpdate_6() { return &____onUpdate_6; }
	inline void set__onUpdate_6(Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * value)
	{
		____onUpdate_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____onUpdate_6), (void*)value);
	}

	inline static int32_t get_offset_of__startTime_7() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____startTime_7)); }
	inline float get__startTime_7() const { return ____startTime_7; }
	inline float* get_address_of__startTime_7() { return &____startTime_7; }
	inline void set__startTime_7(float value)
	{
		____startTime_7 = value;
	}

	inline static int32_t get_offset_of__lastUpdateTime_8() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____lastUpdateTime_8)); }
	inline float get__lastUpdateTime_8() const { return ____lastUpdateTime_8; }
	inline float* get_address_of__lastUpdateTime_8() { return &____lastUpdateTime_8; }
	inline void set__lastUpdateTime_8(float value)
	{
		____lastUpdateTime_8 = value;
	}

	inline static int32_t get_offset_of__timeElapsedBeforeCancel_9() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____timeElapsedBeforeCancel_9)); }
	inline Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  get__timeElapsedBeforeCancel_9() const { return ____timeElapsedBeforeCancel_9; }
	inline Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0 * get_address_of__timeElapsedBeforeCancel_9() { return &____timeElapsedBeforeCancel_9; }
	inline void set__timeElapsedBeforeCancel_9(Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  value)
	{
		____timeElapsedBeforeCancel_9 = value;
	}

	inline static int32_t get_offset_of__timeElapsedBeforePause_10() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____timeElapsedBeforePause_10)); }
	inline Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  get__timeElapsedBeforePause_10() const { return ____timeElapsedBeforePause_10; }
	inline Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0 * get_address_of__timeElapsedBeforePause_10() { return &____timeElapsedBeforePause_10; }
	inline void set__timeElapsedBeforePause_10(Nullable_1_tE4EDC8D5ED2772A911F67696644E6C77FA716DC0  value)
	{
		____timeElapsedBeforePause_10 = value;
	}

	inline static int32_t get_offset_of__autoDestroyOwner_11() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____autoDestroyOwner_11)); }
	inline MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 * get__autoDestroyOwner_11() const { return ____autoDestroyOwner_11; }
	inline MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 ** get_address_of__autoDestroyOwner_11() { return &____autoDestroyOwner_11; }
	inline void set__autoDestroyOwner_11(MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 * value)
	{
		____autoDestroyOwner_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____autoDestroyOwner_11), (void*)value);
	}

	inline static int32_t get_offset_of__hasAutoDestroyOwner_12() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D, ____hasAutoDestroyOwner_12)); }
	inline bool get__hasAutoDestroyOwner_12() const { return ____hasAutoDestroyOwner_12; }
	inline bool* get_address_of__hasAutoDestroyOwner_12() { return &____hasAutoDestroyOwner_12; }
	inline void set__hasAutoDestroyOwner_12(bool value)
	{
		____hasAutoDestroyOwner_12 = value;
	}
};

struct Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D_StaticFields
{
public:
	// Timer_TimerManager Timer::_manager
	TimerManager_t5D0D0EE90715B03FB92848D5582AE7FC18AF6E3F * ____manager_4;

public:
	inline static int32_t get_offset_of__manager_4() { return static_cast<int32_t>(offsetof(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D_StaticFields, ____manager_4)); }
	inline TimerManager_t5D0D0EE90715B03FB92848D5582AE7FC18AF6E3F * get__manager_4() const { return ____manager_4; }
	inline TimerManager_t5D0D0EE90715B03FB92848D5582AE7FC18AF6E3F ** get_address_of__manager_4() { return &____manager_4; }
	inline void set__manager_4(TimerManager_t5D0D0EE90715B03FB92848D5582AE7FC18AF6E3F * value)
	{
		____manager_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____manager_4), (void*)value);
	}
};


// UnityEngine.Collision2D
struct  Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D  : public RuntimeObject
{
public:
	// System.Int32 UnityEngine.Collision2D::m_Collider
	int32_t ___m_Collider_0;
	// System.Int32 UnityEngine.Collision2D::m_OtherCollider
	int32_t ___m_OtherCollider_1;
	// System.Int32 UnityEngine.Collision2D::m_Rigidbody
	int32_t ___m_Rigidbody_2;
	// System.Int32 UnityEngine.Collision2D::m_OtherRigidbody
	int32_t ___m_OtherRigidbody_3;
	// UnityEngine.Vector2 UnityEngine.Collision2D::m_RelativeVelocity
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_RelativeVelocity_4;
	// System.Int32 UnityEngine.Collision2D::m_Enabled
	int32_t ___m_Enabled_5;
	// System.Int32 UnityEngine.Collision2D::m_ContactCount
	int32_t ___m_ContactCount_6;
	// UnityEngine.ContactPoint2D[] UnityEngine.Collision2D::m_ReusedContacts
	ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* ___m_ReusedContacts_7;
	// UnityEngine.ContactPoint2D[] UnityEngine.Collision2D::m_LegacyContacts
	ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* ___m_LegacyContacts_8;

public:
	inline static int32_t get_offset_of_m_Collider_0() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_Collider_0)); }
	inline int32_t get_m_Collider_0() const { return ___m_Collider_0; }
	inline int32_t* get_address_of_m_Collider_0() { return &___m_Collider_0; }
	inline void set_m_Collider_0(int32_t value)
	{
		___m_Collider_0 = value;
	}

	inline static int32_t get_offset_of_m_OtherCollider_1() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_OtherCollider_1)); }
	inline int32_t get_m_OtherCollider_1() const { return ___m_OtherCollider_1; }
	inline int32_t* get_address_of_m_OtherCollider_1() { return &___m_OtherCollider_1; }
	inline void set_m_OtherCollider_1(int32_t value)
	{
		___m_OtherCollider_1 = value;
	}

	inline static int32_t get_offset_of_m_Rigidbody_2() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_Rigidbody_2)); }
	inline int32_t get_m_Rigidbody_2() const { return ___m_Rigidbody_2; }
	inline int32_t* get_address_of_m_Rigidbody_2() { return &___m_Rigidbody_2; }
	inline void set_m_Rigidbody_2(int32_t value)
	{
		___m_Rigidbody_2 = value;
	}

	inline static int32_t get_offset_of_m_OtherRigidbody_3() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_OtherRigidbody_3)); }
	inline int32_t get_m_OtherRigidbody_3() const { return ___m_OtherRigidbody_3; }
	inline int32_t* get_address_of_m_OtherRigidbody_3() { return &___m_OtherRigidbody_3; }
	inline void set_m_OtherRigidbody_3(int32_t value)
	{
		___m_OtherRigidbody_3 = value;
	}

	inline static int32_t get_offset_of_m_RelativeVelocity_4() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_RelativeVelocity_4)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_m_RelativeVelocity_4() const { return ___m_RelativeVelocity_4; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_m_RelativeVelocity_4() { return &___m_RelativeVelocity_4; }
	inline void set_m_RelativeVelocity_4(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___m_RelativeVelocity_4 = value;
	}

	inline static int32_t get_offset_of_m_Enabled_5() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_Enabled_5)); }
	inline int32_t get_m_Enabled_5() const { return ___m_Enabled_5; }
	inline int32_t* get_address_of_m_Enabled_5() { return &___m_Enabled_5; }
	inline void set_m_Enabled_5(int32_t value)
	{
		___m_Enabled_5 = value;
	}

	inline static int32_t get_offset_of_m_ContactCount_6() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_ContactCount_6)); }
	inline int32_t get_m_ContactCount_6() const { return ___m_ContactCount_6; }
	inline int32_t* get_address_of_m_ContactCount_6() { return &___m_ContactCount_6; }
	inline void set_m_ContactCount_6(int32_t value)
	{
		___m_ContactCount_6 = value;
	}

	inline static int32_t get_offset_of_m_ReusedContacts_7() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_ReusedContacts_7)); }
	inline ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* get_m_ReusedContacts_7() const { return ___m_ReusedContacts_7; }
	inline ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32** get_address_of_m_ReusedContacts_7() { return &___m_ReusedContacts_7; }
	inline void set_m_ReusedContacts_7(ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* value)
	{
		___m_ReusedContacts_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ReusedContacts_7), (void*)value);
	}

	inline static int32_t get_offset_of_m_LegacyContacts_8() { return static_cast<int32_t>(offsetof(Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D, ___m_LegacyContacts_8)); }
	inline ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* get_m_LegacyContacts_8() const { return ___m_LegacyContacts_8; }
	inline ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32** get_address_of_m_LegacyContacts_8() { return &___m_LegacyContacts_8; }
	inline void set_m_LegacyContacts_8(ContactPoint2DU5BU5D_t390B6CBF0673E9C408A97BC093462A33516F2C32* value)
	{
		___m_LegacyContacts_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_LegacyContacts_8), (void*)value);
	}
};

// Native definition for P/Invoke marshalling of UnityEngine.Collision2D
struct Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D_marshaled_pinvoke
{
	int32_t ___m_Collider_0;
	int32_t ___m_OtherCollider_1;
	int32_t ___m_Rigidbody_2;
	int32_t ___m_OtherRigidbody_3;
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_RelativeVelocity_4;
	int32_t ___m_Enabled_5;
	int32_t ___m_ContactCount_6;
	ContactPoint2D_t7DE4097DD62E4240F4629EBB41F4BF089141E2C0 * ___m_ReusedContacts_7;
	ContactPoint2D_t7DE4097DD62E4240F4629EBB41F4BF089141E2C0 * ___m_LegacyContacts_8;
};
// Native definition for COM marshalling of UnityEngine.Collision2D
struct Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D_marshaled_com
{
	int32_t ___m_Collider_0;
	int32_t ___m_OtherCollider_1;
	int32_t ___m_Rigidbody_2;
	int32_t ___m_OtherRigidbody_3;
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_RelativeVelocity_4;
	int32_t ___m_Enabled_5;
	int32_t ___m_ContactCount_6;
	ContactPoint2D_t7DE4097DD62E4240F4629EBB41F4BF089141E2C0 * ___m_ReusedContacts_7;
	ContactPoint2D_t7DE4097DD62E4240F4629EBB41F4BF089141E2C0 * ___m_LegacyContacts_8;
};

// UnityEngine.Object
struct  Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0  : public RuntimeObject
{
public:
	// System.IntPtr UnityEngine.Object::m_CachedPtr
	intptr_t ___m_CachedPtr_0;

public:
	inline static int32_t get_offset_of_m_CachedPtr_0() { return static_cast<int32_t>(offsetof(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0, ___m_CachedPtr_0)); }
	inline intptr_t get_m_CachedPtr_0() const { return ___m_CachedPtr_0; }
	inline intptr_t* get_address_of_m_CachedPtr_0() { return &___m_CachedPtr_0; }
	inline void set_m_CachedPtr_0(intptr_t value)
	{
		___m_CachedPtr_0 = value;
	}
};

struct Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_StaticFields
{
public:
	// System.Int32 UnityEngine.Object::OffsetOfInstanceIDInCPlusPlusObject
	int32_t ___OffsetOfInstanceIDInCPlusPlusObject_1;

public:
	inline static int32_t get_offset_of_OffsetOfInstanceIDInCPlusPlusObject_1() { return static_cast<int32_t>(offsetof(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_StaticFields, ___OffsetOfInstanceIDInCPlusPlusObject_1)); }
	inline int32_t get_OffsetOfInstanceIDInCPlusPlusObject_1() const { return ___OffsetOfInstanceIDInCPlusPlusObject_1; }
	inline int32_t* get_address_of_OffsetOfInstanceIDInCPlusPlusObject_1() { return &___OffsetOfInstanceIDInCPlusPlusObject_1; }
	inline void set_OffsetOfInstanceIDInCPlusPlusObject_1(int32_t value)
	{
		___OffsetOfInstanceIDInCPlusPlusObject_1 = value;
	}
};

// Native definition for P/Invoke marshalling of UnityEngine.Object
struct Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_marshaled_pinvoke
{
	intptr_t ___m_CachedPtr_0;
};
// Native definition for COM marshalling of UnityEngine.Object
struct Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_marshaled_com
{
	intptr_t ___m_CachedPtr_0;
};

// UnityEngine.RaycastHit2D
struct  RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE 
{
public:
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Centroid
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_Centroid_0;
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Point
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_Point_1;
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Normal
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___m_Normal_2;
	// System.Single UnityEngine.RaycastHit2D::m_Distance
	float ___m_Distance_3;
	// System.Single UnityEngine.RaycastHit2D::m_Fraction
	float ___m_Fraction_4;
	// System.Int32 UnityEngine.RaycastHit2D::m_Collider
	int32_t ___m_Collider_5;

public:
	inline static int32_t get_offset_of_m_Centroid_0() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Centroid_0)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_m_Centroid_0() const { return ___m_Centroid_0; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_m_Centroid_0() { return &___m_Centroid_0; }
	inline void set_m_Centroid_0(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___m_Centroid_0 = value;
	}

	inline static int32_t get_offset_of_m_Point_1() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Point_1)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_m_Point_1() const { return ___m_Point_1; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_m_Point_1() { return &___m_Point_1; }
	inline void set_m_Point_1(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___m_Point_1 = value;
	}

	inline static int32_t get_offset_of_m_Normal_2() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Normal_2)); }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  get_m_Normal_2() const { return ___m_Normal_2; }
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * get_address_of_m_Normal_2() { return &___m_Normal_2; }
	inline void set_m_Normal_2(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		___m_Normal_2 = value;
	}

	inline static int32_t get_offset_of_m_Distance_3() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Distance_3)); }
	inline float get_m_Distance_3() const { return ___m_Distance_3; }
	inline float* get_address_of_m_Distance_3() { return &___m_Distance_3; }
	inline void set_m_Distance_3(float value)
	{
		___m_Distance_3 = value;
	}

	inline static int32_t get_offset_of_m_Fraction_4() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Fraction_4)); }
	inline float get_m_Fraction_4() const { return ___m_Fraction_4; }
	inline float* get_address_of_m_Fraction_4() { return &___m_Fraction_4; }
	inline void set_m_Fraction_4(float value)
	{
		___m_Fraction_4 = value;
	}

	inline static int32_t get_offset_of_m_Collider_5() { return static_cast<int32_t>(offsetof(RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE, ___m_Collider_5)); }
	inline int32_t get_m_Collider_5() const { return ___m_Collider_5; }
	inline int32_t* get_address_of_m_Collider_5() { return &___m_Collider_5; }
	inline void set_m_Collider_5(int32_t value)
	{
		___m_Collider_5 = value;
	}
};


// DG.Tweening.Core.ABSSequentiable
struct  ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757  : public RuntimeObject
{
public:
	// DG.Tweening.TweenType DG.Tweening.Core.ABSSequentiable::tweenType
	int32_t ___tweenType_0;
	// System.Single DG.Tweening.Core.ABSSequentiable::sequencedPosition
	float ___sequencedPosition_1;
	// System.Single DG.Tweening.Core.ABSSequentiable::sequencedEndPosition
	float ___sequencedEndPosition_2;
	// DG.Tweening.TweenCallback DG.Tweening.Core.ABSSequentiable::onStart
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onStart_3;

public:
	inline static int32_t get_offset_of_tweenType_0() { return static_cast<int32_t>(offsetof(ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757, ___tweenType_0)); }
	inline int32_t get_tweenType_0() const { return ___tweenType_0; }
	inline int32_t* get_address_of_tweenType_0() { return &___tweenType_0; }
	inline void set_tweenType_0(int32_t value)
	{
		___tweenType_0 = value;
	}

	inline static int32_t get_offset_of_sequencedPosition_1() { return static_cast<int32_t>(offsetof(ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757, ___sequencedPosition_1)); }
	inline float get_sequencedPosition_1() const { return ___sequencedPosition_1; }
	inline float* get_address_of_sequencedPosition_1() { return &___sequencedPosition_1; }
	inline void set_sequencedPosition_1(float value)
	{
		___sequencedPosition_1 = value;
	}

	inline static int32_t get_offset_of_sequencedEndPosition_2() { return static_cast<int32_t>(offsetof(ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757, ___sequencedEndPosition_2)); }
	inline float get_sequencedEndPosition_2() const { return ___sequencedEndPosition_2; }
	inline float* get_address_of_sequencedEndPosition_2() { return &___sequencedEndPosition_2; }
	inline void set_sequencedEndPosition_2(float value)
	{
		___sequencedEndPosition_2 = value;
	}

	inline static int32_t get_offset_of_onStart_3() { return static_cast<int32_t>(offsetof(ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757, ___onStart_3)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onStart_3() const { return ___onStart_3; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onStart_3() { return &___onStart_3; }
	inline void set_onStart_3(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onStart_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onStart_3), (void*)value);
	}
};


// DG.Tweening.Plugins.Options.VectorOptions
struct  VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322 
{
public:
	// DG.Tweening.AxisConstraint DG.Tweening.Plugins.Options.VectorOptions::axisConstraint
	int32_t ___axisConstraint_0;
	// System.Boolean DG.Tweening.Plugins.Options.VectorOptions::snapping
	bool ___snapping_1;

public:
	inline static int32_t get_offset_of_axisConstraint_0() { return static_cast<int32_t>(offsetof(VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322, ___axisConstraint_0)); }
	inline int32_t get_axisConstraint_0() const { return ___axisConstraint_0; }
	inline int32_t* get_address_of_axisConstraint_0() { return &___axisConstraint_0; }
	inline void set_axisConstraint_0(int32_t value)
	{
		___axisConstraint_0 = value;
	}

	inline static int32_t get_offset_of_snapping_1() { return static_cast<int32_t>(offsetof(VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322, ___snapping_1)); }
	inline bool get_snapping_1() const { return ___snapping_1; }
	inline bool* get_address_of_snapping_1() { return &___snapping_1; }
	inline void set_snapping_1(bool value)
	{
		___snapping_1 = value;
	}
};

// Native definition for P/Invoke marshalling of DG.Tweening.Plugins.Options.VectorOptions
struct VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322_marshaled_pinvoke
{
	int32_t ___axisConstraint_0;
	int32_t ___snapping_1;
};
// Native definition for COM marshalling of DG.Tweening.Plugins.Options.VectorOptions
struct VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322_marshaled_com
{
	int32_t ___axisConstraint_0;
	int32_t ___snapping_1;
};

// LitJson.JsonData
struct  JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676  : public RuntimeObject
{
public:
	// System.Collections.Generic.IList`1<LitJson.JsonData> LitJson.JsonData::inst_array
	RuntimeObject* ___inst_array_0;
	// System.Boolean LitJson.JsonData::inst_boolean
	bool ___inst_boolean_1;
	// System.Double LitJson.JsonData::inst_double
	double ___inst_double_2;
	// System.Int32 LitJson.JsonData::inst_int
	int32_t ___inst_int_3;
	// System.Int64 LitJson.JsonData::inst_long
	int64_t ___inst_long_4;
	// System.Collections.Generic.IDictionary`2<System.String,LitJson.JsonData> LitJson.JsonData::inst_object
	RuntimeObject* ___inst_object_5;
	// System.String LitJson.JsonData::inst_string
	String_t* ___inst_string_6;
	// System.String LitJson.JsonData::json
	String_t* ___json_7;
	// LitJson.JsonType LitJson.JsonData::type
	int32_t ___type_8;
	// System.Collections.Generic.IList`1<System.Collections.Generic.KeyValuePair`2<System.String,LitJson.JsonData>> LitJson.JsonData::object_list
	RuntimeObject* ___object_list_9;

public:
	inline static int32_t get_offset_of_inst_array_0() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_array_0)); }
	inline RuntimeObject* get_inst_array_0() const { return ___inst_array_0; }
	inline RuntimeObject** get_address_of_inst_array_0() { return &___inst_array_0; }
	inline void set_inst_array_0(RuntimeObject* value)
	{
		___inst_array_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_array_0), (void*)value);
	}

	inline static int32_t get_offset_of_inst_boolean_1() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_boolean_1)); }
	inline bool get_inst_boolean_1() const { return ___inst_boolean_1; }
	inline bool* get_address_of_inst_boolean_1() { return &___inst_boolean_1; }
	inline void set_inst_boolean_1(bool value)
	{
		___inst_boolean_1 = value;
	}

	inline static int32_t get_offset_of_inst_double_2() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_double_2)); }
	inline double get_inst_double_2() const { return ___inst_double_2; }
	inline double* get_address_of_inst_double_2() { return &___inst_double_2; }
	inline void set_inst_double_2(double value)
	{
		___inst_double_2 = value;
	}

	inline static int32_t get_offset_of_inst_int_3() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_int_3)); }
	inline int32_t get_inst_int_3() const { return ___inst_int_3; }
	inline int32_t* get_address_of_inst_int_3() { return &___inst_int_3; }
	inline void set_inst_int_3(int32_t value)
	{
		___inst_int_3 = value;
	}

	inline static int32_t get_offset_of_inst_long_4() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_long_4)); }
	inline int64_t get_inst_long_4() const { return ___inst_long_4; }
	inline int64_t* get_address_of_inst_long_4() { return &___inst_long_4; }
	inline void set_inst_long_4(int64_t value)
	{
		___inst_long_4 = value;
	}

	inline static int32_t get_offset_of_inst_object_5() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_object_5)); }
	inline RuntimeObject* get_inst_object_5() const { return ___inst_object_5; }
	inline RuntimeObject** get_address_of_inst_object_5() { return &___inst_object_5; }
	inline void set_inst_object_5(RuntimeObject* value)
	{
		___inst_object_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_object_5), (void*)value);
	}

	inline static int32_t get_offset_of_inst_string_6() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___inst_string_6)); }
	inline String_t* get_inst_string_6() const { return ___inst_string_6; }
	inline String_t** get_address_of_inst_string_6() { return &___inst_string_6; }
	inline void set_inst_string_6(String_t* value)
	{
		___inst_string_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_string_6), (void*)value);
	}

	inline static int32_t get_offset_of_json_7() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___json_7)); }
	inline String_t* get_json_7() const { return ___json_7; }
	inline String_t** get_address_of_json_7() { return &___json_7; }
	inline void set_json_7(String_t* value)
	{
		___json_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___json_7), (void*)value);
	}

	inline static int32_t get_offset_of_type_8() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___type_8)); }
	inline int32_t get_type_8() const { return ___type_8; }
	inline int32_t* get_address_of_type_8() { return &___type_8; }
	inline void set_type_8(int32_t value)
	{
		___type_8 = value;
	}

	inline static int32_t get_offset_of_object_list_9() { return static_cast<int32_t>(offsetof(JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676, ___object_list_9)); }
	inline RuntimeObject* get_object_list_9() const { return ___object_list_9; }
	inline RuntimeObject** get_address_of_object_list_9() { return &___object_list_9; }
	inline void set_object_list_9(RuntimeObject* value)
	{
		___object_list_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___object_list_9), (void*)value);
	}
};


// System.MulticastDelegate
struct  MulticastDelegate_t  : public Delegate_t
{
public:
	// System.Delegate[] System.MulticastDelegate::delegates
	DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* ___delegates_11;

public:
	inline static int32_t get_offset_of_delegates_11() { return static_cast<int32_t>(offsetof(MulticastDelegate_t, ___delegates_11)); }
	inline DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* get_delegates_11() const { return ___delegates_11; }
	inline DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86** get_address_of_delegates_11() { return &___delegates_11; }
	inline void set_delegates_11(DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* value)
	{
		___delegates_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___delegates_11), (void*)value);
	}
};

// Native definition for P/Invoke marshalling of System.MulticastDelegate
struct MulticastDelegate_t_marshaled_pinvoke : public Delegate_t_marshaled_pinvoke
{
	Delegate_t_marshaled_pinvoke** ___delegates_11;
};
// Native definition for COM marshalling of System.MulticastDelegate
struct MulticastDelegate_t_marshaled_com : public Delegate_t_marshaled_com
{
	Delegate_t_marshaled_com** ___delegates_11;
};

// UnityEngine.Component
struct  Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621  : public Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0
{
public:

public:
};


// UnityEngine.GameObject
struct  GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F  : public Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0
{
public:

public:
};


// UnityEngine.PhysicsMaterial2D
struct  PhysicsMaterial2D_t3FF87BB9D39D6B4E3C081016547FBF7EA6C46937  : public Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0
{
public:

public:
};


// ColliderListener_Callback
struct  Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120  : public MulticastDelegate_t
{
public:

public:
};


// DG.Tweening.Tween
struct  Tween_t119487E0AB84EF563521F1043116BDBAE68AC437  : public ABSSequentiable_tDA1366907669973CC0BB553EF4159D45FC46A757
{
public:
	// System.Single DG.Tweening.Tween::timeScale
	float ___timeScale_4;
	// System.Boolean DG.Tweening.Tween::isBackwards
	bool ___isBackwards_5;
	// System.Object DG.Tweening.Tween::id
	RuntimeObject * ___id_6;
	// System.String DG.Tweening.Tween::stringId
	String_t* ___stringId_7;
	// System.Int32 DG.Tweening.Tween::intId
	int32_t ___intId_8;
	// System.Object DG.Tweening.Tween::target
	RuntimeObject * ___target_9;
	// DG.Tweening.UpdateType DG.Tweening.Tween::updateType
	int32_t ___updateType_10;
	// System.Boolean DG.Tweening.Tween::isIndependentUpdate
	bool ___isIndependentUpdate_11;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onPlay
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onPlay_12;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onPause
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onPause_13;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onRewind
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onRewind_14;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onUpdate
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onUpdate_15;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onStepComplete
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onStepComplete_16;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onComplete
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onComplete_17;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onKill
	TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * ___onKill_18;
	// DG.Tweening.TweenCallback`1<System.Int32> DG.Tweening.Tween::onWaypointChange
	TweenCallback_1_t46CB97F053453C4F41F8AE6213792813E455DDE1 * ___onWaypointChange_19;
	// System.Boolean DG.Tweening.Tween::isFrom
	bool ___isFrom_20;
	// System.Boolean DG.Tweening.Tween::isBlendable
	bool ___isBlendable_21;
	// System.Boolean DG.Tweening.Tween::isRecyclable
	bool ___isRecyclable_22;
	// System.Boolean DG.Tweening.Tween::isSpeedBased
	bool ___isSpeedBased_23;
	// System.Boolean DG.Tweening.Tween::autoKill
	bool ___autoKill_24;
	// System.Single DG.Tweening.Tween::duration
	float ___duration_25;
	// System.Int32 DG.Tweening.Tween::loops
	int32_t ___loops_26;
	// DG.Tweening.LoopType DG.Tweening.Tween::loopType
	int32_t ___loopType_27;
	// System.Single DG.Tweening.Tween::delay
	float ___delay_28;
	// System.Boolean DG.Tweening.Tween::<isRelative>k__BackingField
	bool ___U3CisRelativeU3Ek__BackingField_29;
	// DG.Tweening.Ease DG.Tweening.Tween::easeType
	int32_t ___easeType_30;
	// DG.Tweening.EaseFunction DG.Tweening.Tween::customEase
	EaseFunction_tAC315FE3B057AC8DA87991C785F2595F3B761691 * ___customEase_31;
	// System.Single DG.Tweening.Tween::easeOvershootOrAmplitude
	float ___easeOvershootOrAmplitude_32;
	// System.Single DG.Tweening.Tween::easePeriod
	float ___easePeriod_33;
	// System.String DG.Tweening.Tween::debugTargetId
	String_t* ___debugTargetId_34;
	// System.Type DG.Tweening.Tween::typeofT1
	Type_t * ___typeofT1_35;
	// System.Type DG.Tweening.Tween::typeofT2
	Type_t * ___typeofT2_36;
	// System.Type DG.Tweening.Tween::typeofTPlugOptions
	Type_t * ___typeofTPlugOptions_37;
	// System.Boolean DG.Tweening.Tween::<active>k__BackingField
	bool ___U3CactiveU3Ek__BackingField_38;
	// System.Boolean DG.Tweening.Tween::isSequenced
	bool ___isSequenced_39;
	// DG.Tweening.Sequence DG.Tweening.Tween::sequenceParent
	Sequence_tA6FA099F465933113D131DDC0EECB6A19A27BCB2 * ___sequenceParent_40;
	// System.Int32 DG.Tweening.Tween::activeId
	int32_t ___activeId_41;
	// DG.Tweening.Core.Enums.SpecialStartupMode DG.Tweening.Tween::specialStartupMode
	int32_t ___specialStartupMode_42;
	// System.Boolean DG.Tweening.Tween::creationLocked
	bool ___creationLocked_43;
	// System.Boolean DG.Tweening.Tween::startupDone
	bool ___startupDone_44;
	// System.Boolean DG.Tweening.Tween::<playedOnce>k__BackingField
	bool ___U3CplayedOnceU3Ek__BackingField_45;
	// System.Single DG.Tweening.Tween::<position>k__BackingField
	float ___U3CpositionU3Ek__BackingField_46;
	// System.Single DG.Tweening.Tween::fullDuration
	float ___fullDuration_47;
	// System.Int32 DG.Tweening.Tween::completedLoops
	int32_t ___completedLoops_48;
	// System.Boolean DG.Tweening.Tween::isPlaying
	bool ___isPlaying_49;
	// System.Boolean DG.Tweening.Tween::isComplete
	bool ___isComplete_50;
	// System.Single DG.Tweening.Tween::elapsedDelay
	float ___elapsedDelay_51;
	// System.Boolean DG.Tweening.Tween::delayComplete
	bool ___delayComplete_52;
	// System.Int32 DG.Tweening.Tween::miscInt
	int32_t ___miscInt_53;

public:
	inline static int32_t get_offset_of_timeScale_4() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___timeScale_4)); }
	inline float get_timeScale_4() const { return ___timeScale_4; }
	inline float* get_address_of_timeScale_4() { return &___timeScale_4; }
	inline void set_timeScale_4(float value)
	{
		___timeScale_4 = value;
	}

	inline static int32_t get_offset_of_isBackwards_5() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isBackwards_5)); }
	inline bool get_isBackwards_5() const { return ___isBackwards_5; }
	inline bool* get_address_of_isBackwards_5() { return &___isBackwards_5; }
	inline void set_isBackwards_5(bool value)
	{
		___isBackwards_5 = value;
	}

	inline static int32_t get_offset_of_id_6() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___id_6)); }
	inline RuntimeObject * get_id_6() const { return ___id_6; }
	inline RuntimeObject ** get_address_of_id_6() { return &___id_6; }
	inline void set_id_6(RuntimeObject * value)
	{
		___id_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___id_6), (void*)value);
	}

	inline static int32_t get_offset_of_stringId_7() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___stringId_7)); }
	inline String_t* get_stringId_7() const { return ___stringId_7; }
	inline String_t** get_address_of_stringId_7() { return &___stringId_7; }
	inline void set_stringId_7(String_t* value)
	{
		___stringId_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___stringId_7), (void*)value);
	}

	inline static int32_t get_offset_of_intId_8() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___intId_8)); }
	inline int32_t get_intId_8() const { return ___intId_8; }
	inline int32_t* get_address_of_intId_8() { return &___intId_8; }
	inline void set_intId_8(int32_t value)
	{
		___intId_8 = value;
	}

	inline static int32_t get_offset_of_target_9() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___target_9)); }
	inline RuntimeObject * get_target_9() const { return ___target_9; }
	inline RuntimeObject ** get_address_of_target_9() { return &___target_9; }
	inline void set_target_9(RuntimeObject * value)
	{
		___target_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___target_9), (void*)value);
	}

	inline static int32_t get_offset_of_updateType_10() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___updateType_10)); }
	inline int32_t get_updateType_10() const { return ___updateType_10; }
	inline int32_t* get_address_of_updateType_10() { return &___updateType_10; }
	inline void set_updateType_10(int32_t value)
	{
		___updateType_10 = value;
	}

	inline static int32_t get_offset_of_isIndependentUpdate_11() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isIndependentUpdate_11)); }
	inline bool get_isIndependentUpdate_11() const { return ___isIndependentUpdate_11; }
	inline bool* get_address_of_isIndependentUpdate_11() { return &___isIndependentUpdate_11; }
	inline void set_isIndependentUpdate_11(bool value)
	{
		___isIndependentUpdate_11 = value;
	}

	inline static int32_t get_offset_of_onPlay_12() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onPlay_12)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onPlay_12() const { return ___onPlay_12; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onPlay_12() { return &___onPlay_12; }
	inline void set_onPlay_12(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onPlay_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPlay_12), (void*)value);
	}

	inline static int32_t get_offset_of_onPause_13() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onPause_13)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onPause_13() const { return ___onPause_13; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onPause_13() { return &___onPause_13; }
	inline void set_onPause_13(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onPause_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPause_13), (void*)value);
	}

	inline static int32_t get_offset_of_onRewind_14() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onRewind_14)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onRewind_14() const { return ___onRewind_14; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onRewind_14() { return &___onRewind_14; }
	inline void set_onRewind_14(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onRewind_14 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onRewind_14), (void*)value);
	}

	inline static int32_t get_offset_of_onUpdate_15() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onUpdate_15)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onUpdate_15() const { return ___onUpdate_15; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onUpdate_15() { return &___onUpdate_15; }
	inline void set_onUpdate_15(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onUpdate_15 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onUpdate_15), (void*)value);
	}

	inline static int32_t get_offset_of_onStepComplete_16() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onStepComplete_16)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onStepComplete_16() const { return ___onStepComplete_16; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onStepComplete_16() { return &___onStepComplete_16; }
	inline void set_onStepComplete_16(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onStepComplete_16 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onStepComplete_16), (void*)value);
	}

	inline static int32_t get_offset_of_onComplete_17() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onComplete_17)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onComplete_17() const { return ___onComplete_17; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onComplete_17() { return &___onComplete_17; }
	inline void set_onComplete_17(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onComplete_17 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onComplete_17), (void*)value);
	}

	inline static int32_t get_offset_of_onKill_18() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onKill_18)); }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * get_onKill_18() const { return ___onKill_18; }
	inline TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 ** get_address_of_onKill_18() { return &___onKill_18; }
	inline void set_onKill_18(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * value)
	{
		___onKill_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onKill_18), (void*)value);
	}

	inline static int32_t get_offset_of_onWaypointChange_19() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___onWaypointChange_19)); }
	inline TweenCallback_1_t46CB97F053453C4F41F8AE6213792813E455DDE1 * get_onWaypointChange_19() const { return ___onWaypointChange_19; }
	inline TweenCallback_1_t46CB97F053453C4F41F8AE6213792813E455DDE1 ** get_address_of_onWaypointChange_19() { return &___onWaypointChange_19; }
	inline void set_onWaypointChange_19(TweenCallback_1_t46CB97F053453C4F41F8AE6213792813E455DDE1 * value)
	{
		___onWaypointChange_19 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onWaypointChange_19), (void*)value);
	}

	inline static int32_t get_offset_of_isFrom_20() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isFrom_20)); }
	inline bool get_isFrom_20() const { return ___isFrom_20; }
	inline bool* get_address_of_isFrom_20() { return &___isFrom_20; }
	inline void set_isFrom_20(bool value)
	{
		___isFrom_20 = value;
	}

	inline static int32_t get_offset_of_isBlendable_21() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isBlendable_21)); }
	inline bool get_isBlendable_21() const { return ___isBlendable_21; }
	inline bool* get_address_of_isBlendable_21() { return &___isBlendable_21; }
	inline void set_isBlendable_21(bool value)
	{
		___isBlendable_21 = value;
	}

	inline static int32_t get_offset_of_isRecyclable_22() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isRecyclable_22)); }
	inline bool get_isRecyclable_22() const { return ___isRecyclable_22; }
	inline bool* get_address_of_isRecyclable_22() { return &___isRecyclable_22; }
	inline void set_isRecyclable_22(bool value)
	{
		___isRecyclable_22 = value;
	}

	inline static int32_t get_offset_of_isSpeedBased_23() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isSpeedBased_23)); }
	inline bool get_isSpeedBased_23() const { return ___isSpeedBased_23; }
	inline bool* get_address_of_isSpeedBased_23() { return &___isSpeedBased_23; }
	inline void set_isSpeedBased_23(bool value)
	{
		___isSpeedBased_23 = value;
	}

	inline static int32_t get_offset_of_autoKill_24() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___autoKill_24)); }
	inline bool get_autoKill_24() const { return ___autoKill_24; }
	inline bool* get_address_of_autoKill_24() { return &___autoKill_24; }
	inline void set_autoKill_24(bool value)
	{
		___autoKill_24 = value;
	}

	inline static int32_t get_offset_of_duration_25() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___duration_25)); }
	inline float get_duration_25() const { return ___duration_25; }
	inline float* get_address_of_duration_25() { return &___duration_25; }
	inline void set_duration_25(float value)
	{
		___duration_25 = value;
	}

	inline static int32_t get_offset_of_loops_26() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___loops_26)); }
	inline int32_t get_loops_26() const { return ___loops_26; }
	inline int32_t* get_address_of_loops_26() { return &___loops_26; }
	inline void set_loops_26(int32_t value)
	{
		___loops_26 = value;
	}

	inline static int32_t get_offset_of_loopType_27() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___loopType_27)); }
	inline int32_t get_loopType_27() const { return ___loopType_27; }
	inline int32_t* get_address_of_loopType_27() { return &___loopType_27; }
	inline void set_loopType_27(int32_t value)
	{
		___loopType_27 = value;
	}

	inline static int32_t get_offset_of_delay_28() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___delay_28)); }
	inline float get_delay_28() const { return ___delay_28; }
	inline float* get_address_of_delay_28() { return &___delay_28; }
	inline void set_delay_28(float value)
	{
		___delay_28 = value;
	}

	inline static int32_t get_offset_of_U3CisRelativeU3Ek__BackingField_29() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___U3CisRelativeU3Ek__BackingField_29)); }
	inline bool get_U3CisRelativeU3Ek__BackingField_29() const { return ___U3CisRelativeU3Ek__BackingField_29; }
	inline bool* get_address_of_U3CisRelativeU3Ek__BackingField_29() { return &___U3CisRelativeU3Ek__BackingField_29; }
	inline void set_U3CisRelativeU3Ek__BackingField_29(bool value)
	{
		___U3CisRelativeU3Ek__BackingField_29 = value;
	}

	inline static int32_t get_offset_of_easeType_30() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___easeType_30)); }
	inline int32_t get_easeType_30() const { return ___easeType_30; }
	inline int32_t* get_address_of_easeType_30() { return &___easeType_30; }
	inline void set_easeType_30(int32_t value)
	{
		___easeType_30 = value;
	}

	inline static int32_t get_offset_of_customEase_31() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___customEase_31)); }
	inline EaseFunction_tAC315FE3B057AC8DA87991C785F2595F3B761691 * get_customEase_31() const { return ___customEase_31; }
	inline EaseFunction_tAC315FE3B057AC8DA87991C785F2595F3B761691 ** get_address_of_customEase_31() { return &___customEase_31; }
	inline void set_customEase_31(EaseFunction_tAC315FE3B057AC8DA87991C785F2595F3B761691 * value)
	{
		___customEase_31 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___customEase_31), (void*)value);
	}

	inline static int32_t get_offset_of_easeOvershootOrAmplitude_32() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___easeOvershootOrAmplitude_32)); }
	inline float get_easeOvershootOrAmplitude_32() const { return ___easeOvershootOrAmplitude_32; }
	inline float* get_address_of_easeOvershootOrAmplitude_32() { return &___easeOvershootOrAmplitude_32; }
	inline void set_easeOvershootOrAmplitude_32(float value)
	{
		___easeOvershootOrAmplitude_32 = value;
	}

	inline static int32_t get_offset_of_easePeriod_33() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___easePeriod_33)); }
	inline float get_easePeriod_33() const { return ___easePeriod_33; }
	inline float* get_address_of_easePeriod_33() { return &___easePeriod_33; }
	inline void set_easePeriod_33(float value)
	{
		___easePeriod_33 = value;
	}

	inline static int32_t get_offset_of_debugTargetId_34() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___debugTargetId_34)); }
	inline String_t* get_debugTargetId_34() const { return ___debugTargetId_34; }
	inline String_t** get_address_of_debugTargetId_34() { return &___debugTargetId_34; }
	inline void set_debugTargetId_34(String_t* value)
	{
		___debugTargetId_34 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___debugTargetId_34), (void*)value);
	}

	inline static int32_t get_offset_of_typeofT1_35() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___typeofT1_35)); }
	inline Type_t * get_typeofT1_35() const { return ___typeofT1_35; }
	inline Type_t ** get_address_of_typeofT1_35() { return &___typeofT1_35; }
	inline void set_typeofT1_35(Type_t * value)
	{
		___typeofT1_35 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofT1_35), (void*)value);
	}

	inline static int32_t get_offset_of_typeofT2_36() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___typeofT2_36)); }
	inline Type_t * get_typeofT2_36() const { return ___typeofT2_36; }
	inline Type_t ** get_address_of_typeofT2_36() { return &___typeofT2_36; }
	inline void set_typeofT2_36(Type_t * value)
	{
		___typeofT2_36 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofT2_36), (void*)value);
	}

	inline static int32_t get_offset_of_typeofTPlugOptions_37() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___typeofTPlugOptions_37)); }
	inline Type_t * get_typeofTPlugOptions_37() const { return ___typeofTPlugOptions_37; }
	inline Type_t ** get_address_of_typeofTPlugOptions_37() { return &___typeofTPlugOptions_37; }
	inline void set_typeofTPlugOptions_37(Type_t * value)
	{
		___typeofTPlugOptions_37 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofTPlugOptions_37), (void*)value);
	}

	inline static int32_t get_offset_of_U3CactiveU3Ek__BackingField_38() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___U3CactiveU3Ek__BackingField_38)); }
	inline bool get_U3CactiveU3Ek__BackingField_38() const { return ___U3CactiveU3Ek__BackingField_38; }
	inline bool* get_address_of_U3CactiveU3Ek__BackingField_38() { return &___U3CactiveU3Ek__BackingField_38; }
	inline void set_U3CactiveU3Ek__BackingField_38(bool value)
	{
		___U3CactiveU3Ek__BackingField_38 = value;
	}

	inline static int32_t get_offset_of_isSequenced_39() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isSequenced_39)); }
	inline bool get_isSequenced_39() const { return ___isSequenced_39; }
	inline bool* get_address_of_isSequenced_39() { return &___isSequenced_39; }
	inline void set_isSequenced_39(bool value)
	{
		___isSequenced_39 = value;
	}

	inline static int32_t get_offset_of_sequenceParent_40() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___sequenceParent_40)); }
	inline Sequence_tA6FA099F465933113D131DDC0EECB6A19A27BCB2 * get_sequenceParent_40() const { return ___sequenceParent_40; }
	inline Sequence_tA6FA099F465933113D131DDC0EECB6A19A27BCB2 ** get_address_of_sequenceParent_40() { return &___sequenceParent_40; }
	inline void set_sequenceParent_40(Sequence_tA6FA099F465933113D131DDC0EECB6A19A27BCB2 * value)
	{
		___sequenceParent_40 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___sequenceParent_40), (void*)value);
	}

	inline static int32_t get_offset_of_activeId_41() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___activeId_41)); }
	inline int32_t get_activeId_41() const { return ___activeId_41; }
	inline int32_t* get_address_of_activeId_41() { return &___activeId_41; }
	inline void set_activeId_41(int32_t value)
	{
		___activeId_41 = value;
	}

	inline static int32_t get_offset_of_specialStartupMode_42() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___specialStartupMode_42)); }
	inline int32_t get_specialStartupMode_42() const { return ___specialStartupMode_42; }
	inline int32_t* get_address_of_specialStartupMode_42() { return &___specialStartupMode_42; }
	inline void set_specialStartupMode_42(int32_t value)
	{
		___specialStartupMode_42 = value;
	}

	inline static int32_t get_offset_of_creationLocked_43() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___creationLocked_43)); }
	inline bool get_creationLocked_43() const { return ___creationLocked_43; }
	inline bool* get_address_of_creationLocked_43() { return &___creationLocked_43; }
	inline void set_creationLocked_43(bool value)
	{
		___creationLocked_43 = value;
	}

	inline static int32_t get_offset_of_startupDone_44() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___startupDone_44)); }
	inline bool get_startupDone_44() const { return ___startupDone_44; }
	inline bool* get_address_of_startupDone_44() { return &___startupDone_44; }
	inline void set_startupDone_44(bool value)
	{
		___startupDone_44 = value;
	}

	inline static int32_t get_offset_of_U3CplayedOnceU3Ek__BackingField_45() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___U3CplayedOnceU3Ek__BackingField_45)); }
	inline bool get_U3CplayedOnceU3Ek__BackingField_45() const { return ___U3CplayedOnceU3Ek__BackingField_45; }
	inline bool* get_address_of_U3CplayedOnceU3Ek__BackingField_45() { return &___U3CplayedOnceU3Ek__BackingField_45; }
	inline void set_U3CplayedOnceU3Ek__BackingField_45(bool value)
	{
		___U3CplayedOnceU3Ek__BackingField_45 = value;
	}

	inline static int32_t get_offset_of_U3CpositionU3Ek__BackingField_46() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___U3CpositionU3Ek__BackingField_46)); }
	inline float get_U3CpositionU3Ek__BackingField_46() const { return ___U3CpositionU3Ek__BackingField_46; }
	inline float* get_address_of_U3CpositionU3Ek__BackingField_46() { return &___U3CpositionU3Ek__BackingField_46; }
	inline void set_U3CpositionU3Ek__BackingField_46(float value)
	{
		___U3CpositionU3Ek__BackingField_46 = value;
	}

	inline static int32_t get_offset_of_fullDuration_47() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___fullDuration_47)); }
	inline float get_fullDuration_47() const { return ___fullDuration_47; }
	inline float* get_address_of_fullDuration_47() { return &___fullDuration_47; }
	inline void set_fullDuration_47(float value)
	{
		___fullDuration_47 = value;
	}

	inline static int32_t get_offset_of_completedLoops_48() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___completedLoops_48)); }
	inline int32_t get_completedLoops_48() const { return ___completedLoops_48; }
	inline int32_t* get_address_of_completedLoops_48() { return &___completedLoops_48; }
	inline void set_completedLoops_48(int32_t value)
	{
		___completedLoops_48 = value;
	}

	inline static int32_t get_offset_of_isPlaying_49() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isPlaying_49)); }
	inline bool get_isPlaying_49() const { return ___isPlaying_49; }
	inline bool* get_address_of_isPlaying_49() { return &___isPlaying_49; }
	inline void set_isPlaying_49(bool value)
	{
		___isPlaying_49 = value;
	}

	inline static int32_t get_offset_of_isComplete_50() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___isComplete_50)); }
	inline bool get_isComplete_50() const { return ___isComplete_50; }
	inline bool* get_address_of_isComplete_50() { return &___isComplete_50; }
	inline void set_isComplete_50(bool value)
	{
		___isComplete_50 = value;
	}

	inline static int32_t get_offset_of_elapsedDelay_51() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___elapsedDelay_51)); }
	inline float get_elapsedDelay_51() const { return ___elapsedDelay_51; }
	inline float* get_address_of_elapsedDelay_51() { return &___elapsedDelay_51; }
	inline void set_elapsedDelay_51(float value)
	{
		___elapsedDelay_51 = value;
	}

	inline static int32_t get_offset_of_delayComplete_52() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___delayComplete_52)); }
	inline bool get_delayComplete_52() const { return ___delayComplete_52; }
	inline bool* get_address_of_delayComplete_52() { return &___delayComplete_52; }
	inline void set_delayComplete_52(bool value)
	{
		___delayComplete_52 = value;
	}

	inline static int32_t get_offset_of_miscInt_53() { return static_cast<int32_t>(offsetof(Tween_t119487E0AB84EF563521F1043116BDBAE68AC437, ___miscInt_53)); }
	inline int32_t get_miscInt_53() const { return ___miscInt_53; }
	inline int32_t* get_address_of_miscInt_53() { return &___miscInt_53; }
	inline void set_miscInt_53(int32_t value)
	{
		___miscInt_53 = value;
	}
};


// DG.Tweening.TweenCallback
struct  TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83  : public MulticastDelegate_t
{
public:

public:
};


// LineManager_OnTouchDown
struct  OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E  : public MulticastDelegate_t
{
public:

public:
};


// System.Action
struct  Action_t591D2A86165F896B4B800BB5C25CE18672A55579  : public MulticastDelegate_t
{
public:

public:
};


// System.Action`1<System.Single>
struct  Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB  : public MulticastDelegate_t
{
public:

public:
};


// System.AsyncCallback
struct  AsyncCallback_t3F3DA3BEDAEE81DD1D24125DF8EB30E85EE14DA4  : public MulticastDelegate_t
{
public:

public:
};


// TriggerListener_Callback
struct  Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B  : public MulticastDelegate_t
{
public:

public:
};


// UnityEngine.Behaviour
struct  Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8  : public Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621
{
public:

public:
};


// UnityEngine.Renderer
struct  Renderer_t0556D67DD582620D1F495627EDE30D03284151F4  : public Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621
{
public:

public:
};


// UnityEngine.Rigidbody2D
struct  Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE  : public Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621
{
public:

public:
};


// UnityEngine.Transform
struct  Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA  : public Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621
{
public:

public:
};


// DG.Tweening.Tweener
struct  Tweener_t9B2A5E94EE6D11F7607E58AE4E37186FF63587C8  : public Tween_t119487E0AB84EF563521F1043116BDBAE68AC437
{
public:
	// System.Boolean DG.Tweening.Tweener::hasManuallySetStartValue
	bool ___hasManuallySetStartValue_54;
	// System.Boolean DG.Tweening.Tweener::isFromAllowed
	bool ___isFromAllowed_55;

public:
	inline static int32_t get_offset_of_hasManuallySetStartValue_54() { return static_cast<int32_t>(offsetof(Tweener_t9B2A5E94EE6D11F7607E58AE4E37186FF63587C8, ___hasManuallySetStartValue_54)); }
	inline bool get_hasManuallySetStartValue_54() const { return ___hasManuallySetStartValue_54; }
	inline bool* get_address_of_hasManuallySetStartValue_54() { return &___hasManuallySetStartValue_54; }
	inline void set_hasManuallySetStartValue_54(bool value)
	{
		___hasManuallySetStartValue_54 = value;
	}

	inline static int32_t get_offset_of_isFromAllowed_55() { return static_cast<int32_t>(offsetof(Tweener_t9B2A5E94EE6D11F7607E58AE4E37186FF63587C8, ___isFromAllowed_55)); }
	inline bool get_isFromAllowed_55() const { return ___isFromAllowed_55; }
	inline bool* get_address_of_isFromAllowed_55() { return &___isFromAllowed_55; }
	inline void set_isFromAllowed_55(bool value)
	{
		___isFromAllowed_55 = value;
	}
};


// UnityEngine.Camera
struct  Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34  : public Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8
{
public:

public:
};

struct Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_StaticFields
{
public:
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPreCull
	CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * ___onPreCull_4;
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPreRender
	CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * ___onPreRender_5;
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPostRender
	CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * ___onPostRender_6;

public:
	inline static int32_t get_offset_of_onPreCull_4() { return static_cast<int32_t>(offsetof(Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_StaticFields, ___onPreCull_4)); }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * get_onPreCull_4() const { return ___onPreCull_4; }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 ** get_address_of_onPreCull_4() { return &___onPreCull_4; }
	inline void set_onPreCull_4(CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * value)
	{
		___onPreCull_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPreCull_4), (void*)value);
	}

	inline static int32_t get_offset_of_onPreRender_5() { return static_cast<int32_t>(offsetof(Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_StaticFields, ___onPreRender_5)); }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * get_onPreRender_5() const { return ___onPreRender_5; }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 ** get_address_of_onPreRender_5() { return &___onPreRender_5; }
	inline void set_onPreRender_5(CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * value)
	{
		___onPreRender_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPreRender_5), (void*)value);
	}

	inline static int32_t get_offset_of_onPostRender_6() { return static_cast<int32_t>(offsetof(Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_StaticFields, ___onPostRender_6)); }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * get_onPostRender_6() const { return ___onPostRender_6; }
	inline CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 ** get_address_of_onPostRender_6() { return &___onPostRender_6; }
	inline void set_onPostRender_6(CameraCallback_t8BBB42AA08D7498DFC11F4128117055BC7F0B9D0 * value)
	{
		___onPostRender_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPostRender_6), (void*)value);
	}
};


// UnityEngine.Collider2D
struct  Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379  : public Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8
{
public:

public:
};


// UnityEngine.LineRenderer
struct  LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3  : public Renderer_t0556D67DD582620D1F495627EDE30D03284151F4
{
public:

public:
};


// UnityEngine.MonoBehaviour
struct  MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429  : public Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8
{
public:

public:
};


// UnityEngine.SpriteRenderer
struct  SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F  : public Renderer_t0556D67DD582620D1F495627EDE30D03284151F4
{
public:

public:
};


// BaseLevelManager
struct  BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// System.Boolean BaseLevelManager::_complete
	bool ____complete_4;

public:
	inline static int32_t get_offset_of__complete_4() { return static_cast<int32_t>(offsetof(BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474, ____complete_4)); }
	inline bool get__complete_4() const { return ____complete_4; }
	inline bool* get_address_of__complete_4() { return &____complete_4; }
	inline void set__complete_4(bool value)
	{
		____complete_4 = value;
	}
};


// CameraManager
struct  CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.Camera CameraManager::_camera
	Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * ____camera_8;

public:
	inline static int32_t get_offset_of__camera_8() { return static_cast<int32_t>(offsetof(CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085, ____camera_8)); }
	inline Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * get__camera_8() const { return ____camera_8; }
	inline Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 ** get_address_of__camera_8() { return &____camera_8; }
	inline void set__camera_8(Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * value)
	{
		____camera_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____camera_8), (void*)value);
	}
};


// ColliderListener
struct  ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// ColliderListener_Callback ColliderListener::onCollisionEnter
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * ___onCollisionEnter_4;
	// ColliderListener_Callback ColliderListener::onCollisionStay
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * ___onCollisionStay_5;
	// ColliderListener_Callback ColliderListener::onCollisionExit
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * ___onCollisionExit_6;

public:
	inline static int32_t get_offset_of_onCollisionEnter_4() { return static_cast<int32_t>(offsetof(ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8, ___onCollisionEnter_4)); }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * get_onCollisionEnter_4() const { return ___onCollisionEnter_4; }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 ** get_address_of_onCollisionEnter_4() { return &___onCollisionEnter_4; }
	inline void set_onCollisionEnter_4(Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * value)
	{
		___onCollisionEnter_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionEnter_4), (void*)value);
	}

	inline static int32_t get_offset_of_onCollisionStay_5() { return static_cast<int32_t>(offsetof(ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8, ___onCollisionStay_5)); }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * get_onCollisionStay_5() const { return ___onCollisionStay_5; }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 ** get_address_of_onCollisionStay_5() { return &___onCollisionStay_5; }
	inline void set_onCollisionStay_5(Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * value)
	{
		___onCollisionStay_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionStay_5), (void*)value);
	}

	inline static int32_t get_offset_of_onCollisionExit_6() { return static_cast<int32_t>(offsetof(ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8, ___onCollisionExit_6)); }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * get_onCollisionExit_6() const { return ___onCollisionExit_6; }
	inline Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 ** get_address_of_onCollisionExit_6() { return &___onCollisionExit_6; }
	inline void set_onCollisionExit_6(Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * value)
	{
		___onCollisionExit_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionExit_6), (void*)value);
	}
};


// CountdownTimeManager
struct  CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.UI.Text CountdownTimeManager::countdownTimeText
	Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * ___countdownTimeText_5;
	// Timer CountdownTimeManager::_timer
	Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * ____timer_6;

public:
	inline static int32_t get_offset_of_countdownTimeText_5() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0, ___countdownTimeText_5)); }
	inline Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * get_countdownTimeText_5() const { return ___countdownTimeText_5; }
	inline Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 ** get_address_of_countdownTimeText_5() { return &___countdownTimeText_5; }
	inline void set_countdownTimeText_5(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * value)
	{
		___countdownTimeText_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___countdownTimeText_5), (void*)value);
	}

	inline static int32_t get_offset_of__timer_6() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0, ____timer_6)); }
	inline Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * get__timer_6() const { return ____timer_6; }
	inline Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D ** get_address_of__timer_6() { return &____timer_6; }
	inline void set__timer_6(Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * value)
	{
		____timer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____timer_6), (void*)value);
	}
};

struct CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields
{
public:
	// CountdownTimeManager CountdownTimeManager::instance
	CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * ___instance_4;

public:
	inline static int32_t get_offset_of_instance_4() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields, ___instance_4)); }
	inline CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * get_instance_4() const { return ___instance_4; }
	inline CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 ** get_address_of_instance_4() { return &___instance_4; }
	inline void set_instance_4(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * value)
	{
		___instance_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___instance_4), (void*)value);
	}
};


// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct  TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B  : public Tweener_t9B2A5E94EE6D11F7607E58AE4E37186FF63587C8
{
public:
	// T2 DG.Tweening.Core.TweenerCore`3::startValue
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___startValue_56;
	// T2 DG.Tweening.Core.TweenerCore`3::endValue
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___endValue_57;
	// T2 DG.Tweening.Core.TweenerCore`3::changeValue
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___changeValue_58;
	// TPlugOptions DG.Tweening.Core.TweenerCore`3::plugOptions
	VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322  ___plugOptions_59;
	// DG.Tweening.Core.DOGetter`1<T1> DG.Tweening.Core.TweenerCore`3::getter
	DOGetter_1_t6A6DB6A183AD6D7F4B2F3656C4AB9326994D8CA4 * ___getter_60;
	// DG.Tweening.Core.DOSetter`1<T1> DG.Tweening.Core.TweenerCore`3::setter
	DOSetter_1_t528C4470268C88CABD1BFDF039B98D72E012AF46 * ___setter_61;
	// DG.Tweening.Plugins.Core.ABSTweenPlugin`3<T1,T2,TPlugOptions> DG.Tweening.Core.TweenerCore`3::tweenPlugin
	ABSTweenPlugin_3_t50462951CA2C372D1A9BC7C38C6ECC1810944678 * ___tweenPlugin_62;

public:
	inline static int32_t get_offset_of_startValue_56() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___startValue_56)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_startValue_56() const { return ___startValue_56; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_startValue_56() { return &___startValue_56; }
	inline void set_startValue_56(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___startValue_56 = value;
	}

	inline static int32_t get_offset_of_endValue_57() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___endValue_57)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_endValue_57() const { return ___endValue_57; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_endValue_57() { return &___endValue_57; }
	inline void set_endValue_57(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___endValue_57 = value;
	}

	inline static int32_t get_offset_of_changeValue_58() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___changeValue_58)); }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  get_changeValue_58() const { return ___changeValue_58; }
	inline Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * get_address_of_changeValue_58() { return &___changeValue_58; }
	inline void set_changeValue_58(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  value)
	{
		___changeValue_58 = value;
	}

	inline static int32_t get_offset_of_plugOptions_59() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___plugOptions_59)); }
	inline VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322  get_plugOptions_59() const { return ___plugOptions_59; }
	inline VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322 * get_address_of_plugOptions_59() { return &___plugOptions_59; }
	inline void set_plugOptions_59(VectorOptions_t385A0AFDBE150CC9F61EA0DC03FEA860BA5EA322  value)
	{
		___plugOptions_59 = value;
	}

	inline static int32_t get_offset_of_getter_60() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___getter_60)); }
	inline DOGetter_1_t6A6DB6A183AD6D7F4B2F3656C4AB9326994D8CA4 * get_getter_60() const { return ___getter_60; }
	inline DOGetter_1_t6A6DB6A183AD6D7F4B2F3656C4AB9326994D8CA4 ** get_address_of_getter_60() { return &___getter_60; }
	inline void set_getter_60(DOGetter_1_t6A6DB6A183AD6D7F4B2F3656C4AB9326994D8CA4 * value)
	{
		___getter_60 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___getter_60), (void*)value);
	}

	inline static int32_t get_offset_of_setter_61() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___setter_61)); }
	inline DOSetter_1_t528C4470268C88CABD1BFDF039B98D72E012AF46 * get_setter_61() const { return ___setter_61; }
	inline DOSetter_1_t528C4470268C88CABD1BFDF039B98D72E012AF46 ** get_address_of_setter_61() { return &___setter_61; }
	inline void set_setter_61(DOSetter_1_t528C4470268C88CABD1BFDF039B98D72E012AF46 * value)
	{
		___setter_61 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___setter_61), (void*)value);
	}

	inline static int32_t get_offset_of_tweenPlugin_62() { return static_cast<int32_t>(offsetof(TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B, ___tweenPlugin_62)); }
	inline ABSTweenPlugin_3_t50462951CA2C372D1A9BC7C38C6ECC1810944678 * get_tweenPlugin_62() const { return ___tweenPlugin_62; }
	inline ABSTweenPlugin_3_t50462951CA2C372D1A9BC7C38C6ECC1810944678 ** get_address_of_tweenPlugin_62() { return &___tweenPlugin_62; }
	inline void set_tweenPlugin_62(ABSTweenPlugin_3_t50462951CA2C372D1A9BC7C38C6ECC1810944678 * value)
	{
		___tweenPlugin_62 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___tweenPlugin_62), (void*)value);
	}
};


// GameManager
struct  GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.GameObject GameManager::_levelObj
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ____levelObj_9;
	// System.Int32 GameManager::_msgId
	int32_t ____msgId_10;
	// System.String GameManager::_levelId
	String_t* ____levelId_11;
	// System.String GameManager::_guiText
	String_t* ____guiText_13;

public:
	inline static int32_t get_offset_of__levelObj_9() { return static_cast<int32_t>(offsetof(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89, ____levelObj_9)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get__levelObj_9() const { return ____levelObj_9; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of__levelObj_9() { return &____levelObj_9; }
	inline void set__levelObj_9(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		____levelObj_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____levelObj_9), (void*)value);
	}

	inline static int32_t get_offset_of__msgId_10() { return static_cast<int32_t>(offsetof(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89, ____msgId_10)); }
	inline int32_t get__msgId_10() const { return ____msgId_10; }
	inline int32_t* get_address_of__msgId_10() { return &____msgId_10; }
	inline void set__msgId_10(int32_t value)
	{
		____msgId_10 = value;
	}

	inline static int32_t get_offset_of__levelId_11() { return static_cast<int32_t>(offsetof(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89, ____levelId_11)); }
	inline String_t* get__levelId_11() const { return ____levelId_11; }
	inline String_t** get_address_of__levelId_11() { return &____levelId_11; }
	inline void set__levelId_11(String_t* value)
	{
		____levelId_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____levelId_11), (void*)value);
	}

	inline static int32_t get_offset_of__guiText_13() { return static_cast<int32_t>(offsetof(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89, ____guiText_13)); }
	inline String_t* get__guiText_13() const { return ____guiText_13; }
	inline String_t** get_address_of__guiText_13() { return &____guiText_13; }
	inline void set__guiText_13(String_t* value)
	{
		____guiText_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____guiText_13), (void*)value);
	}
};

struct GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_StaticFields
{
public:
	// GameManager GameManager::instance
	GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * ___instance_8;

public:
	inline static int32_t get_offset_of_instance_8() { return static_cast<int32_t>(offsetof(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_StaticFields, ___instance_8)); }
	inline GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * get_instance_8() const { return ___instance_8; }
	inline GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 ** get_address_of_instance_8() { return &___instance_8; }
	inline void set_instance_8(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * value)
	{
		___instance_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___instance_8), (void*)value);
	}
};


// Lean.Localization.LeanLocalization
struct  LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// System.String Lean.Localization.LeanLocalization::DefaultLanguage
	String_t* ___DefaultLanguage_10;
	// Lean.Localization.LeanLocalization_DetectType Lean.Localization.LeanLocalization::DetectLanguage
	int32_t ___DetectLanguage_11;
	// System.Boolean Lean.Localization.LeanLocalization::SaveLanguage
	bool ___SaveLanguage_12;
	// System.Collections.Generic.List`1<Lean.Localization.LeanLanguage> Lean.Localization.LeanLocalization::languages
	List_1_tD6073257903CD026325872E0179D1916AD98B1BC * ___languages_13;
	// System.Collections.Generic.List`1<Lean.Localization.LeanPrefab> Lean.Localization.LeanLocalization::prefabs
	List_1_t53D931E8FFA405DD7A53D2E179CAAD81CB0DED08 * ___prefabs_14;

public:
	inline static int32_t get_offset_of_DefaultLanguage_10() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7, ___DefaultLanguage_10)); }
	inline String_t* get_DefaultLanguage_10() const { return ___DefaultLanguage_10; }
	inline String_t** get_address_of_DefaultLanguage_10() { return &___DefaultLanguage_10; }
	inline void set_DefaultLanguage_10(String_t* value)
	{
		___DefaultLanguage_10 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___DefaultLanguage_10), (void*)value);
	}

	inline static int32_t get_offset_of_DetectLanguage_11() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7, ___DetectLanguage_11)); }
	inline int32_t get_DetectLanguage_11() const { return ___DetectLanguage_11; }
	inline int32_t* get_address_of_DetectLanguage_11() { return &___DetectLanguage_11; }
	inline void set_DetectLanguage_11(int32_t value)
	{
		___DetectLanguage_11 = value;
	}

	inline static int32_t get_offset_of_SaveLanguage_12() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7, ___SaveLanguage_12)); }
	inline bool get_SaveLanguage_12() const { return ___SaveLanguage_12; }
	inline bool* get_address_of_SaveLanguage_12() { return &___SaveLanguage_12; }
	inline void set_SaveLanguage_12(bool value)
	{
		___SaveLanguage_12 = value;
	}

	inline static int32_t get_offset_of_languages_13() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7, ___languages_13)); }
	inline List_1_tD6073257903CD026325872E0179D1916AD98B1BC * get_languages_13() const { return ___languages_13; }
	inline List_1_tD6073257903CD026325872E0179D1916AD98B1BC ** get_address_of_languages_13() { return &___languages_13; }
	inline void set_languages_13(List_1_tD6073257903CD026325872E0179D1916AD98B1BC * value)
	{
		___languages_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___languages_13), (void*)value);
	}

	inline static int32_t get_offset_of_prefabs_14() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7, ___prefabs_14)); }
	inline List_1_t53D931E8FFA405DD7A53D2E179CAAD81CB0DED08 * get_prefabs_14() const { return ___prefabs_14; }
	inline List_1_t53D931E8FFA405DD7A53D2E179CAAD81CB0DED08 ** get_address_of_prefabs_14() { return &___prefabs_14; }
	inline void set_prefabs_14(List_1_t53D931E8FFA405DD7A53D2E179CAAD81CB0DED08 * value)
	{
		___prefabs_14 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___prefabs_14), (void*)value);
	}
};

struct LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields
{
public:
	// System.Collections.Generic.List`1<Lean.Localization.LeanLocalization> Lean.Localization.LeanLocalization::Instances
	List_1_t4EAAAA735D7045C8CBD97FDEF613EE5C5E95DA97 * ___Instances_6;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanToken> Lean.Localization.LeanLocalization::CurrentTokens
	Dictionary_2_t4B2AEB76F7BA3D2D8EC70DFB107DB93AF3AD1CA0 * ___CurrentTokens_7;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage> Lean.Localization.LeanLocalization::CurrentLanguages
	Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * ___CurrentLanguages_8;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation> Lean.Localization.LeanLocalization::CurrentTranslations
	Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * ___CurrentTranslations_9;
	// System.Action Lean.Localization.LeanLocalization::OnLocalizationChanged
	Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ___OnLocalizationChanged_15;
	// System.String Lean.Localization.LeanLocalization::currentLanguage
	String_t* ___currentLanguage_16;
	// System.Boolean Lean.Localization.LeanLocalization::pendingUpdates
	bool ___pendingUpdates_17;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation> Lean.Localization.LeanLocalization::tempTranslations
	Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * ___tempTranslations_18;

public:
	inline static int32_t get_offset_of_Instances_6() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___Instances_6)); }
	inline List_1_t4EAAAA735D7045C8CBD97FDEF613EE5C5E95DA97 * get_Instances_6() const { return ___Instances_6; }
	inline List_1_t4EAAAA735D7045C8CBD97FDEF613EE5C5E95DA97 ** get_address_of_Instances_6() { return &___Instances_6; }
	inline void set_Instances_6(List_1_t4EAAAA735D7045C8CBD97FDEF613EE5C5E95DA97 * value)
	{
		___Instances_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___Instances_6), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentTokens_7() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___CurrentTokens_7)); }
	inline Dictionary_2_t4B2AEB76F7BA3D2D8EC70DFB107DB93AF3AD1CA0 * get_CurrentTokens_7() const { return ___CurrentTokens_7; }
	inline Dictionary_2_t4B2AEB76F7BA3D2D8EC70DFB107DB93AF3AD1CA0 ** get_address_of_CurrentTokens_7() { return &___CurrentTokens_7; }
	inline void set_CurrentTokens_7(Dictionary_2_t4B2AEB76F7BA3D2D8EC70DFB107DB93AF3AD1CA0 * value)
	{
		___CurrentTokens_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentTokens_7), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentLanguages_8() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___CurrentLanguages_8)); }
	inline Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * get_CurrentLanguages_8() const { return ___CurrentLanguages_8; }
	inline Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 ** get_address_of_CurrentLanguages_8() { return &___CurrentLanguages_8; }
	inline void set_CurrentLanguages_8(Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * value)
	{
		___CurrentLanguages_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentLanguages_8), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentTranslations_9() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___CurrentTranslations_9)); }
	inline Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * get_CurrentTranslations_9() const { return ___CurrentTranslations_9; }
	inline Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 ** get_address_of_CurrentTranslations_9() { return &___CurrentTranslations_9; }
	inline void set_CurrentTranslations_9(Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * value)
	{
		___CurrentTranslations_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentTranslations_9), (void*)value);
	}

	inline static int32_t get_offset_of_OnLocalizationChanged_15() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___OnLocalizationChanged_15)); }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * get_OnLocalizationChanged_15() const { return ___OnLocalizationChanged_15; }
	inline Action_t591D2A86165F896B4B800BB5C25CE18672A55579 ** get_address_of_OnLocalizationChanged_15() { return &___OnLocalizationChanged_15; }
	inline void set_OnLocalizationChanged_15(Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * value)
	{
		___OnLocalizationChanged_15 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___OnLocalizationChanged_15), (void*)value);
	}

	inline static int32_t get_offset_of_currentLanguage_16() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___currentLanguage_16)); }
	inline String_t* get_currentLanguage_16() const { return ___currentLanguage_16; }
	inline String_t** get_address_of_currentLanguage_16() { return &___currentLanguage_16; }
	inline void set_currentLanguage_16(String_t* value)
	{
		___currentLanguage_16 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___currentLanguage_16), (void*)value);
	}

	inline static int32_t get_offset_of_pendingUpdates_17() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___pendingUpdates_17)); }
	inline bool get_pendingUpdates_17() const { return ___pendingUpdates_17; }
	inline bool* get_address_of_pendingUpdates_17() { return &___pendingUpdates_17; }
	inline void set_pendingUpdates_17(bool value)
	{
		___pendingUpdates_17 = value;
	}

	inline static int32_t get_offset_of_tempTranslations_18() { return static_cast<int32_t>(offsetof(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields, ___tempTranslations_18)); }
	inline Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * get_tempTranslations_18() const { return ___tempTranslations_18; }
	inline Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 ** get_address_of_tempTranslations_18() { return &___tempTranslations_18; }
	inline void set_tempTranslations_18(Dictionary_2_t536D263A6A1672323A48976C857AC00D164FE803 * value)
	{
		___tempTranslations_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___tempTranslations_18), (void*)value);
	}
};


// Line
struct  Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.LineRenderer Line::_lineRenderer
	LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * ____lineRenderer_4;
	// UnityEngine.PolygonCollider2D Line::_polygonCollider2D
	PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * ____polygonCollider2D_5;
	// UnityEngine.Rigidbody2D Line::_rigidbody2D
	Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * ____rigidbody2D_6;
	// UnityEngine.GameObject Line::_beginCirclePoint
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ____beginCirclePoint_7;
	// UnityEngine.GameObject Line::_endCirclePoint
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ____endCirclePoint_8;
	// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::_pointList
	List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * ____pointList_9;
	// System.Single Line::_radius
	float ____radius_10;
	// System.Int32 Line::_layer
	int32_t ____layer_11;

public:
	inline static int32_t get_offset_of__lineRenderer_4() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____lineRenderer_4)); }
	inline LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * get__lineRenderer_4() const { return ____lineRenderer_4; }
	inline LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 ** get_address_of__lineRenderer_4() { return &____lineRenderer_4; }
	inline void set__lineRenderer_4(LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * value)
	{
		____lineRenderer_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineRenderer_4), (void*)value);
	}

	inline static int32_t get_offset_of__polygonCollider2D_5() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____polygonCollider2D_5)); }
	inline PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * get__polygonCollider2D_5() const { return ____polygonCollider2D_5; }
	inline PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 ** get_address_of__polygonCollider2D_5() { return &____polygonCollider2D_5; }
	inline void set__polygonCollider2D_5(PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * value)
	{
		____polygonCollider2D_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____polygonCollider2D_5), (void*)value);
	}

	inline static int32_t get_offset_of__rigidbody2D_6() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____rigidbody2D_6)); }
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * get__rigidbody2D_6() const { return ____rigidbody2D_6; }
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE ** get_address_of__rigidbody2D_6() { return &____rigidbody2D_6; }
	inline void set__rigidbody2D_6(Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * value)
	{
		____rigidbody2D_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____rigidbody2D_6), (void*)value);
	}

	inline static int32_t get_offset_of__beginCirclePoint_7() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____beginCirclePoint_7)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get__beginCirclePoint_7() const { return ____beginCirclePoint_7; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of__beginCirclePoint_7() { return &____beginCirclePoint_7; }
	inline void set__beginCirclePoint_7(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		____beginCirclePoint_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____beginCirclePoint_7), (void*)value);
	}

	inline static int32_t get_offset_of__endCirclePoint_8() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____endCirclePoint_8)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get__endCirclePoint_8() const { return ____endCirclePoint_8; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of__endCirclePoint_8() { return &____endCirclePoint_8; }
	inline void set__endCirclePoint_8(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		____endCirclePoint_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____endCirclePoint_8), (void*)value);
	}

	inline static int32_t get_offset_of__pointList_9() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____pointList_9)); }
	inline List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * get__pointList_9() const { return ____pointList_9; }
	inline List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB ** get_address_of__pointList_9() { return &____pointList_9; }
	inline void set__pointList_9(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * value)
	{
		____pointList_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____pointList_9), (void*)value);
	}

	inline static int32_t get_offset_of__radius_10() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____radius_10)); }
	inline float get__radius_10() const { return ____radius_10; }
	inline float* get_address_of__radius_10() { return &____radius_10; }
	inline void set__radius_10(float value)
	{
		____radius_10 = value;
	}

	inline static int32_t get_offset_of__layer_11() { return static_cast<int32_t>(offsetof(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198, ____layer_11)); }
	inline int32_t get__layer_11() const { return ____layer_11; }
	inline int32_t* get_address_of__layer_11() { return &____layer_11; }
	inline void set__layer_11(int32_t value)
	{
		____layer_11 = value;
	}
};


// LineManager
struct  LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.Transform LineManager::_lineGroup
	Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ____lineGroup_4;
	// UnityEngine.GameObject LineManager::_lineObj
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ____lineObj_5;
	// UnityEngine.GameObject LineManager::_tempLineObj
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ____tempLineObj_6;
	// Line LineManager::_line
	Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * ____line_7;
	// TempLine LineManager::_tempLine
	TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * ____tempLine_8;
	// System.Collections.Generic.List`1<Line> LineManager::_lineList
	List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * ____lineList_9;
	// System.Boolean LineManager::_down
	bool ____down_10;
	// System.Single LineManager::strokeWidth
	float ___strokeWidth_11;
	// LineManager_OnTouchDown LineManager::onTouchDown
	OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * ___onTouchDown_12;

public:
	inline static int32_t get_offset_of__lineGroup_4() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____lineGroup_4)); }
	inline Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * get__lineGroup_4() const { return ____lineGroup_4; }
	inline Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA ** get_address_of__lineGroup_4() { return &____lineGroup_4; }
	inline void set__lineGroup_4(Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * value)
	{
		____lineGroup_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineGroup_4), (void*)value);
	}

	inline static int32_t get_offset_of__lineObj_5() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____lineObj_5)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get__lineObj_5() const { return ____lineObj_5; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of__lineObj_5() { return &____lineObj_5; }
	inline void set__lineObj_5(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		____lineObj_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineObj_5), (void*)value);
	}

	inline static int32_t get_offset_of__tempLineObj_6() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____tempLineObj_6)); }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * get__tempLineObj_6() const { return ____tempLineObj_6; }
	inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F ** get_address_of__tempLineObj_6() { return &____tempLineObj_6; }
	inline void set__tempLineObj_6(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * value)
	{
		____tempLineObj_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____tempLineObj_6), (void*)value);
	}

	inline static int32_t get_offset_of__line_7() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____line_7)); }
	inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * get__line_7() const { return ____line_7; }
	inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 ** get_address_of__line_7() { return &____line_7; }
	inline void set__line_7(Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * value)
	{
		____line_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____line_7), (void*)value);
	}

	inline static int32_t get_offset_of__tempLine_8() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____tempLine_8)); }
	inline TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * get__tempLine_8() const { return ____tempLine_8; }
	inline TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF ** get_address_of__tempLine_8() { return &____tempLine_8; }
	inline void set__tempLine_8(TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * value)
	{
		____tempLine_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____tempLine_8), (void*)value);
	}

	inline static int32_t get_offset_of__lineList_9() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____lineList_9)); }
	inline List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * get__lineList_9() const { return ____lineList_9; }
	inline List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 ** get_address_of__lineList_9() { return &____lineList_9; }
	inline void set__lineList_9(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * value)
	{
		____lineList_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineList_9), (void*)value);
	}

	inline static int32_t get_offset_of__down_10() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ____down_10)); }
	inline bool get__down_10() const { return ____down_10; }
	inline bool* get_address_of__down_10() { return &____down_10; }
	inline void set__down_10(bool value)
	{
		____down_10 = value;
	}

	inline static int32_t get_offset_of_strokeWidth_11() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ___strokeWidth_11)); }
	inline float get_strokeWidth_11() const { return ___strokeWidth_11; }
	inline float* get_address_of_strokeWidth_11() { return &___strokeWidth_11; }
	inline void set_strokeWidth_11(float value)
	{
		___strokeWidth_11 = value;
	}

	inline static int32_t get_offset_of_onTouchDown_12() { return static_cast<int32_t>(offsetof(LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF, ___onTouchDown_12)); }
	inline OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * get_onTouchDown_12() const { return ___onTouchDown_12; }
	inline OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E ** get_address_of_onTouchDown_12() { return &___onTouchDown_12; }
	inline void set_onTouchDown_12(OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * value)
	{
		___onTouchDown_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTouchDown_12), (void*)value);
	}
};


// TempLine
struct  TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// UnityEngine.LineRenderer TempLine::_lineRenderer
	LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * ____lineRenderer_4;

public:
	inline static int32_t get_offset_of__lineRenderer_4() { return static_cast<int32_t>(offsetof(TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF, ____lineRenderer_4)); }
	inline LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * get__lineRenderer_4() const { return ____lineRenderer_4; }
	inline LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 ** get_address_of__lineRenderer_4() { return &____lineRenderer_4; }
	inline void set__lineRenderer_4(LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * value)
	{
		____lineRenderer_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineRenderer_4), (void*)value);
	}
};


// TouchDownGravity
struct  TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D> TouchDownGravity::rigidbodyList
	List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * ___rigidbodyList_4;

public:
	inline static int32_t get_offset_of_rigidbodyList_4() { return static_cast<int32_t>(offsetof(TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449, ___rigidbodyList_4)); }
	inline List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * get_rigidbodyList_4() const { return ___rigidbodyList_4; }
	inline List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D ** get_address_of_rigidbodyList_4() { return &___rigidbodyList_4; }
	inline void set_rigidbodyList_4(List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * value)
	{
		___rigidbodyList_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___rigidbodyList_4), (void*)value);
	}
};


// TriggerListener
struct  TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:
	// TriggerListener_Callback TriggerListener::onTriggerEnter
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * ___onTriggerEnter_4;
	// TriggerListener_Callback TriggerListener::onTriggerStay
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * ___onTriggerStay_5;
	// TriggerListener_Callback TriggerListener::onTriggerExit
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * ___onTriggerExit_6;

public:
	inline static int32_t get_offset_of_onTriggerEnter_4() { return static_cast<int32_t>(offsetof(TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF, ___onTriggerEnter_4)); }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * get_onTriggerEnter_4() const { return ___onTriggerEnter_4; }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B ** get_address_of_onTriggerEnter_4() { return &___onTriggerEnter_4; }
	inline void set_onTriggerEnter_4(Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * value)
	{
		___onTriggerEnter_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerEnter_4), (void*)value);
	}

	inline static int32_t get_offset_of_onTriggerStay_5() { return static_cast<int32_t>(offsetof(TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF, ___onTriggerStay_5)); }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * get_onTriggerStay_5() const { return ___onTriggerStay_5; }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B ** get_address_of_onTriggerStay_5() { return &___onTriggerStay_5; }
	inline void set_onTriggerStay_5(Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * value)
	{
		___onTriggerStay_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerStay_5), (void*)value);
	}

	inline static int32_t get_offset_of_onTriggerExit_6() { return static_cast<int32_t>(offsetof(TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF, ___onTriggerExit_6)); }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * get_onTriggerExit_6() const { return ___onTriggerExit_6; }
	inline Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B ** get_address_of_onTriggerExit_6() { return &___onTriggerExit_6; }
	inline void set_onTriggerExit_6(Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * value)
	{
		___onTriggerExit_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerExit_6), (void*)value);
	}
};


// UnityEngine.CircleCollider2D
struct  CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F  : public Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379
{
public:

public:
};


// UnityEngine.EventSystems.UIBehaviour
struct  UIBehaviour_t3C3C339CD5677BA7FC27C352FED8B78052A3FE70  : public MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429
{
public:

public:
};


// UnityEngine.PolygonCollider2D
struct  PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81  : public Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379
{
public:

public:
};


// AngleRange
struct  AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598  : public BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474
{
public:
	// UnityEngine.Transform AngleRange::rotateTransform
	Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___rotateTransform_5;
	// System.Single AngleRange::targetAngleZ
	float ___targetAngleZ_6;
	// System.Single AngleRange::offsetAngle
	float ___offsetAngle_7;
	// System.Boolean AngleRange::_flag
	bool ____flag_8;

public:
	inline static int32_t get_offset_of_rotateTransform_5() { return static_cast<int32_t>(offsetof(AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598, ___rotateTransform_5)); }
	inline Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * get_rotateTransform_5() const { return ___rotateTransform_5; }
	inline Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA ** get_address_of_rotateTransform_5() { return &___rotateTransform_5; }
	inline void set_rotateTransform_5(Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * value)
	{
		___rotateTransform_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___rotateTransform_5), (void*)value);
	}

	inline static int32_t get_offset_of_targetAngleZ_6() { return static_cast<int32_t>(offsetof(AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598, ___targetAngleZ_6)); }
	inline float get_targetAngleZ_6() const { return ___targetAngleZ_6; }
	inline float* get_address_of_targetAngleZ_6() { return &___targetAngleZ_6; }
	inline void set_targetAngleZ_6(float value)
	{
		___targetAngleZ_6 = value;
	}

	inline static int32_t get_offset_of_offsetAngle_7() { return static_cast<int32_t>(offsetof(AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598, ___offsetAngle_7)); }
	inline float get_offsetAngle_7() const { return ___offsetAngle_7; }
	inline float* get_address_of_offsetAngle_7() { return &___offsetAngle_7; }
	inline void set_offsetAngle_7(float value)
	{
		___offsetAngle_7 = value;
	}

	inline static int32_t get_offset_of__flag_8() { return static_cast<int32_t>(offsetof(AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598, ____flag_8)); }
	inline bool get__flag_8() const { return ____flag_8; }
	inline bool* get_address_of__flag_8() { return &____flag_8; }
	inline void set__flag_8(bool value)
	{
		____flag_8 = value;
	}
};


// TagCollisionBox
struct  TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2  : public BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Collider2D> TagCollisionBox::colliderBoxList
	List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * ___colliderBoxList_5;
	// System.String TagCollisionBox::otherTag
	String_t* ___otherTag_6;
	// System.Boolean TagCollisionBox::completeEnableSprite
	bool ___completeEnableSprite_7;

public:
	inline static int32_t get_offset_of_colliderBoxList_5() { return static_cast<int32_t>(offsetof(TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2, ___colliderBoxList_5)); }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * get_colliderBoxList_5() const { return ___colliderBoxList_5; }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC ** get_address_of_colliderBoxList_5() { return &___colliderBoxList_5; }
	inline void set_colliderBoxList_5(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * value)
	{
		___colliderBoxList_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___colliderBoxList_5), (void*)value);
	}

	inline static int32_t get_offset_of_otherTag_6() { return static_cast<int32_t>(offsetof(TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2, ___otherTag_6)); }
	inline String_t* get_otherTag_6() const { return ___otherTag_6; }
	inline String_t** get_address_of_otherTag_6() { return &___otherTag_6; }
	inline void set_otherTag_6(String_t* value)
	{
		___otherTag_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___otherTag_6), (void*)value);
	}

	inline static int32_t get_offset_of_completeEnableSprite_7() { return static_cast<int32_t>(offsetof(TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2, ___completeEnableSprite_7)); }
	inline bool get_completeEnableSprite_7() const { return ___completeEnableSprite_7; }
	inline bool* get_address_of_completeEnableSprite_7() { return &___completeEnableSprite_7; }
	inline void set_completeEnableSprite_7(bool value)
	{
		___completeEnableSprite_7 = value;
	}
};


// TagTriggerBox
struct  TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535  : public BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Collider2D> TagTriggerBox::triggerBoxList
	List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * ___triggerBoxList_5;
	// System.String TagTriggerBox::otherTag
	String_t* ___otherTag_6;
	// OperatorType TagTriggerBox::operatorType
	int32_t ___operatorType_7;
	// System.Int32 TagTriggerBox::count
	int32_t ___count_8;
	// System.Boolean TagTriggerBox::isCountdown
	bool ___isCountdown_9;
	// System.Int32 TagTriggerBox::_currentCount
	int32_t ____currentCount_10;

public:
	inline static int32_t get_offset_of_triggerBoxList_5() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ___triggerBoxList_5)); }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * get_triggerBoxList_5() const { return ___triggerBoxList_5; }
	inline List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC ** get_address_of_triggerBoxList_5() { return &___triggerBoxList_5; }
	inline void set_triggerBoxList_5(List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * value)
	{
		___triggerBoxList_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___triggerBoxList_5), (void*)value);
	}

	inline static int32_t get_offset_of_otherTag_6() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ___otherTag_6)); }
	inline String_t* get_otherTag_6() const { return ___otherTag_6; }
	inline String_t** get_address_of_otherTag_6() { return &___otherTag_6; }
	inline void set_otherTag_6(String_t* value)
	{
		___otherTag_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___otherTag_6), (void*)value);
	}

	inline static int32_t get_offset_of_operatorType_7() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ___operatorType_7)); }
	inline int32_t get_operatorType_7() const { return ___operatorType_7; }
	inline int32_t* get_address_of_operatorType_7() { return &___operatorType_7; }
	inline void set_operatorType_7(int32_t value)
	{
		___operatorType_7 = value;
	}

	inline static int32_t get_offset_of_count_8() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ___count_8)); }
	inline int32_t get_count_8() const { return ___count_8; }
	inline int32_t* get_address_of_count_8() { return &___count_8; }
	inline void set_count_8(int32_t value)
	{
		___count_8 = value;
	}

	inline static int32_t get_offset_of_isCountdown_9() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ___isCountdown_9)); }
	inline bool get_isCountdown_9() const { return ___isCountdown_9; }
	inline bool* get_address_of_isCountdown_9() { return &___isCountdown_9; }
	inline void set_isCountdown_9(bool value)
	{
		___isCountdown_9 = value;
	}

	inline static int32_t get_offset_of__currentCount_10() { return static_cast<int32_t>(offsetof(TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535, ____currentCount_10)); }
	inline int32_t get__currentCount_10() const { return ____currentCount_10; }
	inline int32_t* get_address_of__currentCount_10() { return &____currentCount_10; }
	inline void set__currentCount_10(int32_t value)
	{
		____currentCount_10 = value;
	}
};


// UnityEngine.UI.Graphic
struct  Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8  : public UIBehaviour_t3C3C339CD5677BA7FC27C352FED8B78052A3FE70
{
public:
	// UnityEngine.Material UnityEngine.UI.Graphic::m_Material
	Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * ___m_Material_6;
	// UnityEngine.Color UnityEngine.UI.Graphic::m_Color
	Color_t119BCA590009762C7223FDD3AF9706653AC84ED2  ___m_Color_7;
	// System.Boolean UnityEngine.UI.Graphic::m_SkipLayoutUpdate
	bool ___m_SkipLayoutUpdate_8;
	// System.Boolean UnityEngine.UI.Graphic::m_SkipMaterialUpdate
	bool ___m_SkipMaterialUpdate_9;
	// System.Boolean UnityEngine.UI.Graphic::m_RaycastTarget
	bool ___m_RaycastTarget_10;
	// UnityEngine.RectTransform UnityEngine.UI.Graphic::m_RectTransform
	RectTransform_t285CBD8775B25174B75164F10618F8B9728E1B20 * ___m_RectTransform_11;
	// UnityEngine.CanvasRenderer UnityEngine.UI.Graphic::m_CanvasRenderer
	CanvasRenderer_tB4D9C9FE77FD5C9C4546FC022D6E956960BC2B72 * ___m_CanvasRenderer_12;
	// UnityEngine.Canvas UnityEngine.UI.Graphic::m_Canvas
	Canvas_tBC28BF1DD8D8499A89B5781505833D3728CF8591 * ___m_Canvas_13;
	// System.Boolean UnityEngine.UI.Graphic::m_VertsDirty
	bool ___m_VertsDirty_14;
	// System.Boolean UnityEngine.UI.Graphic::m_MaterialDirty
	bool ___m_MaterialDirty_15;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyLayoutCallback
	UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * ___m_OnDirtyLayoutCallback_16;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyVertsCallback
	UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * ___m_OnDirtyVertsCallback_17;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyMaterialCallback
	UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * ___m_OnDirtyMaterialCallback_18;
	// UnityEngine.Mesh UnityEngine.UI.Graphic::m_CachedMesh
	Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * ___m_CachedMesh_21;
	// UnityEngine.Vector2[] UnityEngine.UI.Graphic::m_CachedUvs
	Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* ___m_CachedUvs_22;
	// UnityEngine.UI.CoroutineTween.TweenRunner`1<UnityEngine.UI.CoroutineTween.ColorTween> UnityEngine.UI.Graphic::m_ColorTweenRunner
	TweenRunner_1_t56CEB168ADE3739A1BDDBF258FDC759DF8927172 * ___m_ColorTweenRunner_23;
	// System.Boolean UnityEngine.UI.Graphic::<useLegacyMeshGeneration>k__BackingField
	bool ___U3CuseLegacyMeshGenerationU3Ek__BackingField_24;

public:
	inline static int32_t get_offset_of_m_Material_6() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_Material_6)); }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * get_m_Material_6() const { return ___m_Material_6; }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 ** get_address_of_m_Material_6() { return &___m_Material_6; }
	inline void set_m_Material_6(Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * value)
	{
		___m_Material_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Material_6), (void*)value);
	}

	inline static int32_t get_offset_of_m_Color_7() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_Color_7)); }
	inline Color_t119BCA590009762C7223FDD3AF9706653AC84ED2  get_m_Color_7() const { return ___m_Color_7; }
	inline Color_t119BCA590009762C7223FDD3AF9706653AC84ED2 * get_address_of_m_Color_7() { return &___m_Color_7; }
	inline void set_m_Color_7(Color_t119BCA590009762C7223FDD3AF9706653AC84ED2  value)
	{
		___m_Color_7 = value;
	}

	inline static int32_t get_offset_of_m_SkipLayoutUpdate_8() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_SkipLayoutUpdate_8)); }
	inline bool get_m_SkipLayoutUpdate_8() const { return ___m_SkipLayoutUpdate_8; }
	inline bool* get_address_of_m_SkipLayoutUpdate_8() { return &___m_SkipLayoutUpdate_8; }
	inline void set_m_SkipLayoutUpdate_8(bool value)
	{
		___m_SkipLayoutUpdate_8 = value;
	}

	inline static int32_t get_offset_of_m_SkipMaterialUpdate_9() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_SkipMaterialUpdate_9)); }
	inline bool get_m_SkipMaterialUpdate_9() const { return ___m_SkipMaterialUpdate_9; }
	inline bool* get_address_of_m_SkipMaterialUpdate_9() { return &___m_SkipMaterialUpdate_9; }
	inline void set_m_SkipMaterialUpdate_9(bool value)
	{
		___m_SkipMaterialUpdate_9 = value;
	}

	inline static int32_t get_offset_of_m_RaycastTarget_10() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_RaycastTarget_10)); }
	inline bool get_m_RaycastTarget_10() const { return ___m_RaycastTarget_10; }
	inline bool* get_address_of_m_RaycastTarget_10() { return &___m_RaycastTarget_10; }
	inline void set_m_RaycastTarget_10(bool value)
	{
		___m_RaycastTarget_10 = value;
	}

	inline static int32_t get_offset_of_m_RectTransform_11() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_RectTransform_11)); }
	inline RectTransform_t285CBD8775B25174B75164F10618F8B9728E1B20 * get_m_RectTransform_11() const { return ___m_RectTransform_11; }
	inline RectTransform_t285CBD8775B25174B75164F10618F8B9728E1B20 ** get_address_of_m_RectTransform_11() { return &___m_RectTransform_11; }
	inline void set_m_RectTransform_11(RectTransform_t285CBD8775B25174B75164F10618F8B9728E1B20 * value)
	{
		___m_RectTransform_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_RectTransform_11), (void*)value);
	}

	inline static int32_t get_offset_of_m_CanvasRenderer_12() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_CanvasRenderer_12)); }
	inline CanvasRenderer_tB4D9C9FE77FD5C9C4546FC022D6E956960BC2B72 * get_m_CanvasRenderer_12() const { return ___m_CanvasRenderer_12; }
	inline CanvasRenderer_tB4D9C9FE77FD5C9C4546FC022D6E956960BC2B72 ** get_address_of_m_CanvasRenderer_12() { return &___m_CanvasRenderer_12; }
	inline void set_m_CanvasRenderer_12(CanvasRenderer_tB4D9C9FE77FD5C9C4546FC022D6E956960BC2B72 * value)
	{
		___m_CanvasRenderer_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CanvasRenderer_12), (void*)value);
	}

	inline static int32_t get_offset_of_m_Canvas_13() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_Canvas_13)); }
	inline Canvas_tBC28BF1DD8D8499A89B5781505833D3728CF8591 * get_m_Canvas_13() const { return ___m_Canvas_13; }
	inline Canvas_tBC28BF1DD8D8499A89B5781505833D3728CF8591 ** get_address_of_m_Canvas_13() { return &___m_Canvas_13; }
	inline void set_m_Canvas_13(Canvas_tBC28BF1DD8D8499A89B5781505833D3728CF8591 * value)
	{
		___m_Canvas_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Canvas_13), (void*)value);
	}

	inline static int32_t get_offset_of_m_VertsDirty_14() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_VertsDirty_14)); }
	inline bool get_m_VertsDirty_14() const { return ___m_VertsDirty_14; }
	inline bool* get_address_of_m_VertsDirty_14() { return &___m_VertsDirty_14; }
	inline void set_m_VertsDirty_14(bool value)
	{
		___m_VertsDirty_14 = value;
	}

	inline static int32_t get_offset_of_m_MaterialDirty_15() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_MaterialDirty_15)); }
	inline bool get_m_MaterialDirty_15() const { return ___m_MaterialDirty_15; }
	inline bool* get_address_of_m_MaterialDirty_15() { return &___m_MaterialDirty_15; }
	inline void set_m_MaterialDirty_15(bool value)
	{
		___m_MaterialDirty_15 = value;
	}

	inline static int32_t get_offset_of_m_OnDirtyLayoutCallback_16() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_OnDirtyLayoutCallback_16)); }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * get_m_OnDirtyLayoutCallback_16() const { return ___m_OnDirtyLayoutCallback_16; }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 ** get_address_of_m_OnDirtyLayoutCallback_16() { return &___m_OnDirtyLayoutCallback_16; }
	inline void set_m_OnDirtyLayoutCallback_16(UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * value)
	{
		___m_OnDirtyLayoutCallback_16 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyLayoutCallback_16), (void*)value);
	}

	inline static int32_t get_offset_of_m_OnDirtyVertsCallback_17() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_OnDirtyVertsCallback_17)); }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * get_m_OnDirtyVertsCallback_17() const { return ___m_OnDirtyVertsCallback_17; }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 ** get_address_of_m_OnDirtyVertsCallback_17() { return &___m_OnDirtyVertsCallback_17; }
	inline void set_m_OnDirtyVertsCallback_17(UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * value)
	{
		___m_OnDirtyVertsCallback_17 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyVertsCallback_17), (void*)value);
	}

	inline static int32_t get_offset_of_m_OnDirtyMaterialCallback_18() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_OnDirtyMaterialCallback_18)); }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * get_m_OnDirtyMaterialCallback_18() const { return ___m_OnDirtyMaterialCallback_18; }
	inline UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 ** get_address_of_m_OnDirtyMaterialCallback_18() { return &___m_OnDirtyMaterialCallback_18; }
	inline void set_m_OnDirtyMaterialCallback_18(UnityAction_tD19B26F1B2C048E38FD5801A33573BE01064CAF4 * value)
	{
		___m_OnDirtyMaterialCallback_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyMaterialCallback_18), (void*)value);
	}

	inline static int32_t get_offset_of_m_CachedMesh_21() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_CachedMesh_21)); }
	inline Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * get_m_CachedMesh_21() const { return ___m_CachedMesh_21; }
	inline Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C ** get_address_of_m_CachedMesh_21() { return &___m_CachedMesh_21; }
	inline void set_m_CachedMesh_21(Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * value)
	{
		___m_CachedMesh_21 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CachedMesh_21), (void*)value);
	}

	inline static int32_t get_offset_of_m_CachedUvs_22() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_CachedUvs_22)); }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* get_m_CachedUvs_22() const { return ___m_CachedUvs_22; }
	inline Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6** get_address_of_m_CachedUvs_22() { return &___m_CachedUvs_22; }
	inline void set_m_CachedUvs_22(Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* value)
	{
		___m_CachedUvs_22 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CachedUvs_22), (void*)value);
	}

	inline static int32_t get_offset_of_m_ColorTweenRunner_23() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___m_ColorTweenRunner_23)); }
	inline TweenRunner_1_t56CEB168ADE3739A1BDDBF258FDC759DF8927172 * get_m_ColorTweenRunner_23() const { return ___m_ColorTweenRunner_23; }
	inline TweenRunner_1_t56CEB168ADE3739A1BDDBF258FDC759DF8927172 ** get_address_of_m_ColorTweenRunner_23() { return &___m_ColorTweenRunner_23; }
	inline void set_m_ColorTweenRunner_23(TweenRunner_1_t56CEB168ADE3739A1BDDBF258FDC759DF8927172 * value)
	{
		___m_ColorTweenRunner_23 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ColorTweenRunner_23), (void*)value);
	}

	inline static int32_t get_offset_of_U3CuseLegacyMeshGenerationU3Ek__BackingField_24() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8, ___U3CuseLegacyMeshGenerationU3Ek__BackingField_24)); }
	inline bool get_U3CuseLegacyMeshGenerationU3Ek__BackingField_24() const { return ___U3CuseLegacyMeshGenerationU3Ek__BackingField_24; }
	inline bool* get_address_of_U3CuseLegacyMeshGenerationU3Ek__BackingField_24() { return &___U3CuseLegacyMeshGenerationU3Ek__BackingField_24; }
	inline void set_U3CuseLegacyMeshGenerationU3Ek__BackingField_24(bool value)
	{
		___U3CuseLegacyMeshGenerationU3Ek__BackingField_24 = value;
	}
};

struct Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8_StaticFields
{
public:
	// UnityEngine.Material UnityEngine.UI.Graphic::s_DefaultUI
	Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * ___s_DefaultUI_4;
	// UnityEngine.Texture2D UnityEngine.UI.Graphic::s_WhiteTexture
	Texture2D_tBBF96AC337723E2EF156DF17E09D4379FD05DE1C * ___s_WhiteTexture_5;
	// UnityEngine.Mesh UnityEngine.UI.Graphic::s_Mesh
	Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * ___s_Mesh_19;
	// UnityEngine.UI.VertexHelper UnityEngine.UI.Graphic::s_VertexHelper
	VertexHelper_t27373EA2CF0F5810EC8CF873D0A6D6C0B23DAC3F * ___s_VertexHelper_20;

public:
	inline static int32_t get_offset_of_s_DefaultUI_4() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8_StaticFields, ___s_DefaultUI_4)); }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * get_s_DefaultUI_4() const { return ___s_DefaultUI_4; }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 ** get_address_of_s_DefaultUI_4() { return &___s_DefaultUI_4; }
	inline void set_s_DefaultUI_4(Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * value)
	{
		___s_DefaultUI_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_DefaultUI_4), (void*)value);
	}

	inline static int32_t get_offset_of_s_WhiteTexture_5() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8_StaticFields, ___s_WhiteTexture_5)); }
	inline Texture2D_tBBF96AC337723E2EF156DF17E09D4379FD05DE1C * get_s_WhiteTexture_5() const { return ___s_WhiteTexture_5; }
	inline Texture2D_tBBF96AC337723E2EF156DF17E09D4379FD05DE1C ** get_address_of_s_WhiteTexture_5() { return &___s_WhiteTexture_5; }
	inline void set_s_WhiteTexture_5(Texture2D_tBBF96AC337723E2EF156DF17E09D4379FD05DE1C * value)
	{
		___s_WhiteTexture_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_WhiteTexture_5), (void*)value);
	}

	inline static int32_t get_offset_of_s_Mesh_19() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8_StaticFields, ___s_Mesh_19)); }
	inline Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * get_s_Mesh_19() const { return ___s_Mesh_19; }
	inline Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C ** get_address_of_s_Mesh_19() { return &___s_Mesh_19; }
	inline void set_s_Mesh_19(Mesh_t6106B8D8E4C691321581AB0445552EC78B947B8C * value)
	{
		___s_Mesh_19 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_Mesh_19), (void*)value);
	}

	inline static int32_t get_offset_of_s_VertexHelper_20() { return static_cast<int32_t>(offsetof(Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8_StaticFields, ___s_VertexHelper_20)); }
	inline VertexHelper_t27373EA2CF0F5810EC8CF873D0A6D6C0B23DAC3F * get_s_VertexHelper_20() const { return ___s_VertexHelper_20; }
	inline VertexHelper_t27373EA2CF0F5810EC8CF873D0A6D6C0B23DAC3F ** get_address_of_s_VertexHelper_20() { return &___s_VertexHelper_20; }
	inline void set_s_VertexHelper_20(VertexHelper_t27373EA2CF0F5810EC8CF873D0A6D6C0B23DAC3F * value)
	{
		___s_VertexHelper_20 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_VertexHelper_20), (void*)value);
	}
};


// UnityEngine.UI.MaskableGraphic
struct  MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F  : public Graphic_tBA2C3EF11D3DAEBB57F6879AB0BB4F8BD40D00D8
{
public:
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_ShouldRecalculateStencil
	bool ___m_ShouldRecalculateStencil_25;
	// UnityEngine.Material UnityEngine.UI.MaskableGraphic::m_MaskMaterial
	Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * ___m_MaskMaterial_26;
	// UnityEngine.UI.RectMask2D UnityEngine.UI.MaskableGraphic::m_ParentMask
	RectMask2D_tF2CF19F2A4FE2D2FFC7E6F7809374757CA2F377B * ___m_ParentMask_27;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_Maskable
	bool ___m_Maskable_28;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_IsMaskingGraphic
	bool ___m_IsMaskingGraphic_29;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_IncludeForMasking
	bool ___m_IncludeForMasking_30;
	// UnityEngine.UI.MaskableGraphic_CullStateChangedEvent UnityEngine.UI.MaskableGraphic::m_OnCullStateChanged
	CullStateChangedEvent_t6BC3E87DBC04B585798460D55F56B86C23B62FE4 * ___m_OnCullStateChanged_31;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_ShouldRecalculate
	bool ___m_ShouldRecalculate_32;
	// System.Int32 UnityEngine.UI.MaskableGraphic::m_StencilValue
	int32_t ___m_StencilValue_33;
	// UnityEngine.Vector3[] UnityEngine.UI.MaskableGraphic::m_Corners
	Vector3U5BU5D_tB9EC3346CC4A0EA5447D968E84A9AC1F6F372C28* ___m_Corners_34;

public:
	inline static int32_t get_offset_of_m_ShouldRecalculateStencil_25() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_ShouldRecalculateStencil_25)); }
	inline bool get_m_ShouldRecalculateStencil_25() const { return ___m_ShouldRecalculateStencil_25; }
	inline bool* get_address_of_m_ShouldRecalculateStencil_25() { return &___m_ShouldRecalculateStencil_25; }
	inline void set_m_ShouldRecalculateStencil_25(bool value)
	{
		___m_ShouldRecalculateStencil_25 = value;
	}

	inline static int32_t get_offset_of_m_MaskMaterial_26() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_MaskMaterial_26)); }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * get_m_MaskMaterial_26() const { return ___m_MaskMaterial_26; }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 ** get_address_of_m_MaskMaterial_26() { return &___m_MaskMaterial_26; }
	inline void set_m_MaskMaterial_26(Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * value)
	{
		___m_MaskMaterial_26 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_MaskMaterial_26), (void*)value);
	}

	inline static int32_t get_offset_of_m_ParentMask_27() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_ParentMask_27)); }
	inline RectMask2D_tF2CF19F2A4FE2D2FFC7E6F7809374757CA2F377B * get_m_ParentMask_27() const { return ___m_ParentMask_27; }
	inline RectMask2D_tF2CF19F2A4FE2D2FFC7E6F7809374757CA2F377B ** get_address_of_m_ParentMask_27() { return &___m_ParentMask_27; }
	inline void set_m_ParentMask_27(RectMask2D_tF2CF19F2A4FE2D2FFC7E6F7809374757CA2F377B * value)
	{
		___m_ParentMask_27 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ParentMask_27), (void*)value);
	}

	inline static int32_t get_offset_of_m_Maskable_28() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_Maskable_28)); }
	inline bool get_m_Maskable_28() const { return ___m_Maskable_28; }
	inline bool* get_address_of_m_Maskable_28() { return &___m_Maskable_28; }
	inline void set_m_Maskable_28(bool value)
	{
		___m_Maskable_28 = value;
	}

	inline static int32_t get_offset_of_m_IsMaskingGraphic_29() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_IsMaskingGraphic_29)); }
	inline bool get_m_IsMaskingGraphic_29() const { return ___m_IsMaskingGraphic_29; }
	inline bool* get_address_of_m_IsMaskingGraphic_29() { return &___m_IsMaskingGraphic_29; }
	inline void set_m_IsMaskingGraphic_29(bool value)
	{
		___m_IsMaskingGraphic_29 = value;
	}

	inline static int32_t get_offset_of_m_IncludeForMasking_30() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_IncludeForMasking_30)); }
	inline bool get_m_IncludeForMasking_30() const { return ___m_IncludeForMasking_30; }
	inline bool* get_address_of_m_IncludeForMasking_30() { return &___m_IncludeForMasking_30; }
	inline void set_m_IncludeForMasking_30(bool value)
	{
		___m_IncludeForMasking_30 = value;
	}

	inline static int32_t get_offset_of_m_OnCullStateChanged_31() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_OnCullStateChanged_31)); }
	inline CullStateChangedEvent_t6BC3E87DBC04B585798460D55F56B86C23B62FE4 * get_m_OnCullStateChanged_31() const { return ___m_OnCullStateChanged_31; }
	inline CullStateChangedEvent_t6BC3E87DBC04B585798460D55F56B86C23B62FE4 ** get_address_of_m_OnCullStateChanged_31() { return &___m_OnCullStateChanged_31; }
	inline void set_m_OnCullStateChanged_31(CullStateChangedEvent_t6BC3E87DBC04B585798460D55F56B86C23B62FE4 * value)
	{
		___m_OnCullStateChanged_31 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnCullStateChanged_31), (void*)value);
	}

	inline static int32_t get_offset_of_m_ShouldRecalculate_32() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_ShouldRecalculate_32)); }
	inline bool get_m_ShouldRecalculate_32() const { return ___m_ShouldRecalculate_32; }
	inline bool* get_address_of_m_ShouldRecalculate_32() { return &___m_ShouldRecalculate_32; }
	inline void set_m_ShouldRecalculate_32(bool value)
	{
		___m_ShouldRecalculate_32 = value;
	}

	inline static int32_t get_offset_of_m_StencilValue_33() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_StencilValue_33)); }
	inline int32_t get_m_StencilValue_33() const { return ___m_StencilValue_33; }
	inline int32_t* get_address_of_m_StencilValue_33() { return &___m_StencilValue_33; }
	inline void set_m_StencilValue_33(int32_t value)
	{
		___m_StencilValue_33 = value;
	}

	inline static int32_t get_offset_of_m_Corners_34() { return static_cast<int32_t>(offsetof(MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F, ___m_Corners_34)); }
	inline Vector3U5BU5D_tB9EC3346CC4A0EA5447D968E84A9AC1F6F372C28* get_m_Corners_34() const { return ___m_Corners_34; }
	inline Vector3U5BU5D_tB9EC3346CC4A0EA5447D968E84A9AC1F6F372C28** get_address_of_m_Corners_34() { return &___m_Corners_34; }
	inline void set_m_Corners_34(Vector3U5BU5D_tB9EC3346CC4A0EA5447D968E84A9AC1F6F372C28* value)
	{
		___m_Corners_34 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Corners_34), (void*)value);
	}
};


// UnityEngine.UI.Text
struct  Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030  : public MaskableGraphic_tDA46A5925C6A2101217C9F52C855B5C1A36A7A0F
{
public:
	// UnityEngine.UI.FontData UnityEngine.UI.Text::m_FontData
	FontData_t29F4568F4FB8C463AAFE6DD21FA7A812B4FF1494 * ___m_FontData_35;
	// System.String UnityEngine.UI.Text::m_Text
	String_t* ___m_Text_36;
	// UnityEngine.TextGenerator UnityEngine.UI.Text::m_TextCache
	TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * ___m_TextCache_37;
	// UnityEngine.TextGenerator UnityEngine.UI.Text::m_TextCacheForLayout
	TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * ___m_TextCacheForLayout_38;
	// System.Boolean UnityEngine.UI.Text::m_DisableFontTextureRebuiltCallback
	bool ___m_DisableFontTextureRebuiltCallback_40;
	// UnityEngine.UIVertex[] UnityEngine.UI.Text::m_TempVerts
	UIVertexU5BU5D_tB560F9F9269864891FCE1677971F603A08AA857A* ___m_TempVerts_41;

public:
	inline static int32_t get_offset_of_m_FontData_35() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_FontData_35)); }
	inline FontData_t29F4568F4FB8C463AAFE6DD21FA7A812B4FF1494 * get_m_FontData_35() const { return ___m_FontData_35; }
	inline FontData_t29F4568F4FB8C463AAFE6DD21FA7A812B4FF1494 ** get_address_of_m_FontData_35() { return &___m_FontData_35; }
	inline void set_m_FontData_35(FontData_t29F4568F4FB8C463AAFE6DD21FA7A812B4FF1494 * value)
	{
		___m_FontData_35 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_FontData_35), (void*)value);
	}

	inline static int32_t get_offset_of_m_Text_36() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_Text_36)); }
	inline String_t* get_m_Text_36() const { return ___m_Text_36; }
	inline String_t** get_address_of_m_Text_36() { return &___m_Text_36; }
	inline void set_m_Text_36(String_t* value)
	{
		___m_Text_36 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Text_36), (void*)value);
	}

	inline static int32_t get_offset_of_m_TextCache_37() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_TextCache_37)); }
	inline TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * get_m_TextCache_37() const { return ___m_TextCache_37; }
	inline TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 ** get_address_of_m_TextCache_37() { return &___m_TextCache_37; }
	inline void set_m_TextCache_37(TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * value)
	{
		___m_TextCache_37 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TextCache_37), (void*)value);
	}

	inline static int32_t get_offset_of_m_TextCacheForLayout_38() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_TextCacheForLayout_38)); }
	inline TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * get_m_TextCacheForLayout_38() const { return ___m_TextCacheForLayout_38; }
	inline TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 ** get_address_of_m_TextCacheForLayout_38() { return &___m_TextCacheForLayout_38; }
	inline void set_m_TextCacheForLayout_38(TextGenerator_tD455BE18A64C7DDF854F6DB3CCEBF705121C58A8 * value)
	{
		___m_TextCacheForLayout_38 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TextCacheForLayout_38), (void*)value);
	}

	inline static int32_t get_offset_of_m_DisableFontTextureRebuiltCallback_40() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_DisableFontTextureRebuiltCallback_40)); }
	inline bool get_m_DisableFontTextureRebuiltCallback_40() const { return ___m_DisableFontTextureRebuiltCallback_40; }
	inline bool* get_address_of_m_DisableFontTextureRebuiltCallback_40() { return &___m_DisableFontTextureRebuiltCallback_40; }
	inline void set_m_DisableFontTextureRebuiltCallback_40(bool value)
	{
		___m_DisableFontTextureRebuiltCallback_40 = value;
	}

	inline static int32_t get_offset_of_m_TempVerts_41() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030, ___m_TempVerts_41)); }
	inline UIVertexU5BU5D_tB560F9F9269864891FCE1677971F603A08AA857A* get_m_TempVerts_41() const { return ___m_TempVerts_41; }
	inline UIVertexU5BU5D_tB560F9F9269864891FCE1677971F603A08AA857A** get_address_of_m_TempVerts_41() { return &___m_TempVerts_41; }
	inline void set_m_TempVerts_41(UIVertexU5BU5D_tB560F9F9269864891FCE1677971F603A08AA857A* value)
	{
		___m_TempVerts_41 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TempVerts_41), (void*)value);
	}
};

struct Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030_StaticFields
{
public:
	// UnityEngine.Material UnityEngine.UI.Text::s_DefaultText
	Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * ___s_DefaultText_39;

public:
	inline static int32_t get_offset_of_s_DefaultText_39() { return static_cast<int32_t>(offsetof(Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030_StaticFields, ___s_DefaultText_39)); }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * get_s_DefaultText_39() const { return ___s_DefaultText_39; }
	inline Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 ** get_address_of_s_DefaultText_39() { return &___s_DefaultText_39; }
	inline void set_s_DefaultText_39(Material_tF7DB3BF0C24DEC2FE0CB51E5DF5053D5223C8598 * value)
	{
		___s_DefaultText_39 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_DefaultText_39), (void*)value);
	}
};

#ifdef __clang__
#pragma clang diagnostic pop
#endif
// UnityEngine.Rigidbody2D[]
struct Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * m_Items[1];

public:
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE ** GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE ** GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * value)
	{
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
};
// System.Delegate[]
struct DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) Delegate_t * m_Items[1];

public:
	inline Delegate_t * GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline Delegate_t ** GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, Delegate_t * value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
	inline Delegate_t * GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline Delegate_t ** GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, Delegate_t * value)
	{
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
};
// UnityEngine.RaycastHit2D[]
struct RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  m_Items[1];

public:
	inline RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE * GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
	}
	inline RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE * GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  value)
	{
		m_Items[index] = value;
	}
};
// UnityEngine.Vector2[]
struct Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  m_Items[1];

public:
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
	}
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D * GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  value)
	{
		m_Items[index] = value;
	}
};


// !!0 UnityEngine.Component::GetComponent<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method);
// !!0[] UnityEngine.Component::GetComponentsInChildren<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR ObjectU5BU5D_t3C9242B5C88A48B2A5BD9FDA6CD0024E792AF08A* Component_GetComponentsInChildren_TisRuntimeObject_m6D4C38C330FCFD3C323B34031A7E877A5E2D453A_gshared (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method);
// System.Void System.Action`1<System.Single>::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D_gshared (Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// !!0 UnityEngine.Resources::Load<System.Object>(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Resources_Load_TisRuntimeObject_m312D167000593C478994C1F4C93930C5DAED66D3_gshared (String_t* ___path0, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<System.Object>(!!0,UnityEngine.Vector3,UnityEngine.Quaternion,UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Object_Instantiate_TisRuntimeObject_mDDC28234680BE7088AC6F12DC1C7617E26360C85_gshared (RuntimeObject * ___original0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___position1, Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  ___rotation2, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___parent3, const RuntimeMethod* method);
// System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> System.Collections.Generic.Dictionary`2<System.Object,System.Object>::get_Keys()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR KeyCollection_t77A05A3F3F44B09228364DBF2C4AD36B5A36EDAF * Dictionary_2_get_Keys_mC68A9CB9D815F0987939356600F56C6AE661C377_gshared (Dictionary_2_t32F25F093828AA9F93CB11C2A2B4648FD62A09BA * __this, const RuntimeMethod* method);
// System.Boolean System.Linq.Enumerable::Contains<System.Object>(System.Collections.Generic.IEnumerable`1<!!0>,!!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Enumerable_Contains_TisRuntimeObject_mCDCB3E2AF0BB28A9FDC9FC4D5651C0612C289CDB_gshared (RuntimeObject* ___source0, RuntimeObject * ___value1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.Object,System.Object>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Dictionary_2__ctor_m2C7E51568033239B506E15E7804A0B8658246498_gshared (Dictionary_2_t32F25F093828AA9F93CB11C2A2B4648FD62A09BA * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.Object,System.Object>::set_Item(!0,!1)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Dictionary_2_set_Item_m466D001F105E25DEB5C9BCB17837EE92A27FDE93_gshared (Dictionary_2_t32F25F093828AA9F93CB11C2A2B4648FD62A09BA * __this, RuntimeObject * ___key0, RuntimeObject * ___value1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Add(!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_gshared (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___item0, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Item(System.Int32)
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_gshared_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, int32_t ___index0, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Count()
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_gshared_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37_gshared (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Insert(System.Int32,!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565_gshared (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, int32_t ___index0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___item1, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<System.Object>(!!0,UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Object_Instantiate_TisRuntimeObject_m765EEDB3D86CE4EADC667B84C18E793D14144E1D_gshared (RuntimeObject * ___original0, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___parent1, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<System.Object>::get_Count()
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m507C9149FF7F83AAC72C29091E745D557DA47D22_gshared_inline (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::Add(!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Add_m6930161974C7504C80F52EC379EF012387D43138_gshared (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, RuntimeObject * ___item0, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<System.Object>::GetEnumerator()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD  List_1_GetEnumerator_m52CC760E475D226A2B75048D70C4E22692F9F68D_gshared (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1/Enumerator<System.Object>::get_Current()
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR RuntimeObject * Enumerator_get_Current_mD7829C7E8CFBEDD463B15A951CDE9B90A12CC55C_gshared_inline (Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD * __this, const RuntimeMethod* method);
// System.Boolean System.Collections.Generic.List`1/Enumerator<System.Object>::MoveNext()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Enumerator_MoveNext_m38B1099DDAD7EEDE2F4CDAB11C095AC784AC2E34_gshared (Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1/Enumerator<System.Object>::Dispose()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Enumerator_Dispose_m94D0DAE031619503CDA6E53C5C3CC78AF3139472_gshared (Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::Clear()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Clear_mC5CFC6C9F3007FC24FE020198265D4B5B0659FFC_gshared (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1__ctor_mC832F1AC0F814BAEB19175F5D7972A7507508BC3_gshared (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, const RuntimeMethod* method);

// UnityEngine.Quaternion UnityEngine.Transform::get_rotation()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  Transform_get_rotation_m3AB90A67403249AECCA5E02BC70FCE8C90FE9FB9 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, const RuntimeMethod* method);
// System.Void BaseLevelManager::StartCountdown(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975 (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, bool ___reset0, const RuntimeMethod* method);
// System.Void BaseLevelManager::CancelCountdown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method);
// System.Void BaseLevelManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager__ctor_m43A97BCD3CB092B3253EFBFB887AA5A81AB46FFA (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method);
// System.Void GameManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Complete_m0EF5FB8EFB0D013E4CB1FC8AF3EFE6701ECD2DCB (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<LineManager>()
inline LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// System.Void UnityEngine.Behaviour::set_enabled(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Behaviour_set_enabled_m9755D3B17D7022D23D1E4C618BD9A6B66A5ADC6B (Behaviour_tBDC7E9C3C898AD8348891B82D3E345801D920CA8 * __this, bool ___value0, const RuntimeMethod* method);
// !!0[] UnityEngine.Component::GetComponentsInChildren<UnityEngine.Rigidbody2D>()
inline Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* Component_GetComponentsInChildren_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mCFADCDBC41F6871F37C0A00A2B52DF2E47AA8616 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponentsInChildren_TisRuntimeObject_m6D4C38C330FCFD3C323B34031A7E877A5E2D453A_gshared)(__this, method);
}
// System.Void UnityEngine.Rigidbody2D::Sleep()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Rigidbody2D_Sleep_m79A8750BA2160738B63771EBDA27F63272B349F3 (Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * __this, const RuntimeMethod* method);
// System.Void System.Action::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action__ctor_m570E96B2A0C48BC1DC6788460316191F24572760 (Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Void CountdownTimeManager::StartTimer(System.Single,System.Action,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_StartTimer_m85CBD9FFF40EE2C4D8D42BC7C8342C4B9BFEA13D (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, float ___duration0, Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ___onComplete1, bool ___reset2, const RuntimeMethod* method);
// System.Void CountdownTimeManager::CancelTimer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_CancelTimer_mA2C02339925D54701DC210500D83D5CF869B13A6 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.MonoBehaviour::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97 (MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.Camera>()
inline Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * Component_GetComponent_TisCamera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_mB090F51A34716700C0F4F1B08F9330C6F503DB9E (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// System.Void CameraManager::SetCamera()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_SetCamera_mA14EAE08B72809E7543EB9C5D15FB200C38D9361 (CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085 * __this, const RuntimeMethod* method);
// System.Int32 UnityEngine.Screen::get_height()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Screen_get_height_mF5B64EBC4CDE0EAAA5713C1452ED2CE475F25150 (const RuntimeMethod* method);
// System.Int32 UnityEngine.Screen::get_width()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Screen_get_width_m8ECCEF7FF17395D1237BC0193D7A6640A3FEEAD3 (const RuntimeMethod* method);
// System.Void UnityEngine.Camera::set_orthographicSize(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Camera_set_orthographicSize_mF15F37A294A7AA2ADD9519728A495DFA0A836428 (Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * __this, float ___value0, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Component::get_transform()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method);
// System.Void ColliderListener/Callback::Invoke(UnityEngine.Transform,UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_mB82A85A87598BE8442C9185218BE721400741478 (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other1, const RuntimeMethod* method);
// System.Void CountdownTimeManager/<>c__DisplayClass4_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0__ctor_mE804F713C5BEEB58CF1DEF2937F9B9C4476DD868 (U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * __this, const RuntimeMethod* method);
// System.Void System.Action`1<System.Single>::.ctor(System.Object,System.IntPtr)
inline void Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D (Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	((  void (*) (Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB *, RuntimeObject *, intptr_t, const RuntimeMethod*))Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D_gshared)(__this, ___object0, ___method1, method);
}
// Timer Timer::Register(System.Single,System.Action,System.Action`1<System.Single>,System.Boolean,System.Boolean,UnityEngine.MonoBehaviour)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * Timer_Register_m9C013DBB00A71879C95C5786FE51E64400991B32 (float ___duration0, Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ___onComplete1, Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * ___onUpdate2, bool ___isLooped3, bool ___useRealTime4, MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 * ___autoDestroyOwner5, const RuntimeMethod* method);
// System.Void CountdownTimeManager::HideText()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method);
// System.Void Timer::Cancel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Timer_Cancel_mB479F60AEB0C943CA898276534159863859F66FC (Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Object::op_Equality(UnityEngine.Object,UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * ___x0, Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * ___y1, const RuntimeMethod* method);
// System.Void System.Object::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object__ctor_m925ECA5E85CA100E3FB86A4F9E15C120E9A184C0 (RuntimeObject * __this, const RuntimeMethod* method);
// System.Void System.Action::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action_Invoke_mC8D676E5DDF967EC5D23DD0E96FB52AA499817FD (Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * __this, const RuntimeMethod* method);
// System.String System.Int32::ToString()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* Int32_ToString_m1863896DE712BF97C031D55B12E1583F1982DC02 (int32_t* __this, const RuntimeMethod* method);
// System.Void CountdownTimeManager::SetText(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_SetText_mF8376BA1F69005DF8B056C0B1579FEE1502F3F66 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, String_t* ___text0, const RuntimeMethod* method);
// FlutterUnityPlugin.Message FlutterUnityPlugin.Messages::Receive(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * Messages_Receive_m5CD720592297E243F82A550092291F526173C73A (String_t* ___data0, const RuntimeMethod* method);
// LitJson.JsonData LitJson.JsonMapper::ToObject(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8 (String_t* ___json0, const RuntimeMethod* method);
// LitJson.JsonData LitJson.JsonData::get_Item(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE (JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * __this, String_t* ___prop_name0, const RuntimeMethod* method);
// System.String LitJson.JsonData::op_Explicit(LitJson.JsonData)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* JsonData_op_Explicit_m6A7A6B4CD7229618769D566A1FE27435C847DF09 (JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * ___data0, const RuntimeMethod* method);
// System.Void GameManager::_SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetLanguage_m75146E164179FE074961370A1C886837EA49F940 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___language0, const RuntimeMethod* method);
// System.Boolean LitJson.JsonData::op_Explicit(LitJson.JsonData)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool JsonData_op_Explicit_m926366E08E0A8CB0F53ED57E386806C53F0FF4E4 (JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * ___data0, const RuntimeMethod* method);
// System.Void GameManager::_StartLevel(System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, bool ___tipStatus1, const RuntimeMethod* method);
// System.Void GameManager/<>c__DisplayClass13_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0__ctor_m53D72BA391B5703993295486F5E439D9E6A81EA5 (U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * __this, const RuntimeMethod* method);
// UnityEngine.Camera UnityEngine.Camera::get_main()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * Camera_get_main_m9256A9F84F92D7ED73F3E6C4E2694030AD8B61FA (const RuntimeMethod* method);
// System.Single UnityEngine.Camera::get_orthographicSize()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Camera_get_orthographicSize_m700FCD8CF48BC59A0415A624328B4A627B88D958 (Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * __this, const RuntimeMethod* method);
// System.Single UnityEngine.Camera::get_aspect()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Camera_get_aspect_m2ADA7982754920C3B58B4DB664801D6F2416E0C6 (Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Vector3::.ctor(System.Single,System.Single,System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Vector3__ctor_m08F61F548AA5836D8789843ACB4A81E4963D2EE1 (Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * __this, float ___x0, float ___y1, float ___z2, const RuntimeMethod* method);
// UnityEngine.GameObject GameManager::GenerateLevel(System.String,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___offset1, const RuntimeMethod* method);
// System.Void GameManager::_SetTipStatus(UnityEngine.GameObject,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___obj0, String_t* ___levelId1, bool ___status2, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.GameObject::get_transform()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions> DG.Tweening.ShortcutExtensions::DOMoveX(UnityEngine.Transform,System.Single,System.Single,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B * ShortcutExtensions_DOMoveX_m1D432239D80D179D02F4958CBEC403C2EED224EF (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___target0, float ___endValue1, float ___duration2, bool ___snapping3, const RuntimeMethod* method);
// System.Void DG.Tweening.TweenCallback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TweenCallback__ctor_m55F59E9F7AA5CC1559E7CA16B1A98A6852F1E864 (TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Boolean UnityEngine.Object::op_Inequality(UnityEngine.Object,UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1 (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * ___x0, Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * ___y1, const RuntimeMethod* method);
// System.Void GameManager::_Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__Reset_m4A508A8BC1A273A9E5D5AD26D0C95441FEE97FA9 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::SetActive(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_SetActive_m25A39F6D9FB68C51F13313F9804E85ACC937BC04 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, bool ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.Object::Destroy(UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * ___obj0, const RuntimeMethod* method);
// System.String System.String::Concat(System.String,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE (String_t* ___str00, String_t* ___str11, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Transform::Find(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * Transform_Find_m673797B6329C2669A543904532ABA1680DA4EAD1 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, String_t* ___n0, const RuntimeMethod* method);
// UnityEngine.GameObject UnityEngine.Component::get_gameObject()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.GameObject::get_activeSelf()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool GameObject_get_activeSelf_mFE1834886CAE59884AC2BE707A3B821A1DB61F44 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// System.Void GameManager::_GenerateTip(UnityEngine.GameObject,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__GenerateTip_m8D3384B2A22EB34BC150EE39D09D3DDF651E2457 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___obj0, String_t* ___levelId1, const RuntimeMethod* method);
// !!0 UnityEngine.Resources::Load<UnityEngine.GameObject>(System.String)
inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6 (String_t* ___path0, const RuntimeMethod* method)
{
	return ((  GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * (*) (String_t*, const RuntimeMethod*))Resources_Load_TisRuntimeObject_m312D167000593C478994C1F4C93930C5DAED66D3_gshared)(___path0, method);
}
// System.Void GameManager::SendErrorMessage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___message0, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Transform::get_position()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Transform_get_position_mF54C3A064F7C8E24F1C56EE128728B2E4485E294 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, const RuntimeMethod* method);
// UnityEngine.Quaternion UnityEngine.Quaternion::get_identity()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  Quaternion_get_identity_m548B37D80F2DEE60E41D1F09BF6889B557BE1A64 (const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<UnityEngine.GameObject>(!!0,UnityEngine.Vector3,UnityEngine.Quaternion,UnityEngine.Transform)
inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___original0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___position1, Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  ___rotation2, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___parent3, const RuntimeMethod* method)
{
	return ((  GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 , Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357 , Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, const RuntimeMethod*))Object_Instantiate_TisRuntimeObject_mDDC28234680BE7088AC6F12DC1C7617E26360C85_gshared)(___original0, ___position1, ___rotation2, ___parent3, method);
}
// System.String UnityEngine.Object::get_name()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* Object_get_name_mA2D400141CB3C991C87A2556429781DE961A83CE (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Object::set_name(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object_set_name_m538711B144CDE30F929376BCF72D0DC8F85D0826 (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 * __this, String_t* ___value0, const RuntimeMethod* method);
// System.Boolean System.String::IsNullOrEmpty(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool String_IsNullOrEmpty_m06A85A206AC2106D1982826C5665B9BD35324229 (String_t* ___value0, const RuntimeMethod* method);
// System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>::get_Keys()
inline KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * Dictionary_2_get_Keys_m146B7958A978576A2A8E47C5AAF545741F3DE575 (Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * __this, const RuntimeMethod* method)
{
	return ((  KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * (*) (Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 *, const RuntimeMethod*))Dictionary_2_get_Keys_mC68A9CB9D815F0987939356600F56C6AE661C377_gshared)(__this, method);
}
// System.Boolean System.Linq.Enumerable::Contains<System.String>(System.Collections.Generic.IEnumerable`1<!!0>,!!0)
inline bool Enumerable_Contains_TisString_t_m5C8A6C5C6FEC3C6F86F083B239F83375A2D88E2A (RuntimeObject* ___source0, String_t* ___value1, const RuntimeMethod* method)
{
	return ((  bool (*) (RuntimeObject*, String_t*, const RuntimeMethod*))Enumerable_Contains_TisRuntimeObject_mCDCB3E2AF0BB28A9FDC9FC4D5651C0612C289CDB_gshared)(___source0, ___value1, method);
}
// System.Void Lean.Localization.LeanLocalization::set_CurrentLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LeanLocalization_set_CurrentLanguage_mFD620515A0234460EED9F5C52811E800DA069531 (String_t* ___value0, const RuntimeMethod* method);
// System.Void GameManager::DestroyLevel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method);
// System.Void GameManager::_UpdateLevelTitle()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method);
// System.String Lean.Localization.LeanLocalization::GetTranslationText(System.String,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* LeanLocalization_GetTranslationText_mA1124E06518CB40385CC61C506ED6A6CDF9388CA (String_t* ___name0, String_t* ___fallback1, bool ___replaceTokens2, const RuntimeMethod* method);
// System.Void UnityEngine.Debug::Log(System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Debug_Log_m4B7C70BAFD477C6BDB59C88A0934F0B018D03708 (RuntimeObject * ___message0, const RuntimeMethod* method);
// System.Void GameManager::SendLevelTitle(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendLevelTitle_m85622C8055726ABAEAA39F48A22667E6258E3E50 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___title0, const RuntimeMethod* method);
// System.Void GameManager::SendShow()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendShow_mB9BEBCAF9078063808444730CA4A5DC0B179B6AD (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::op_Addition(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector3_op_Addition_m929F9C17E5D11B94D50B4AFF1D730B70CB59B50E (Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___a0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___b1, const RuntimeMethod* method);
// System.Void GameManager::SendComplete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendComplete_m1E533740971A436787CC675189EB64EF1D18F676 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.Object>::.ctor()
inline void Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997 (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * __this, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *, const RuntimeMethod*))Dictionary_2__ctor_m2C7E51568033239B506E15E7804A0B8658246498_gshared)(__this, method);
}
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.Object>::set_Item(!0,!1)
inline void Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * __this, String_t* ___key0, RuntimeObject * ___value1, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *, String_t*, RuntimeObject *, const RuntimeMethod*))Dictionary_2_set_Item_m466D001F105E25DEB5C9BCB17837EE92A27FDE93_gshared)(__this, ___key0, ___value1, method);
}
// System.Void GameManager::Send(System.String,System.Collections.Generic.Dictionary`2<System.String,System.Object>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___type0, Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * ___data1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.String>::.ctor()
inline void Dictionary_2__ctor_m5B1C279E77422BB0B2C7B0374ECF89E3224AF62B (Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * __this, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC *, const RuntimeMethod*))Dictionary_2__ctor_m2C7E51568033239B506E15E7804A0B8658246498_gshared)(__this, method);
}
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.String>::set_Item(!0,!1)
inline void Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD (Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * __this, String_t* ___key0, String_t* ___value1, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC *, String_t*, String_t*, const RuntimeMethod*))Dictionary_2_set_Item_m466D001F105E25DEB5C9BCB17837EE92A27FDE93_gshared)(__this, ___key0, ___value1, method);
}
// System.String LitJson.JsonMapper::ToJson(System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* JsonMapper_ToJson_mD3F70D53B4D9C06F52FE0870118EC4D063A466D1 (RuntimeObject * ___obj0, const RuntimeMethod* method);
// System.Void FlutterUnityPlugin.Message::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Message__ctor_m7F7DA7B9681983AB8802CD16EDBDBE90BC815DFE (Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * __this, const RuntimeMethod* method);
// System.Void FlutterUnityPlugin.Messages::Send(FlutterUnityPlugin.Message)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Messages_Send_m7DCDD813D96ACBB7A504F4849C7BDFF612C63D5A (Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * ___message0, const RuntimeMethod* method);
// System.Void GameManager::_NextLevel(System.String,UnityEngine.GameObject)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__NextLevel_mCD065DA631B49BB4198CC2F80D0612C63CBFC738 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___levelObj1, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.LineRenderer>()
inline LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// !!0 UnityEngine.Component::GetComponent<UnityEngine.PolygonCollider2D>()
inline PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * Component_GetComponent_TisPolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81_mD54950223AD8BD8D30B89144A0774268FEBDDC80 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// !!0 UnityEngine.Component::GetComponent<UnityEngine.Rigidbody2D>()
inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * Component_GetComponent_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mBF198078E908267FB6DA59F6242FC8F36FC06625 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// UnityEngine.GameObject Line::GenerateCircleCollider(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, String_t* ___name0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_startWidth(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_startWidth_mD680DED793DDE30025DD85C9058E8AC2E5E50ED6 (LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * __this, float ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_endWidth(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_endWidth_mFB8DD50957A4A3767F571D47403298E2AE257A48 (LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * __this, float ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_positionCount(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_positionCount_mFE47D750AF310FE3073C3F7A46FF116354EDA49F (LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * __this, int32_t ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.Rigidbody2D::set_isKinematic(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Rigidbody2D_set_isKinematic_mA7711684E1E1E25FA7C1A1FF297B6E45DFD03BEE (Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * __this, bool ___value0, const RuntimeMethod* method);
// System.Int32 UnityEngine.GameObject::get_layer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t GameObject_get_layer_m0DE90D8A3D3AA80497A3A80FBEAC2D207C16B9C8 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// System.Int32 UnityEngine.LayerMask::NameToLayer(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t LayerMask_NameToLayer_m6491D9EA75F68B1F8AE15A9B4F193FFB9352B901 (String_t* ___layerName0, const RuntimeMethod* method);
// System.Void Line::SetLayerMask(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetLayerMask_mBEF3F35644F0BC559EB2145F44400AD3BD4D19B8 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, int32_t ___layer0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::set_layer(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_set_layer_mDAC8037FCFD0CE62DB66004C4342EA20CF604907 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, int32_t ___value0, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Transform::GetChild(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * Transform_GetChild_mC86B9B61E4EC086A571B09EA7A33FFBF50DF52D3 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, int32_t ___index0, const RuntimeMethod* method);
// System.Int32 UnityEngine.Transform::get_childCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Transform_get_childCount_m7665D779DCDB6B175FB52A254276CDF0C384A724 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Implicit(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Vector2_op_Implicit_mEA1F75961E3D368418BA8CEB9C40E55C25BA3C28 (Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___v0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Add(!0)
inline void List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___item0, const RuntimeMethod* method)
{
	((  void (*) (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D , const RuntimeMethod*))List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_gshared)(__this, ___item0, method);
}
// System.Int32 UnityEngine.LineRenderer::get_positionCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t LineRenderer_get_positionCount_m6F0FA64F25581FA7354268C990A32A444183FFF3 (LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::SetPosition(System.Int32,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_SetPosition_m34B4D85846C46404658B07BE930117A7A838F59B (LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * __this, int32_t ___index0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___position1, const RuntimeMethod* method);
// System.Void Line::SetCollision()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetCollision_m83C6B59E88F9EE117EC8BE3C047419B434F985DE (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method);
// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::GetColliderPath(System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * Line_GetColliderPath_m4AC53CC18B659439A79DB1967BACF32D2A7AA69D (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * ___pointList0, const RuntimeMethod* method);
// System.Void UnityEngine.PolygonCollider2D::SetPath(System.Int32,System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void PolygonCollider2D_SetPath_mB87FB90DC5194D4545DBB40DBD54059EC947E281 (PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * __this, int32_t ___index0, List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * ___points1, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Item(System.Int32)
inline Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, int32_t ___index0, const RuntimeMethod* method)
{
	return ((  Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  (*) (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *, int32_t, const RuntimeMethod*))List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_gshared_inline)(__this, ___index0, method);
}
// UnityEngine.Vector3 UnityEngine.Vector2::op_Implicit(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___v0, const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_position(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_position_mDA89E4893F14ECA5CBEEE7FB80A5BF7C1B8EA6DC (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___value0, const RuntimeMethod* method);
// UnityEngine.Vector2 Line::LastPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Count()
inline int32_t List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, const RuntimeMethod* method)
{
	return ((  int32_t (*) (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *, const RuntimeMethod*))List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_gshared_inline)(__this, method);
}
// UnityEngine.Vector2 UnityEngine.Vector2::get_zero()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Vector2_get_zero_mFE0C3213BB698130D6C5247AB4B887A59074D0A8 (const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::.ctor(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject__ctor_mBB454E679AD9CF0B84D3609A01E6A9753ACF4686 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, String_t* ___name0, const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_parent(UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_parent_m65B8E4660B2C554069C57A957D9E55FECA7AA73E (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___value0, const RuntimeMethod* method);
// System.String UnityEngine.GameObject::get_tag()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* GameObject_get_tag_mA9DC75D3D591B5E7D1ADAD14EA66CC4186580275 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::set_tag(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_set_tag_mEF09E323917FAA2CECA527F821111A92031C1138 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, String_t* ___value0, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<UnityEngine.CircleCollider2D>()
inline CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F * GameObject_AddComponent_TisCircleCollider2D_t862AED067B612149EF365A560B26406F6088641F_m69E167E0C52651A5EB35006294C40169B1CA81AE (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method)
{
	return ((  CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared)(__this, method);
}
// System.Void UnityEngine.CircleCollider2D::set_radius(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CircleCollider2D_set_radius_mC4F6C9D9583045A5117C269D7CF4E9E8D85D1A19 (CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F * __this, float ___value0, const RuntimeMethod* method);
// UnityEngine.PhysicsMaterial2D UnityEngine.Collider2D::get_sharedMaterial()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR PhysicsMaterial2D_t3FF87BB9D39D6B4E3C081016547FBF7EA6C46937 * Collider2D_get_sharedMaterial_m3ACC07DAF13F704AB415DE8CA29DD135DDD16A97 (Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Collider2D::set_sharedMaterial(UnityEngine.PhysicsMaterial2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Collider2D_set_sharedMaterial_m87995DCC0B7F3742C383B18412FF3B581850F6C8 (Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * __this, PhysicsMaterial2D_t3FF87BB9D39D6B4E3C081016547FBF7EA6C46937 * ___value0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::.ctor()
inline void List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37 (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *, const RuntimeMethod*))List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37_gshared)(__this, method);
}
// UnityEngine.Vector2 UnityEngine.Vector2::op_Subtraction(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Vector2_op_Subtraction_m2B347E4311EDBBBF27573E34899D2492E6B063C0 (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___a0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___b1, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_forward()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector3_get_forward_m3E2E192B3302130098738C308FA1EE1439449D0D (const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::Cross(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector3_Cross_m3E9DBC445228FDB850BDBB4B01D6F61AC0111887 (Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___lhs0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___rhs1, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_normalized()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector3_get_normalized_mE20796F1D2D36244FACD4D14DADB245BE579849B (Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 * __this, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Multiply(System.Single,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Vector2_op_Multiply_m2E30A54E315810911DFC2E25C700757A68AC1F38 (float ___d0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___a1, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Addition(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Vector2_op_Addition_m81A4D928B8E399DA3A4E3ACD8937EDFDCB014682 (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___a0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___b1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Insert(System.Int32,!0)
inline void List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565 (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, int32_t ___index0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___item1, const RuntimeMethod* method)
{
	((  void (*) (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *, int32_t, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D , const RuntimeMethod*))List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565_gshared)(__this, ___index0, ___item1, method);
}
// UnityEngine.Vector3 UnityEngine.Input::get_mousePosition()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Input_get_mousePosition_m1F6706785983B41FE8D5CBB81B5F15F68EBD9A53 (const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Camera::ScreenToWorldPoint(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Camera_ScreenToWorldPoint_m179BB999DC97A251D0892B39C98F3FACDF0617C5 (Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___position0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject__ctor_mA4DFA8F4471418C248E95B55070665EF344B4B2D (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_zero()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  Vector3_get_zero_m3CDDCAE94581DF3BB16C4B40A100E28E9C6649C2 (const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_localPosition(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_localPosition_m275F5550DD939F83AFEB5E8D681131172E2E1728 (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___value0, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButtonDown(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButtonDown_m5AD76E22AA839706219AD86A4E0BE5276AF8E28A (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButton(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButton_m43C68DE93C7D990E875BA53C4DEC9CA6230C8B79 (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchMove()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchMove_m3A05A568B3479394622A1D032DBAEC722DA2ABEA (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButtonUp(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButtonUp_m4899272EB31D43EC4A3A1A115843CD3D9AA2C4EC (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchUp()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchUp_mE2886F878171AC21E1D546AF7A8CA6759F34DEBC (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 LineManager::get_TouchPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  LineManager_get_TouchPoint_mCFB0BC459960F200C885F524E8447EA55018FBCD (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// System.Boolean LineManager::IsValidDown(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidDown_m431F343150CCC7F5E4BFDD093786C70AF81B77CA (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___point0, const RuntimeMethod* method);
// System.Void LineManager/OnTouchDown::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_Invoke_mB2D2F39CA02029194E55CD272D8CEBB1131D2A3A (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, const RuntimeMethod* method);
// System.Void LineManager::GenerateLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateLine_mB0413120B5BAA84080A02FFBA443125CF9D0F69F (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// System.Void Line::AddPosition(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___point0, const RuntimeMethod* method);
// System.Boolean LineManager::IsValidMove(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidMove_mFA816EED111A03F8A13C305B1B250D12AA58BAA3 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___point0, const RuntimeMethod* method);
// System.Void Line::ActiveRigidbody()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_ActiveRigidbody_mD52C4342EC38C6765F29129ECCC7909AB14E6DB3 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method);
// System.Void LineManager::DestroyTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// UnityEngine.RaycastHit2D[] UnityEngine.Physics2D::CircleCastAll(UnityEngine.Vector2,System.Single,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* Physics2D_CircleCastAll_mC3A1F75A45DDC31C156E9763A07272EF0B9CBA35 (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___origin0, float ___radius1, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___direction2, const RuntimeMethod* method);
// System.Boolean LineManager::IsTouch(UnityEngine.RaycastHit2D[])
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* ___hits0, const RuntimeMethod* method);
// System.Single UnityEngine.Vector2::Distance(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Vector2_Distance_mB07492BC42EC582754AD11554BE5B7F8D0E93CF4 (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___a0, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___b1, const RuntimeMethod* method);
// UnityEngine.RaycastHit2D[] UnityEngine.Physics2D::CircleCastAll(UnityEngine.Vector2,System.Single,UnityEngine.Vector2,System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* Physics2D_CircleCastAll_m92E2A48D7013B35724B60DD40FEAB5D7D54BFB5F (Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___origin0, float ___radius1, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___direction2, float ___distance3, const RuntimeMethod* method);
// System.Void LineManager::GenerateTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateTempLine_mFFF74D45ACD93158FFD85526F9861293AF08B629 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method);
// System.Void TempLine::UpdatePoints(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_UpdatePoints_mE251EAA2FF32661703EA249809D4EDEBC3B7C24C (TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___startPoint0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___endPoint1, const RuntimeMethod* method);
// UnityEngine.Collider2D UnityEngine.RaycastHit2D::get_collider()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * RaycastHit2D_get_collider_m6A7EC53B2E179C2EFF4F29018A132B2979CBE976 (RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<UnityEngine.GameObject>(!!0,UnityEngine.Transform)
inline GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___original0, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___parent1, const RuntimeMethod* method)
{
	return ((  GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, const RuntimeMethod*))Object_Instantiate_TisRuntimeObject_m765EEDB3D86CE4EADC667B84C18E793D14144E1D_gshared)(___original0, ___parent1, method);
}
// System.Int32 System.Collections.Generic.List`1<Line>::get_Count()
inline int32_t List_1_get_Count_mBE6020F6F0B778D7906FE47BF6F95406E704BA30_inline (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * __this, const RuntimeMethod* method)
{
	return ((  int32_t (*) (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *, const RuntimeMethod*))List_1_get_Count_m507C9149FF7F83AAC72C29091E745D557DA47D22_gshared_inline)(__this, method);
}
// System.String System.String::Format(System.String,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* String_Format_m0ACDD8B34764E4040AED0B3EEB753567E4576BFA (String_t* ___format0, RuntimeObject * ___arg01, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<Line>()
inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * GameObject_AddComponent_TisLine_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198_m8AA76D993C20C7FE17A98F6E6B995BD696840C66 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method)
{
	return ((  Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared)(__this, method);
}
// System.Void Line::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_Init_m498C9592AFF21841ECBDA5564944694422E1723A (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, float ___strokeWidth0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<Line>::Add(!0)
inline void List_1_Add_m82A87A5877505B05F22DC9DDB9CF584E466F9709 (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * __this, Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * ___item0, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *, Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 *, const RuntimeMethod*))List_1_Add_m6930161974C7504C80F52EC379EF012387D43138_gshared)(__this, ___item0, method);
}
// !!0 UnityEngine.GameObject::AddComponent<TempLine>()
inline TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * GameObject_AddComponent_TisTempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF_m6EA48791335DA35341CBF20D68FB8D1FAFCF1DD5 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method)
{
	return ((  TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared)(__this, method);
}
// System.Void TempLine::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_Init_m279F9BE21944F7EAB783AB7239D13D96E2A8EA27 (TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * __this, float ___strokeWidth0, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<Line>::GetEnumerator()
inline Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0  List_1_GetEnumerator_m93E5980CDE9630427E9F7EEB85448F56467A8EEA (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0  (*) (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *, const RuntimeMethod*))List_1_GetEnumerator_m52CC760E475D226A2B75048D70C4E22692F9F68D_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<Line>::get_Current()
inline Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * Enumerator_get_Current_m6601F0A04CB3C974464E6DF16CB74290B25BE3B3_inline (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 * __this, const RuntimeMethod* method)
{
	return ((  Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * (*) (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *, const RuntimeMethod*))Enumerator_get_Current_mD7829C7E8CFBEDD463B15A951CDE9B90A12CC55C_gshared_inline)(__this, method);
}
// System.Boolean System.Collections.Generic.List`1/Enumerator<Line>::MoveNext()
inline bool Enumerator_MoveNext_m072EBC7A144A13C145931CC19EDA365861C2B438 (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *, const RuntimeMethod*))Enumerator_MoveNext_m38B1099DDAD7EEDE2F4CDAB11C095AC784AC2E34_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<Line>::Dispose()
inline void Enumerator_Dispose_m22A1555FDB0F6457FF0EA387EA184AF57C6E1B2A (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *, const RuntimeMethod*))Enumerator_Dispose_m94D0DAE031619503CDA6E53C5C3CC78AF3139472_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1<Line>::Clear()
inline void List_1_Clear_mAB0960ECBD8A45522BA5B436791FC8E512FA167A (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *, const RuntimeMethod*))List_1_Clear_mC5CFC6C9F3007FC24FE020198265D4B5B0659FFC_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1<Line>::.ctor()
inline void List_1__ctor_mEEF96FD367326C87DECD82025A8443C98361ECA6 (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *, const RuntimeMethod*))List_1__ctor_mC832F1AC0F814BAEB19175F5D7972A7507508BC3_gshared)(__this, method);
}
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<UnityEngine.Collider2D>::GetEnumerator()
inline Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB (List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  (*) (List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC *, const RuntimeMethod*))List_1_GetEnumerator_m52CC760E475D226A2B75048D70C4E22692F9F68D_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::get_Current()
inline Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_inline (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E * __this, const RuntimeMethod* method)
{
	return ((  Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * (*) (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *, const RuntimeMethod*))Enumerator_get_Current_mD7829C7E8CFBEDD463B15A951CDE9B90A12CC55C_gshared_inline)(__this, method);
}
// !!0 UnityEngine.GameObject::AddComponent<ColliderListener>()
inline ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * GameObject_AddComponent_TisColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8_mD33B2B8523C6803347151B7674459B8DD5C0CD13 (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method)
{
	return ((  ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared)(__this, method);
}
// System.Void ColliderListener/Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_m7022739B050251443646C0CED16B19CCC73EE6D6 (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Boolean System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::MoveNext()
inline bool Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734 (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *, const RuntimeMethod*))Enumerator_MoveNext_m38B1099DDAD7EEDE2F4CDAB11C095AC784AC2E34_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::Dispose()
inline void Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187 (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *, const RuntimeMethod*))Enumerator_Dispose_m94D0DAE031619503CDA6E53C5C3CC78AF3139472_gshared)(__this, method);
}
// UnityEngine.Collider2D UnityEngine.Collision2D::get_collider()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * Collision2D_get_collider_m8767ED466970D214201582C37D90F2CD4BEFD6D2 (Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Component::CompareTag(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Component_CompareTag_mD074608D7FEC96A53C57A456BA613EE01C31D4B7 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, String_t* ___tag0, const RuntimeMethod* method);
// System.Void BaseLevelManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.SpriteRenderer>()
inline SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * Component_GetComponent_TisSpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F_mCC209A7A6A8D6878F0CB813ED5722A59C2262693 (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 * __this, const RuntimeMethod* method)
{
	return ((  SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * (*) (Component_t05064EF382ABCAF4B8C94F8A350EA85184C26621 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m129DEF8A66683189ED44B21496135824743EF617_gshared)(__this, method);
}
// System.Void UnityEngine.Renderer::set_enabled(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Renderer_set_enabled_m0933766657F2685BAAE3340B0A984C0E63925303 (Renderer_t0556D67DD582620D1F495627EDE30D03284151F4 * __this, bool ___value0, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<TriggerListener>()
inline TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * GameObject_AddComponent_TisTriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF_mCFDFB4D4A992CD2EDF8903B2567E3B2DC830FC4B (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * __this, const RuntimeMethod* method)
{
	return ((  TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * (*) (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mCB8164FB05F8DCF99E098ADC5E13E96FEF6FC4E9_gshared)(__this, method);
}
// System.Void TriggerListener/Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_mA1C7B0E8D647217A94E4F6D679C5AC51CADAD8B1 (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Void TagTriggerBox::CheckCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_CheckCount_m97D76A0692D80727F72F7A088BBC82F74AA49C0C (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method);
// System.Boolean TagTriggerBox::Check()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool TagTriggerBox_Check_m64CD2BEAB6F71A46A109D460D859D49BDF039430 (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>::GetEnumerator()
inline Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457 (List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  (*) (List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D *, const RuntimeMethod*))List_1_GetEnumerator_m52CC760E475D226A2B75048D70C4E22692F9F68D_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::get_Current()
inline Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_inline (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * (*) (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *, const RuntimeMethod*))Enumerator_get_Current_mD7829C7E8CFBEDD463B15A951CDE9B90A12CC55C_gshared_inline)(__this, method);
}
// System.Boolean System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::MoveNext()
inline bool Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *, const RuntimeMethod*))Enumerator_MoveNext_m38B1099DDAD7EEDE2F4CDAB11C095AC784AC2E34_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::Dispose()
inline void Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *, const RuntimeMethod*))Enumerator_Dispose_m94D0DAE031619503CDA6E53C5C3CC78AF3139472_gshared)(__this, method);
}
// System.Void LineManager/OnTouchDown::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown__ctor_m1DD66D07ACA5B6A904741B501F0579DA0C683165 (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Delegate System.Delegate::Combine(System.Delegate,System.Delegate)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Delegate_t * Delegate_Combine_mC25D2F7DECAFBA6D9A2F9EBA8A77063F0658ECF1 (Delegate_t * ___a0, Delegate_t * ___b1, const RuntimeMethod* method);
// System.Void TriggerListener/Callback::Invoke(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_m0EE6DD63814477637CC17E953341254D5E577FAC (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other1, const RuntimeMethod* method);
// System.Void System.ThrowHelper::ThrowArgumentOutOfRangeException()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ThrowHelper_ThrowArgumentOutOfRangeException_mBA2AF20A35144E0C43CD721A22EAC9FCA15D6550 (const RuntimeMethod* method);
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void AngleRange::Update()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void AngleRange_Update_m72B882D0AEB6F8F802E981CD9371B6E65EF356DF (AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (AngleRange_Update_m72B882D0AEB6F8F802E981CD9371B6E65EF356DF_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (Mathf.Abs(rotateTransform.rotation.z * Mathf.Rad2Deg - targetAngleZ) < offsetAngle)
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_0 = __this->get_rotateTransform_5();
		NullCheck(L_0);
		Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  L_1 = Transform_get_rotation_m3AB90A67403249AECCA5E02BC70FCE8C90FE9FB9(L_0, /*hidden argument*/NULL);
		float L_2 = L_1.get_z_2();
		float L_3 = __this->get_targetAngleZ_6();
		IL2CPP_RUNTIME_CLASS_INIT(Mathf_tFBDE6467D269BFE410605C7D806FD9991D4A89CB_il2cpp_TypeInfo_var);
		float L_4 = fabsf(((float)il2cpp_codegen_subtract((float)((float)il2cpp_codegen_multiply((float)L_2, (float)(57.29578f))), (float)L_3)));
		float L_5 = __this->get_offsetAngle_7();
		if ((!(((float)L_4) < ((float)L_5))))
		{
			goto IL_0042;
		}
	}
	{
		// if (_flag) return;
		bool L_6 = __this->get__flag_8();
		if (!L_6)
		{
			goto IL_0033;
		}
	}
	{
		// if (_flag) return;
		return;
	}

IL_0033:
	{
		// _flag = true;
		__this->set__flag_8((bool)1);
		// StartCountdown();
		BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975(__this, (bool)0, /*hidden argument*/NULL);
		// }
		return;
	}

IL_0042:
	{
		// else if (_flag)
		bool L_7 = __this->get__flag_8();
		if (!L_7)
		{
			goto IL_0057;
		}
	}
	{
		// CancelCountdown();
		BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED(__this, /*hidden argument*/NULL);
		// _flag = false;
		__this->set__flag_8((bool)0);
	}

IL_0057:
	{
		// }
		return;
	}
}
// System.Void AngleRange::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void AngleRange__ctor_m0A9919E5261766510EC48EC04F4BACA593D6B19D (AngleRange_t6A5E9208367A482F2BD064E1A3EC4B029D96C598 * __this, const RuntimeMethod* method)
{
	{
		// public float offsetAngle = 3f;
		__this->set_offsetAngle_7((3.0f));
		BaseLevelManager__ctor_m43A97BCD3CB092B3253EFBFB887AA5A81AB46FFA(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void BaseLevelManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* V_0 = NULL;
	int32_t V_1 = 0;
	{
		// if (_complete) return;
		bool L_0 = __this->get__complete_4();
		if (!L_0)
		{
			goto IL_0009;
		}
	}
	{
		// if (_complete) return;
		return;
	}

IL_0009:
	{
		// _complete = true;
		__this->set__complete_4((bool)1);
		// GameManager.instance.Complete();
		GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * L_1 = ((GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_StaticFields*)il2cpp_codegen_static_fields_for(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_il2cpp_TypeInfo_var))->get_instance_8();
		NullCheck(L_1);
		GameManager_Complete_m0EF5FB8EFB0D013E4CB1FC8AF3EFE6701ECD2DCB(L_1, /*hidden argument*/NULL);
		// GetComponent<LineManager>().enabled = false;
		LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * L_2 = Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F(__this, /*hidden argument*/Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F_RuntimeMethod_var);
		NullCheck(L_2);
		Behaviour_set_enabled_m9755D3B17D7022D23D1E4C618BD9A6B66A5ADC6B(L_2, (bool)0, /*hidden argument*/NULL);
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* L_3 = Component_GetComponentsInChildren_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mCFADCDBC41F6871F37C0A00A2B52DF2E47AA8616(__this, /*hidden argument*/Component_GetComponentsInChildren_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mCFADCDBC41F6871F37C0A00A2B52DF2E47AA8616_RuntimeMethod_var);
		V_0 = L_3;
		V_1 = 0;
		goto IL_003d;
	}

IL_0031:
	{
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* L_4 = V_0;
		int32_t L_5 = V_1;
		NullCheck(L_4);
		int32_t L_6 = L_5;
		Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_7 = (L_4)->GetAt(static_cast<il2cpp_array_size_t>(L_6));
		// rb.Sleep();
		NullCheck(L_7);
		Rigidbody2D_Sleep_m79A8750BA2160738B63771EBDA27F63272B349F3(L_7, /*hidden argument*/NULL);
		int32_t L_8 = V_1;
		V_1 = ((int32_t)il2cpp_codegen_add((int32_t)L_8, (int32_t)1));
	}

IL_003d:
	{
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		int32_t L_9 = V_1;
		Rigidbody2DU5BU5D_t6283E1D3B1656D573E695711466E6E426ACA3206* L_10 = V_0;
		NullCheck(L_10);
		if ((((int32_t)L_9) < ((int32_t)(((int32_t)((int32_t)(((RuntimeArray*)L_10)->max_length)))))))
		{
			goto IL_0031;
		}
	}
	{
		// }
		return;
	}
}
// System.Void BaseLevelManager::StartCountdown(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975 (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, bool ___reset0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.StartTimer(3, Complete, reset);
		CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * L_0 = ((CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_il2cpp_TypeInfo_var))->get_instance_4();
		Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * L_1 = (Action_t591D2A86165F896B4B800BB5C25CE18672A55579 *)il2cpp_codegen_object_new(Action_t591D2A86165F896B4B800BB5C25CE18672A55579_il2cpp_TypeInfo_var);
		Action__ctor_m570E96B2A0C48BC1DC6788460316191F24572760(L_1, __this, (intptr_t)((intptr_t)BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A_RuntimeMethod_var), /*hidden argument*/NULL);
		bool L_2 = ___reset0;
		NullCheck(L_0);
		CountdownTimeManager_StartTimer_m85CBD9FFF40EE2C4D8D42BC7C8342C4B9BFEA13D(L_0, (3.0f), L_1, L_2, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::CancelCountdown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.CancelTimer();
		CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * L_0 = ((CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_il2cpp_TypeInfo_var))->get_instance_4();
		NullCheck(L_0);
		CountdownTimeManager_CancelTimer_mA2C02339925D54701DC210500D83D5CF869B13A6(L_0, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::OnDestroy()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_OnDestroy_m939DC8A0D92D87AEFD139DE42C1C6CABC7C47526 (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_OnDestroy_m939DC8A0D92D87AEFD139DE42C1C6CABC7C47526_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.CancelTimer();
		CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * L_0 = ((CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_il2cpp_TypeInfo_var))->get_instance_4();
		NullCheck(L_0);
		CountdownTimeManager_CancelTimer_mA2C02339925D54701DC210500D83D5CF869B13A6(L_0, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager__ctor_m43A97BCD3CB092B3253EFBFB887AA5A81AB46FFA (BaseLevelManager_t7A8F9B863702EDA0CDD588445175CEC9F4F71474 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void CameraManager::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_Start_m786F6535F9E6EF6B38F4A7F23F49221C8DBDDFB9 (CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CameraManager_Start_m786F6535F9E6EF6B38F4A7F23F49221C8DBDDFB9_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _camera = GetComponent<Camera>();
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_0 = Component_GetComponent_TisCamera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_mB090F51A34716700C0F4F1B08F9330C6F503DB9E(__this, /*hidden argument*/Component_GetComponent_TisCamera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34_mB090F51A34716700C0F4F1B08F9330C6F503DB9E_RuntimeMethod_var);
		__this->set__camera_8(L_0);
		// SetCamera();
		CameraManager_SetCamera_mA14EAE08B72809E7543EB9C5D15FB200C38D9361(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::LateUpdate()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_LateUpdate_m656C8D761C6A8EDFE5929540241101B2465A9070 (CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085 * __this, const RuntimeMethod* method)
{
	{
		// SetCamera();
		CameraManager_SetCamera_mA14EAE08B72809E7543EB9C5D15FB200C38D9361(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::SetCamera()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_SetCamera_mA14EAE08B72809E7543EB9C5D15FB200C38D9361 (CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085 * __this, const RuntimeMethod* method)
{
	float V_0 = 0.0f;
	{
		// var screenRatio = Screen.height / (float) Screen.width;
		int32_t L_0 = Screen_get_height_mF5B64EBC4CDE0EAAA5713C1452ED2CE475F25150(/*hidden argument*/NULL);
		int32_t L_1 = Screen_get_width_m8ECCEF7FF17395D1237BC0193D7A6640A3FEEAD3(/*hidden argument*/NULL);
		V_0 = ((float)((float)(((float)((float)L_0)))/(float)(((float)((float)L_1)))));
		// if (screenRatio > _effectiveRatio)
		float L_2 = V_0;
		if ((!(((float)L_2) > ((float)(1.13055551f)))))
		{
			goto IL_002f;
		}
	}
	{
		// _camera.orthographicSize = _effectiveOrthographicSize * screenRatio / _effectiveRatio;
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_3 = __this->get__camera_8();
		float L_4 = V_0;
		NullCheck(L_3);
		Camera_set_orthographicSize_mF15F37A294A7AA2ADD9519728A495DFA0A836428(L_3, ((float)((float)((float)il2cpp_codegen_multiply((float)(6.105f), (float)L_4))/(float)(1.13055551f))), /*hidden argument*/NULL);
		// }
		return;
	}

IL_002f:
	{
		// _camera.orthographicSize = _effectiveOrthographicSize;
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_5 = __this->get__camera_8();
		NullCheck(L_5);
		Camera_set_orthographicSize_mF15F37A294A7AA2ADD9519728A495DFA0A836428(L_5, (6.105f), /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager__ctor_m97352CCC8138DBB80D6AC0C9260D6B02FECAC506 (CameraManager_tFE8FC1605CFE365D5018DFEDB04FBDA3B7E3F085 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void ColliderListener::OnCollisionEnter2D(UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionEnter2D_m09766CC9AB11DA374EC4DA8B707A50E7876BBA33 (ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * __this, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other0, const RuntimeMethod* method)
{
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B2_0 = NULL;
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B1_0 = NULL;
	{
		// onCollisionEnter?.Invoke(transform, other);
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_0 = __this->get_onCollisionEnter_4();
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mB82A85A87598BE8442C9185218BE721400741478(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::OnCollisionStay2D(UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionStay2D_mC92D0A242F6C468D20B649438DFCCC913D28E8C6 (ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * __this, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other0, const RuntimeMethod* method)
{
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B2_0 = NULL;
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B1_0 = NULL;
	{
		// onCollisionStay?.Invoke(transform, other);
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_0 = __this->get_onCollisionStay_5();
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mB82A85A87598BE8442C9185218BE721400741478(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::OnCollisionExit2D(UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionExit2D_mFDC1B54C520C74E5BE2B3A813536226C4D136309 (ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * __this, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other0, const RuntimeMethod* method)
{
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B2_0 = NULL;
	Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * G_B1_0 = NULL;
	{
		// onCollisionExit?.Invoke(transform, other);
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_0 = __this->get_onCollisionExit_6();
		Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mB82A85A87598BE8442C9185218BE721400741478(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener__ctor_mB9D9E2C7786DC6962A5A864AFFAB37467D3A84A3 (ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void ColliderListener_Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_m7022739B050251443646C0CED16B19CCC73EE6D6 (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void ColliderListener_Callback::Invoke(UnityEngine.Transform,UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_mB82A85A87598BE8442C9185218BE721400741478 (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other1, const RuntimeMethod* method)
{
	DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* delegateArrayToInvoke = __this->get_delegates_11();
	Delegate_t** delegatesToInvoke;
	il2cpp_array_size_t length;
	if (delegateArrayToInvoke != NULL)
	{
		length = delegateArrayToInvoke->max_length;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(delegateArrayToInvoke->GetAddressAtUnchecked(0));
	}
	else
	{
		length = 1;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(&__this);
	}

	for (il2cpp_array_size_t i = 0; i < length; i++)
	{
		Delegate_t* currentDelegate = delegatesToInvoke[i];
		Il2CppMethodPointer targetMethodPointer = currentDelegate->get_method_ptr_0();
		RuntimeObject* targetThis = currentDelegate->get_m_target_2();
		RuntimeMethod* targetMethod = (RuntimeMethod*)(currentDelegate->get_method_3());
		if (!il2cpp_codegen_method_is_virtual(targetMethod))
		{
			il2cpp_codegen_raise_execution_engine_exception_if_method_is_not_found(targetMethod);
		}
		bool ___methodIsStatic = MethodIsStatic(targetMethod);
		int ___parameterCount = il2cpp_codegen_method_parameter_count(targetMethod);
		if (___methodIsStatic)
		{
			if (___parameterCount == 2)
			{
				// open
				typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
			else
			{
				// closed
				typedef void (*FunctionPointerType) (void*, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
			}
		}
		else if (___parameterCount != 2)
		{
			// open
			if (il2cpp_codegen_method_is_virtual(targetMethod) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker1< Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(targetMethod, ___self0, ___other1);
					else
						GenericVirtActionInvoker1< Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(targetMethod, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker1< Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), ___self0, ___other1);
					else
						VirtActionInvoker1< Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___other1) - 1), targetMethod);
				}
				typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
		}
		else
		{
			// closed
			if (targetThis != NULL && il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
					else
						GenericVirtActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), targetThis, ___self0, ___other1);
					else
						VirtActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), targetThis, ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___self0) - 1), ___other1, targetMethod);
				}
				if (targetThis == NULL)
				{
					typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (void*, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
				}
			}
		}
	}
}
// System.IAsyncResult ColliderListener_Callback::BeginInvoke(UnityEngine.Transform,UnityEngine.Collision2D,System.AsyncCallback,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* Callback_BeginInvoke_m5AD51EE8503AFCEF8CD5A389809563F817EE2E6B (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other1, AsyncCallback_t3F3DA3BEDAEE81DD1D24125DF8EB30E85EE14DA4 * ___callback2, RuntimeObject * ___object3, const RuntimeMethod* method)
{
	void *__d_args[3] = {0};
	__d_args[0] = ___self0;
	__d_args[1] = ___other1;
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback2, (RuntimeObject*)___object3);
}
// System.Void ColliderListener_Callback::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_EndInvoke_m684D710D003ED09B115DF62D9E7DC3B04A91089D (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
{
	il2cpp_codegen_delegate_end_invoke((Il2CppAsyncResult*) ___result0, 0);
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void CountdownTimeManager::Awake()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_Awake_m1C9639651523115CB3466C48518D0F801A9CB07D (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_Awake_m1C9639651523115CB3466C48518D0F801A9CB07D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// instance = this;
		((CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0_il2cpp_TypeInfo_var))->set_instance_4(__this);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::StartTimer(System.Single,System.Action,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_StartTimer_m85CBD9FFF40EE2C4D8D42BC7C8342C4B9BFEA13D (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, float ___duration0, Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * ___onComplete1, bool ___reset2, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_StartTimer_m85CBD9FFF40EE2C4D8D42BC7C8342C4B9BFEA13D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * V_0 = NULL;
	{
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_0 = (U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 *)il2cpp_codegen_object_new(U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02_il2cpp_TypeInfo_var);
		U3CU3Ec__DisplayClass4_0__ctor_mE804F713C5BEEB58CF1DEF2937F9B9C4476DD868(L_0, /*hidden argument*/NULL);
		V_0 = L_0;
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_1 = V_0;
		Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * L_2 = ___onComplete1;
		NullCheck(L_1);
		L_1->set_onComplete_0(L_2);
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_3 = V_0;
		NullCheck(L_3);
		L_3->set_U3CU3E4__this_1(__this);
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_4 = V_0;
		float L_5 = ___duration0;
		NullCheck(L_4);
		L_4->set_duration_2(L_5);
		// if (reset) CancelTimer();
		bool L_6 = ___reset2;
		if (!L_6)
		{
			goto IL_0024;
		}
	}
	{
		// if (reset) CancelTimer();
		CountdownTimeManager_CancelTimer_mA2C02339925D54701DC210500D83D5CF869B13A6(__this, /*hidden argument*/NULL);
	}

IL_0024:
	{
		// if (_timer != null) return;
		Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * L_7 = __this->get__timer_6();
		if (!L_7)
		{
			goto IL_002d;
		}
	}
	{
		// if (_timer != null) return;
		return;
	}

IL_002d:
	{
		// _timer = Timer.Register(duration, () =>
		// {
		//     onComplete();
		//     HideText();
		// }, time =>
		// {
		//     int text = (int) (duration - time) + 1;
		//     SetText(text.ToString());
		// });
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_8 = V_0;
		NullCheck(L_8);
		float L_9 = L_8->get_duration_2();
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_10 = V_0;
		Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * L_11 = (Action_t591D2A86165F896B4B800BB5C25CE18672A55579 *)il2cpp_codegen_object_new(Action_t591D2A86165F896B4B800BB5C25CE18672A55579_il2cpp_TypeInfo_var);
		Action__ctor_m570E96B2A0C48BC1DC6788460316191F24572760(L_11, L_10, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m7921A7C06E222E716E34EDF7AFE8DA66D0668543_RuntimeMethod_var), /*hidden argument*/NULL);
		U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * L_12 = V_0;
		Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB * L_13 = (Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB *)il2cpp_codegen_object_new(Action_1_t298B565CF49E0C72E4377AA3B30170F58D9F64FB_il2cpp_TypeInfo_var);
		Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D(L_13, L_12, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m70A6ECB254F8AEFD637F4761D6FB2CB0E77A2B13_RuntimeMethod_var), /*hidden argument*/Action_1__ctor_m31BC390E2E0368C57885B41C5A9D480DE46FD72D_RuntimeMethod_var);
		Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * L_14 = Timer_Register_m9C013DBB00A71879C95C5786FE51E64400991B32(L_9, L_11, L_13, (bool)0, (bool)0, (MonoBehaviour_t4A60845CF505405AF8BE8C61CC07F75CADEF6429 *)NULL, /*hidden argument*/NULL);
		__this->set__timer_6(L_14);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::CancelTimer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_CancelTimer_mA2C02339925D54701DC210500D83D5CF869B13A6 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method)
{
	{
		// if (_timer == null) return;
		Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * L_0 = __this->get__timer_6();
		if (L_0)
		{
			goto IL_0009;
		}
	}
	{
		// if (_timer == null) return;
		return;
	}

IL_0009:
	{
		// HideText();
		CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159(__this, /*hidden argument*/NULL);
		// _timer.Cancel();
		Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D * L_1 = __this->get__timer_6();
		NullCheck(L_1);
		Timer_Cancel_mB479F60AEB0C943CA898276534159863859F66FC(L_1, /*hidden argument*/NULL);
		// _timer = null;
		__this->set__timer_6((Timer_tB25DC6C0D994E54458412C8617430B3EB407B49D *)NULL);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::SetText(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_SetText_mF8376BA1F69005DF8B056C0B1579FEE1502F3F66 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, String_t* ___text0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_SetText_mF8376BA1F69005DF8B056C0B1579FEE1502F3F66_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (countdownTimeText == null) return;
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_0 = __this->get_countdownTimeText_5();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000f;
		}
	}
	{
		// if (countdownTimeText == null) return;
		return;
	}

IL_000f:
	{
		// countdownTimeText.text = text;
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_2 = __this->get_countdownTimeText_5();
		String_t* L_3 = ___text0;
		NullCheck(L_2);
		VirtActionInvoker1< String_t* >::Invoke(73 /* System.Void UnityEngine.UI.Text::set_text(System.String) */, L_2, L_3);
		// countdownTimeText.enabled = true;
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_4 = __this->get_countdownTimeText_5();
		NullCheck(L_4);
		Behaviour_set_enabled_m9755D3B17D7022D23D1E4C618BD9A6B66A5ADC6B(L_4, (bool)1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::HideText()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (countdownTimeText == null) return;
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_0 = __this->get_countdownTimeText_5();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000f;
		}
	}
	{
		// if (countdownTimeText == null) return;
		return;
	}

IL_000f:
	{
		// countdownTimeText.enabled = false;
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_2 = __this->get_countdownTimeText_5();
		NullCheck(L_2);
		Behaviour_set_enabled_m9755D3B17D7022D23D1E4C618BD9A6B66A5ADC6B(L_2, (bool)0, /*hidden argument*/NULL);
		// countdownTimeText.text = "";
		Text_tE9317B57477F4B50AA4C16F460DE6F82DAD6D030 * L_3 = __this->get_countdownTimeText_5();
		NullCheck(L_3);
		VirtActionInvoker1< String_t* >::Invoke(73 /* System.Void UnityEngine.UI.Text::set_text(System.String) */, L_3, _stringLiteralDA39A3EE5E6B4B0D3255BFEF95601890AFD80709);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager__ctor_m5E02C0A4A3EECB06C6E28D819D29A1E7496B7E47 (CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0__ctor_mE804F713C5BEEB58CF1DEF2937F9B9C4476DD868 (U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * __this, const RuntimeMethod* method)
{
	{
		Object__ctor_m925ECA5E85CA100E3FB86A4F9E15C120E9A184C0(__this, /*hidden argument*/NULL);
		return;
	}
}
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::<StartTimer>b__0()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m7921A7C06E222E716E34EDF7AFE8DA66D0668543 (U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * __this, const RuntimeMethod* method)
{
	{
		// onComplete();
		Action_t591D2A86165F896B4B800BB5C25CE18672A55579 * L_0 = __this->get_onComplete_0();
		NullCheck(L_0);
		Action_Invoke_mC8D676E5DDF967EC5D23DD0E96FB52AA499817FD(L_0, /*hidden argument*/NULL);
		// HideText();
		CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * L_1 = __this->get_U3CU3E4__this_1();
		NullCheck(L_1);
		CountdownTimeManager_HideText_mF536DD71FC2DABB9CABB9990BEB6033478A90159(L_1, /*hidden argument*/NULL);
		// }, time =>
		return;
	}
}
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::<StartTimer>b__1(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m70A6ECB254F8AEFD637F4761D6FB2CB0E77A2B13 (U3CU3Ec__DisplayClass4_0_t752CE6FB211E7B7DCF0651DCB5EC33592E3DDF02 * __this, float ___time0, const RuntimeMethod* method)
{
	int32_t V_0 = 0;
	{
		// int text = (int) (duration - time) + 1;
		float L_0 = __this->get_duration_2();
		float L_1 = ___time0;
		V_0 = ((int32_t)il2cpp_codegen_add((int32_t)(((int32_t)((int32_t)((float)il2cpp_codegen_subtract((float)L_0, (float)L_1))))), (int32_t)1));
		// SetText(text.ToString());
		CountdownTimeManager_tF46FE55CC10DCA24CE08DE41AAF2C2E1EEF1A4F0 * L_2 = __this->get_U3CU3E4__this_1();
		String_t* L_3 = Int32_ToString_m1863896DE712BF97C031D55B12E1583F1982DC02((int32_t*)(&V_0), /*hidden argument*/NULL);
		NullCheck(L_2);
		CountdownTimeManager_SetText_mF8376BA1F69005DF8B056C0B1579FEE1502F3F66(L_2, L_3, /*hidden argument*/NULL);
		// });
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void GameManager::Awake()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Awake_mE60F41F3186E80B2BAB293918745366D18508C0F (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Awake_mE60F41F3186E80B2BAB293918745366D18508C0F_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// instance = this;
		((GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_StaticFields*)il2cpp_codegen_static_fields_for(GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89_il2cpp_TypeInfo_var))->set_instance_8(__this);
		// }
		return;
	}
}
// System.Void GameManager::SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SetLanguage_mDAD96525480AF686E1F34EEE6A79ED3C73DE70BD (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SetLanguage_mDAD96525480AF686E1F34EEE6A79ED3C73DE70BD_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	String_t* V_0 = NULL;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_1 = Messages_Receive_m5CD720592297E243F82A550092291F526173C73A(L_0, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_1);
		String_t* L_2 = L_1->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_3 = JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8(L_2, /*hidden argument*/NULL);
		// var language = (string) json["language"];
		NullCheck(L_3);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_4 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_3, _stringLiteralE11523C5FF23FC1600ACA2D8EE5ADB542C5CE4B3, /*hidden argument*/NULL);
		String_t* L_5 = JsonData_op_Explicit_m6A7A6B4CD7229618769D566A1FE27435C847DF09(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		// _SetLanguage(language);
		String_t* L_6 = V_0;
		GameManager__SetLanguage_m75146E164179FE074961370A1C886837EA49F940(__this, L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::StartLevel(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_StartLevel_m6AD372D3447893A5F03AAE7395A3D9060255F15D (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_StartLevel_m6AD372D3447893A5F03AAE7395A3D9060255F15D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * V_0 = NULL;
	String_t* V_1 = NULL;
	bool V_2 = false;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_1 = Messages_Receive_m5CD720592297E243F82A550092291F526173C73A(L_0, /*hidden argument*/NULL);
		V_0 = L_1;
		// _msgId = message.id;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_2 = V_0;
		NullCheck(L_2);
		int32_t L_3 = L_2->get_id_0();
		__this->set__msgId_10(L_3);
		// var json = JsonMapper.ToObject(message.data);
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_4 = V_0;
		NullCheck(L_4);
		String_t* L_5 = L_4->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_6 = JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8(L_5, /*hidden argument*/NULL);
		// var levelId = (string) json["levelId"];
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_7 = L_6;
		NullCheck(L_7);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_8 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_7, _stringLiteral85DD22CD9C46F94E44BAD5184A7FA13F93048F18, /*hidden argument*/NULL);
		String_t* L_9 = JsonData_op_Explicit_m6A7A6B4CD7229618769D566A1FE27435C847DF09(L_8, /*hidden argument*/NULL);
		V_1 = L_9;
		// var tipStatus = (bool) json["tipStatus"];
		NullCheck(L_7);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_10 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_7, _stringLiteral05320854DAE27E3B6A142021D569C1DFB57D44A2, /*hidden argument*/NULL);
		bool L_11 = JsonData_op_Explicit_m926366E08E0A8CB0F53ED57E386806C53F0FF4E4(L_10, /*hidden argument*/NULL);
		V_2 = L_11;
		// _StartLevel(levelId, tipStatus);
		String_t* L_12 = V_1;
		bool L_13 = V_2;
		GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::NextLevel(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_NextLevel_m9189836B80E3B8121DF000F8A1C8AD292C6F8130 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_NextLevel_m9189836B80E3B8121DF000F8A1C8AD292C6F8130_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * V_0 = NULL;
	JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * V_1 = NULL;
	bool V_2 = false;
	Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * V_3 = NULL;
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  V_4;
	memset((&V_4), 0, sizeof(V_4));
	{
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_0 = (U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E *)il2cpp_codegen_object_new(U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E_il2cpp_TypeInfo_var);
		U3CU3Ec__DisplayClass13_0__ctor_m53D72BA391B5703993295486F5E439D9E6A81EA5(L_0, /*hidden argument*/NULL);
		V_0 = L_0;
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_1 = V_0;
		NullCheck(L_1);
		L_1->set_U3CU3E4__this_0(__this);
		// var message = Messages.Receive(data);
		String_t* L_2 = ___data0;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_3 = Messages_Receive_m5CD720592297E243F82A550092291F526173C73A(L_2, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_3);
		String_t* L_4 = L_3->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_5 = JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8(L_4, /*hidden argument*/NULL);
		V_1 = L_5;
		// var levelId = (string) json["levelId"];
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_6 = V_0;
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_7 = V_1;
		NullCheck(L_7);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_8 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_7, _stringLiteral85DD22CD9C46F94E44BAD5184A7FA13F93048F18, /*hidden argument*/NULL);
		String_t* L_9 = JsonData_op_Explicit_m6A7A6B4CD7229618769D566A1FE27435C847DF09(L_8, /*hidden argument*/NULL);
		NullCheck(L_6);
		L_6->set_levelId_1(L_9);
		// var tipStatus = (bool) json["tipStatus"];
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_10 = V_1;
		NullCheck(L_10);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_11 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_10, _stringLiteral05320854DAE27E3B6A142021D569C1DFB57D44A2, /*hidden argument*/NULL);
		bool L_12 = JsonData_op_Explicit_m926366E08E0A8CB0F53ED57E386806C53F0FF4E4(L_11, /*hidden argument*/NULL);
		V_2 = L_12;
		// var camera = Camera.main;
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_13 = Camera_get_main_m9256A9F84F92D7ED73F3E6C4E2694030AD8B61FA(/*hidden argument*/NULL);
		V_3 = L_13;
		// var offset = new Vector3(x: camera.orthographicSize * 2 * camera.aspect, 0, 0);
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_14 = V_3;
		NullCheck(L_14);
		float L_15 = Camera_get_orthographicSize_m700FCD8CF48BC59A0415A624328B4A627B88D958(L_14, /*hidden argument*/NULL);
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_16 = V_3;
		NullCheck(L_16);
		float L_17 = Camera_get_aspect_m2ADA7982754920C3B58B4DB664801D6F2416E0C6(L_16, /*hidden argument*/NULL);
		Vector3__ctor_m08F61F548AA5836D8789843ACB4A81E4963D2EE1((Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 *)(&V_4), ((float)il2cpp_codegen_multiply((float)((float)il2cpp_codegen_multiply((float)L_15, (float)(2.0f))), (float)L_17)), (0.0f), (0.0f), /*hidden argument*/NULL);
		// var nextLevelObj = GenerateLevel(levelId, offset);
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_18 = V_0;
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_19 = V_0;
		NullCheck(L_19);
		String_t* L_20 = L_19->get_levelId_1();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_21 = V_4;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_22 = GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2(__this, L_20, L_21, /*hidden argument*/NULL);
		NullCheck(L_18);
		L_18->set_nextLevelObj_2(L_22);
		// if (nextLevelObj == null) return;
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_23 = V_0;
		NullCheck(L_23);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_24 = L_23->get_nextLevelObj_2();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_25 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_24, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_25)
		{
			goto IL_0092;
		}
	}
	{
		// if (nextLevelObj == null) return;
		return;
	}

IL_0092:
	{
		// _SetTipStatus(nextLevelObj, levelId, tipStatus);
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_26 = V_0;
		NullCheck(L_26);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_27 = L_26->get_nextLevelObj_2();
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_28 = V_0;
		NullCheck(L_28);
		String_t* L_29 = L_28->get_levelId_1();
		bool L_30 = V_2;
		GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6(__this, L_27, L_29, L_30, /*hidden argument*/NULL);
		// nextLevelObj.transform.DOMoveX(0, _movePageDuration).onComplete = () => _NextLevel(levelId, nextLevelObj);
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_31 = V_0;
		NullCheck(L_31);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_32 = L_31->get_nextLevelObj_2();
		NullCheck(L_32);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_33 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_32, /*hidden argument*/NULL);
		TweenerCore_3_t104C232CA5A703780F416D4E8F2D71E42FE9C46B * L_34 = ShortcutExtensions_DOMoveX_m1D432239D80D179D02F4958CBEC403C2EED224EF(L_33, (0.0f), (0.25f), (bool)0, /*hidden argument*/NULL);
		U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * L_35 = V_0;
		TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 * L_36 = (TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83 *)il2cpp_codegen_object_new(TweenCallback_tD2CEE8D219857E8D988DBEC4D2DE19FA5FCB3E83_il2cpp_TypeInfo_var);
		TweenCallback__ctor_m55F59E9F7AA5CC1559E7CA16B1A98A6852F1E864(L_36, L_35, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_mBF029345F8D9254ECF3C783ACA48EE3F48462F00_RuntimeMethod_var), /*hidden argument*/NULL);
		NullCheck(L_34);
		((Tween_t119487E0AB84EF563521F1043116BDBAE68AC437 *)L_34)->set_onComplete_17(L_36);
		// if (_levelObj != null) _levelObj.transform.DOMoveX(-offset.x, _movePageDuration);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_37 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_38 = Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1(L_37, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_38)
		{
			goto IL_00fe;
		}
	}
	{
		// if (_levelObj != null) _levelObj.transform.DOMoveX(-offset.x, _movePageDuration);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_39 = __this->get__levelObj_9();
		NullCheck(L_39);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_40 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_39, /*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_41 = V_4;
		float L_42 = L_41.get_x_2();
		ShortcutExtensions_DOMoveX_m1D432239D80D179D02F4958CBEC403C2EED224EF(L_40, ((-L_42)), (0.25f), (bool)0, /*hidden argument*/NULL);
	}

IL_00fe:
	{
		// }
		return;
	}
}
// System.Void GameManager::Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Reset_mDD94C1D279493680941FA97BF942408F7811DF7D (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Reset_mDD94C1D279493680941FA97BF942408F7811DF7D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * V_0 = NULL;
	String_t* V_1 = NULL;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_1 = Messages_Receive_m5CD720592297E243F82A550092291F526173C73A(L_0, /*hidden argument*/NULL);
		V_0 = L_1;
		// _msgId = message.id;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_2 = V_0;
		NullCheck(L_2);
		int32_t L_3 = L_2->get_id_0();
		__this->set__msgId_10(L_3);
		// var json = JsonMapper.ToObject(message.data);
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_4 = V_0;
		NullCheck(L_4);
		String_t* L_5 = L_4->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_6 = JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8(L_5, /*hidden argument*/NULL);
		// var levelId = (string) json["levelId"];
		NullCheck(L_6);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_7 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_6, _stringLiteral85DD22CD9C46F94E44BAD5184A7FA13F93048F18, /*hidden argument*/NULL);
		String_t* L_8 = JsonData_op_Explicit_m6A7A6B4CD7229618769D566A1FE27435C847DF09(L_7, /*hidden argument*/NULL);
		V_1 = L_8;
		// _Reset(levelId);
		String_t* L_9 = V_1;
		GameManager__Reset_m4A508A8BC1A273A9E5D5AD26D0C95441FEE97FA9(__this, L_9, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SetLevelTipStatus(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SetLevelTipStatus_m8C2A899841D1EEAE7B830814DD6680D88E0B073A (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SetLevelTipStatus_m8C2A899841D1EEAE7B830814DD6680D88E0B073A_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	bool V_0 = false;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_1 = Messages_Receive_m5CD720592297E243F82A550092291F526173C73A(L_0, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_1);
		String_t* L_2 = L_1->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_3 = JsonMapper_ToObject_m279A72D9D81CDE9A00F03AF7311194EA3589FED8(L_2, /*hidden argument*/NULL);
		// var status = (bool) json["tipStatus"];
		NullCheck(L_3);
		JsonData_tBFB0DBDAC23D952FC9991878823194F6B5724676 * L_4 = JsonData_get_Item_m16B2288CE5EABA61DA5B3A7E7E8855F2726E0BFE(L_3, _stringLiteral05320854DAE27E3B6A142021D569C1DFB57D44A2, /*hidden argument*/NULL);
		bool L_5 = JsonData_op_Explicit_m926366E08E0A8CB0F53ED57E386806C53F0FF4E4(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		// _SetTipStatus(_levelObj, _levelId, status);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_6 = __this->get__levelObj_9();
		String_t* L_7 = __this->get__levelId_11();
		bool L_8 = V_0;
		GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6(__this, L_6, L_7, L_8, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::DestroyLevel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (_levelObj == null) return;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000f;
		}
	}
	{
		// if (_levelObj == null) return;
		return;
	}

IL_000f:
	{
		// _levelObj.SetActive(false);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = __this->get__levelObj_9();
		NullCheck(L_2);
		GameObject_SetActive_m25A39F6D9FB68C51F13313F9804E85ACC937BC04(L_2, (bool)0, /*hidden argument*/NULL);
		// Destroy(_levelObj);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A(L_3, /*hidden argument*/NULL);
		// _levelObj = null;
		__this->set__levelObj_9((GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *)NULL);
		// }
		return;
	}
}
// System.Void GameManager::_Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__Reset_m4A508A8BC1A273A9E5D5AD26D0C95441FEE97FA9 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__Reset_m4A508A8BC1A273A9E5D5AD26D0C95441FEE97FA9_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * V_0 = NULL;
	bool V_1 = false;
	int32_t G_B5_0 = 0;
	{
		// if (_levelObj == null) return;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000f;
		}
	}
	{
		// if (_levelObj == null) return;
		return;
	}

IL_000f:
	{
		// var tipTransform = _levelObj.transform.Find($"Tip_{levelId}");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = __this->get__levelObj_9();
		NullCheck(L_2);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_3 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_2, /*hidden argument*/NULL);
		String_t* L_4 = ___levelId0;
		String_t* L_5 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral568D621CDAD25965101E4211878D010D5D19A910, L_4, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_6 = Transform_Find_m673797B6329C2669A543904532ABA1680DA4EAD1(L_3, L_5, /*hidden argument*/NULL);
		V_0 = L_6;
		// var tipStatus = tipTransform != null && tipTransform.gameObject.activeSelf;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_7 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_8 = Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1(L_7, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_8)
		{
			goto IL_0041;
		}
	}
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_9 = V_0;
		NullCheck(L_9);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_10 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_9, /*hidden argument*/NULL);
		NullCheck(L_10);
		bool L_11 = GameObject_get_activeSelf_mFE1834886CAE59884AC2BE707A3B821A1DB61F44(L_10, /*hidden argument*/NULL);
		G_B5_0 = ((int32_t)(L_11));
		goto IL_0042;
	}

IL_0041:
	{
		G_B5_0 = 0;
	}

IL_0042:
	{
		V_1 = (bool)G_B5_0;
		// _StartLevel(levelId, tipStatus);
		String_t* L_12 = ___levelId0;
		bool L_13 = V_1;
		GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_SetTipStatus(UnityEngine.GameObject,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___obj0, String_t* ___levelId1, bool ___status2, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * V_0 = NULL;
	{
		// if (obj == null) return;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = ___obj0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000a;
		}
	}
	{
		// if (obj == null) return;
		return;
	}

IL_000a:
	{
		// var tipTransform = obj.transform.Find($"Tip_{levelId}");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = ___obj0;
		NullCheck(L_2);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_3 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_2, /*hidden argument*/NULL);
		String_t* L_4 = ___levelId1;
		String_t* L_5 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral568D621CDAD25965101E4211878D010D5D19A910, L_4, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_6 = Transform_Find_m673797B6329C2669A543904532ABA1680DA4EAD1(L_3, L_5, /*hidden argument*/NULL);
		V_0 = L_6;
		// if (status)
		bool L_7 = ___status2;
		if (!L_7)
		{
			goto IL_0041;
		}
	}
	{
		// if (tipTransform != null) Destroy(tipTransform.gameObject);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_8 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_9 = Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1(L_8, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_9)
		{
			goto IL_0038;
		}
	}
	{
		// if (tipTransform != null) Destroy(tipTransform.gameObject);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_10 = V_0;
		NullCheck(L_10);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_11 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_10, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A(L_11, /*hidden argument*/NULL);
	}

IL_0038:
	{
		// _GenerateTip(obj, levelId);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_12 = ___obj0;
		String_t* L_13 = ___levelId1;
		GameManager__GenerateTip_m8D3384B2A22EB34BC150EE39D09D3DDF651E2457(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}

IL_0041:
	{
		// else if (tipTransform != null)
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_14 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_15 = Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1(L_14, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_15)
		{
			goto IL_0055;
		}
	}
	{
		// Destroy(tipTransform.gameObject);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_16 = V_0;
		NullCheck(L_16);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_17 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_16, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A(L_17, /*hidden argument*/NULL);
	}

IL_0055:
	{
		// }
		return;
	}
}
// System.Void GameManager::_GenerateTip(UnityEngine.GameObject,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__GenerateTip_m8D3384B2A22EB34BC150EE39D09D3DDF651E2457 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___obj0, String_t* ___levelId1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__GenerateTip_m8D3384B2A22EB34BC150EE39D09D3DDF651E2457_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * V_0 = NULL;
	{
		// var tipPrefab = Resources.Load<GameObject>($"Prefabs/Level Tip/Tip_{levelId}");
		String_t* L_0 = ___levelId1;
		String_t* L_1 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral8E73C93206358A06AE392C43EA140CD6B5C44CAC, L_0, /*hidden argument*/NULL);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6(L_1, /*hidden argument*/Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6_RuntimeMethod_var);
		V_0 = L_2;
		// if (tipPrefab == null)
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_4 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_3, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_4)
		{
			goto IL_002c;
		}
	}
	{
		// SendErrorMessage($"????? levelId: {levelId}");
		String_t* L_5 = ___levelId1;
		String_t* L_6 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral5FE37C60C1373BB39CD1018F8622461FC5C0ED3F, L_5, /*hidden argument*/NULL);
		GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D(__this, L_6, /*hidden argument*/NULL);
		// return;
		return;
	}

IL_002c:
	{
		// var tipObj = Instantiate(tipPrefab, obj.transform.position, Quaternion.identity, obj.transform);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_7 = V_0;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_8 = ___obj0;
		NullCheck(L_8);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_9 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_8, /*hidden argument*/NULL);
		NullCheck(L_9);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_10 = Transform_get_position_mF54C3A064F7C8E24F1C56EE128728B2E4485E294(L_9, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357_il2cpp_TypeInfo_var);
		Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  L_11 = Quaternion_get_identity_m548B37D80F2DEE60E41D1F09BF6889B557BE1A64(/*hidden argument*/NULL);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_12 = ___obj0;
		NullCheck(L_12);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_13 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_12, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_14 = Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B(L_7, L_10, L_11, L_13, /*hidden argument*/Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B_RuntimeMethod_var);
		// tipObj.name = tipPrefab.name;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_15 = V_0;
		NullCheck(L_15);
		String_t* L_16 = Object_get_name_mA2D400141CB3C991C87A2556429781DE961A83CE(L_15, /*hidden argument*/NULL);
		NullCheck(L_14);
		Object_set_name_m538711B144CDE30F929376BCF72D0DC8F85D0826(L_14, L_16, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetLanguage_m75146E164179FE074961370A1C886837EA49F940 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___language0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__SetLanguage_m75146E164179FE074961370A1C886837EA49F940_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (string.IsNullOrEmpty(language) || !LeanLocalization.CurrentLanguages.Keys.Contains(language)) language = "en";
		String_t* L_0 = ___language0;
		bool L_1 = String_IsNullOrEmpty_m06A85A206AC2106D1982826C5665B9BD35324229(L_0, /*hidden argument*/NULL);
		if (L_1)
		{
			goto IL_001a;
		}
	}
	{
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_il2cpp_TypeInfo_var);
		Dictionary_2_t5B409B07C5C23AFF1F4667A8D9949F9587F3D622 * L_2 = ((LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_StaticFields*)il2cpp_codegen_static_fields_for(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_il2cpp_TypeInfo_var))->get_CurrentLanguages_8();
		NullCheck(L_2);
		KeyCollection_tDC8F2EC40FF84E6EE9BC60D5AC1C32A219E8FE24 * L_3 = Dictionary_2_get_Keys_m146B7958A978576A2A8E47C5AAF545741F3DE575(L_2, /*hidden argument*/Dictionary_2_get_Keys_m146B7958A978576A2A8E47C5AAF545741F3DE575_RuntimeMethod_var);
		String_t* L_4 = ___language0;
		bool L_5 = Enumerable_Contains_TisString_t_m5C8A6C5C6FEC3C6F86F083B239F83375A2D88E2A(L_3, L_4, /*hidden argument*/Enumerable_Contains_TisString_t_m5C8A6C5C6FEC3C6F86F083B239F83375A2D88E2A_RuntimeMethod_var);
		if (L_5)
		{
			goto IL_0021;
		}
	}

IL_001a:
	{
		// if (string.IsNullOrEmpty(language) || !LeanLocalization.CurrentLanguages.Keys.Contains(language)) language = "en";
		___language0 = _stringLiteral094B0FE0E302854AF1311AFAB85B5203BA457A3B;
	}

IL_0021:
	{
		// LeanLocalization.CurrentLanguage = language;
		String_t* L_6 = ___language0;
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_il2cpp_TypeInfo_var);
		LeanLocalization_set_CurrentLanguage_mFD620515A0234460EED9F5C52811E800DA069531(L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_StartLevel(System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, bool ___tipStatus1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__StartLevel_m07596D5CFA2EC9BCE2E1E75E67FEE1A5F4A742F9_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		// DestroyLevel();
		GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975(__this, /*hidden argument*/NULL);
		// _levelId = levelId;
		String_t* L_0 = ___levelId0;
		__this->set__levelId_11(L_0);
		// _levelObj = GenerateLevel(levelId);
		String_t* L_1 = ___levelId0;
		il2cpp_codegen_initobj((&V_0), sizeof(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 ));
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_2 = V_0;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2(__this, L_1, L_2, /*hidden argument*/NULL);
		__this->set__levelObj_9(L_3);
		// if(_levelObj == null) return;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_4 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_5 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_4, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_5)
		{
			goto IL_0032;
		}
	}
	{
		// if(_levelObj == null) return;
		return;
	}

IL_0032:
	{
		// _SetTipStatus(_levelObj, _levelId, tipStatus);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_6 = __this->get__levelObj_9();
		String_t* L_7 = __this->get__levelId_11();
		bool L_8 = ___tipStatus1;
		GameManager__SetTipStatus_m82989E8B69EAB5C92247CFE6BF5BB17ACB94D8C6(__this, L_6, L_7, L_8, /*hidden argument*/NULL);
		// _UpdateLevelTitle();
		GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_NextLevel(System.String,UnityEngine.GameObject)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__NextLevel_mCD065DA631B49BB4198CC2F80D0612C63CBFC738 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * ___levelObj1, const RuntimeMethod* method)
{
	{
		// DestroyLevel();
		GameManager_DestroyLevel_m85FDF7C2ECFC7DD6CCBEEE2BF8575B6C58DEB975(__this, /*hidden argument*/NULL);
		// _levelId = levelId;
		String_t* L_0 = ___levelId0;
		__this->set__levelId_11(L_0);
		// _levelObj = levelObj;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_1 = ___levelObj1;
		__this->set__levelObj_9(L_1);
		// _UpdateLevelTitle();
		GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_UpdateLevelTitle()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__UpdateLevelTitle_mA4213339F7DFCE96DF89D6A4A6DF9CCA170423AE_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	String_t* V_0 = NULL;
	{
		// var levelTitle = LeanLocalization.GetTranslationText($"{_levelId}_Title");
		String_t* L_0 = __this->get__levelId_11();
		String_t* L_1 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(L_0, _stringLiteral234DDC49B748A7E848F6BB26C764E59181788CC0, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tA902F324E4639CEE692C6DFEB7B487446E0F52E7_il2cpp_TypeInfo_var);
		String_t* L_2 = LeanLocalization_GetTranslationText_mA1124E06518CB40385CC61C506ED6A6CDF9388CA(L_1, (String_t*)NULL, (bool)1, /*hidden argument*/NULL);
		V_0 = L_2;
		// Debug.Log($"LevelTitle:  {levelTitle}");
		String_t* L_3 = V_0;
		String_t* L_4 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteralD7C2EDACBF805A2097319E4F48CB40A353A329B2, L_3, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Debug_t7B5FCB117E2FD63B6838BC52821B252E2BFB61C4_il2cpp_TypeInfo_var);
		Debug_Log_m4B7C70BAFD477C6BDB59C88A0934F0B018D03708(L_4, /*hidden argument*/NULL);
		// _guiText = levelTitle;
		String_t* L_5 = V_0;
		__this->set__guiText_13(L_5);
		// SendLevelTitle(levelTitle);
		String_t* L_6 = V_0;
		GameManager_SendLevelTitle_m85622C8055726ABAEAA39F48A22667E6258E3E50(__this, L_6, /*hidden argument*/NULL);
		// SendShow();
		GameManager_SendShow_mB9BEBCAF9078063808444730CA4A5DC0B179B6AD(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// UnityEngine.GameObject GameManager::GenerateLevel(System.String,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___levelId0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___offset1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_GenerateLevel_m32FA5D1E66B57F47ABC5372EB4FC84D8FDC4B9F2_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * V_0 = NULL;
	{
		// var levelPrefab = Resources.Load<GameObject>($"Prefabs/Level/{levelId}");
		String_t* L_0 = ___levelId0;
		String_t* L_1 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral30DFD6D7215C6E8CBB5CE55B972AC7CD3F1F9BAE, L_0, /*hidden argument*/NULL);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6(L_1, /*hidden argument*/Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6_RuntimeMethod_var);
		V_0 = L_2;
		// if (levelPrefab == null)
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_4 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_3, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_4)
		{
			goto IL_002d;
		}
	}
	{
		// SendErrorMessage($"????? levelId: {levelId}");
		String_t* L_5 = ___levelId0;
		String_t* L_6 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteralE653BBB61C686A338FA3A40B54B998A7D72303CD, L_5, /*hidden argument*/NULL);
		GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D(__this, L_6, /*hidden argument*/NULL);
		// return null;
		return (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *)NULL;
	}

IL_002d:
	{
		// var obj = Instantiate(levelPrefab, transform.position + offset, Quaternion.identity, transform);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_7 = V_0;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_8 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		NullCheck(L_8);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_9 = Transform_get_position_mF54C3A064F7C8E24F1C56EE128728B2E4485E294(L_8, /*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_10 = ___offset1;
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_il2cpp_TypeInfo_var);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_11 = Vector3_op_Addition_m929F9C17E5D11B94D50B4AFF1D730B70CB59B50E(L_9, L_10, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357_il2cpp_TypeInfo_var);
		Quaternion_t319F3319A7D43FFA5D819AD6C0A98851F0095357  L_12 = Quaternion_get_identity_m548B37D80F2DEE60E41D1F09BF6889B557BE1A64(/*hidden argument*/NULL);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_13 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_14 = Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B(L_7, L_11, L_12, L_13, /*hidden argument*/Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m6895A7A231540279E01A537649EB42814FD2671B_RuntimeMethod_var);
		// obj.name = levelPrefab.name;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_15 = L_14;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_16 = V_0;
		NullCheck(L_16);
		String_t* L_17 = Object_get_name_mA2D400141CB3C991C87A2556429781DE961A83CE(L_16, /*hidden argument*/NULL);
		NullCheck(L_15);
		Object_set_name_m538711B144CDE30F929376BCF72D0DC8F85D0826(L_15, L_17, /*hidden argument*/NULL);
		// return obj;
		return L_15;
	}
}
// System.Void GameManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Complete_m0EF5FB8EFB0D013E4CB1FC8AF3EFE6701ECD2DCB (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Complete_m0EF5FB8EFB0D013E4CB1FC8AF3EFE6701ECD2DCB_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Debug.Log("??");
		IL2CPP_RUNTIME_CLASS_INIT(Debug_t7B5FCB117E2FD63B6838BC52821B252E2BFB61C4_il2cpp_TypeInfo_var);
		Debug_Log_m4B7C70BAFD477C6BDB59C88A0934F0B018D03708(_stringLiteral33246F6A5E5B26F08DC1E527742759BD00D42603, /*hidden argument*/NULL);
		// SendComplete();
		GameManager_SendComplete_m1E533740971A436787CC675189EB64EF1D18F676(__this, /*hidden argument*/NULL);
		// _guiText = "??";
		__this->set__guiText_13(_stringLiteral33246F6A5E5B26F08DC1E527742759BD00D42603);
		// }
		return;
	}
}
// System.Void GameManager::SendLevelTitle(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendLevelTitle_m85622C8055726ABAEAA39F48A22667E6258E3E50 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___title0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendLevelTitle_m85622C8055726ABAEAA39F48A22667E6258E3E50_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_SET_LEVEL_TITLE, new Dictionary<string, object> {["title"] = title});
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_0 = (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *)il2cpp_codegen_object_new(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997(L_0, /*hidden argument*/Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997_RuntimeMethod_var);
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_1 = L_0;
		String_t* L_2 = ___title0;
		NullCheck(L_1);
		Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD(L_1, _stringLiteral3C6DE1B7DD91465D437EF415F94F36AFC1FBC8A8, L_2, /*hidden argument*/Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD_RuntimeMethod_var);
		GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD(__this, _stringLiteralEA2CD6F76C19EB6AEFA327CBC03DD6DF3BD38878, L_1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SendComplete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendComplete_m1E533740971A436787CC675189EB64EF1D18F676 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendComplete_m1E533740971A436787CC675189EB64EF1D18F676_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_COMPLETE);
		GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD(__this, _stringLiteral0737C22D3BFAE812339732D14D8C7DBD6DC4E09C, (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *)NULL, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SendErrorMessage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___message0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendErrorMessage_mDAC911F3319200865634D4D50243D2DC9733037D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_ERROR_MESSAGE, new Dictionary<string, object> {["message"] = message});
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_0 = (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *)il2cpp_codegen_object_new(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997(L_0, /*hidden argument*/Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997_RuntimeMethod_var);
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_1 = L_0;
		String_t* L_2 = ___message0;
		NullCheck(L_1);
		Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD(L_1, _stringLiteral6F9B9AF3CD6E8B8A73C2CDCED37FE9F59226E27D, L_2, /*hidden argument*/Dictionary_2_set_Item_mEA41AEAE79570A9410777F6B90969532564025DD_RuntimeMethod_var);
		GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD(__this, _stringLiteral3F2ABC39F93D5BC0EA6587F9BC39AD323C1F1B46, L_1, /*hidden argument*/NULL);
		// _guiText = $"Error: {message}";
		String_t* L_3 = ___message0;
		String_t* L_4 = String_Concat_mB78D0094592718DA6D5DB6C712A9C225631666BE(_stringLiteral4C14F0CE65A8E2864021F3C1503E883ABA44D331, L_3, /*hidden argument*/NULL);
		__this->set__guiText_13(L_4);
		// }
		return;
	}
}
// System.Void GameManager::SendShow()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendShow_mB9BEBCAF9078063808444730CA4A5DC0B179B6AD (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendShow_mB9BEBCAF9078063808444730CA4A5DC0B179B6AD_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_SHOW);
		GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD(__this, _stringLiteral9FB29051F2217270A7B253A39F820310D85A78F0, (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *)NULL, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::Send(System.String,System.Collections.Generic.Dictionary`2<System.String,System.Object>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, String_t* ___type0, Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * ___data1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Send_mE3BF559EB53185C8363228F96AAE596E2D512BAD_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * V_0 = NULL;
	{
		// if (data == null) data = new Dictionary<string, object>();
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_0 = ___data1;
		if (L_0)
		{
			goto IL_000a;
		}
	}
	{
		// if (data == null) data = new Dictionary<string, object>();
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_1 = (Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA *)il2cpp_codegen_object_new(Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997(L_1, /*hidden argument*/Dictionary_2__ctor_mCA7075EA6548A18B929368520217975094841997_RuntimeMethod_var);
		___data1 = L_1;
	}

IL_000a:
	{
		// var map = new Dictionary<string, string> {["type"] = type, ["data"] = JsonMapper.ToJson(data)};
		Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * L_2 = (Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC *)il2cpp_codegen_object_new(Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_m5B1C279E77422BB0B2C7B0374ECF89E3224AF62B(L_2, /*hidden argument*/Dictionary_2__ctor_m5B1C279E77422BB0B2C7B0374ECF89E3224AF62B_RuntimeMethod_var);
		Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * L_3 = L_2;
		String_t* L_4 = ___type0;
		NullCheck(L_3);
		Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD(L_3, _stringLiteralD0A3E7F81A9885E99049D1CAE0336D269D5E47A9, L_4, /*hidden argument*/Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD_RuntimeMethod_var);
		Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * L_5 = L_3;
		Dictionary_2_t9140A71329927AE4FD0F3CF4D4D66668EBE151EA * L_6 = ___data1;
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_tFD6F2A2BD7CD887B3D5B55443BCD2846BAD97F4A_il2cpp_TypeInfo_var);
		String_t* L_7 = JsonMapper_ToJson_mD3F70D53B4D9C06F52FE0870118EC4D063A466D1(L_6, /*hidden argument*/NULL);
		NullCheck(L_5);
		Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD(L_5, _stringLiteralA17C9AAA61E80A1BF71D0D850AF4E5BAA9800BBD, L_7, /*hidden argument*/Dictionary_2_set_Item_m597918251624A4BF29104324490143CFCA659FAD_RuntimeMethod_var);
		V_0 = L_5;
		// Messages.Send(new Message {id = _msgId, data = JsonMapper.ToJson(map)});
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_8 = (Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 *)il2cpp_codegen_object_new(Message_tBE2561464816BBC7CBC208153C19DF873E7160A7_il2cpp_TypeInfo_var);
		Message__ctor_m7F7DA7B9681983AB8802CD16EDBDBE90BC815DFE(L_8, /*hidden argument*/NULL);
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_9 = L_8;
		int32_t L_10 = __this->get__msgId_10();
		NullCheck(L_9);
		L_9->set_id_0(L_10);
		Message_tBE2561464816BBC7CBC208153C19DF873E7160A7 * L_11 = L_9;
		Dictionary_2_t931BF283048C4E74FC063C3036E5F3FE328861FC * L_12 = V_0;
		String_t* L_13 = JsonMapper_ToJson_mD3F70D53B4D9C06F52FE0870118EC4D063A466D1(L_12, /*hidden argument*/NULL);
		NullCheck(L_11);
		L_11->set_data_1(L_13);
		Messages_Send_m7DCDD813D96ACBB7A504F4849C7BDFF612C63D5A(L_11, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__ctor_mF7F1107D38DE91EB8A57C1C3BB1A932C50CD9693 (GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void GameManager_<>c__DisplayClass13_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0__ctor_m53D72BA391B5703993295486F5E439D9E6A81EA5 (U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * __this, const RuntimeMethod* method)
{
	{
		Object__ctor_m925ECA5E85CA100E3FB86A4F9E15C120E9A184C0(__this, /*hidden argument*/NULL);
		return;
	}
}
// System.Void GameManager_<>c__DisplayClass13_0::<NextLevel>b__0()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_mBF029345F8D9254ECF3C783ACA48EE3F48462F00 (U3CU3Ec__DisplayClass13_0_tDA484AEAE8DDE3C2C7D3058A9C50AF80A1245F1E * __this, const RuntimeMethod* method)
{
	{
		// nextLevelObj.transform.DOMoveX(0, _movePageDuration).onComplete = () => _NextLevel(levelId, nextLevelObj);
		GameManager_tAC830B937D5E37F47803FE8AB44CAB0762B77B89 * L_0 = __this->get_U3CU3E4__this_0();
		String_t* L_1 = __this->get_levelId_1();
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = __this->get_nextLevelObj_2();
		NullCheck(L_0);
		GameManager__NextLevel_mCD065DA631B49BB4198CC2F80D0612C63CBFC738(L_0, L_1, L_2, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void Line::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_Init_m498C9592AFF21841ECBDA5564944694422E1723A (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, float ___strokeWidth0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_Init_m498C9592AFF21841ECBDA5564944694422E1723A_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineRenderer = GetComponent<LineRenderer>();
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_0 = Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E(__this, /*hidden argument*/Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E_RuntimeMethod_var);
		__this->set__lineRenderer_4(L_0);
		// _polygonCollider2D = GetComponent<PolygonCollider2D>();
		PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * L_1 = Component_GetComponent_TisPolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81_mD54950223AD8BD8D30B89144A0774268FEBDDC80(__this, /*hidden argument*/Component_GetComponent_TisPolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81_mD54950223AD8BD8D30B89144A0774268FEBDDC80_RuntimeMethod_var);
		__this->set__polygonCollider2D_5(L_1);
		// _rigidbody2D = GetComponent<Rigidbody2D>();
		Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_2 = Component_GetComponent_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mBF198078E908267FB6DA59F6242FC8F36FC06625(__this, /*hidden argument*/Component_GetComponent_TisRigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE_mBF198078E908267FB6DA59F6242FC8F36FC06625_RuntimeMethod_var);
		__this->set__rigidbody2D_6(L_2);
		// _radius = strokeWidth / 2;
		float L_3 = ___strokeWidth0;
		__this->set__radius_10(((float)((float)L_3/(float)(2.0f))));
		// _beginCirclePoint = GenerateCircleCollider("begin point");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_4 = Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44(__this, _stringLiteral327CC558D788B37F3728BC9D55909C4975C776F5, /*hidden argument*/NULL);
		__this->set__beginCirclePoint_7(L_4);
		// _endCirclePoint = GenerateCircleCollider("end point");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_5 = Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44(__this, _stringLiteral63275BC39AB3E81B6ED046BF2CF9AA4DD56C3C69, /*hidden argument*/NULL);
		__this->set__endCirclePoint_8(L_5);
		// _lineRenderer.startWidth = strokeWidth;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_6 = __this->get__lineRenderer_4();
		float L_7 = ___strokeWidth0;
		NullCheck(L_6);
		LineRenderer_set_startWidth_mD680DED793DDE30025DD85C9058E8AC2E5E50ED6(L_6, L_7, /*hidden argument*/NULL);
		// _lineRenderer.endWidth = strokeWidth;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_8 = __this->get__lineRenderer_4();
		float L_9 = ___strokeWidth0;
		NullCheck(L_8);
		LineRenderer_set_endWidth_mFB8DD50957A4A3767F571D47403298E2AE257A48(L_8, L_9, /*hidden argument*/NULL);
		// _lineRenderer.positionCount = 0;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_10 = __this->get__lineRenderer_4();
		NullCheck(L_10);
		LineRenderer_set_positionCount_mFE47D750AF310FE3073C3F7A46FF116354EDA49F(L_10, 0, /*hidden argument*/NULL);
		// _rigidbody2D.isKinematic = true;
		Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_11 = __this->get__rigidbody2D_6();
		NullCheck(L_11);
		Rigidbody2D_set_isKinematic_mA7711684E1E1E25FA7C1A1FF297B6E45DFD03BEE(L_11, (bool)1, /*hidden argument*/NULL);
		// _layer = gameObject.layer;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_12 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(__this, /*hidden argument*/NULL);
		NullCheck(L_12);
		int32_t L_13 = GameObject_get_layer_m0DE90D8A3D3AA80497A3A80FBEAC2D207C16B9C8(L_12, /*hidden argument*/NULL);
		__this->set__layer_11(L_13);
		// SetLayerMask(LayerMask.NameToLayer("Touch Area"));
		int32_t L_14 = LayerMask_NameToLayer_m6491D9EA75F68B1F8AE15A9B4F193FFB9352B901(_stringLiteralFA8F995F3EB418E9160D2F7DDA4FA0EF7C1E6214, /*hidden argument*/NULL);
		Line_SetLayerMask_mBEF3F35644F0BC559EB2145F44400AD3BD4D19B8(__this, L_14, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::SetLayerMask(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetLayerMask_mBEF3F35644F0BC559EB2145F44400AD3BD4D19B8 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, int32_t ___layer0, const RuntimeMethod* method)
{
	int32_t V_0 = 0;
	{
		// gameObject.layer = layer;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(__this, /*hidden argument*/NULL);
		int32_t L_1 = ___layer0;
		NullCheck(L_0);
		GameObject_set_layer_mDAC8037FCFD0CE62DB66004C4342EA20CF604907(L_0, L_1, /*hidden argument*/NULL);
		// for (int i = 0; i < transform.childCount; i++)
		V_0 = 0;
		goto IL_002b;
	}

IL_0010:
	{
		// transform.GetChild(i).gameObject.layer = layer;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		int32_t L_3 = V_0;
		NullCheck(L_2);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_4 = Transform_GetChild_mC86B9B61E4EC086A571B09EA7A33FFBF50DF52D3(L_2, L_3, /*hidden argument*/NULL);
		NullCheck(L_4);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_5 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_4, /*hidden argument*/NULL);
		int32_t L_6 = ___layer0;
		NullCheck(L_5);
		GameObject_set_layer_mDAC8037FCFD0CE62DB66004C4342EA20CF604907(L_5, L_6, /*hidden argument*/NULL);
		// for (int i = 0; i < transform.childCount; i++)
		int32_t L_7 = V_0;
		V_0 = ((int32_t)il2cpp_codegen_add((int32_t)L_7, (int32_t)1));
	}

IL_002b:
	{
		// for (int i = 0; i < transform.childCount; i++)
		int32_t L_8 = V_0;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_9 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		NullCheck(L_9);
		int32_t L_10 = Transform_get_childCount_m7665D779DCDB6B175FB52A254276CDF0C384A724(L_9, /*hidden argument*/NULL);
		if ((((int32_t)L_8) < ((int32_t)L_10)))
		{
			goto IL_0010;
		}
	}
	{
		// }
		return;
	}
}
// System.Void Line::AddPosition(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	int32_t V_0 = 0;
	{
		// point.z = -0.1f;
		(&___point0)->set_z_4((-0.1f));
		// _pointList.Add(point);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_0 = __this->get__pointList_9();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_1 = ___point0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_2 = Vector2_op_Implicit_mEA1F75961E3D368418BA8CEB9C40E55C25BA3C28(L_1, /*hidden argument*/NULL);
		NullCheck(L_0);
		List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD(L_0, L_2, /*hidden argument*/List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_RuntimeMethod_var);
		// _lineRenderer.positionCount++;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_3 = __this->get__lineRenderer_4();
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_4 = L_3;
		NullCheck(L_4);
		int32_t L_5 = LineRenderer_get_positionCount_m6F0FA64F25581FA7354268C990A32A444183FFF3(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		int32_t L_6 = V_0;
		NullCheck(L_4);
		LineRenderer_set_positionCount_mFE47D750AF310FE3073C3F7A46FF116354EDA49F(L_4, ((int32_t)il2cpp_codegen_add((int32_t)L_6, (int32_t)1)), /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(_lineRenderer.positionCount - 1, point);
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_7 = __this->get__lineRenderer_4();
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_8 = __this->get__lineRenderer_4();
		NullCheck(L_8);
		int32_t L_9 = LineRenderer_get_positionCount_m6F0FA64F25581FA7354268C990A32A444183FFF3(L_8, /*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_10 = ___point0;
		NullCheck(L_7);
		LineRenderer_SetPosition_m34B4D85846C46404658B07BE930117A7A838F59B(L_7, ((int32_t)il2cpp_codegen_subtract((int32_t)L_9, (int32_t)1)), L_10, /*hidden argument*/NULL);
		// SetCollision();
		Line_SetCollision_m83C6B59E88F9EE117EC8BE3C047419B434F985DE(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::SetCollision()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetCollision_m83C6B59E88F9EE117EC8BE3C047419B434F985DE (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_SetCollision_m83C6B59E88F9EE117EC8BE3C047419B434F985DE_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _polygonCollider2D.SetPath(0, GetColliderPath(_pointList));
		PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * L_0 = __this->get__polygonCollider2D_5();
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_1 = __this->get__pointList_9();
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_2 = Line_GetColliderPath_m4AC53CC18B659439A79DB1967BACF32D2A7AA69D(__this, L_1, /*hidden argument*/NULL);
		NullCheck(L_0);
		PolygonCollider2D_SetPath_mB87FB90DC5194D4545DBB40DBD54059EC947E281(L_0, 0, L_2, /*hidden argument*/NULL);
		// _beginCirclePoint.transform.position = _pointList[0];
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = __this->get__beginCirclePoint_7();
		NullCheck(L_3);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_4 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_3, /*hidden argument*/NULL);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_5 = __this->get__pointList_9();
		NullCheck(L_5);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_6 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_5, 0, /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_7 = Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F(L_6, /*hidden argument*/NULL);
		NullCheck(L_4);
		Transform_set_position_mDA89E4893F14ECA5CBEEE7FB80A5BF7C1B8EA6DC(L_4, L_7, /*hidden argument*/NULL);
		// _endCirclePoint.transform.position = LastPoint();
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_8 = __this->get__endCirclePoint_8();
		NullCheck(L_8);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_9 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_8, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_10 = Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1(__this, /*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_11 = Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F(L_10, /*hidden argument*/NULL);
		NullCheck(L_9);
		Transform_set_position_mDA89E4893F14ECA5CBEEE7FB80A5BF7C1B8EA6DC(L_9, L_11, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::ActiveRigidbody()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_ActiveRigidbody_mD52C4342EC38C6765F29129ECCC7909AB14E6DB3 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method)
{
	{
		// _rigidbody2D.isKinematic = false;
		Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_0 = __this->get__rigidbody2D_6();
		NullCheck(L_0);
		Rigidbody2D_set_isKinematic_mA7711684E1E1E25FA7C1A1FF297B6E45DFD03BEE(L_0, (bool)0, /*hidden argument*/NULL);
		// SetLayerMask(_layer);
		int32_t L_1 = __this->get__layer_11();
		Line_SetLayerMask_mBEF3F35644F0BC559EB2145F44400AD3BD4D19B8(__this, L_1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// UnityEngine.Vector2 Line::LastPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// return _pointList.Count - 1 < 0 ? Vector2.zero : _pointList[_pointList.Count - 1];
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_0 = __this->get__pointList_9();
		NullCheck(L_0);
		int32_t L_1 = List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_inline(L_0, /*hidden argument*/List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_RuntimeMethod_var);
		if ((((int32_t)((int32_t)il2cpp_codegen_subtract((int32_t)L_1, (int32_t)1))) < ((int32_t)0)))
		{
			goto IL_0029;
		}
	}
	{
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_2 = __this->get__pointList_9();
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_3 = __this->get__pointList_9();
		NullCheck(L_3);
		int32_t L_4 = List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_inline(L_3, /*hidden argument*/List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_RuntimeMethod_var);
		NullCheck(L_2);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_5 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_2, ((int32_t)il2cpp_codegen_subtract((int32_t)L_4, (int32_t)1)), /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		return L_5;
	}

IL_0029:
	{
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_6 = Vector2_get_zero_mFE0C3213BB698130D6C5247AB4B887A59074D0A8(/*hidden argument*/NULL);
		return L_6;
	}
}
// UnityEngine.GameObject Line::GenerateCircleCollider(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, String_t* ___name0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_GenerateCircleCollider_m3089C15F9B34F5419845438A02664D86C7738E44_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// var obj = new GameObject(name);
		String_t* L_0 = ___name0;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_1 = (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *)il2cpp_codegen_object_new(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_il2cpp_TypeInfo_var);
		GameObject__ctor_mBB454E679AD9CF0B84D3609A01E6A9753ACF4686(L_1, L_0, /*hidden argument*/NULL);
		// obj.transform.parent = transform;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = L_1;
		NullCheck(L_2);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_3 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_2, /*hidden argument*/NULL);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_4 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_set_parent_m65B8E4660B2C554069C57A957D9E55FECA7AA73E(L_3, L_4, /*hidden argument*/NULL);
		// obj.tag = gameObject.tag;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_5 = L_2;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_6 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(__this, /*hidden argument*/NULL);
		NullCheck(L_6);
		String_t* L_7 = GameObject_get_tag_mA9DC75D3D591B5E7D1ADAD14EA66CC4186580275(L_6, /*hidden argument*/NULL);
		NullCheck(L_5);
		GameObject_set_tag_mEF09E323917FAA2CECA527F821111A92031C1138(L_5, L_7, /*hidden argument*/NULL);
		// var circleCollider2D = obj.AddComponent<CircleCollider2D>();
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_8 = L_5;
		NullCheck(L_8);
		CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F * L_9 = GameObject_AddComponent_TisCircleCollider2D_t862AED067B612149EF365A560B26406F6088641F_m69E167E0C52651A5EB35006294C40169B1CA81AE(L_8, /*hidden argument*/GameObject_AddComponent_TisCircleCollider2D_t862AED067B612149EF365A560B26406F6088641F_m69E167E0C52651A5EB35006294C40169B1CA81AE_RuntimeMethod_var);
		// circleCollider2D.radius = _radius;
		CircleCollider2D_t862AED067B612149EF365A560B26406F6088641F * L_10 = L_9;
		float L_11 = __this->get__radius_10();
		NullCheck(L_10);
		CircleCollider2D_set_radius_mC4F6C9D9583045A5117C269D7CF4E9E8D85D1A19(L_10, L_11, /*hidden argument*/NULL);
		// circleCollider2D.sharedMaterial = _polygonCollider2D.sharedMaterial;
		PolygonCollider2D_t360CC66FD7BAF5F4FADE54EB23E58E95D0B8CD81 * L_12 = __this->get__polygonCollider2D_5();
		NullCheck(L_12);
		PhysicsMaterial2D_t3FF87BB9D39D6B4E3C081016547FBF7EA6C46937 * L_13 = Collider2D_get_sharedMaterial_m3ACC07DAF13F704AB415DE8CA29DD135DDD16A97(L_12, /*hidden argument*/NULL);
		NullCheck(L_10);
		Collider2D_set_sharedMaterial_m87995DCC0B7F3742C383B18412FF3B581850F6C8(L_10, L_13, /*hidden argument*/NULL);
		// return obj;
		return L_8;
	}
}
// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::GetColliderPath(System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * Line_GetColliderPath_m4AC53CC18B659439A79DB1967BACF32D2A7AA69D (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * ___pointList0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_GetColliderPath_m4AC53CC18B659439A79DB1967BACF32D2A7AA69D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	float V_0 = 0.0f;
	List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * V_1 = NULL;
	int32_t V_2 = 0;
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  V_3;
	memset((&V_3), 0, sizeof(V_3));
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  V_4;
	memset((&V_4), 0, sizeof(V_4));
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  V_5;
	memset((&V_5), 0, sizeof(V_5));
	Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  V_6;
	memset((&V_6), 0, sizeof(V_6));
	{
		// var colliderWidth = _radius * 2;
		float L_0 = __this->get__radius_10();
		V_0 = ((float)il2cpp_codegen_multiply((float)L_0, (float)(2.0f)));
		// var edgePointList = new List<Vector2>();
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_1 = (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *)il2cpp_codegen_object_new(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB_il2cpp_TypeInfo_var);
		List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37(L_1, /*hidden argument*/List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37_RuntimeMethod_var);
		V_1 = L_1;
		// for (int j = 1; j < pointList.Count; j++)
		V_2 = 1;
		goto IL_00f2;
	}

IL_001a:
	{
		// var distanceVector = pointList[j - 1] - pointList[j];
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_2 = ___pointList0;
		int32_t L_3 = V_2;
		NullCheck(L_2);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_4 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_2, ((int32_t)il2cpp_codegen_subtract((int32_t)L_3, (int32_t)1)), /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_5 = ___pointList0;
		int32_t L_6 = V_2;
		NullCheck(L_5);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_7 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_5, L_6, /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_8 = Vector2_op_Subtraction_m2B347E4311EDBBBF27573E34899D2492E6B063C0(L_4, L_7, /*hidden argument*/NULL);
		// var crossVector = Vector3.Cross(distanceVector, Vector3.forward);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_9 = Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F(L_8, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_il2cpp_TypeInfo_var);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_10 = Vector3_get_forward_m3E2E192B3302130098738C308FA1EE1439449D0D(/*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_11 = Vector3_Cross_m3E9DBC445228FDB850BDBB4B01D6F61AC0111887(L_9, L_10, /*hidden argument*/NULL);
		V_3 = L_11;
		// Vector2 offsetVector = crossVector.normalized;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_12 = Vector3_get_normalized_mE20796F1D2D36244FACD4D14DADB245BE579849B((Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720 *)(&V_3), /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_13 = Vector2_op_Implicit_mEA1F75961E3D368418BA8CEB9C40E55C25BA3C28(L_12, /*hidden argument*/NULL);
		V_4 = L_13;
		// var up = pointList[j - 1] + 0.5f * colliderWidth * offsetVector;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_14 = ___pointList0;
		int32_t L_15 = V_2;
		NullCheck(L_14);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_16 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_14, ((int32_t)il2cpp_codegen_subtract((int32_t)L_15, (int32_t)1)), /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		float L_17 = V_0;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_18 = V_4;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_19 = Vector2_op_Multiply_m2E30A54E315810911DFC2E25C700757A68AC1F38(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_17)), L_18, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_20 = Vector2_op_Addition_m81A4D928B8E399DA3A4E3ACD8937EDFDCB014682(L_16, L_19, /*hidden argument*/NULL);
		V_5 = L_20;
		// var down = pointList[j - 1] - 0.5f * colliderWidth * offsetVector;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_21 = ___pointList0;
		int32_t L_22 = V_2;
		NullCheck(L_21);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_23 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_21, ((int32_t)il2cpp_codegen_subtract((int32_t)L_22, (int32_t)1)), /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		float L_24 = V_0;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_25 = V_4;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_26 = Vector2_op_Multiply_m2E30A54E315810911DFC2E25C700757A68AC1F38(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_24)), L_25, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_27 = Vector2_op_Subtraction_m2B347E4311EDBBBF27573E34899D2492E6B063C0(L_23, L_26, /*hidden argument*/NULL);
		V_6 = L_27;
		// edgePointList.Insert(0, down);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_28 = V_1;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_29 = V_6;
		NullCheck(L_28);
		List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565(L_28, 0, L_29, /*hidden argument*/List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565_RuntimeMethod_var);
		// edgePointList.Add(up);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_30 = V_1;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_31 = V_5;
		NullCheck(L_30);
		List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD(L_30, L_31, /*hidden argument*/List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_RuntimeMethod_var);
		// if (j == pointList.Count - 1)
		int32_t L_32 = V_2;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_33 = ___pointList0;
		NullCheck(L_33);
		int32_t L_34 = List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_inline(L_33, /*hidden argument*/List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_RuntimeMethod_var);
		if ((!(((uint32_t)L_32) == ((uint32_t)((int32_t)il2cpp_codegen_subtract((int32_t)L_34, (int32_t)1))))))
		{
			goto IL_00ee;
		}
	}
	{
		// up = pointList[j] + 0.5f * colliderWidth * offsetVector;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_35 = ___pointList0;
		int32_t L_36 = V_2;
		NullCheck(L_35);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_37 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_35, L_36, /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		float L_38 = V_0;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_39 = V_4;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_40 = Vector2_op_Multiply_m2E30A54E315810911DFC2E25C700757A68AC1F38(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_38)), L_39, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_41 = Vector2_op_Addition_m81A4D928B8E399DA3A4E3ACD8937EDFDCB014682(L_37, L_40, /*hidden argument*/NULL);
		V_5 = L_41;
		// down = pointList[j] - 0.5f * colliderWidth * offsetVector;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_42 = ___pointList0;
		int32_t L_43 = V_2;
		NullCheck(L_42);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_44 = List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_inline(L_42, L_43, /*hidden argument*/List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_RuntimeMethod_var);
		float L_45 = V_0;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_46 = V_4;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_47 = Vector2_op_Multiply_m2E30A54E315810911DFC2E25C700757A68AC1F38(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_45)), L_46, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_48 = Vector2_op_Subtraction_m2B347E4311EDBBBF27573E34899D2492E6B063C0(L_44, L_47, /*hidden argument*/NULL);
		V_6 = L_48;
		// edgePointList.Insert(0, down);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_49 = V_1;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_50 = V_6;
		NullCheck(L_49);
		List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565(L_49, 0, L_50, /*hidden argument*/List_1_Insert_mCC4F926FA0C29A7B9FFA8C0AA4F677848DACA565_RuntimeMethod_var);
		// edgePointList.Add(up);
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_51 = V_1;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_52 = V_5;
		NullCheck(L_51);
		List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD(L_51, L_52, /*hidden argument*/List_1_Add_m276CF645075C7ECBF31D42DE920C0A40662116DD_RuntimeMethod_var);
	}

IL_00ee:
	{
		// for (int j = 1; j < pointList.Count; j++)
		int32_t L_53 = V_2;
		V_2 = ((int32_t)il2cpp_codegen_add((int32_t)L_53, (int32_t)1));
	}

IL_00f2:
	{
		// for (int j = 1; j < pointList.Count; j++)
		int32_t L_54 = V_2;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_55 = ___pointList0;
		NullCheck(L_55);
		int32_t L_56 = List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_inline(L_55, /*hidden argument*/List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_RuntimeMethod_var);
		if ((((int32_t)L_54) < ((int32_t)L_56)))
		{
			goto IL_001a;
		}
	}
	{
		// return edgePointList;
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_57 = V_1;
		return L_57;
	}
}
// System.Void Line::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line__ctor_mAF3C37BFF487C57695020C82AB83EA5670BEA4C9 (Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line__ctor_mAF3C37BFF487C57695020C82AB83EA5670BEA4C9_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// private List<Vector2> _pointList = new List<Vector2>();
		List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * L_0 = (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB *)il2cpp_codegen_object_new(List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB_il2cpp_TypeInfo_var);
		List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37(L_0, /*hidden argument*/List_1__ctor_m982E98A00E43FB2B088FDD98D6DEBD8797698B37_RuntimeMethod_var);
		__this->set__pointList_9(L_0);
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// UnityEngine.Vector3 LineManager::get_TouchPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  LineManager_get_TouchPoint_mCFB0BC459960F200C885F524E8447EA55018FBCD (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	{
		// private Vector3 TouchPoint => Camera.main.ScreenToWorldPoint(Input.mousePosition);
		Camera_t48B2B9ECB3CE6108A98BF949A1CECF0FE3421F34 * L_0 = Camera_get_main_m9256A9F84F92D7ED73F3E6C4E2694030AD8B61FA(/*hidden argument*/NULL);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_1 = Input_get_mousePosition_m1F6706785983B41FE8D5CBB81B5F15F68EBD9A53(/*hidden argument*/NULL);
		NullCheck(L_0);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_2 = Camera_ScreenToWorldPoint_m179BB999DC97A251D0892B39C98F3FACDF0617C5(L_0, L_1, /*hidden argument*/NULL);
		return L_2;
	}
}
// System.Void LineManager::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_Start_m58D2FA4EC95995EEA36FD6F27FFF997676C00FE0 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_Start_m58D2FA4EC95995EEA36FD6F27FFF997676C00FE0_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineGroup = new GameObject {name = "LineGroup"}.transform;
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = (GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F *)il2cpp_codegen_object_new(GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_il2cpp_TypeInfo_var);
		GameObject__ctor_mA4DFA8F4471418C248E95B55070665EF344B4B2D(L_0, /*hidden argument*/NULL);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_1 = L_0;
		NullCheck(L_1);
		Object_set_name_m538711B144CDE30F929376BCF72D0DC8F85D0826(L_1, _stringLiteral638864D88095CD0FC855C3A3A1D07BD968247034, /*hidden argument*/NULL);
		NullCheck(L_1);
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = GameObject_get_transform_mA5C38857137F137CB96C69FAA624199EB1C2FB2C(L_1, /*hidden argument*/NULL);
		__this->set__lineGroup_4(L_2);
		// _lineGroup.parent = transform;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_3 = __this->get__lineGroup_4();
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_4 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_set_parent_m65B8E4660B2C554069C57A957D9E55FECA7AA73E(L_3, L_4, /*hidden argument*/NULL);
		// _lineGroup.localPosition = Vector3.zero;
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_5 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720_il2cpp_TypeInfo_var);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_6 = Vector3_get_zero_m3CDDCAE94581DF3BB16C4B40A100E28E9C6649C2(/*hidden argument*/NULL);
		NullCheck(L_5);
		Transform_set_localPosition_m275F5550DD939F83AFEB5E8D681131172E2E1728(L_5, L_6, /*hidden argument*/NULL);
		// _lineObj = Resources.Load<GameObject>("Prefabs/Line/Line");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_7 = Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6(_stringLiteralAA39DB140A17451A1BAA81A1A74ABBE9E4141C6D, /*hidden argument*/Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6_RuntimeMethod_var);
		__this->set__lineObj_5(L_7);
		// _tempLineObj = Resources.Load<GameObject>("Prefabs/Line/Line Temp");
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_8 = Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6(_stringLiteral884FC624B4062F3DE9BAD53D3496AF09BF8FA0F7, /*hidden argument*/Resources_Load_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_mF8CF15A07C1717DD07E77DF41528E3C1EFB773A6_RuntimeMethod_var);
		__this->set__tempLineObj_6(L_8);
		// }
		return;
	}
}
// System.Void LineManager::Update()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_Update_m537825A248152C38A0DA129CB82D00DCF99D774D (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	{
		// if (Input.GetMouseButtonDown(0))
		bool L_0 = Input_GetMouseButtonDown_m5AD76E22AA839706219AD86A4E0BE5276AF8E28A(0, /*hidden argument*/NULL);
		if (!L_0)
		{
			goto IL_000f;
		}
	}
	{
		// TouchDown();
		LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_000f:
	{
		// else if (Input.GetMouseButton(0))
		bool L_1 = Input_GetMouseButton_m43C68DE93C7D990E875BA53C4DEC9CA6230C8B79(0, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_001e;
		}
	}
	{
		// TouchMove();
		LineManager_TouchMove_m3A05A568B3479394622A1D032DBAEC722DA2ABEA(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_001e:
	{
		// else if (Input.GetMouseButtonUp(0))
		bool L_2 = Input_GetMouseButtonUp_m4899272EB31D43EC4A3A1A115843CD3D9AA2C4EC(0, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_002c;
		}
	}
	{
		// TouchUp();
		LineManager_TouchUp_mE2886F878171AC21E1D546AF7A8CA6759F34DEBC(__this, /*hidden argument*/NULL);
	}

IL_002c:
	{
		// }
		return;
	}
}
// System.Void LineManager::TouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  V_0;
	memset((&V_0), 0, sizeof(V_0));
	OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * G_B4_0 = NULL;
	OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * G_B3_0 = NULL;
	{
		// var point = TouchPoint;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_0 = LineManager_get_TouchPoint_mCFB0BC459960F200C885F524E8447EA55018FBCD(__this, /*hidden argument*/NULL);
		V_0 = L_0;
		// if (!IsValidDown(point)) return;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_1 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_2 = Vector2_op_Implicit_mEA1F75961E3D368418BA8CEB9C40E55C25BA3C28(L_1, /*hidden argument*/NULL);
		bool L_3 = LineManager_IsValidDown_m431F343150CCC7F5E4BFDD093786C70AF81B77CA(__this, L_2, /*hidden argument*/NULL);
		if (L_3)
		{
			goto IL_0016;
		}
	}
	{
		// if (!IsValidDown(point)) return;
		return;
	}

IL_0016:
	{
		// _down = true;
		__this->set__down_10((bool)1);
		// onTouchDown?.Invoke();
		OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * L_4 = __this->get_onTouchDown_12();
		OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * L_5 = L_4;
		G_B3_0 = L_5;
		if (L_5)
		{
			G_B4_0 = L_5;
			goto IL_0029;
		}
	}
	{
		goto IL_002e;
	}

IL_0029:
	{
		NullCheck(G_B4_0);
		OnTouchDown_Invoke_mB2D2F39CA02029194E55CD272D8CEBB1131D2A3A(G_B4_0, /*hidden argument*/NULL);
	}

IL_002e:
	{
		// GenerateLine();
		LineManager_GenerateLine_mB0413120B5BAA84080A02FFBA443125CF9D0F69F(__this, /*hidden argument*/NULL);
		// _line.AddPosition(point);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_6 = __this->get__line_7();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_7 = V_0;
		NullCheck(L_6);
		Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7(L_6, L_7, /*hidden argument*/NULL);
		// _line.AddPosition(point);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_8 = __this->get__line_7();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_9 = V_0;
		NullCheck(L_8);
		Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7(L_8, L_9, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::TouchMove()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchMove_m3A05A568B3479394622A1D032DBAEC722DA2ABEA (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchMove_m3A05A568B3479394622A1D032DBAEC722DA2ABEA_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		// var point = TouchPoint;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_0 = LineManager_get_TouchPoint_mCFB0BC459960F200C885F524E8447EA55018FBCD(__this, /*hidden argument*/NULL);
		V_0 = L_0;
		// if (!_down)
		bool L_1 = __this->get__down_10();
		if (L_1)
		{
			goto IL_0016;
		}
	}
	{
		// TouchDown();
		LineManager_TouchDown_m29110A44896434E4DABEEDD67A518E68449A9C13(__this, /*hidden argument*/NULL);
		// return;
		return;
	}

IL_0016:
	{
		// if (_line == null) return;
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_2 = __this->get__line_7();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_3 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_2, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_3)
		{
			goto IL_0025;
		}
	}
	{
		// if (_line == null) return;
		return;
	}

IL_0025:
	{
		// if (!IsValidMove(point)) return;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_4 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_5 = Vector2_op_Implicit_mEA1F75961E3D368418BA8CEB9C40E55C25BA3C28(L_4, /*hidden argument*/NULL);
		bool L_6 = LineManager_IsValidMove_mFA816EED111A03F8A13C305B1B250D12AA58BAA3(__this, L_5, /*hidden argument*/NULL);
		if (L_6)
		{
			goto IL_0034;
		}
	}
	{
		// if (!IsValidMove(point)) return;
		return;
	}

IL_0034:
	{
		// _line.AddPosition(point);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_7 = __this->get__line_7();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_8 = V_0;
		NullCheck(L_7);
		Line_AddPosition_m10F825C3348E1AC7F41FA35199B48C08853C96C7(L_7, L_8, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::TouchUp()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchUp_mE2886F878171AC21E1D546AF7A8CA6759F34DEBC (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchUp_mE2886F878171AC21E1D546AF7A8CA6759F34DEBC_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (!_down) return;
		bool L_0 = __this->get__down_10();
		if (L_0)
		{
			goto IL_0009;
		}
	}
	{
		// if (!_down) return;
		return;
	}

IL_0009:
	{
		// _down = false;
		__this->set__down_10((bool)0);
		// if (_line == null) return;
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_1 = __this->get__line_7();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_2 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_1, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_001f;
		}
	}
	{
		// if (_line == null) return;
		return;
	}

IL_001f:
	{
		// _line.ActiveRigidbody();
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_3 = __this->get__line_7();
		NullCheck(L_3);
		Line_ActiveRigidbody_mD52C4342EC38C6765F29129ECCC7909AB14E6DB3(L_3, /*hidden argument*/NULL);
		// DestroyTempLine();
		LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Boolean LineManager::IsValidDown(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidDown_m431F343150CCC7F5E4BFDD093786C70AF81B77CA (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsValidDown_m431F343150CCC7F5E4BFDD093786C70AF81B77CA_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* V_0 = NULL;
	{
		// var hits = Physics2D.CircleCastAll(point, strokeWidth / 2, Vector2.zero);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_0 = ___point0;
		float L_1 = __this->get_strokeWidth_11();
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_2 = Vector2_get_zero_mFE0C3213BB698130D6C5247AB4B887A59074D0A8(/*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Physics2D_tB21970F986016656D66D2922594F336E1EE7D5C7_il2cpp_TypeInfo_var);
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_3 = Physics2D_CircleCastAll_mC3A1F75A45DDC31C156E9763A07272EF0B9CBA35(L_0, ((float)((float)L_1/(float)(2.0f))), L_2, /*hidden argument*/NULL);
		V_0 = L_3;
		// return IsTouch(hits);
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_4 = V_0;
		bool L_5 = LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664(__this, L_4, /*hidden argument*/NULL);
		return L_5;
	}
}
// System.Boolean LineManager::IsValidMove(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidMove_mFA816EED111A03F8A13C305B1B250D12AA58BAA3 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsValidMove_mFA816EED111A03F8A13C305B1B250D12AA58BAA3_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	float V_0 = 0.0f;
	RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* V_1 = NULL;
	{
		// var distance = Vector2.Distance(point, _line.LastPoint());
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_0 = ___point0;
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_1 = __this->get__line_7();
		NullCheck(L_1);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_2 = Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1(L_1, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		float L_3 = Vector2_Distance_mB07492BC42EC582754AD11554BE5B7F8D0E93CF4(L_0, L_2, /*hidden argument*/NULL);
		V_0 = L_3;
		// var hits = Physics2D.CircleCastAll(_line.LastPoint(), strokeWidth / 2, point - _line.LastPoint(), distance);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_4 = __this->get__line_7();
		NullCheck(L_4);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_5 = Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1(L_4, /*hidden argument*/NULL);
		float L_6 = __this->get_strokeWidth_11();
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_7 = ___point0;
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_8 = __this->get__line_7();
		NullCheck(L_8);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_9 = Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1(L_8, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_10 = Vector2_op_Subtraction_m2B347E4311EDBBBF27573E34899D2492E6B063C0(L_7, L_9, /*hidden argument*/NULL);
		float L_11 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Physics2D_tB21970F986016656D66D2922594F336E1EE7D5C7_il2cpp_TypeInfo_var);
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_12 = Physics2D_CircleCastAll_m92E2A48D7013B35724B60DD40FEAB5D7D54BFB5F(L_5, ((float)((float)L_6/(float)(2.0f))), L_10, L_11, /*hidden argument*/NULL);
		V_1 = L_12;
		// if (!IsTouch(hits))
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_13 = V_1;
		bool L_14 = LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664(__this, L_13, /*hidden argument*/NULL);
		if (L_14)
		{
			goto IL_0081;
		}
	}
	{
		// if (_tempLine == null) GenerateTempLine();
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_15 = __this->get__tempLine_8();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_16 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_15, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_16)
		{
			goto IL_005e;
		}
	}
	{
		// if (_tempLine == null) GenerateTempLine();
		LineManager_GenerateTempLine_mFFF74D45ACD93158FFD85526F9861293AF08B629(__this, /*hidden argument*/NULL);
	}

IL_005e:
	{
		// _tempLine.UpdatePoints(_line.LastPoint(), point);
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_17 = __this->get__tempLine_8();
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_18 = __this->get__line_7();
		NullCheck(L_18);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_19 = Line_LastPoint_m34F526FCC9E89513387DC184B4307230C21C4DB1(L_18, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tA85D2DD88578276CA8A8796756458277E72D073D_il2cpp_TypeInfo_var);
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_20 = Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F(L_19, /*hidden argument*/NULL);
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_21 = ___point0;
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_22 = Vector2_op_Implicit_mD152B6A34B4DB7FFECC2844D74718568FE867D6F(L_21, /*hidden argument*/NULL);
		NullCheck(L_17);
		TempLine_UpdatePoints_mE251EAA2FF32661703EA249809D4EDEBC3B7C24C(L_17, L_20, L_22, /*hidden argument*/NULL);
		// return false;
		return (bool)0;
	}

IL_0081:
	{
		// DestroyTempLine();
		LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31(__this, /*hidden argument*/NULL);
		// return true;
		return (bool)1;
	}
}
// System.Boolean LineManager::IsTouch(UnityEngine.RaycastHit2D[])
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* ___hits0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsTouch_m33C212A81E7B835E324B343FD3051105F36D5664_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	bool V_0 = false;
	RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* V_1 = NULL;
	int32_t V_2 = 0;
	RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  V_3;
	memset((&V_3), 0, sizeof(V_3));
	{
		// bool status = hits.Length != 0;
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_0 = ___hits0;
		NullCheck(L_0);
		V_0 = (bool)((!(((uint32_t)(((RuntimeArray*)L_0)->max_length)) <= ((uint32_t)0)))? 1 : 0);
		// foreach (var hit in hits)
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_1 = ___hits0;
		V_1 = L_1;
		V_2 = 0;
		goto IL_004c;
	}

IL_000c:
	{
		// foreach (var hit in hits)
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_2 = V_1;
		int32_t L_3 = V_2;
		NullCheck(L_2);
		int32_t L_4 = L_3;
		RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE  L_5 = (L_2)->GetAt(static_cast<il2cpp_array_size_t>(L_4));
		V_3 = L_5;
		// if (hit.collider == null)
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_6 = RaycastHit2D_get_collider_m6A7EC53B2E179C2EFF4F29018A132B2979CBE976((RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE *)(&V_3), /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_7 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_6, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_7)
		{
			goto IL_0027;
		}
	}
	{
		// status = false;
		V_0 = (bool)0;
		// break;
		goto IL_0052;
	}

IL_0027:
	{
		// var layer = hit.collider.gameObject.layer;
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_8 = RaycastHit2D_get_collider_m6A7EC53B2E179C2EFF4F29018A132B2979CBE976((RaycastHit2D_t5E8A7F96317BAF2033362FC780F4D72DC72764BE *)(&V_3), /*hidden argument*/NULL);
		NullCheck(L_8);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_9 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_8, /*hidden argument*/NULL);
		NullCheck(L_9);
		int32_t L_10 = GameObject_get_layer_m0DE90D8A3D3AA80497A3A80FBEAC2D207C16B9C8(L_9, /*hidden argument*/NULL);
		// if (layer != LayerMask.NameToLayer("Touch Area"))
		int32_t L_11 = LayerMask_NameToLayer_m6491D9EA75F68B1F8AE15A9B4F193FFB9352B901(_stringLiteralFA8F995F3EB418E9160D2F7DDA4FA0EF7C1E6214, /*hidden argument*/NULL);
		if ((((int32_t)L_10) == ((int32_t)L_11)))
		{
			goto IL_0048;
		}
	}
	{
		// status = false;
		V_0 = (bool)0;
		// break;
		goto IL_0052;
	}

IL_0048:
	{
		int32_t L_12 = V_2;
		V_2 = ((int32_t)il2cpp_codegen_add((int32_t)L_12, (int32_t)1));
	}

IL_004c:
	{
		// foreach (var hit in hits)
		int32_t L_13 = V_2;
		RaycastHit2DU5BU5D_t5F37B944987342C401FA9A231A75AD2991A66165* L_14 = V_1;
		NullCheck(L_14);
		if ((((int32_t)L_13) < ((int32_t)(((int32_t)((int32_t)(((RuntimeArray*)L_14)->max_length)))))))
		{
			goto IL_000c;
		}
	}

IL_0052:
	{
		// return status;
		bool L_15 = V_0;
		return L_15;
	}
}
// System.Void LineManager::GenerateLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateLine_mB0413120B5BAA84080A02FFBA443125CF9D0F69F (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_GenerateLine_mB0413120B5BAA84080A02FFBA443125CF9D0F69F_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * V_0 = NULL;
	{
		// var obj = Instantiate(_lineObj, _lineGroup);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = __this->get__lineObj_5();
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_1 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0(L_0, L_1, /*hidden argument*/Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0_RuntimeMethod_var);
		V_0 = L_2;
		// obj.name = $"Line {_lineList.Count}";
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = V_0;
		List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * L_4 = __this->get__lineList_9();
		NullCheck(L_4);
		int32_t L_5 = List_1_get_Count_mBE6020F6F0B778D7906FE47BF6F95406E704BA30_inline(L_4, /*hidden argument*/List_1_get_Count_mBE6020F6F0B778D7906FE47BF6F95406E704BA30_RuntimeMethod_var);
		int32_t L_6 = L_5;
		RuntimeObject * L_7 = Box(Int32_t585191389E07734F19F3156FF88FB3EF4800D102_il2cpp_TypeInfo_var, &L_6);
		String_t* L_8 = String_Format_m0ACDD8B34764E4040AED0B3EEB753567E4576BFA(_stringLiteralFD08BFB6A2C9D247467C21651E67CE740FF3C47B, L_7, /*hidden argument*/NULL);
		NullCheck(L_3);
		Object_set_name_m538711B144CDE30F929376BCF72D0DC8F85D0826(L_3, L_8, /*hidden argument*/NULL);
		// _line = obj.AddComponent<Line>();
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_9 = V_0;
		NullCheck(L_9);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_10 = GameObject_AddComponent_TisLine_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198_m8AA76D993C20C7FE17A98F6E6B995BD696840C66(L_9, /*hidden argument*/GameObject_AddComponent_TisLine_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198_m8AA76D993C20C7FE17A98F6E6B995BD696840C66_RuntimeMethod_var);
		__this->set__line_7(L_10);
		// _line.Init(strokeWidth);
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_11 = __this->get__line_7();
		float L_12 = __this->get_strokeWidth_11();
		NullCheck(L_11);
		Line_Init_m498C9592AFF21841ECBDA5564944694422E1723A(L_11, L_12, /*hidden argument*/NULL);
		// _lineList.Add(_line);
		List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * L_13 = __this->get__lineList_9();
		Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_14 = __this->get__line_7();
		NullCheck(L_13);
		List_1_Add_m82A87A5877505B05F22DC9DDB9CF584E466F9709(L_13, L_14, /*hidden argument*/List_1_Add_m82A87A5877505B05F22DC9DDB9CF584E466F9709_RuntimeMethod_var);
		// }
		return;
	}
}
// System.Void LineManager::GenerateTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateTempLine_mFFF74D45ACD93158FFD85526F9861293AF08B629 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_GenerateTempLine_mFFF74D45ACD93158FFD85526F9861293AF08B629_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * V_0 = NULL;
	{
		// var obj = Instantiate(_tempLineObj, _lineGroup);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_0 = __this->get__tempLineObj_6();
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_1 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_2 = Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0(L_0, L_1, /*hidden argument*/Object_Instantiate_TisGameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F_m1CDF66D563B03D37B37264800222D4F3B307EDA0_RuntimeMethod_var);
		V_0 = L_2;
		// _tempLine = obj.AddComponent<TempLine>();
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = V_0;
		NullCheck(L_3);
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_4 = GameObject_AddComponent_TisTempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF_m6EA48791335DA35341CBF20D68FB8D1FAFCF1DD5(L_3, /*hidden argument*/GameObject_AddComponent_TisTempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF_m6EA48791335DA35341CBF20D68FB8D1FAFCF1DD5_RuntimeMethod_var);
		__this->set__tempLine_8(L_4);
		// _tempLine.Init(strokeWidth);
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_5 = __this->get__tempLine_8();
		float L_6 = __this->get_strokeWidth_11();
		NullCheck(L_5);
		TempLine_Init_m279F9BE21944F7EAB783AB7239D13D96E2A8EA27(L_5, L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::DestroyTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (_tempLine == null) return;
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_0 = __this->get__tempLine_8();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mBC2401774F3BE33E8CF6F0A8148E66C95D6CFF1C(L_0, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_000f;
		}
	}
	{
		// if (_tempLine == null) return;
		return;
	}

IL_000f:
	{
		// Destroy(_tempLine.gameObject);
		TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * L_2 = __this->get__tempLine_8();
		NullCheck(L_2);
		GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_2, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A(L_3, /*hidden argument*/NULL);
		// _tempLine = null;
		__this->set__tempLine_8((TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF *)NULL);
		// }
		return;
	}
}
// System.Void LineManager::ClearAll()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_ClearAll_mF916860C74EFC7F4FFFFD356D32245DDED4FCF51 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_ClearAll_mF916860C74EFC7F4FFFFD356D32245DDED4FCF51_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0  V_0;
	memset((&V_0), 0, sizeof(V_0));
	Exception_t * __last_unhandled_exception = 0;
	NO_UNUSED_WARNING (__last_unhandled_exception);
	Exception_t * __exception_local = 0;
	NO_UNUSED_WARNING (__exception_local);
	void* __leave_targets_storage = alloca(sizeof(int32_t) * 1);
	il2cpp::utils::LeaveTargetStack __leave_targets(__leave_targets_storage);
	NO_UNUSED_WARNING (__leave_targets);
	{
		// foreach (var line in _lineList)
		List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * L_0 = __this->get__lineList_9();
		NullCheck(L_0);
		Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0  L_1 = List_1_GetEnumerator_m93E5980CDE9630427E9F7EEB85448F56467A8EEA(L_0, /*hidden argument*/List_1_GetEnumerator_m93E5980CDE9630427E9F7EEB85448F56467A8EEA_RuntimeMethod_var);
		V_0 = L_1;
	}

IL_000c:
	try
	{ // begin try (depth: 1)
		{
			goto IL_001f;
		}

IL_000e:
		{
			// foreach (var line in _lineList)
			Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 * L_2 = Enumerator_get_Current_m6601F0A04CB3C974464E6DF16CB74290B25BE3B3_inline((Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *)(&V_0), /*hidden argument*/Enumerator_get_Current_m6601F0A04CB3C974464E6DF16CB74290B25BE3B3_RuntimeMethod_var);
			// Destroy(line.gameObject);
			NullCheck(L_2);
			GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_2, /*hidden argument*/NULL);
			IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
			Object_Destroy_m23B4562495BA35A74266D4372D45368F8C05109A(L_3, /*hidden argument*/NULL);
		}

IL_001f:
		{
			// foreach (var line in _lineList)
			bool L_4 = Enumerator_MoveNext_m072EBC7A144A13C145931CC19EDA365861C2B438((Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m072EBC7A144A13C145931CC19EDA365861C2B438_RuntimeMethod_var);
			if (L_4)
			{
				goto IL_000e;
			}
		}

IL_0028:
		{
			IL2CPP_LEAVE(0x38, FINALLY_002a);
		}
	} // end try (depth: 1)
	catch(Il2CppExceptionWrapper& e)
	{
		__last_unhandled_exception = (Exception_t *)e.ex;
		goto FINALLY_002a;
	}

FINALLY_002a:
	{ // begin finally (depth: 1)
		Enumerator_Dispose_m22A1555FDB0F6457FF0EA387EA184AF57C6E1B2A((Enumerator_t99AD11B5456CED38E9ABF41491E3169140317AA0 *)(&V_0), /*hidden argument*/Enumerator_Dispose_m22A1555FDB0F6457FF0EA387EA184AF57C6E1B2A_RuntimeMethod_var);
		IL2CPP_END_FINALLY(42)
	} // end finally (depth: 1)
	IL2CPP_CLEANUP(42)
	{
		IL2CPP_JUMP_TBL(0x38, IL_0038)
		IL2CPP_RETHROW_IF_UNHANDLED(Exception_t *)
	}

IL_0038:
	{
		// _lineList.Clear();
		List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * L_5 = __this->get__lineList_9();
		NullCheck(L_5);
		List_1_Clear_mAB0960ECBD8A45522BA5B436791FC8E512FA167A(L_5, /*hidden argument*/List_1_Clear_mAB0960ECBD8A45522BA5B436791FC8E512FA167A_RuntimeMethod_var);
		// _line = null;
		__this->set__line_7((Line_t840031C82BBD2F9288BA1D9CFF1C1F20C659D198 *)NULL);
		// DestroyTempLine();
		LineManager_DestroyTempLine_mB49A8E2D89F093D8C45B7EC4AE92D45095CC9A31(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager__ctor_mF30719A5F62AB2A6F11D651B695BE23CEEDF52A9 (LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager__ctor_mF30719A5F62AB2A6F11D651B695BE23CEEDF52A9_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// private List<Line> _lineList = new List<Line>();
		List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 * L_0 = (List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7 *)il2cpp_codegen_object_new(List_1_t4F3ACDDFAB2F790DAAB4439ED30F309DEEEA9AF7_il2cpp_TypeInfo_var);
		List_1__ctor_mEEF96FD367326C87DECD82025A8443C98361ECA6(L_0, /*hidden argument*/List_1__ctor_mEEF96FD367326C87DECD82025A8443C98361ECA6_RuntimeMethod_var);
		__this->set__lineList_9(L_0);
		// private float strokeWidth = 0.25f;
		__this->set_strokeWidth_11((0.25f));
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
IL2CPP_EXTERN_C  void DelegatePInvokeWrapper_OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, const RuntimeMethod* method)
{
	typedef void (DEFAULT_CALL *PInvokeFunc)();
	PInvokeFunc il2cppPInvokeFunc = reinterpret_cast<PInvokeFunc>(il2cpp_codegen_get_method_pointer(((RuntimeDelegate*)__this)->method));

	// Native function invocation
	il2cppPInvokeFunc();

}
// System.Void LineManager_OnTouchDown::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown__ctor_m1DD66D07ACA5B6A904741B501F0579DA0C683165 (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void LineManager_OnTouchDown::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_Invoke_mB2D2F39CA02029194E55CD272D8CEBB1131D2A3A (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, const RuntimeMethod* method)
{
	DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* delegateArrayToInvoke = __this->get_delegates_11();
	Delegate_t** delegatesToInvoke;
	il2cpp_array_size_t length;
	if (delegateArrayToInvoke != NULL)
	{
		length = delegateArrayToInvoke->max_length;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(delegateArrayToInvoke->GetAddressAtUnchecked(0));
	}
	else
	{
		length = 1;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(&__this);
	}

	for (il2cpp_array_size_t i = 0; i < length; i++)
	{
		Delegate_t* currentDelegate = delegatesToInvoke[i];
		Il2CppMethodPointer targetMethodPointer = currentDelegate->get_method_ptr_0();
		RuntimeObject* targetThis = currentDelegate->get_m_target_2();
		RuntimeMethod* targetMethod = (RuntimeMethod*)(currentDelegate->get_method_3());
		if (!il2cpp_codegen_method_is_virtual(targetMethod))
		{
			il2cpp_codegen_raise_execution_engine_exception_if_method_is_not_found(targetMethod);
		}
		bool ___methodIsStatic = MethodIsStatic(targetMethod);
		int ___parameterCount = il2cpp_codegen_method_parameter_count(targetMethod);
		if (___methodIsStatic)
		{
			if (___parameterCount == 0)
			{
				// open
				typedef void (*FunctionPointerType) (const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetMethod);
			}
			else
			{
				// closed
				typedef void (*FunctionPointerType) (void*, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, targetMethod);
			}
		}
		else
		{
			// closed
			if (targetThis != NULL && il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker0::Invoke(targetMethod, targetThis);
					else
						GenericVirtActionInvoker0::Invoke(targetMethod, targetThis);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker0::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), targetThis);
					else
						VirtActionInvoker0::Invoke(il2cpp_codegen_method_get_slot(targetMethod), targetThis);
				}
			}
			else
			{
				typedef void (*FunctionPointerType) (void*, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, targetMethod);
			}
		}
	}
}
// System.IAsyncResult LineManager_OnTouchDown::BeginInvoke(System.AsyncCallback,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* OnTouchDown_BeginInvoke_mDA57459F3E9FDC010B2C19B8A9755FE65DD22607 (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, AsyncCallback_t3F3DA3BEDAEE81DD1D24125DF8EB30E85EE14DA4 * ___callback0, RuntimeObject * ___object1, const RuntimeMethod* method)
{
	void *__d_args[1] = {0};
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback0, (RuntimeObject*)___object1);
}
// System.Void LineManager_OnTouchDown::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_EndInvoke_m359599B9678BD00DE7B671448CAD8049113FCD31 (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
{
	il2cpp_codegen_delegate_end_invoke((Il2CppAsyncResult*) ___result0, 0);
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TagCollisionBox::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox_Start_mF1ED5352BBA589F83C5F13482EC25B11DCD20B60 (TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagCollisionBox_Start_mF1ED5352BBA589F83C5F13482EC25B11DCD20B60_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	Exception_t * __last_unhandled_exception = 0;
	NO_UNUSED_WARNING (__last_unhandled_exception);
	Exception_t * __exception_local = 0;
	NO_UNUSED_WARNING (__exception_local);
	void* __leave_targets_storage = alloca(sizeof(int32_t) * 1);
	il2cpp::utils::LeaveTargetStack __leave_targets(__leave_targets_storage);
	NO_UNUSED_WARNING (__leave_targets);
	{
		// foreach (var collider2D in colliderBoxList)
		List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * L_0 = __this->get_colliderBoxList_5();
		NullCheck(L_0);
		Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  L_1 = List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB(L_0, /*hidden argument*/List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB_RuntimeMethod_var);
		V_0 = L_1;
	}

IL_000c:
	try
	{ // begin try (depth: 1)
		{
			goto IL_0030;
		}

IL_000e:
		{
			// foreach (var collider2D in colliderBoxList)
			Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_2 = Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_inline((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_RuntimeMethod_var);
			// var triggerListener = collider2D.gameObject.AddComponent<ColliderListener>();
			NullCheck(L_2);
			GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_2, /*hidden argument*/NULL);
			NullCheck(L_3);
			ColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8 * L_4 = GameObject_AddComponent_TisColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8_mD33B2B8523C6803347151B7674459B8DD5C0CD13(L_3, /*hidden argument*/GameObject_AddComponent_TisColliderListener_t7F9B0A7BDC730B35C53457FE831825CAAE0794E8_mD33B2B8523C6803347151B7674459B8DD5C0CD13_RuntimeMethod_var);
			// triggerListener.onCollisionEnter = CollisionEnter;
			Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 * L_5 = (Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120 *)il2cpp_codegen_object_new(Callback_tBB2187A6FC981394B0FFBB9E9B504F9DF9147120_il2cpp_TypeInfo_var);
			Callback__ctor_m7022739B050251443646C0CED16B19CCC73EE6D6(L_5, __this, (intptr_t)((intptr_t)TagCollisionBox_CollisionEnter_m9A7BBF95C81F5ED5921070C1ACF3C8317ACBE153_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_4);
			L_4->set_onCollisionEnter_4(L_5);
		}

IL_0030:
		{
			// foreach (var collider2D in colliderBoxList)
			bool L_6 = Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734_RuntimeMethod_var);
			if (L_6)
			{
				goto IL_000e;
			}
		}

IL_0039:
		{
			IL2CPP_LEAVE(0x49, FINALLY_003b);
		}
	} // end try (depth: 1)
	catch(Il2CppExceptionWrapper& e)
	{
		__last_unhandled_exception = (Exception_t *)e.ex;
		goto FINALLY_003b;
	}

FINALLY_003b:
	{ // begin finally (depth: 1)
		Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187_RuntimeMethod_var);
		IL2CPP_END_FINALLY(59)
	} // end finally (depth: 1)
	IL2CPP_CLEANUP(59)
	{
		IL2CPP_JUMP_TBL(0x49, IL_0049)
		IL2CPP_RETHROW_IF_UNHANDLED(Exception_t *)
	}

IL_0049:
	{
		// }
		return;
	}
}
// System.Void TagCollisionBox::CollisionEnter(UnityEngine.Transform,UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox_CollisionEnter_m9A7BBF95C81F5ED5921070C1ACF3C8317ACBE153 (TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * ___other1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagCollisionBox_CollisionEnter_m9A7BBF95C81F5ED5921070C1ACF3C8317ACBE153_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * V_0 = NULL;
	{
		// if (other.collider.CompareTag(otherTag))
		Collision2D_t45DC963DE1229CFFC7D0B666800F0AE93688764D * L_0 = ___other1;
		NullCheck(L_0);
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_1 = Collision2D_get_collider_m8767ED466970D214201582C37D90F2CD4BEFD6D2(L_0, /*hidden argument*/NULL);
		String_t* L_2 = __this->get_otherTag_6();
		NullCheck(L_1);
		bool L_3 = Component_CompareTag_mD074608D7FEC96A53C57A456BA613EE01C31D4B7(L_1, L_2, /*hidden argument*/NULL);
		if (!L_3)
		{
			goto IL_0038;
		}
	}
	{
		// Complete();
		BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A(__this, /*hidden argument*/NULL);
		// if (completeEnableSprite)
		bool L_4 = __this->get_completeEnableSprite_7();
		if (!L_4)
		{
			goto IL_0038;
		}
	}
	{
		// var spriteRenderer = self.GetComponent<SpriteRenderer>();
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_5 = ___self0;
		NullCheck(L_5);
		SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * L_6 = Component_GetComponent_TisSpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F_mCC209A7A6A8D6878F0CB813ED5722A59C2262693(L_5, /*hidden argument*/Component_GetComponent_TisSpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F_mCC209A7A6A8D6878F0CB813ED5722A59C2262693_RuntimeMethod_var);
		V_0 = L_6;
		// if (spriteRenderer != null) spriteRenderer.enabled = true;
		SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * L_7 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0_il2cpp_TypeInfo_var);
		bool L_8 = Object_op_Inequality_m31EF58E217E8F4BDD3E409DEF79E1AEE95874FC1(L_7, (Object_tAE11E5E46CD5C37C9F3E8950C00CD8B45666A2D0 *)NULL, /*hidden argument*/NULL);
		if (!L_8)
		{
			goto IL_0038;
		}
	}
	{
		// if (spriteRenderer != null) spriteRenderer.enabled = true;
		SpriteRenderer_tCD51E875611195DBB91123B68434881D3441BC6F * L_9 = V_0;
		NullCheck(L_9);
		Renderer_set_enabled_m0933766657F2685BAAE3340B0A984C0E63925303(L_9, (bool)1, /*hidden argument*/NULL);
	}

IL_0038:
	{
		// }
		return;
	}
}
// System.Void TagCollisionBox::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox__ctor_m9698D8CA9C0D5ABC22B65F034C2105C4473CCF89 (TagCollisionBox_t68F280B8DB662B8FEAC463CE9A3F91963D22F5F2 * __this, const RuntimeMethod* method)
{
	{
		// [HideInInspector] public bool completeEnableSprite = true;
		__this->set_completeEnableSprite_7((bool)1);
		BaseLevelManager__ctor_m43A97BCD3CB092B3253EFBFB887AA5A81AB46FFA(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TagTriggerBox::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_Start_mDF2BE20BB617A4C137B3A56F6B7AC77BC511E2E5 (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagTriggerBox_Start_mDF2BE20BB617A4C137B3A56F6B7AC77BC511E2E5_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	Exception_t * __last_unhandled_exception = 0;
	NO_UNUSED_WARNING (__last_unhandled_exception);
	Exception_t * __exception_local = 0;
	NO_UNUSED_WARNING (__exception_local);
	void* __leave_targets_storage = alloca(sizeof(int32_t) * 1);
	il2cpp::utils::LeaveTargetStack __leave_targets(__leave_targets_storage);
	NO_UNUSED_WARNING (__leave_targets);
	{
		// foreach (var collider2D in triggerBoxList)
		List_1_tE4E5A0E08A8CA01F719FD9A4E5EC9D3BBA227BBC * L_0 = __this->get_triggerBoxList_5();
		NullCheck(L_0);
		Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E  L_1 = List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB(L_0, /*hidden argument*/List_1_GetEnumerator_m1E5D8FE2771245722E2CC6293E5B4F79A6D94AAB_RuntimeMethod_var);
		V_0 = L_1;
	}

IL_000c:
	try
	{ // begin try (depth: 1)
		{
			goto IL_0042;
		}

IL_000e:
		{
			// foreach (var collider2D in triggerBoxList)
			Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_2 = Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_inline((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_get_Current_m47632E5F3265D74E8B2EC0ED3ECF26173ED6528B_RuntimeMethod_var);
			// var triggerListener = collider2D.gameObject.AddComponent<TriggerListener>();
			NullCheck(L_2);
			GameObject_tBD1244AD56B4E59AAD76E5E7C9282EC5CE434F0F * L_3 = Component_get_gameObject_m0B0570BA8DDD3CD78A9DB568EA18D7317686603C(L_2, /*hidden argument*/NULL);
			NullCheck(L_3);
			TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * L_4 = GameObject_AddComponent_TisTriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF_mCFDFB4D4A992CD2EDF8903B2567E3B2DC830FC4B(L_3, /*hidden argument*/GameObject_AddComponent_TisTriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF_mCFDFB4D4A992CD2EDF8903B2567E3B2DC830FC4B_RuntimeMethod_var);
			// triggerListener.onTriggerEnter = TriggerEnter;
			TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * L_5 = L_4;
			Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_6 = (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B *)il2cpp_codegen_object_new(Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B_il2cpp_TypeInfo_var);
			Callback__ctor_mA1C7B0E8D647217A94E4F6D679C5AC51CADAD8B1(L_6, __this, (intptr_t)((intptr_t)TagTriggerBox_TriggerEnter_mF486B13FD9FE6FB81B1E91EE2B9C095A759F94B4_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_5);
			L_5->set_onTriggerEnter_4(L_6);
			// triggerListener.onTriggerExit = TriggerExit;
			Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_7 = (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B *)il2cpp_codegen_object_new(Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B_il2cpp_TypeInfo_var);
			Callback__ctor_mA1C7B0E8D647217A94E4F6D679C5AC51CADAD8B1(L_7, __this, (intptr_t)((intptr_t)TagTriggerBox_TriggerExit_m1EDA17A45A2162C13F382550D9FCB108382C077E_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_5);
			L_5->set_onTriggerExit_6(L_7);
		}

IL_0042:
		{
			// foreach (var collider2D in triggerBoxList)
			bool L_8 = Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m7D2272F4E6289A1CBBE1995ADF09E15CBBFBC734_RuntimeMethod_var);
			if (L_8)
			{
				goto IL_000e;
			}
		}

IL_004b:
		{
			IL2CPP_LEAVE(0x5B, FINALLY_004d);
		}
	} // end try (depth: 1)
	catch(Il2CppExceptionWrapper& e)
	{
		__last_unhandled_exception = (Exception_t *)e.ex;
		goto FINALLY_004d;
	}

FINALLY_004d:
	{ // begin finally (depth: 1)
		Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187((Enumerator_t98C08D12E423B0F0D7BA09ECC12DFC1D6AF6796E *)(&V_0), /*hidden argument*/Enumerator_Dispose_m0548CB796106ACA15E15ECD43F7C31E3A4D81187_RuntimeMethod_var);
		IL2CPP_END_FINALLY(77)
	} // end finally (depth: 1)
	IL2CPP_CLEANUP(77)
	{
		IL2CPP_JUMP_TBL(0x5B, IL_005b)
		IL2CPP_RETHROW_IF_UNHANDLED(Exception_t *)
	}

IL_005b:
	{
		// }
		return;
	}
}
// System.Void TagTriggerBox::TriggerEnter(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_TriggerEnter_mF486B13FD9FE6FB81B1E91EE2B9C095A759F94B4 (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other1, const RuntimeMethod* method)
{
	{
		// if (other.CompareTag(otherTag))
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_0 = ___other1;
		String_t* L_1 = __this->get_otherTag_6();
		NullCheck(L_0);
		bool L_2 = Component_CompareTag_mD074608D7FEC96A53C57A456BA613EE01C31D4B7(L_0, L_1, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_0022;
		}
	}
	{
		// _currentCount++;
		int32_t L_3 = __this->get__currentCount_10();
		__this->set__currentCount_10(((int32_t)il2cpp_codegen_add((int32_t)L_3, (int32_t)1)));
		// CheckCount();
		TagTriggerBox_CheckCount_m97D76A0692D80727F72F7A088BBC82F74AA49C0C(__this, /*hidden argument*/NULL);
	}

IL_0022:
	{
		// }
		return;
	}
}
// System.Void TagTriggerBox::TriggerExit(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_TriggerExit_m1EDA17A45A2162C13F382550D9FCB108382C077E (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other1, const RuntimeMethod* method)
{
	{
		// if (other.CompareTag(otherTag))
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_0 = ___other1;
		String_t* L_1 = __this->get_otherTag_6();
		NullCheck(L_0);
		bool L_2 = Component_CompareTag_mD074608D7FEC96A53C57A456BA613EE01C31D4B7(L_0, L_1, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_0022;
		}
	}
	{
		// _currentCount--;
		int32_t L_3 = __this->get__currentCount_10();
		__this->set__currentCount_10(((int32_t)il2cpp_codegen_subtract((int32_t)L_3, (int32_t)1)));
		// CheckCount();
		TagTriggerBox_CheckCount_m97D76A0692D80727F72F7A088BBC82F74AA49C0C(__this, /*hidden argument*/NULL);
	}

IL_0022:
	{
		// }
		return;
	}
}
// System.Void TagTriggerBox::CheckCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_CheckCount_m97D76A0692D80727F72F7A088BBC82F74AA49C0C (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method)
{
	{
		// if (isCountdown)
		bool L_0 = __this->get_isCountdown_9();
		if (!L_0)
		{
			goto IL_001f;
		}
	}
	{
		// if (Check())
		bool L_1 = TagTriggerBox_Check_m64CD2BEAB6F71A46A109D460D859D49BDF039430(__this, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_0018;
		}
	}
	{
		// StartCountdown();
		BaseLevelManager_StartCountdown_mD7337C6D145C6DBD823A07C65A82E46ECA5C9975(__this, (bool)0, /*hidden argument*/NULL);
		// }
		return;
	}

IL_0018:
	{
		// CancelCountdown();
		BaseLevelManager_CancelCountdown_m2389A96FA90B5CF477F2553624DCE0020F433DED(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_001f:
	{
		// if (Check())
		bool L_2 = TagTriggerBox_Check_m64CD2BEAB6F71A46A109D460D859D49BDF039430(__this, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_002d;
		}
	}
	{
		// Complete();
		BaseLevelManager_Complete_m43EC4E0B1DBA3929AB2202E5B1865676F5CBCD6A(__this, /*hidden argument*/NULL);
	}

IL_002d:
	{
		// }
		return;
	}
}
// System.Boolean TagTriggerBox::Check()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool TagTriggerBox_Check_m64CD2BEAB6F71A46A109D460D859D49BDF039430 (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method)
{
	int32_t V_0 = 0;
	{
		// switch (operatorType)
		int32_t L_0 = __this->get_operatorType_7();
		V_0 = L_0;
		int32_t L_1 = V_0;
		switch (L_1)
		{
			case 0:
			{
				goto IL_0023;
			}
			case 1:
			{
				goto IL_0032;
			}
			case 2:
			{
				goto IL_0044;
			}
			case 3:
			{
				goto IL_0053;
			}
			case 4:
			{
				goto IL_0065;
			}
		}
	}
	{
		goto IL_0074;
	}

IL_0023:
	{
		// return _currentCount > count;
		int32_t L_2 = __this->get__currentCount_10();
		int32_t L_3 = __this->get_count_8();
		return (bool)((((int32_t)L_2) > ((int32_t)L_3))? 1 : 0);
	}

IL_0032:
	{
		// return _currentCount >= count;
		int32_t L_4 = __this->get__currentCount_10();
		int32_t L_5 = __this->get_count_8();
		return (bool)((((int32_t)((((int32_t)L_4) < ((int32_t)L_5))? 1 : 0)) == ((int32_t)0))? 1 : 0);
	}

IL_0044:
	{
		// return _currentCount < count;
		int32_t L_6 = __this->get__currentCount_10();
		int32_t L_7 = __this->get_count_8();
		return (bool)((((int32_t)L_6) < ((int32_t)L_7))? 1 : 0);
	}

IL_0053:
	{
		// return _currentCount <= count;
		int32_t L_8 = __this->get__currentCount_10();
		int32_t L_9 = __this->get_count_8();
		return (bool)((((int32_t)((((int32_t)L_8) > ((int32_t)L_9))? 1 : 0)) == ((int32_t)0))? 1 : 0);
	}

IL_0065:
	{
		// return _currentCount == count;
		int32_t L_10 = __this->get__currentCount_10();
		int32_t L_11 = __this->get_count_8();
		return (bool)((((int32_t)L_10) == ((int32_t)L_11))? 1 : 0);
	}

IL_0074:
	{
		// return false;
		return (bool)0;
	}
}
// System.Void TagTriggerBox::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox__ctor_m9B7A66208736B0FAFFC2847C19773FAFF40ABACB (TagTriggerBox_tE24F334F4FD5936F3754A55B134DDFBD7E456535 * __this, const RuntimeMethod* method)
{
	{
		// [HideInInspector] public bool isCountdown = true;
		__this->set_isCountdown_9((bool)1);
		BaseLevelManager__ctor_m43A97BCD3CB092B3253EFBFB887AA5A81AB46FFA(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TempLine::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_Init_m279F9BE21944F7EAB783AB7239D13D96E2A8EA27 (TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * __this, float ___strokeWidth0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TempLine_Init_m279F9BE21944F7EAB783AB7239D13D96E2A8EA27_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineRenderer = GetComponent<LineRenderer>();
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_0 = Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E(__this, /*hidden argument*/Component_GetComponent_TisLineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3_m231E3248043D94B88068E20B8B19C5149D74155E_RuntimeMethod_var);
		__this->set__lineRenderer_4(L_0);
		// _lineRenderer.startWidth = strokeWidth;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_1 = __this->get__lineRenderer_4();
		float L_2 = ___strokeWidth0;
		NullCheck(L_1);
		LineRenderer_set_startWidth_mD680DED793DDE30025DD85C9058E8AC2E5E50ED6(L_1, L_2, /*hidden argument*/NULL);
		// _lineRenderer.endWidth = strokeWidth;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_3 = __this->get__lineRenderer_4();
		float L_4 = ___strokeWidth0;
		NullCheck(L_3);
		LineRenderer_set_endWidth_mFB8DD50957A4A3767F571D47403298E2AE257A48(L_3, L_4, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TempLine::UpdatePoints(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_UpdatePoints_mE251EAA2FF32661703EA249809D4EDEBC3B7C24C (TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * __this, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___startPoint0, Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  ___endPoint1, const RuntimeMethod* method)
{
	{
		// startPoint.z = -0.1f;
		(&___startPoint0)->set_z_4((-0.1f));
		// endPoint.z = -0.1f;
		(&___endPoint1)->set_z_4((-0.1f));
		// _lineRenderer.positionCount = 2;
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_0 = __this->get__lineRenderer_4();
		NullCheck(L_0);
		LineRenderer_set_positionCount_mFE47D750AF310FE3073C3F7A46FF116354EDA49F(L_0, 2, /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(0, startPoint);
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_1 = __this->get__lineRenderer_4();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_2 = ___startPoint0;
		NullCheck(L_1);
		LineRenderer_SetPosition_m34B4D85846C46404658B07BE930117A7A838F59B(L_1, 0, L_2, /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(1, endPoint);
		LineRenderer_tD225C480F28F28A4D737866474F21001B803B7C3 * L_3 = __this->get__lineRenderer_4();
		Vector3_tDCF05E21F632FE2BA260C06E0D10CA81513E6720  L_4 = ___endPoint1;
		NullCheck(L_3);
		LineRenderer_SetPosition_m34B4D85846C46404658B07BE930117A7A838F59B(L_3, 1, L_4, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TempLine::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine__ctor_m462D002A0B3164B56D6E92A03D64FEEB9A5E55ED (TempLine_tCFDD6BC0FBD042F174C03BFFB6F35179281E68AF * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TouchDownGravity::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity_Start_mD8083A22D87B4DC566DA8D19E364B8C540918E33 (TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TouchDownGravity_Start_mD8083A22D87B4DC566DA8D19E364B8C540918E33_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  V_0;
	memset((&V_0), 0, sizeof(V_0));
	Exception_t * __last_unhandled_exception = 0;
	NO_UNUSED_WARNING (__last_unhandled_exception);
	Exception_t * __exception_local = 0;
	NO_UNUSED_WARNING (__exception_local);
	void* __leave_targets_storage = alloca(sizeof(int32_t) * 1);
	il2cpp::utils::LeaveTargetStack __leave_targets(__leave_targets_storage);
	NO_UNUSED_WARNING (__leave_targets);
	{
		// foreach (var rigidbody2D in rigidbodyList)
		List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * L_0 = __this->get_rigidbodyList_4();
		NullCheck(L_0);
		Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  L_1 = List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457(L_0, /*hidden argument*/List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457_RuntimeMethod_var);
		V_0 = L_1;
	}

IL_000c:
	try
	{ // begin try (depth: 1)
		{
			goto IL_001b;
		}

IL_000e:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_2 = Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_inline((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_RuntimeMethod_var);
			// rigidbody2D.isKinematic = true;
			NullCheck(L_2);
			Rigidbody2D_set_isKinematic_mA7711684E1E1E25FA7C1A1FF297B6E45DFD03BEE(L_2, (bool)1, /*hidden argument*/NULL);
		}

IL_001b:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			bool L_3 = Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC_RuntimeMethod_var);
			if (L_3)
			{
				goto IL_000e;
			}
		}

IL_0024:
		{
			IL2CPP_LEAVE(0x34, FINALLY_0026);
		}
	} // end try (depth: 1)
	catch(Il2CppExceptionWrapper& e)
	{
		__last_unhandled_exception = (Exception_t *)e.ex;
		goto FINALLY_0026;
	}

FINALLY_0026:
	{ // begin finally (depth: 1)
		Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F_RuntimeMethod_var);
		IL2CPP_END_FINALLY(38)
	} // end finally (depth: 1)
	IL2CPP_CLEANUP(38)
	{
		IL2CPP_JUMP_TBL(0x34, IL_0034)
		IL2CPP_RETHROW_IF_UNHANDLED(Exception_t *)
	}

IL_0034:
	{
		// GetComponent<LineManager>().onTouchDown += OnTouchDown;
		LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * L_4 = Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F(__this, /*hidden argument*/Component_GetComponent_TisLineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF_m7B588DC05DC87C1998525955C00AEC97F7DBC40F_RuntimeMethod_var);
		LineManager_t2A119EA6CFC027D4B118F4774BDC23930FE6DDFF * L_5 = L_4;
		NullCheck(L_5);
		OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * L_6 = L_5->get_onTouchDown_12();
		OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E * L_7 = (OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E *)il2cpp_codegen_object_new(OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E_il2cpp_TypeInfo_var);
		OnTouchDown__ctor_m1DD66D07ACA5B6A904741B501F0579DA0C683165(L_7, __this, (intptr_t)((intptr_t)TouchDownGravity_OnTouchDown_m2BA81690F5FDB05DCD0B2CBBED3B97285B635896_RuntimeMethod_var), /*hidden argument*/NULL);
		Delegate_t * L_8 = Delegate_Combine_mC25D2F7DECAFBA6D9A2F9EBA8A77063F0658ECF1(L_6, L_7, /*hidden argument*/NULL);
		NullCheck(L_5);
		L_5->set_onTouchDown_12(((OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E *)CastclassSealed((RuntimeObject*)L_8, OnTouchDown_t86E71FB84BA636BC2D9DD177543473ADF56E181E_il2cpp_TypeInfo_var)));
		// }
		return;
	}
}
// System.Void TouchDownGravity::OnTouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity_OnTouchDown_m2BA81690F5FDB05DCD0B2CBBED3B97285B635896 (TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TouchDownGravity_OnTouchDown_m2BA81690F5FDB05DCD0B2CBBED3B97285B635896_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  V_0;
	memset((&V_0), 0, sizeof(V_0));
	Exception_t * __last_unhandled_exception = 0;
	NO_UNUSED_WARNING (__last_unhandled_exception);
	Exception_t * __exception_local = 0;
	NO_UNUSED_WARNING (__exception_local);
	void* __leave_targets_storage = alloca(sizeof(int32_t) * 1);
	il2cpp::utils::LeaveTargetStack __leave_targets(__leave_targets_storage);
	NO_UNUSED_WARNING (__leave_targets);
	{
		// foreach (var rigidbody2D in rigidbodyList)
		List_1_tB50CA57CD5918BF3026A6E1A2873B6699FDC3A8D * L_0 = __this->get_rigidbodyList_4();
		NullCheck(L_0);
		Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349  L_1 = List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457(L_0, /*hidden argument*/List_1_GetEnumerator_mFF552948A8FB385E37C12AAB7D05934DC7E0F457_RuntimeMethod_var);
		V_0 = L_1;
	}

IL_000c:
	try
	{ // begin try (depth: 1)
		{
			goto IL_001b;
		}

IL_000e:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			Rigidbody2D_tBDC6900A76D3C47E291446FF008D02B817C81CDE * L_2 = Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_inline((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_get_Current_mC1961094ED31779E5A9A1A0876179F8EF42E7D1B_RuntimeMethod_var);
			// rigidbody2D.isKinematic = false;
			NullCheck(L_2);
			Rigidbody2D_set_isKinematic_mA7711684E1E1E25FA7C1A1FF297B6E45DFD03BEE(L_2, (bool)0, /*hidden argument*/NULL);
		}

IL_001b:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			bool L_3 = Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_MoveNext_mF525E2764AFF1D57E49E9B390A57714F7DC3E0BC_RuntimeMethod_var);
			if (L_3)
			{
				goto IL_000e;
			}
		}

IL_0024:
		{
			IL2CPP_LEAVE(0x34, FINALLY_0026);
		}
	} // end try (depth: 1)
	catch(Il2CppExceptionWrapper& e)
	{
		__last_unhandled_exception = (Exception_t *)e.ex;
		goto FINALLY_0026;
	}

FINALLY_0026:
	{ // begin finally (depth: 1)
		Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F((Enumerator_tF5659C496AE7E68C03799A2639071E19CABDE349 *)(&V_0), /*hidden argument*/Enumerator_Dispose_m2FA247843800E639B8C6D09D3727AA1DD9E7FC5F_RuntimeMethod_var);
		IL2CPP_END_FINALLY(38)
	} // end finally (depth: 1)
	IL2CPP_CLEANUP(38)
	{
		IL2CPP_JUMP_TBL(0x34, IL_0034)
		IL2CPP_RETHROW_IF_UNHANDLED(Exception_t *)
	}

IL_0034:
	{
		// }
		return;
	}
}
// System.Void TouchDownGravity::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity__ctor_mF24F66519660AAC6BB138764859E23949E426468 (TouchDownGravity_t639A67BE333C0BA1761CE37C10B5483D61C7A449 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TriggerListener::OnTriggerEnter2D(UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerEnter2D_m36FE374A607E507ADBD5DC3A41110A2D5DD57F41 (TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * __this, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other0, const RuntimeMethod* method)
{
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B2_0 = NULL;
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B1_0 = NULL;
	{
		// onTriggerEnter?.Invoke(transform, other);
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_0 = __this->get_onTriggerEnter_4();
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m0EE6DD63814477637CC17E953341254D5E577FAC(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::OnTriggerStay2D(UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerStay2D_m4B5E611A9EA64B1BDC91ED8B8C4743F02E88A85E (TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * __this, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other0, const RuntimeMethod* method)
{
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B2_0 = NULL;
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B1_0 = NULL;
	{
		// onTriggerStay?.Invoke(transform, other);
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_0 = __this->get_onTriggerStay_5();
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m0EE6DD63814477637CC17E953341254D5E577FAC(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::OnTriggerExit2D(UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerExit2D_m34762846BE64ECD190E1AC6DEB8B3D9F8B08B6EE (TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * __this, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other0, const RuntimeMethod* method)
{
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B2_0 = NULL;
	Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * G_B1_0 = NULL;
	{
		// onTriggerExit?.Invoke(transform, other);
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_0 = __this->get_onTriggerExit_6();
		Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * L_1 = L_0;
		G_B1_0 = L_1;
		if (L_1)
		{
			G_B2_0 = L_1;
			goto IL_000b;
		}
	}
	{
		return;
	}

IL_000b:
	{
		Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * L_2 = Component_get_transform_m00F05BD782F920C301A7EBA480F3B7A904C07EC9(__this, /*hidden argument*/NULL);
		Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m0EE6DD63814477637CC17E953341254D5E577FAC(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener__ctor_mCCB8C3849541892F68ED7A1F3587BA1CCE01F8E0 (TriggerListener_t258137866FE9D9418AA1E7442DBE26B762378CAF * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mEAEC84B222C60319D593E456D769B3311DFCEF97(__this, /*hidden argument*/NULL);
		return;
	}
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TriggerListener_Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_mA1C7B0E8D647217A94E4F6D679C5AC51CADAD8B1 (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void TriggerListener_Callback::Invoke(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_m0EE6DD63814477637CC17E953341254D5E577FAC (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other1, const RuntimeMethod* method)
{
	DelegateU5BU5D_tDFCDEE2A6322F96C0FE49AF47E9ADB8C4B294E86* delegateArrayToInvoke = __this->get_delegates_11();
	Delegate_t** delegatesToInvoke;
	il2cpp_array_size_t length;
	if (delegateArrayToInvoke != NULL)
	{
		length = delegateArrayToInvoke->max_length;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(delegateArrayToInvoke->GetAddressAtUnchecked(0));
	}
	else
	{
		length = 1;
		delegatesToInvoke = reinterpret_cast<Delegate_t**>(&__this);
	}

	for (il2cpp_array_size_t i = 0; i < length; i++)
	{
		Delegate_t* currentDelegate = delegatesToInvoke[i];
		Il2CppMethodPointer targetMethodPointer = currentDelegate->get_method_ptr_0();
		RuntimeObject* targetThis = currentDelegate->get_m_target_2();
		RuntimeMethod* targetMethod = (RuntimeMethod*)(currentDelegate->get_method_3());
		if (!il2cpp_codegen_method_is_virtual(targetMethod))
		{
			il2cpp_codegen_raise_execution_engine_exception_if_method_is_not_found(targetMethod);
		}
		bool ___methodIsStatic = MethodIsStatic(targetMethod);
		int ___parameterCount = il2cpp_codegen_method_parameter_count(targetMethod);
		if (___methodIsStatic)
		{
			if (___parameterCount == 2)
			{
				// open
				typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
			else
			{
				// closed
				typedef void (*FunctionPointerType) (void*, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
			}
		}
		else if (___parameterCount != 2)
		{
			// open
			if (il2cpp_codegen_method_is_virtual(targetMethod) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker1< Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(targetMethod, ___self0, ___other1);
					else
						GenericVirtActionInvoker1< Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(targetMethod, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker1< Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), ___self0, ___other1);
					else
						VirtActionInvoker1< Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___other1) - 1), targetMethod);
				}
				typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
		}
		else
		{
			// closed
			if (targetThis != NULL && il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
					else
						GenericVirtActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), targetThis, ___self0, ___other1);
					else
						VirtActionInvoker2< Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), targetThis, ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___self0) - 1), ___other1, targetMethod);
				}
				if (targetThis == NULL)
				{
					typedef void (*FunctionPointerType) (Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (void*, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA *, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
				}
			}
		}
	}
}
// System.IAsyncResult TriggerListener_Callback::BeginInvoke(UnityEngine.Transform,UnityEngine.Collider2D,System.AsyncCallback,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* Callback_BeginInvoke_mBB2634B8F9986A814214719DEFEC9821B196305C (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, Transform_tBB9E78A2766C3C83599A8F66EDE7D1FCAFC66EDA * ___self0, Collider2D_tD64BE58E48B95D89D349FEAB54D0FE2EEBF83379 * ___other1, AsyncCallback_t3F3DA3BEDAEE81DD1D24125DF8EB30E85EE14DA4 * ___callback2, RuntimeObject * ___object3, const RuntimeMethod* method)
{
	void *__d_args[3] = {0};
	__d_args[0] = ___self0;
	__d_args[1] = ___other1;
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback2, (RuntimeObject*)___object3);
}
// System.Void TriggerListener_Callback::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_EndInvoke_m9E5BA3F9C3F8FC0708C4E37BB80470B11F66E50E (Callback_t57D54E05DF4688DB79EC8E5AB0DCDB484C76AD3B * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
{
	il2cpp_codegen_delegate_end_invoke((Il2CppAsyncResult*) ___result0, 0);
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  List_1_get_Item_m25A520345C0C68F6162996DAA85DA2282D656A12_gshared_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, int32_t ___index0, const RuntimeMethod* method)
{
	{
		int32_t L_0 = ___index0;
		int32_t L_1 = (int32_t)__this->get__size_2();
		if ((!(((uint32_t)L_0) >= ((uint32_t)L_1))))
		{
			goto IL_000e;
		}
	}
	{
		ThrowHelper_ThrowArgumentOutOfRangeException_mBA2AF20A35144E0C43CD721A22EAC9FCA15D6550(/*hidden argument*/NULL);
	}

IL_000e:
	{
		Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6* L_2 = (Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6*)__this->get__items_1();
		int32_t L_3 = ___index0;
		Vector2_tA85D2DD88578276CA8A8796756458277E72D073D  L_4 = IL2CPP_ARRAY_UNSAFE_LOAD((Vector2U5BU5D_tA065A07DFC060C1B8786BBAA5F3A6577CCEB27D6*)L_2, (int32_t)L_3);
		return L_4;
	}
}
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m87F20A52A2220CF33C91773164E5DF8CFC70FF7D_gshared_inline (List_1_t0737D51EB43DAAA1BDC9C2B83B393A4B9B9BE8EB * __this, const RuntimeMethod* method)
{
	{
		int32_t L_0 = (int32_t)__this->get__size_2();
		return L_0;
	}
}
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m507C9149FF7F83AAC72C29091E745D557DA47D22_gshared_inline (List_1_t05CC3C859AB5E6024394EF9A42E3E696628CA02D * __this, const RuntimeMethod* method)
{
	{
		int32_t L_0 = (int32_t)__this->get__size_2();
		return L_0;
	}
}
IL2CPP_EXTERN_C inline IL2CPP_METHOD_ATTR RuntimeObject * Enumerator_get_Current_mD7829C7E8CFBEDD463B15A951CDE9B90A12CC55C_gshared_inline (Enumerator_tE0C99528D3DCE5863566CE37BD94162A4C0431CD * __this, const RuntimeMethod* method)
{
	{
		RuntimeObject * L_0 = (RuntimeObject *)__this->get_current_3();
		return L_0;
	}
}
