#include "pch-cpp.hpp"

#ifndef _MSC_VER
# include <alloca.h>
#else
# include <malloc.h>
#endif


#include <limits>
#include <stdint.h>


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
struct AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269;
// BaseLevelManager
struct BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53;
// CameraManager
struct CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A;
// ColliderListener
struct ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75;
// CountdownTimeManager
struct CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843;
// System.DelegateData
struct DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288;
// DG.Tweening.EaseFunction
struct EaseFunction_tC7ECEFDCAE4EC041E6FD7AC7C021E7B7680EFEB9;
// UnityEngine.UI.FontData
struct FontData_t0F1E9B3ED8136CD40782AC9A6AFB69CAD127C738;
// GameManager
struct GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1;
// Line
struct Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A;
// LineManager
struct LineManager_tA2082DD0E526890137CB63339340AAF233E12A47;
// System.Reflection.MethodInfo
struct MethodInfo_t;
// UnityEngine.UI.RectMask2D
struct RectMask2D_tD909811991B341D752E4C978C89EFB80FA7A2B15;
// DG.Tweening.Sequence
struct Sequence_tE01FFFCA34A537CE2FF32EDAF451CDEC55A1399E;
// TagCollisionBox
struct TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08;
// TagTriggerBox
struct TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B;
// TempLine
struct TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC;
// TouchDownGravity
struct TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9;
// TriggerListener
struct TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86;
// UnityEngine.UI.VertexHelper
struct VertexHelper_tDE8B67D3B076061C4F8DF325B0D63ED2E5367E55;
// System.Void
struct Void_t700C6383A2A510C2CF4DD86DABD5CA9FF70ADAC5;
// UnityEngine.Camera/CameraCallback
struct CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D;
// ColliderListener/Callback
struct Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589;
// CountdownTimeManager/<>c__DisplayClass4_0
struct U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142;
// GameManager/<>c__DisplayClass13_0
struct U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A;
// LineManager/OnTouchDown
struct OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B;
// UnityEngine.UI.MaskableGraphic/CullStateChangedEvent
struct CullStateChangedEvent_t9B69755DEBEF041C3CC15C3604610BDD72856BD4;
// Timer/TimerManager
struct TimerManager_tE21CD68D7431527205A51347FA7A6E9D43B500CE;
// TriggerListener/Callback
struct Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A;
// DG.Tweening.Plugins.Core.ABSTweenPlugin`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct ABSTweenPlugin_3_t386D9A789641A64FBE9159E47534C6F504DF6BDD;
// System.Action`1<System.Single>
struct Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9;
// DG.Tweening.Core.DOGetter`1<UnityEngine.Vector3>
struct DOGetter_1_tE8D2419A0219EB945463B02351F4905C77235E1A;
// DG.Tweening.Core.DOSetter`1<UnityEngine.Vector3>
struct DOSetter_1_tAEE38AA9321AE4A0A4A4E5D496EA753BFB746B85;
// System.Collections.Generic.Dictionary`2<System.Object,System.Object>
struct Dictionary_2_tBD1E3221EBD04CEBDA49B84779912E91F56B958D;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanToken>
struct Dictionary_2_tA163BDA495829EA72DEEED1DD0B11D491BC760EB;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation>
struct Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146;
// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>
struct Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF;
// System.Collections.Generic.Dictionary`2<System.String,System.Object>
struct Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399;
// System.Collections.Generic.Dictionary`2<System.String,System.String>
struct Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5;
// System.Collections.Generic.IDictionary`2<System.String,LitJson.JsonData>
struct IDictionary_2_t8BBB28D078B437CC3C1D71CC926D2322E6BF76CD;
// System.Collections.Generic.IEnumerable`1<System.Object>
struct IEnumerable_1_t52B1AC8D9E5E1ED28DF6C46A37C9A1B00B394F9D;
// System.Collections.Generic.IEnumerable`1<System.String>
struct IEnumerable_1_tBD60400523D840591A17E4CBBACC79397F68FAA2;
// System.Collections.Generic.IEqualityComparer`1<System.String>
struct IEqualityComparer_1_tE6A65C5E45E33FD7D9849FD0914DE3AD32B68050;
// System.Collections.Generic.IList`1<LitJson.JsonData>
struct IList_1_t2B329F8C49E7E9B1A267350D36A2E0024A63E6B3;
// System.Collections.Generic.IList`1<System.Collections.Generic.KeyValuePair`2<System.String,LitJson.JsonData>>
struct IList_1_t17E1BD937C6042B76926C4528AC3C6BCE019276D;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,System.Object>
struct KeyCollection_t0043475CBB02FD67894529F3CAA818080A2F7A17;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,System.String>
struct KeyCollection_t52C81163A051BCD87A36FEF95F736DD600E2305D;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.Object,System.Object>
struct KeyCollection_tCA4820F8266AF4059CC5A14888D8195F0D797499;
// System.Collections.Generic.Dictionary`2/KeyCollection<System.String,Lean.Localization.LeanLanguage>
struct KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE;
// System.Collections.Generic.List`1<Lean.Localization.LeanLanguage>
struct List_1_tBC006DE383FC3009407933D46239E87A4558B8BD;
// System.Collections.Generic.List`1<Lean.Localization.LeanLocalization>
struct List_1_tC31BFE00801971FAC7E07E6164BFD959E0FB4646;
// System.Collections.Generic.List`1<Lean.Localization.LeanPrefab>
struct List_1_tBED3B4685D5FBE7FF1AE8DE27606610283BBEEBC;
// System.Collections.Generic.List`1<Line>
struct List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8;
// System.Collections.Generic.List`1<UnityEngine.Collider2D>
struct List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998;
// System.Collections.Generic.List`1<System.Object>
struct List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5;
// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>
struct List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1;
// System.Collections.Generic.List`1<UnityEngine.Vector2>
struct List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9;
// DG.Tweening.TweenCallback`1<System.Int32>
struct TweenCallback_1_t145CD5D30F08B617B445D2B1B79A7BAADC305B9B;
// UnityEngine.UI.CoroutineTween.TweenRunner`1<UnityEngine.UI.CoroutineTween.ColorTween>
struct TweenRunner_1_tD84B9953874682FCC36990AF2C54D748293908F3;
// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,System.Object>
struct ValueCollection_tB942A1033B750DCF04FE948413982D120FC69A4E;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,System.String>
struct ValueCollection_t9161A5C97376D261665798FA27DAFD5177305C81;
// System.Collections.Generic.Dictionary`2/ValueCollection<System.String,Lean.Localization.LeanLanguage>
struct ValueCollection_t0E7D088D45F777BAC30B068E0154DF05F916649D;
// System.Action
struct Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6;
// System.AsyncCallback
struct AsyncCallback_tA7921BEF974919C46FF8F9D9867C567B200BB0EA;
// UnityEngine.Behaviour
struct Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9;
// UnityEngine.Camera
struct Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C;
// UnityEngine.Canvas
struct Canvas_t2B7E56B7BDC287962E092755372E214ACB6393EA;
// UnityEngine.CanvasRenderer
struct CanvasRenderer_tCF8ABE659F7C3A6ED0D99A988D0BDFB651310F0E;
// System.Char[]
struct CharU5BU5D_t7B7FC5BC8091AA3B9CB0B29CDD80B5EE9254AA34;
// UnityEngine.CircleCollider2D
struct CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913;
// UnityEngine.Collider2D
struct Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722;
// UnityEngine.Collider2D[]
struct Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1;
// UnityEngine.Collision2D
struct Collision2D_t95B5FD331CE95276D3658140844190B485D26564;
// UnityEngine.Component
struct Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684;
// UnityEngine.ContactPoint2D[]
struct ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277;
// System.Delegate
struct Delegate_t;
// System.Delegate[]
struct DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8;
// System.Collections.Generic.Dictionary`2/Entry<System.String,Lean.Localization.LeanLanguage>[]
struct EntryU5BU5D_t2ABD1DCFA72AF3F829FD680BFB88CF8A428AEB0F;
// System.Collections.Generic.Dictionary`2/Entry<System.String,System.Object>[]
struct EntryU5BU5D_tDCA1A62E50C5B5A40FD6F44107088AF42F5671D2;
// System.Collections.Generic.Dictionary`2/Entry<System.String,System.String>[]
struct EntryU5BU5D_t52A654EA9927D1B5F56CA05CF209F2E4393C4510;
// UnityEngine.GameObject
struct GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319;
// System.IAsyncResult
struct IAsyncResult_tC9F97BF36FCF122D29D3101D80642278297BF370;
// System.Int32[]
struct Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32;
// LitJson.JsonData
struct JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E;
// UnityEngine.LineRenderer
struct LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967;
// Line[]
struct LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C;
// UnityEngine.Material
struct Material_t8927C00353A72755313F046D0CE85178AE8218EE;
// UnityEngine.Mesh
struct Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6;
// FlutterUnityPlugin.Message
struct Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E;
// UnityEngine.MonoBehaviour
struct MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A;
// UnityEngine.Object
struct Object_tF2F3778131EFF286AF62B7B013A170F95A91571A;
// System.Object[]
struct ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE;
// UnityEngine.PhysicsMaterial2D
struct PhysicsMaterial2D_tBB400C4D07B2AA7F4D3B7060E588C6D46B63EBBD;
// UnityEngine.PolygonCollider2D
struct PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D;
// UnityEngine.RaycastHit2D[]
struct RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09;
// UnityEngine.RectTransform
struct RectTransform_t8A6A306FB29A6C8C22010CF9040E319753571072;
// UnityEngine.Renderer
struct Renderer_t58147AB5B00224FE1460FD47542DC0DA7EC9378C;
// UnityEngine.Rigidbody2D
struct Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5;
// UnityEngine.Rigidbody2D[]
struct Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF;
// UnityEngine.SpriteRenderer
struct SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF;
// System.String
struct String_t;
// UnityEngine.UI.Text
struct Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1;
// UnityEngine.TextGenerator
struct TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70;
// UnityEngine.Texture2D
struct Texture2D_t9B604D0D8E28032123641A7E7338FA872E2698BF;
// Timer
struct Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A;
// UnityEngine.Transform
struct Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1;
// DG.Tweening.TweenCallback
struct TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB;
// System.Type
struct Type_t;
// UnityEngine.UIVertex[]
struct UIVertexU5BU5D_tE3D523C48DFEBC775876720DE2539A79FB7E5E5A;
// UnityEngine.Events.UnityAction
struct UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099;
// UnityEngine.Vector2[]
struct Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA;
// UnityEngine.Vector3[]
struct Vector3U5BU5D_t5FB88EAA33E46838BDC2ABDAEA3E8727491CB9E4;

IL2CPP_EXTERN_C RuntimeClass* Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Debug_tEB68BCBEB8EFD60F8043C67146DC05E7F50F374B_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Int32_tFDE5F8CD43D10453F6A2E0C77FE48C6CC7009046_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Mathf_t4D4AC358D24F6DDC32EC291DDE1DF2C3B752A194_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Physics2D_t1C1ECE6BA2F958C5C1440DDB9E9A5DAAA8F86D92_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C RuntimeClass* Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_il2cpp_TypeInfo_var;
IL2CPP_EXTERN_C String_t* _stringLiteral14806325BEB685D079B8F0D3521BE2ECDEA7B2D9;
IL2CPP_EXTERN_C String_t* _stringLiteral23DE1E906F1FC76998185695007FB138A32E707D;
IL2CPP_EXTERN_C String_t* _stringLiteral24666D12B26D83CDA472A1D4CB190888AF45663D;
IL2CPP_EXTERN_C String_t* _stringLiteral349FA204CA86D945AD80C6094949F73A2C8A919E;
IL2CPP_EXTERN_C String_t* _stringLiteral3B54D5F0F03ACBE9840196804CEC9C66F0027068;
IL2CPP_EXTERN_C String_t* _stringLiteral40520C6C0CC348857831C2B3A39A239335359FDD;
IL2CPP_EXTERN_C String_t* _stringLiteral42737D67B57D1AED1E18C475494BB867AD0AA192;
IL2CPP_EXTERN_C String_t* _stringLiteral4273B2AF645DA34F6A364A3D6F20C414FC23A41B;
IL2CPP_EXTERN_C String_t* _stringLiteral496025BE2639A7BBB035F1C89A00FD40990F451E;
IL2CPP_EXTERN_C String_t* _stringLiteral567121DC2C7CF7007C3952417075FC6D0C78C517;
IL2CPP_EXTERN_C String_t* _stringLiteral57EF13EEFA754AADD46B5F55F63F54CCBE2F5817;
IL2CPP_EXTERN_C String_t* _stringLiteral5D8680035BE790925076A087AB73E9FB073A0772;
IL2CPP_EXTERN_C String_t* _stringLiteral6669BE156DDE2C96481B324DF679DE9673764E73;
IL2CPP_EXTERN_C String_t* _stringLiteral73ED92A2DE5120A5716646E377BB552B3B4E51AF;
IL2CPP_EXTERN_C String_t* _stringLiteral74F6339622C989F3CA24CBBDC34A5609D7E00D57;
IL2CPP_EXTERN_C String_t* _stringLiteral8BAEDEC7D458D63B2CB8F478B5C286840693EAEF;
IL2CPP_EXTERN_C String_t* _stringLiteral92750D6EA4EB0CB42233555D063A8263C7732C56;
IL2CPP_EXTERN_C String_t* _stringLiteralA44A39671D4B7FA8FBE50D795EAB52248D5C5469;
IL2CPP_EXTERN_C String_t* _stringLiteralB2F3DA70C2CE72773CE37910D1EFC29ED48DCADA;
IL2CPP_EXTERN_C String_t* _stringLiteralB44F9C0AA7E0F29D9F26D9105A569C3CAC196A0C;
IL2CPP_EXTERN_C String_t* _stringLiteralBDB6C05B6359947C3D987B58F14DE8438A00585F;
IL2CPP_EXTERN_C String_t* _stringLiteralC6DE535D828F30C374EB3BE3FFDE520228FC3096;
IL2CPP_EXTERN_C String_t* _stringLiteralC7B4D926EF9532A71B25AEC040A33D52C926425F;
IL2CPP_EXTERN_C String_t* _stringLiteralCC1F7052057A1EC518E41F548AA4C5A4BA47C59D;
IL2CPP_EXTERN_C String_t* _stringLiteralD559C6D97E819D8E4EF7ACDC34C4E8D3DD314964;
IL2CPP_EXTERN_C String_t* _stringLiteralDA39A3EE5E6B4B0D3255BFEF95601890AFD80709;
IL2CPP_EXTERN_C String_t* _stringLiteralF3C6C902DBF80139640F6554F0C3392016A8ADF7;
IL2CPP_EXTERN_C String_t* _stringLiteralFB88456979AD39CC790508242A50D5814ABCF0C2;
IL2CPP_EXTERN_C String_t* _stringLiteralFCA001B0ACD7E9D57F0E0B7CB87A4B810138F72E;
IL2CPP_EXTERN_C const RuntimeMethod* Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisCamera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_mE17146EF5B0D8E9F9D2D2D94567BF211AD00D320_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisPolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D_m393AF5BD6B7E304443B69CBF5E6828814EFC0C55_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_m4E9E5E48D529420FAC117599819C02DB73FC7487_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponent_TisSpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF_m7224DFA0D29BF2205FEA6E432D9BCB4133F6E491_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Component_GetComponentsInChildren_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_mACF0E07ADEA1089A0F21EA9B0D17FBDC1EE7AB66_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2__ctor_mA6747E78BD4DF1D09D9091C1B3EBAE0FDB200666_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_get_Keys_m7F18709AD4125575C21A262DB4C3306ED278E97E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerable_Contains_TisString_t_mF5D1CEB77894D995EA265973B316CB977F08FDC5_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_m294D94445C6B1BCEC4787DFDFA96D4D2EC003F1B_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_MoveNext_m77A84A67EC65512A3F6A4EBD0D30BD578D80E3EC_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Enumerator_get_Current_mEB20DFA38EC90072D5715FA9816CFAD298C24FAD_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisCircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913_m30519347A747BEA31C5BC5AEB78071A2CFD5DF2D_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75_m9105F3053456E8A6EAFE19D353EB6E1CF358E50E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisLine_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A_mD5DB038AB2EAA32AC3389E3BF585EB80B8AB62DB_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisTempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC_m985D40A1FC699BDCAC68C2754C9AEBD0F5C3F613_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* GameObject_AddComponent_TisTriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86_m0AEA863FB20B5905CA07870C51BADDBA5340BA69_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Add_mA278023C4C9CE79307A26441CD62D1C9458DDEDF_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Clear_m83C824B451E84074F89C98CAA572E1610E6B4E3F_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_m959185EBEB67665D94A178B2245A005CE4612210_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1__ctor_mB00026ABED6F9D3FD0835F387684EF6E071248B1_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Count_m11D9E6348A2A71FCDB0DDE1EF1A9A12A9BFAC383_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagCollisionBox_CollisionEnter_m9580D31DC50F336542ED9939BC3C392C3A62C708_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagTriggerBox_TriggerEnter_m7D91B3F79D6A0140A3D5F6E7E33911D5658BC5F3_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TagTriggerBox_TriggerExit_m484BC0D9B8FEE185C6E6D5FF89250ACFFE8BA6D9_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* TouchDownGravity_OnTouchDown_m652A8AB99FFA3B6353CB607FC7C5D2F367211845_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_m2E7A2B85FCA296236B80536E36CEE03DB65566A1_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m3577779F43CC6A071159D3B0EC9391E784A8036E_RuntimeMethod_var;
IL2CPP_EXTERN_C const RuntimeMethod* U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m0E991AA01AF0F0AD345550D9FB1A30D719118428_RuntimeMethod_var;
IL2CPP_EXTERN_C const uint32_t AngleRange_Update_m18875039842049EC7333ECF5B3E691267D6AF5F8_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_OnDestroy_mD5DEFD50EA969CA13DD90BB78F48189E1A3EA589_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CameraManager_Start_m3A8F66B836B9A9BC419B62EF88451549BBC9CCD0_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_Awake_m7A80C769D0119F8A40BBD557599763B55F747642_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_SetText_m6DB19449D9D27B1AEFC1A104220D928032E851C7_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t CountdownTimeManager_StartTimer_m68A56C5DBBEBDC29F76389EF488BF30A008E9DF7_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Awake_m22F42B2A82708B10F652CAD8F2E0A4767110FF30_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Complete_m8B0480F6578FD458AA5928954E5B71565BC6A913_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_NextLevel_mF9B93F76112CE491F524EC65C6173A5D0A6B82EC_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Reset_mDB5964116D50761C3A15271C21CDB3E0340205FE_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendComplete_mEE657EF7B48BE39DAB1409929A721AD3047B775D_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendLevelTitle_mAD5A030604554F16D79D69D6A014778CBF70D654_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SendShow_m8958675CF7F88FE47B4EEED9698FA0A26A056012_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SetLanguage_m385E8F0CC888877ED89CA2413922D1EF27E3515E_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_SetLevelTipStatus_mFDFA336FC9C46D5AC15A9CEBFBEAF2DB162FEB1F_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager_StartLevel_m9D1EA11A6E80E3CA794482B6FCB63BD9F90F5BB1_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__GenerateTip_mDBD2AB40E13D2A70D6101D982633F621F54D828A_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__Reset_m31D6F6927CB80E688B9A85384218555096A1B4A8_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__SetLanguage_m5101BE54E55D24D6A4DBE20FFF85C452ECB878D1_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_ClearAll_mF90B9C2D189B8F6DD5817542A41AEF8A942CC473_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_GenerateLine_m89B5C25F8807BF9073C7316E92C37B6AFF484B82_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_GenerateTempLine_m2E0CCDB879648550EB525C7FE3483B21D272D350_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsValidDown_m65046435E04B501A8379AD2F4FB878441B7EEC12_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_IsValidMove_mFBAAE75890959E7F142EFEC601AC3F40CEBF814B_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_Start_mD8D8E4CCA1B5329A2290DF160AF607AE03419EC8_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchMove_mCB22BC47DDBD7C4E90C72E40DD908942ECFB5C67_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager_TouchUp_m8C432717B1EDF856FC354AEFD6373AE8716E1DAE_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t LineManager__ctor_m5DFCBA7F0C41264E2AF591AEC20B4336A74FE4B3_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_GetColliderPath_m03715AE6151DDF99631949F4D113818F28465953_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_Init_m1E4CDDCA81F216211E81A4A4A55CD66892CD4B23_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line_SetCollision_mD88A1A212D85EBFDBC75D85CEB1C1BD29C9557F4_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t Line__ctor_mD00E98DCEF49AA7829CB45B3F987B25DA6AA4892_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagCollisionBox_CollisionEnter_m9580D31DC50F336542ED9939BC3C392C3A62C708_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagCollisionBox_Start_mA36111CEE675DB9DD0C40A25DBCEC97D0D011DF0_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TagTriggerBox_Start_m79FBB750E084058E69A502BFC4AA52D745AA51D2_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TempLine_Init_m80D91628438D1D75B4309153E3EEC11A26A9C953_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TouchDownGravity_OnTouchDown_m652A8AB99FFA3B6353CB607FC7C5D2F367211845_MetadataUsageId;
IL2CPP_EXTERN_C const uint32_t TouchDownGravity_Start_m34E4EC64CBA1ED9D6D728885EE9D2F30CC3C1936_MetadataUsageId;
struct ContactPoint2D_t5A4C242ABAE740C565BF01A35CEE279058E66A62 ;
struct Delegate_t_marshaled_com;
struct Delegate_t_marshaled_pinvoke;

struct DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8;
struct RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09;
struct Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF;
struct Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA;

IL2CPP_EXTERN_C_BEGIN
IL2CPP_EXTERN_C_END

#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif

// <Module>
struct  U3CModuleU3E_tFDCAFCBB4B3431CFF2DC4D3E03FBFDF54EFF7E9A 
{
public:

public:
};


// System.Object


// CountdownTimeManager_<>c__DisplayClass4_0
struct  U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142  : public RuntimeObject
{
public:
	// System.Action CountdownTimeManager_<>c__DisplayClass4_0::onComplete
	Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ___onComplete_0;
	// CountdownTimeManager CountdownTimeManager_<>c__DisplayClass4_0::<>4__this
	CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * ___U3CU3E4__this_1;
	// System.Single CountdownTimeManager_<>c__DisplayClass4_0::duration
	float ___duration_2;

public:
	inline static int32_t get_offset_of_onComplete_0() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142, ___onComplete_0)); }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * get_onComplete_0() const { return ___onComplete_0; }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 ** get_address_of_onComplete_0() { return &___onComplete_0; }
	inline void set_onComplete_0(Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * value)
	{
		___onComplete_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onComplete_0), (void*)value);
	}

	inline static int32_t get_offset_of_U3CU3E4__this_1() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142, ___U3CU3E4__this_1)); }
	inline CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * get_U3CU3E4__this_1() const { return ___U3CU3E4__this_1; }
	inline CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 ** get_address_of_U3CU3E4__this_1() { return &___U3CU3E4__this_1; }
	inline void set_U3CU3E4__this_1(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * value)
	{
		___U3CU3E4__this_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___U3CU3E4__this_1), (void*)value);
	}

	inline static int32_t get_offset_of_duration_2() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142, ___duration_2)); }
	inline float get_duration_2() const { return ___duration_2; }
	inline float* get_address_of_duration_2() { return &___duration_2; }
	inline void set_duration_2(float value)
	{
		___duration_2 = value;
	}
};


// FlutterUnityPlugin.Message
struct  Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E  : public RuntimeObject
{
public:
	// System.Int32 FlutterUnityPlugin.Message::id
	int32_t ___id_0;
	// System.String FlutterUnityPlugin.Message::data
	String_t* ___data_1;

public:
	inline static int32_t get_offset_of_id_0() { return static_cast<int32_t>(offsetof(Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E, ___id_0)); }
	inline int32_t get_id_0() const { return ___id_0; }
	inline int32_t* get_address_of_id_0() { return &___id_0; }
	inline void set_id_0(int32_t value)
	{
		___id_0 = value;
	}

	inline static int32_t get_offset_of_data_1() { return static_cast<int32_t>(offsetof(Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E, ___data_1)); }
	inline String_t* get_data_1() const { return ___data_1; }
	inline String_t** get_address_of_data_1() { return &___data_1; }
	inline void set_data_1(String_t* value)
	{
		___data_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___data_1), (void*)value);
	}
};


// GameManager_<>c__DisplayClass13_0
struct  U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A  : public RuntimeObject
{
public:
	// GameManager GameManager_<>c__DisplayClass13_0::<>4__this
	GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * ___U3CU3E4__this_0;
	// System.String GameManager_<>c__DisplayClass13_0::levelId
	String_t* ___levelId_1;
	// UnityEngine.GameObject GameManager_<>c__DisplayClass13_0::nextLevelObj
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___nextLevelObj_2;

public:
	inline static int32_t get_offset_of_U3CU3E4__this_0() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A, ___U3CU3E4__this_0)); }
	inline GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * get_U3CU3E4__this_0() const { return ___U3CU3E4__this_0; }
	inline GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 ** get_address_of_U3CU3E4__this_0() { return &___U3CU3E4__this_0; }
	inline void set_U3CU3E4__this_0(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * value)
	{
		___U3CU3E4__this_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___U3CU3E4__this_0), (void*)value);
	}

	inline static int32_t get_offset_of_levelId_1() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A, ___levelId_1)); }
	inline String_t* get_levelId_1() const { return ___levelId_1; }
	inline String_t** get_address_of_levelId_1() { return &___levelId_1; }
	inline void set_levelId_1(String_t* value)
	{
		___levelId_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___levelId_1), (void*)value);
	}

	inline static int32_t get_offset_of_nextLevelObj_2() { return static_cast<int32_t>(offsetof(U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A, ___nextLevelObj_2)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get_nextLevelObj_2() const { return ___nextLevelObj_2; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of_nextLevelObj_2() { return &___nextLevelObj_2; }
	inline void set_nextLevelObj_2(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		___nextLevelObj_2 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___nextLevelObj_2), (void*)value);
	}
};

struct Il2CppArrayBounds;

// System.Array


// System.Collections.Generic.Dictionary`2_KeyCollection<System.String,Lean.Localization.LeanLanguage>
struct  KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE  : public RuntimeObject
{
public:
	// System.Collections.Generic.Dictionary`2<TKey,TValue> System.Collections.Generic.Dictionary`2_KeyCollection::dictionary
	Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * ___dictionary_0;

public:
	inline static int32_t get_offset_of_dictionary_0() { return static_cast<int32_t>(offsetof(KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE, ___dictionary_0)); }
	inline Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * get_dictionary_0() const { return ___dictionary_0; }
	inline Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF ** get_address_of_dictionary_0() { return &___dictionary_0; }
	inline void set_dictionary_0(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * value)
	{
		___dictionary_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___dictionary_0), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>
struct  Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_t2ABD1DCFA72AF3F829FD680BFB88CF8A428AEB0F* ___entries_1;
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
	KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_t0E7D088D45F777BAC30B068E0154DF05F916649D * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___buckets_0)); }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___entries_1)); }
	inline EntryU5BU5D_t2ABD1DCFA72AF3F829FD680BFB88CF8A428AEB0F* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_t2ABD1DCFA72AF3F829FD680BFB88CF8A428AEB0F** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_t2ABD1DCFA72AF3F829FD680BFB88CF8A428AEB0F* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___keys_7)); }
	inline KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ___values_8)); }
	inline ValueCollection_t0E7D088D45F777BAC30B068E0154DF05F916649D * get_values_8() const { return ___values_8; }
	inline ValueCollection_t0E7D088D45F777BAC30B068E0154DF05F916649D ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_t0E7D088D45F777BAC30B068E0154DF05F916649D * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,System.Object>
struct  Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_tDCA1A62E50C5B5A40FD6F44107088AF42F5671D2* ___entries_1;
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
	KeyCollection_t0043475CBB02FD67894529F3CAA818080A2F7A17 * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_tB942A1033B750DCF04FE948413982D120FC69A4E * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___buckets_0)); }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___entries_1)); }
	inline EntryU5BU5D_tDCA1A62E50C5B5A40FD6F44107088AF42F5671D2* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_tDCA1A62E50C5B5A40FD6F44107088AF42F5671D2** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_tDCA1A62E50C5B5A40FD6F44107088AF42F5671D2* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___keys_7)); }
	inline KeyCollection_t0043475CBB02FD67894529F3CAA818080A2F7A17 * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_t0043475CBB02FD67894529F3CAA818080A2F7A17 ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_t0043475CBB02FD67894529F3CAA818080A2F7A17 * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ___values_8)); }
	inline ValueCollection_tB942A1033B750DCF04FE948413982D120FC69A4E * get_values_8() const { return ___values_8; }
	inline ValueCollection_tB942A1033B750DCF04FE948413982D120FC69A4E ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_tB942A1033B750DCF04FE948413982D120FC69A4E * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.Dictionary`2<System.String,System.String>
struct  Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5  : public RuntimeObject
{
public:
	// System.Int32[] System.Collections.Generic.Dictionary`2::buckets
	Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* ___buckets_0;
	// System.Collections.Generic.Dictionary`2_Entry<TKey,TValue>[] System.Collections.Generic.Dictionary`2::entries
	EntryU5BU5D_t52A654EA9927D1B5F56CA05CF209F2E4393C4510* ___entries_1;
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
	KeyCollection_t52C81163A051BCD87A36FEF95F736DD600E2305D * ___keys_7;
	// System.Collections.Generic.Dictionary`2_ValueCollection<TKey,TValue> System.Collections.Generic.Dictionary`2::values
	ValueCollection_t9161A5C97376D261665798FA27DAFD5177305C81 * ___values_8;
	// System.Object System.Collections.Generic.Dictionary`2::_syncRoot
	RuntimeObject * ____syncRoot_9;

public:
	inline static int32_t get_offset_of_buckets_0() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___buckets_0)); }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* get_buckets_0() const { return ___buckets_0; }
	inline Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32** get_address_of_buckets_0() { return &___buckets_0; }
	inline void set_buckets_0(Int32U5BU5D_t70F1BDC14B1786481B176D6139A5E3B87DC54C32* value)
	{
		___buckets_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___buckets_0), (void*)value);
	}

	inline static int32_t get_offset_of_entries_1() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___entries_1)); }
	inline EntryU5BU5D_t52A654EA9927D1B5F56CA05CF209F2E4393C4510* get_entries_1() const { return ___entries_1; }
	inline EntryU5BU5D_t52A654EA9927D1B5F56CA05CF209F2E4393C4510** get_address_of_entries_1() { return &___entries_1; }
	inline void set_entries_1(EntryU5BU5D_t52A654EA9927D1B5F56CA05CF209F2E4393C4510* value)
	{
		___entries_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___entries_1), (void*)value);
	}

	inline static int32_t get_offset_of_count_2() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___count_2)); }
	inline int32_t get_count_2() const { return ___count_2; }
	inline int32_t* get_address_of_count_2() { return &___count_2; }
	inline void set_count_2(int32_t value)
	{
		___count_2 = value;
	}

	inline static int32_t get_offset_of_version_3() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___version_3)); }
	inline int32_t get_version_3() const { return ___version_3; }
	inline int32_t* get_address_of_version_3() { return &___version_3; }
	inline void set_version_3(int32_t value)
	{
		___version_3 = value;
	}

	inline static int32_t get_offset_of_freeList_4() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___freeList_4)); }
	inline int32_t get_freeList_4() const { return ___freeList_4; }
	inline int32_t* get_address_of_freeList_4() { return &___freeList_4; }
	inline void set_freeList_4(int32_t value)
	{
		___freeList_4 = value;
	}

	inline static int32_t get_offset_of_freeCount_5() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___freeCount_5)); }
	inline int32_t get_freeCount_5() const { return ___freeCount_5; }
	inline int32_t* get_address_of_freeCount_5() { return &___freeCount_5; }
	inline void set_freeCount_5(int32_t value)
	{
		___freeCount_5 = value;
	}

	inline static int32_t get_offset_of_comparer_6() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___comparer_6)); }
	inline RuntimeObject* get_comparer_6() const { return ___comparer_6; }
	inline RuntimeObject** get_address_of_comparer_6() { return &___comparer_6; }
	inline void set_comparer_6(RuntimeObject* value)
	{
		___comparer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___comparer_6), (void*)value);
	}

	inline static int32_t get_offset_of_keys_7() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___keys_7)); }
	inline KeyCollection_t52C81163A051BCD87A36FEF95F736DD600E2305D * get_keys_7() const { return ___keys_7; }
	inline KeyCollection_t52C81163A051BCD87A36FEF95F736DD600E2305D ** get_address_of_keys_7() { return &___keys_7; }
	inline void set_keys_7(KeyCollection_t52C81163A051BCD87A36FEF95F736DD600E2305D * value)
	{
		___keys_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___keys_7), (void*)value);
	}

	inline static int32_t get_offset_of_values_8() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ___values_8)); }
	inline ValueCollection_t9161A5C97376D261665798FA27DAFD5177305C81 * get_values_8() const { return ___values_8; }
	inline ValueCollection_t9161A5C97376D261665798FA27DAFD5177305C81 ** get_address_of_values_8() { return &___values_8; }
	inline void set_values_8(ValueCollection_t9161A5C97376D261665798FA27DAFD5177305C81 * value)
	{
		___values_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___values_8), (void*)value);
	}

	inline static int32_t get_offset_of__syncRoot_9() { return static_cast<int32_t>(offsetof(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5, ____syncRoot_9)); }
	inline RuntimeObject * get__syncRoot_9() const { return ____syncRoot_9; }
	inline RuntimeObject ** get_address_of__syncRoot_9() { return &____syncRoot_9; }
	inline void set__syncRoot_9(RuntimeObject * value)
	{
		____syncRoot_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_9), (void*)value);
	}
};


// System.Collections.Generic.List`1<Line>
struct  List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8, ____items_1)); }
	inline LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* get__items_1() const { return ____items_1; }
	inline LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8_StaticFields, ____emptyArray_5)); }
	inline LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* get__emptyArray_5() const { return ____emptyArray_5; }
	inline LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(LineU5BU5D_t1E52A88BD5FCF76DA189BCF57839E8C5A6E3EC4C* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<System.Object>
struct  List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5, ____items_1)); }
	inline ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* get__items_1() const { return ____items_1; }
	inline ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5_StaticFields, ____emptyArray_5)); }
	inline ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* get__emptyArray_5() const { return ____emptyArray_5; }
	inline ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Collider2D>
struct  List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998, ____items_1)); }
	inline Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* get__items_1() const { return ____items_1; }
	inline Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998_StaticFields, ____emptyArray_5)); }
	inline Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Collider2DU5BU5D_t00DF4453C28C5F1D2EE97FAE6CF865E53DE189D1* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>
struct  List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1, ____items_1)); }
	inline Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* get__items_1() const { return ____items_1; }
	inline Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1_StaticFields, ____emptyArray_5)); }
	inline Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* value)
	{
		____emptyArray_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____emptyArray_5), (void*)value);
	}
};


// System.Collections.Generic.List`1<UnityEngine.Vector2>
struct  List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9  : public RuntimeObject
{
public:
	// T[] System.Collections.Generic.List`1::_items
	Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* ____items_1;
	// System.Int32 System.Collections.Generic.List`1::_size
	int32_t ____size_2;
	// System.Int32 System.Collections.Generic.List`1::_version
	int32_t ____version_3;
	// System.Object System.Collections.Generic.List`1::_syncRoot
	RuntimeObject * ____syncRoot_4;

public:
	inline static int32_t get_offset_of__items_1() { return static_cast<int32_t>(offsetof(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9, ____items_1)); }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* get__items_1() const { return ____items_1; }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA** get_address_of__items_1() { return &____items_1; }
	inline void set__items_1(Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* value)
	{
		____items_1 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____items_1), (void*)value);
	}

	inline static int32_t get_offset_of__size_2() { return static_cast<int32_t>(offsetof(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9, ____size_2)); }
	inline int32_t get__size_2() const { return ____size_2; }
	inline int32_t* get_address_of__size_2() { return &____size_2; }
	inline void set__size_2(int32_t value)
	{
		____size_2 = value;
	}

	inline static int32_t get_offset_of__version_3() { return static_cast<int32_t>(offsetof(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9, ____version_3)); }
	inline int32_t get__version_3() const { return ____version_3; }
	inline int32_t* get_address_of__version_3() { return &____version_3; }
	inline void set__version_3(int32_t value)
	{
		____version_3 = value;
	}

	inline static int32_t get_offset_of__syncRoot_4() { return static_cast<int32_t>(offsetof(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9, ____syncRoot_4)); }
	inline RuntimeObject * get__syncRoot_4() const { return ____syncRoot_4; }
	inline RuntimeObject ** get_address_of__syncRoot_4() { return &____syncRoot_4; }
	inline void set__syncRoot_4(RuntimeObject * value)
	{
		____syncRoot_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____syncRoot_4), (void*)value);
	}
};

struct List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9_StaticFields
{
public:
	// T[] System.Collections.Generic.List`1::_emptyArray
	Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* ____emptyArray_5;

public:
	inline static int32_t get_offset_of__emptyArray_5() { return static_cast<int32_t>(offsetof(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9_StaticFields, ____emptyArray_5)); }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* get__emptyArray_5() const { return ____emptyArray_5; }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA** get_address_of__emptyArray_5() { return &____emptyArray_5; }
	inline void set__emptyArray_5(Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* value)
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
struct  ValueType_tDBF999C1B75C48C68621878250DBF6CDBCF51E52  : public RuntimeObject
{
public:

public:
};

// Native definition for P/Invoke marshalling of System.ValueType
struct ValueType_tDBF999C1B75C48C68621878250DBF6CDBCF51E52_marshaled_pinvoke
{
};
// Native definition for COM marshalling of System.ValueType
struct ValueType_tDBF999C1B75C48C68621878250DBF6CDBCF51E52_marshaled_com
{
};

// System.Boolean
struct  Boolean_t07D1E3F34E4813023D64F584DFF7B34C9D922F37 
{
public:
	// System.Boolean System.Boolean::m_value
	bool ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Boolean_t07D1E3F34E4813023D64F584DFF7B34C9D922F37, ___m_value_0)); }
	inline bool get_m_value_0() const { return ___m_value_0; }
	inline bool* get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(bool value)
	{
		___m_value_0 = value;
	}
};

struct Boolean_t07D1E3F34E4813023D64F584DFF7B34C9D922F37_StaticFields
{
public:
	// System.String System.Boolean::TrueString
	String_t* ___TrueString_5;
	// System.String System.Boolean::FalseString
	String_t* ___FalseString_6;

public:
	inline static int32_t get_offset_of_TrueString_5() { return static_cast<int32_t>(offsetof(Boolean_t07D1E3F34E4813023D64F584DFF7B34C9D922F37_StaticFields, ___TrueString_5)); }
	inline String_t* get_TrueString_5() const { return ___TrueString_5; }
	inline String_t** get_address_of_TrueString_5() { return &___TrueString_5; }
	inline void set_TrueString_5(String_t* value)
	{
		___TrueString_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___TrueString_5), (void*)value);
	}

	inline static int32_t get_offset_of_FalseString_6() { return static_cast<int32_t>(offsetof(Boolean_t07D1E3F34E4813023D64F584DFF7B34C9D922F37_StaticFields, ___FalseString_6)); }
	inline String_t* get_FalseString_6() const { return ___FalseString_6; }
	inline String_t** get_address_of_FalseString_6() { return &___FalseString_6; }
	inline void set_FalseString_6(String_t* value)
	{
		___FalseString_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___FalseString_6), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<Line>
struct  Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE, ___list_0)); }
	inline List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * get_list_0() const { return ___list_0; }
	inline List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE, ___current_3)); }
	inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * get_current_3() const { return ___current_3; }
	inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<System.Object>
struct  Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	RuntimeObject * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6, ___list_0)); }
	inline List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * get_list_0() const { return ___list_0; }
	inline List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6, ___current_3)); }
	inline RuntimeObject * get_current_3() const { return ___current_3; }
	inline RuntimeObject ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(RuntimeObject * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<UnityEngine.Collider2D>
struct  Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF, ___list_0)); }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * get_list_0() const { return ___list_0; }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF, ___current_3)); }
	inline Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * get_current_3() const { return ___current_3; }
	inline Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Collections.Generic.List`1_Enumerator<UnityEngine.Rigidbody2D>
struct  Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F 
{
public:
	// System.Collections.Generic.List`1<T> System.Collections.Generic.List`1_Enumerator::list
	List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * ___list_0;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::index
	int32_t ___index_1;
	// System.Int32 System.Collections.Generic.List`1_Enumerator::version
	int32_t ___version_2;
	// T System.Collections.Generic.List`1_Enumerator::current
	Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * ___current_3;

public:
	inline static int32_t get_offset_of_list_0() { return static_cast<int32_t>(offsetof(Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F, ___list_0)); }
	inline List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * get_list_0() const { return ___list_0; }
	inline List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 ** get_address_of_list_0() { return &___list_0; }
	inline void set_list_0(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * value)
	{
		___list_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___list_0), (void*)value);
	}

	inline static int32_t get_offset_of_index_1() { return static_cast<int32_t>(offsetof(Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F, ___index_1)); }
	inline int32_t get_index_1() const { return ___index_1; }
	inline int32_t* get_address_of_index_1() { return &___index_1; }
	inline void set_index_1(int32_t value)
	{
		___index_1 = value;
	}

	inline static int32_t get_offset_of_version_2() { return static_cast<int32_t>(offsetof(Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F, ___version_2)); }
	inline int32_t get_version_2() const { return ___version_2; }
	inline int32_t* get_address_of_version_2() { return &___version_2; }
	inline void set_version_2(int32_t value)
	{
		___version_2 = value;
	}

	inline static int32_t get_offset_of_current_3() { return static_cast<int32_t>(offsetof(Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F, ___current_3)); }
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * get_current_3() const { return ___current_3; }
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 ** get_address_of_current_3() { return &___current_3; }
	inline void set_current_3(Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * value)
	{
		___current_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___current_3), (void*)value);
	}
};


// System.Enum
struct  Enum_t23B90B40F60E677A8025267341651C94AE079CDA  : public ValueType_tDBF999C1B75C48C68621878250DBF6CDBCF51E52
{
public:

public:
};

struct Enum_t23B90B40F60E677A8025267341651C94AE079CDA_StaticFields
{
public:
	// System.Char[] System.Enum::enumSeperatorCharArray
	CharU5BU5D_t7B7FC5BC8091AA3B9CB0B29CDD80B5EE9254AA34* ___enumSeperatorCharArray_0;

public:
	inline static int32_t get_offset_of_enumSeperatorCharArray_0() { return static_cast<int32_t>(offsetof(Enum_t23B90B40F60E677A8025267341651C94AE079CDA_StaticFields, ___enumSeperatorCharArray_0)); }
	inline CharU5BU5D_t7B7FC5BC8091AA3B9CB0B29CDD80B5EE9254AA34* get_enumSeperatorCharArray_0() const { return ___enumSeperatorCharArray_0; }
	inline CharU5BU5D_t7B7FC5BC8091AA3B9CB0B29CDD80B5EE9254AA34** get_address_of_enumSeperatorCharArray_0() { return &___enumSeperatorCharArray_0; }
	inline void set_enumSeperatorCharArray_0(CharU5BU5D_t7B7FC5BC8091AA3B9CB0B29CDD80B5EE9254AA34* value)
	{
		___enumSeperatorCharArray_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___enumSeperatorCharArray_0), (void*)value);
	}
};

// Native definition for P/Invoke marshalling of System.Enum
struct Enum_t23B90B40F60E677A8025267341651C94AE079CDA_marshaled_pinvoke
{
};
// Native definition for COM marshalling of System.Enum
struct Enum_t23B90B40F60E677A8025267341651C94AE079CDA_marshaled_com
{
};

// System.Int32
struct  Int32_tFDE5F8CD43D10453F6A2E0C77FE48C6CC7009046 
{
public:
	// System.Int32 System.Int32::m_value
	int32_t ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Int32_tFDE5F8CD43D10453F6A2E0C77FE48C6CC7009046, ___m_value_0)); }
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
struct  Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A 
{
public:
	// T System.Nullable`1::value
	float ___value_0;
	// System.Boolean System.Nullable`1::has_value
	bool ___has_value_1;

public:
	inline static int32_t get_offset_of_value_0() { return static_cast<int32_t>(offsetof(Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A, ___value_0)); }
	inline float get_value_0() const { return ___value_0; }
	inline float* get_address_of_value_0() { return &___value_0; }
	inline void set_value_0(float value)
	{
		___value_0 = value;
	}

	inline static int32_t get_offset_of_has_value_1() { return static_cast<int32_t>(offsetof(Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A, ___has_value_1)); }
	inline bool get_has_value_1() const { return ___has_value_1; }
	inline bool* get_address_of_has_value_1() { return &___has_value_1; }
	inline void set_has_value_1(bool value)
	{
		___has_value_1 = value;
	}
};


// System.Single
struct  Single_tE07797BA3C98D4CA9B5A19413C19A76688AB899E 
{
public:
	// System.Single System.Single::m_value
	float ___m_value_0;

public:
	inline static int32_t get_offset_of_m_value_0() { return static_cast<int32_t>(offsetof(Single_tE07797BA3C98D4CA9B5A19413C19A76688AB899E, ___m_value_0)); }
	inline float get_m_value_0() const { return ___m_value_0; }
	inline float* get_address_of_m_value_0() { return &___m_value_0; }
	inline void set_m_value_0(float value)
	{
		___m_value_0 = value;
	}
};


// System.Void
struct  Void_t700C6383A2A510C2CF4DD86DABD5CA9FF70ADAC5 
{
public:
	union
	{
		struct
		{
		};
		uint8_t Void_t700C6383A2A510C2CF4DD86DABD5CA9FF70ADAC5__padding[1];
	};

public:
};


// UnityEngine.Color
struct  Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659 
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
	inline static int32_t get_offset_of_r_0() { return static_cast<int32_t>(offsetof(Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659, ___r_0)); }
	inline float get_r_0() const { return ___r_0; }
	inline float* get_address_of_r_0() { return &___r_0; }
	inline void set_r_0(float value)
	{
		___r_0 = value;
	}

	inline static int32_t get_offset_of_g_1() { return static_cast<int32_t>(offsetof(Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659, ___g_1)); }
	inline float get_g_1() const { return ___g_1; }
	inline float* get_address_of_g_1() { return &___g_1; }
	inline void set_g_1(float value)
	{
		___g_1 = value;
	}

	inline static int32_t get_offset_of_b_2() { return static_cast<int32_t>(offsetof(Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659, ___b_2)); }
	inline float get_b_2() const { return ___b_2; }
	inline float* get_address_of_b_2() { return &___b_2; }
	inline void set_b_2(float value)
	{
		___b_2 = value;
	}

	inline static int32_t get_offset_of_a_3() { return static_cast<int32_t>(offsetof(Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659, ___a_3)); }
	inline float get_a_3() const { return ___a_3; }
	inline float* get_address_of_a_3() { return &___a_3; }
	inline void set_a_3(float value)
	{
		___a_3 = value;
	}
};


// UnityEngine.Quaternion
struct  Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4 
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
	inline static int32_t get_offset_of_x_0() { return static_cast<int32_t>(offsetof(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4, ___x_0)); }
	inline float get_x_0() const { return ___x_0; }
	inline float* get_address_of_x_0() { return &___x_0; }
	inline void set_x_0(float value)
	{
		___x_0 = value;
	}

	inline static int32_t get_offset_of_y_1() { return static_cast<int32_t>(offsetof(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4, ___y_1)); }
	inline float get_y_1() const { return ___y_1; }
	inline float* get_address_of_y_1() { return &___y_1; }
	inline void set_y_1(float value)
	{
		___y_1 = value;
	}

	inline static int32_t get_offset_of_z_2() { return static_cast<int32_t>(offsetof(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4, ___z_2)); }
	inline float get_z_2() const { return ___z_2; }
	inline float* get_address_of_z_2() { return &___z_2; }
	inline void set_z_2(float value)
	{
		___z_2 = value;
	}

	inline static int32_t get_offset_of_w_3() { return static_cast<int32_t>(offsetof(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4, ___w_3)); }
	inline float get_w_3() const { return ___w_3; }
	inline float* get_address_of_w_3() { return &___w_3; }
	inline void set_w_3(float value)
	{
		___w_3 = value;
	}
};

struct Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4_StaticFields
{
public:
	// UnityEngine.Quaternion UnityEngine.Quaternion::identityQuaternion
	Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  ___identityQuaternion_4;

public:
	inline static int32_t get_offset_of_identityQuaternion_4() { return static_cast<int32_t>(offsetof(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4_StaticFields, ___identityQuaternion_4)); }
	inline Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  get_identityQuaternion_4() const { return ___identityQuaternion_4; }
	inline Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4 * get_address_of_identityQuaternion_4() { return &___identityQuaternion_4; }
	inline void set_identityQuaternion_4(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  value)
	{
		___identityQuaternion_4 = value;
	}
};


// UnityEngine.Vector2
struct  Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 
{
public:
	// System.Single UnityEngine.Vector2::x
	float ___x_0;
	// System.Single UnityEngine.Vector2::y
	float ___y_1;

public:
	inline static int32_t get_offset_of_x_0() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9, ___x_0)); }
	inline float get_x_0() const { return ___x_0; }
	inline float* get_address_of_x_0() { return &___x_0; }
	inline void set_x_0(float value)
	{
		___x_0 = value;
	}

	inline static int32_t get_offset_of_y_1() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9, ___y_1)); }
	inline float get_y_1() const { return ___y_1; }
	inline float* get_address_of_y_1() { return &___y_1; }
	inline void set_y_1(float value)
	{
		___y_1 = value;
	}
};

struct Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields
{
public:
	// UnityEngine.Vector2 UnityEngine.Vector2::zeroVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___zeroVector_2;
	// UnityEngine.Vector2 UnityEngine.Vector2::oneVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___oneVector_3;
	// UnityEngine.Vector2 UnityEngine.Vector2::upVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___upVector_4;
	// UnityEngine.Vector2 UnityEngine.Vector2::downVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___downVector_5;
	// UnityEngine.Vector2 UnityEngine.Vector2::leftVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___leftVector_6;
	// UnityEngine.Vector2 UnityEngine.Vector2::rightVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___rightVector_7;
	// UnityEngine.Vector2 UnityEngine.Vector2::positiveInfinityVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___positiveInfinityVector_8;
	// UnityEngine.Vector2 UnityEngine.Vector2::negativeInfinityVector
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___negativeInfinityVector_9;

public:
	inline static int32_t get_offset_of_zeroVector_2() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___zeroVector_2)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_zeroVector_2() const { return ___zeroVector_2; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_zeroVector_2() { return &___zeroVector_2; }
	inline void set_zeroVector_2(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___zeroVector_2 = value;
	}

	inline static int32_t get_offset_of_oneVector_3() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___oneVector_3)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_oneVector_3() const { return ___oneVector_3; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_oneVector_3() { return &___oneVector_3; }
	inline void set_oneVector_3(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___oneVector_3 = value;
	}

	inline static int32_t get_offset_of_upVector_4() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___upVector_4)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_upVector_4() const { return ___upVector_4; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_upVector_4() { return &___upVector_4; }
	inline void set_upVector_4(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___upVector_4 = value;
	}

	inline static int32_t get_offset_of_downVector_5() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___downVector_5)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_downVector_5() const { return ___downVector_5; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_downVector_5() { return &___downVector_5; }
	inline void set_downVector_5(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___downVector_5 = value;
	}

	inline static int32_t get_offset_of_leftVector_6() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___leftVector_6)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_leftVector_6() const { return ___leftVector_6; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_leftVector_6() { return &___leftVector_6; }
	inline void set_leftVector_6(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___leftVector_6 = value;
	}

	inline static int32_t get_offset_of_rightVector_7() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___rightVector_7)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_rightVector_7() const { return ___rightVector_7; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_rightVector_7() { return &___rightVector_7; }
	inline void set_rightVector_7(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___rightVector_7 = value;
	}

	inline static int32_t get_offset_of_positiveInfinityVector_8() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___positiveInfinityVector_8)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_positiveInfinityVector_8() const { return ___positiveInfinityVector_8; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_positiveInfinityVector_8() { return &___positiveInfinityVector_8; }
	inline void set_positiveInfinityVector_8(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___positiveInfinityVector_8 = value;
	}

	inline static int32_t get_offset_of_negativeInfinityVector_9() { return static_cast<int32_t>(offsetof(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_StaticFields, ___negativeInfinityVector_9)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_negativeInfinityVector_9() const { return ___negativeInfinityVector_9; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_negativeInfinityVector_9() { return &___negativeInfinityVector_9; }
	inline void set_negativeInfinityVector_9(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___negativeInfinityVector_9 = value;
	}
};


// UnityEngine.Vector3
struct  Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E 
{
public:
	// System.Single UnityEngine.Vector3::x
	float ___x_2;
	// System.Single UnityEngine.Vector3::y
	float ___y_3;
	// System.Single UnityEngine.Vector3::z
	float ___z_4;

public:
	inline static int32_t get_offset_of_x_2() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E, ___x_2)); }
	inline float get_x_2() const { return ___x_2; }
	inline float* get_address_of_x_2() { return &___x_2; }
	inline void set_x_2(float value)
	{
		___x_2 = value;
	}

	inline static int32_t get_offset_of_y_3() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E, ___y_3)); }
	inline float get_y_3() const { return ___y_3; }
	inline float* get_address_of_y_3() { return &___y_3; }
	inline void set_y_3(float value)
	{
		___y_3 = value;
	}

	inline static int32_t get_offset_of_z_4() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E, ___z_4)); }
	inline float get_z_4() const { return ___z_4; }
	inline float* get_address_of_z_4() { return &___z_4; }
	inline void set_z_4(float value)
	{
		___z_4 = value;
	}
};

struct Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields
{
public:
	// UnityEngine.Vector3 UnityEngine.Vector3::zeroVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___zeroVector_5;
	// UnityEngine.Vector3 UnityEngine.Vector3::oneVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___oneVector_6;
	// UnityEngine.Vector3 UnityEngine.Vector3::upVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___upVector_7;
	// UnityEngine.Vector3 UnityEngine.Vector3::downVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___downVector_8;
	// UnityEngine.Vector3 UnityEngine.Vector3::leftVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___leftVector_9;
	// UnityEngine.Vector3 UnityEngine.Vector3::rightVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___rightVector_10;
	// UnityEngine.Vector3 UnityEngine.Vector3::forwardVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___forwardVector_11;
	// UnityEngine.Vector3 UnityEngine.Vector3::backVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___backVector_12;
	// UnityEngine.Vector3 UnityEngine.Vector3::positiveInfinityVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___positiveInfinityVector_13;
	// UnityEngine.Vector3 UnityEngine.Vector3::negativeInfinityVector
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___negativeInfinityVector_14;

public:
	inline static int32_t get_offset_of_zeroVector_5() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___zeroVector_5)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_zeroVector_5() const { return ___zeroVector_5; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_zeroVector_5() { return &___zeroVector_5; }
	inline void set_zeroVector_5(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___zeroVector_5 = value;
	}

	inline static int32_t get_offset_of_oneVector_6() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___oneVector_6)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_oneVector_6() const { return ___oneVector_6; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_oneVector_6() { return &___oneVector_6; }
	inline void set_oneVector_6(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___oneVector_6 = value;
	}

	inline static int32_t get_offset_of_upVector_7() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___upVector_7)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_upVector_7() const { return ___upVector_7; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_upVector_7() { return &___upVector_7; }
	inline void set_upVector_7(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___upVector_7 = value;
	}

	inline static int32_t get_offset_of_downVector_8() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___downVector_8)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_downVector_8() const { return ___downVector_8; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_downVector_8() { return &___downVector_8; }
	inline void set_downVector_8(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___downVector_8 = value;
	}

	inline static int32_t get_offset_of_leftVector_9() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___leftVector_9)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_leftVector_9() const { return ___leftVector_9; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_leftVector_9() { return &___leftVector_9; }
	inline void set_leftVector_9(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___leftVector_9 = value;
	}

	inline static int32_t get_offset_of_rightVector_10() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___rightVector_10)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_rightVector_10() const { return ___rightVector_10; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_rightVector_10() { return &___rightVector_10; }
	inline void set_rightVector_10(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___rightVector_10 = value;
	}

	inline static int32_t get_offset_of_forwardVector_11() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___forwardVector_11)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_forwardVector_11() const { return ___forwardVector_11; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_forwardVector_11() { return &___forwardVector_11; }
	inline void set_forwardVector_11(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___forwardVector_11 = value;
	}

	inline static int32_t get_offset_of_backVector_12() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___backVector_12)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_backVector_12() const { return ___backVector_12; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_backVector_12() { return &___backVector_12; }
	inline void set_backVector_12(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___backVector_12 = value;
	}

	inline static int32_t get_offset_of_positiveInfinityVector_13() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___positiveInfinityVector_13)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_positiveInfinityVector_13() const { return ___positiveInfinityVector_13; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_positiveInfinityVector_13() { return &___positiveInfinityVector_13; }
	inline void set_positiveInfinityVector_13(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___positiveInfinityVector_13 = value;
	}

	inline static int32_t get_offset_of_negativeInfinityVector_14() { return static_cast<int32_t>(offsetof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_StaticFields, ___negativeInfinityVector_14)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_negativeInfinityVector_14() const { return ___negativeInfinityVector_14; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_negativeInfinityVector_14() { return &___negativeInfinityVector_14; }
	inline void set_negativeInfinityVector_14(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___negativeInfinityVector_14 = value;
	}
};


// UnityEngine.Vector4
struct  Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 
{
public:
	// System.Single UnityEngine.Vector4::x
	float ___x_1;
	// System.Single UnityEngine.Vector4::y
	float ___y_2;
	// System.Single UnityEngine.Vector4::z
	float ___z_3;
	// System.Single UnityEngine.Vector4::w
	float ___w_4;

public:
	inline static int32_t get_offset_of_x_1() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7, ___x_1)); }
	inline float get_x_1() const { return ___x_1; }
	inline float* get_address_of_x_1() { return &___x_1; }
	inline void set_x_1(float value)
	{
		___x_1 = value;
	}

	inline static int32_t get_offset_of_y_2() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7, ___y_2)); }
	inline float get_y_2() const { return ___y_2; }
	inline float* get_address_of_y_2() { return &___y_2; }
	inline void set_y_2(float value)
	{
		___y_2 = value;
	}

	inline static int32_t get_offset_of_z_3() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7, ___z_3)); }
	inline float get_z_3() const { return ___z_3; }
	inline float* get_address_of_z_3() { return &___z_3; }
	inline void set_z_3(float value)
	{
		___z_3 = value;
	}

	inline static int32_t get_offset_of_w_4() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7, ___w_4)); }
	inline float get_w_4() const { return ___w_4; }
	inline float* get_address_of_w_4() { return &___w_4; }
	inline void set_w_4(float value)
	{
		___w_4 = value;
	}
};

struct Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7_StaticFields
{
public:
	// UnityEngine.Vector4 UnityEngine.Vector4::zeroVector
	Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  ___zeroVector_5;
	// UnityEngine.Vector4 UnityEngine.Vector4::oneVector
	Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  ___oneVector_6;
	// UnityEngine.Vector4 UnityEngine.Vector4::positiveInfinityVector
	Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  ___positiveInfinityVector_7;
	// UnityEngine.Vector4 UnityEngine.Vector4::negativeInfinityVector
	Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  ___negativeInfinityVector_8;

public:
	inline static int32_t get_offset_of_zeroVector_5() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7_StaticFields, ___zeroVector_5)); }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  get_zeroVector_5() const { return ___zeroVector_5; }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 * get_address_of_zeroVector_5() { return &___zeroVector_5; }
	inline void set_zeroVector_5(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  value)
	{
		___zeroVector_5 = value;
	}

	inline static int32_t get_offset_of_oneVector_6() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7_StaticFields, ___oneVector_6)); }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  get_oneVector_6() const { return ___oneVector_6; }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 * get_address_of_oneVector_6() { return &___oneVector_6; }
	inline void set_oneVector_6(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  value)
	{
		___oneVector_6 = value;
	}

	inline static int32_t get_offset_of_positiveInfinityVector_7() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7_StaticFields, ___positiveInfinityVector_7)); }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  get_positiveInfinityVector_7() const { return ___positiveInfinityVector_7; }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 * get_address_of_positiveInfinityVector_7() { return &___positiveInfinityVector_7; }
	inline void set_positiveInfinityVector_7(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  value)
	{
		___positiveInfinityVector_7 = value;
	}

	inline static int32_t get_offset_of_negativeInfinityVector_8() { return static_cast<int32_t>(offsetof(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7_StaticFields, ___negativeInfinityVector_8)); }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  get_negativeInfinityVector_8() const { return ___negativeInfinityVector_8; }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 * get_address_of_negativeInfinityVector_8() { return &___negativeInfinityVector_8; }
	inline void set_negativeInfinityVector_8(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  value)
	{
		___negativeInfinityVector_8 = value;
	}
};


// DG.Tweening.AxisConstraint
struct  AxisConstraint_tA0D384964013674923F26C7DF2618FB76CD3D7F4 
{
public:
	// System.Int32 DG.Tweening.AxisConstraint::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(AxisConstraint_tA0D384964013674923F26C7DF2618FB76CD3D7F4, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.Core.Enums.SpecialStartupMode
struct  SpecialStartupMode_t0086D2AE798C217210762DD17C8D3572414ACD92 
{
public:
	// System.Int32 DG.Tweening.Core.Enums.SpecialStartupMode::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(SpecialStartupMode_t0086D2AE798C217210762DD17C8D3572414ACD92, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.Ease
struct  Ease_tB04D625230DDC5B40D74E825C8A9DBBE37A146B4 
{
public:
	// System.Int32 DG.Tweening.Ease::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(Ease_tB04D625230DDC5B40D74E825C8A9DBBE37A146B4, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.LoopType
struct  LoopType_tF807A5805F6A83F5228BE7D4E633B2572B1B859A 
{
public:
	// System.Int32 DG.Tweening.LoopType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(LoopType_tF807A5805F6A83F5228BE7D4E633B2572B1B859A, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.TweenType
struct  TweenType_tAB2DEC1268409EA172594368494218E51696EF5D 
{
public:
	// System.Int32 DG.Tweening.TweenType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(TweenType_tAB2DEC1268409EA172594368494218E51696EF5D, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// DG.Tweening.UpdateType
struct  UpdateType_t9D838506DD148F29E6183FB298E41921E51CC5ED 
{
public:
	// System.Int32 DG.Tweening.UpdateType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(UpdateType_t9D838506DD148F29E6183FB298E41921E51CC5ED, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// Lean.Localization.LeanLocalization_DetectType
struct  DetectType_t8CB4141C7D8A1349F1B88BA3943DBB719B93733B 
{
public:
	// System.Int32 Lean.Localization.LeanLocalization_DetectType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(DetectType_t8CB4141C7D8A1349F1B88BA3943DBB719B93733B, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// LitJson.JsonType
struct  JsonType_t328AFEFF23CD66BEEB01F08B24C8280B170C5548 
{
public:
	// System.Int32 LitJson.JsonType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(JsonType_t328AFEFF23CD66BEEB01F08B24C8280B170C5548, ___value___2)); }
	inline int32_t get_value___2() const { return ___value___2; }
	inline int32_t* get_address_of_value___2() { return &___value___2; }
	inline void set_value___2(int32_t value)
	{
		___value___2 = value;
	}
};


// OperatorType
struct  OperatorType_tA87089A25DA6F5B69D0A2640273AA6C201E4967A 
{
public:
	// System.Int32 OperatorType::value__
	int32_t ___value___2;

public:
	inline static int32_t get_offset_of_value___2() { return static_cast<int32_t>(offsetof(OperatorType_tA87089A25DA6F5B69D0A2640273AA6C201E4967A, ___value___2)); }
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
	DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 * ___data_9;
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
	inline DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 * get_data_9() const { return ___data_9; }
	inline DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 ** get_address_of_data_9() { return &___data_9; }
	inline void set_data_9(DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 * value)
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
	DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 * ___data_9;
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
	DelegateData_t17DD30660E330C49381DAA99F934BE75CB11F288 * ___data_9;
	int32_t ___method_is_virtual_10;
};

// Timer
struct  Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A  : public RuntimeObject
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
	Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ____onComplete_5;
	// System.Action`1<System.Single> Timer::_onUpdate
	Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * ____onUpdate_6;
	// System.Single Timer::_startTime
	float ____startTime_7;
	// System.Single Timer::_lastUpdateTime
	float ____lastUpdateTime_8;
	// System.Nullable`1<System.Single> Timer::_timeElapsedBeforeCancel
	Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  ____timeElapsedBeforeCancel_9;
	// System.Nullable`1<System.Single> Timer::_timeElapsedBeforePause
	Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  ____timeElapsedBeforePause_10;
	// UnityEngine.MonoBehaviour Timer::_autoDestroyOwner
	MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A * ____autoDestroyOwner_11;
	// System.Boolean Timer::_hasAutoDestroyOwner
	bool ____hasAutoDestroyOwner_12;

public:
	inline static int32_t get_offset_of_U3CdurationU3Ek__BackingField_0() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ___U3CdurationU3Ek__BackingField_0)); }
	inline float get_U3CdurationU3Ek__BackingField_0() const { return ___U3CdurationU3Ek__BackingField_0; }
	inline float* get_address_of_U3CdurationU3Ek__BackingField_0() { return &___U3CdurationU3Ek__BackingField_0; }
	inline void set_U3CdurationU3Ek__BackingField_0(float value)
	{
		___U3CdurationU3Ek__BackingField_0 = value;
	}

	inline static int32_t get_offset_of_U3CisLoopedU3Ek__BackingField_1() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ___U3CisLoopedU3Ek__BackingField_1)); }
	inline bool get_U3CisLoopedU3Ek__BackingField_1() const { return ___U3CisLoopedU3Ek__BackingField_1; }
	inline bool* get_address_of_U3CisLoopedU3Ek__BackingField_1() { return &___U3CisLoopedU3Ek__BackingField_1; }
	inline void set_U3CisLoopedU3Ek__BackingField_1(bool value)
	{
		___U3CisLoopedU3Ek__BackingField_1 = value;
	}

	inline static int32_t get_offset_of_U3CisCompletedU3Ek__BackingField_2() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ___U3CisCompletedU3Ek__BackingField_2)); }
	inline bool get_U3CisCompletedU3Ek__BackingField_2() const { return ___U3CisCompletedU3Ek__BackingField_2; }
	inline bool* get_address_of_U3CisCompletedU3Ek__BackingField_2() { return &___U3CisCompletedU3Ek__BackingField_2; }
	inline void set_U3CisCompletedU3Ek__BackingField_2(bool value)
	{
		___U3CisCompletedU3Ek__BackingField_2 = value;
	}

	inline static int32_t get_offset_of_U3CusesRealTimeU3Ek__BackingField_3() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ___U3CusesRealTimeU3Ek__BackingField_3)); }
	inline bool get_U3CusesRealTimeU3Ek__BackingField_3() const { return ___U3CusesRealTimeU3Ek__BackingField_3; }
	inline bool* get_address_of_U3CusesRealTimeU3Ek__BackingField_3() { return &___U3CusesRealTimeU3Ek__BackingField_3; }
	inline void set_U3CusesRealTimeU3Ek__BackingField_3(bool value)
	{
		___U3CusesRealTimeU3Ek__BackingField_3 = value;
	}

	inline static int32_t get_offset_of__onComplete_5() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____onComplete_5)); }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * get__onComplete_5() const { return ____onComplete_5; }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 ** get_address_of__onComplete_5() { return &____onComplete_5; }
	inline void set__onComplete_5(Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * value)
	{
		____onComplete_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____onComplete_5), (void*)value);
	}

	inline static int32_t get_offset_of__onUpdate_6() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____onUpdate_6)); }
	inline Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * get__onUpdate_6() const { return ____onUpdate_6; }
	inline Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 ** get_address_of__onUpdate_6() { return &____onUpdate_6; }
	inline void set__onUpdate_6(Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * value)
	{
		____onUpdate_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____onUpdate_6), (void*)value);
	}

	inline static int32_t get_offset_of__startTime_7() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____startTime_7)); }
	inline float get__startTime_7() const { return ____startTime_7; }
	inline float* get_address_of__startTime_7() { return &____startTime_7; }
	inline void set__startTime_7(float value)
	{
		____startTime_7 = value;
	}

	inline static int32_t get_offset_of__lastUpdateTime_8() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____lastUpdateTime_8)); }
	inline float get__lastUpdateTime_8() const { return ____lastUpdateTime_8; }
	inline float* get_address_of__lastUpdateTime_8() { return &____lastUpdateTime_8; }
	inline void set__lastUpdateTime_8(float value)
	{
		____lastUpdateTime_8 = value;
	}

	inline static int32_t get_offset_of__timeElapsedBeforeCancel_9() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____timeElapsedBeforeCancel_9)); }
	inline Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  get__timeElapsedBeforeCancel_9() const { return ____timeElapsedBeforeCancel_9; }
	inline Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A * get_address_of__timeElapsedBeforeCancel_9() { return &____timeElapsedBeforeCancel_9; }
	inline void set__timeElapsedBeforeCancel_9(Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  value)
	{
		____timeElapsedBeforeCancel_9 = value;
	}

	inline static int32_t get_offset_of__timeElapsedBeforePause_10() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____timeElapsedBeforePause_10)); }
	inline Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  get__timeElapsedBeforePause_10() const { return ____timeElapsedBeforePause_10; }
	inline Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A * get_address_of__timeElapsedBeforePause_10() { return &____timeElapsedBeforePause_10; }
	inline void set__timeElapsedBeforePause_10(Nullable_1_t0C4AC2E457C437FA106160547FD9BA5B50B1888A  value)
	{
		____timeElapsedBeforePause_10 = value;
	}

	inline static int32_t get_offset_of__autoDestroyOwner_11() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____autoDestroyOwner_11)); }
	inline MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A * get__autoDestroyOwner_11() const { return ____autoDestroyOwner_11; }
	inline MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A ** get_address_of__autoDestroyOwner_11() { return &____autoDestroyOwner_11; }
	inline void set__autoDestroyOwner_11(MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A * value)
	{
		____autoDestroyOwner_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____autoDestroyOwner_11), (void*)value);
	}

	inline static int32_t get_offset_of__hasAutoDestroyOwner_12() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A, ____hasAutoDestroyOwner_12)); }
	inline bool get__hasAutoDestroyOwner_12() const { return ____hasAutoDestroyOwner_12; }
	inline bool* get_address_of__hasAutoDestroyOwner_12() { return &____hasAutoDestroyOwner_12; }
	inline void set__hasAutoDestroyOwner_12(bool value)
	{
		____hasAutoDestroyOwner_12 = value;
	}
};

struct Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A_StaticFields
{
public:
	// Timer_TimerManager Timer::_manager
	TimerManager_tE21CD68D7431527205A51347FA7A6E9D43B500CE * ____manager_4;

public:
	inline static int32_t get_offset_of__manager_4() { return static_cast<int32_t>(offsetof(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A_StaticFields, ____manager_4)); }
	inline TimerManager_tE21CD68D7431527205A51347FA7A6E9D43B500CE * get__manager_4() const { return ____manager_4; }
	inline TimerManager_tE21CD68D7431527205A51347FA7A6E9D43B500CE ** get_address_of__manager_4() { return &____manager_4; }
	inline void set__manager_4(TimerManager_tE21CD68D7431527205A51347FA7A6E9D43B500CE * value)
	{
		____manager_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____manager_4), (void*)value);
	}
};


// UnityEngine.Collision2D
struct  Collision2D_t95B5FD331CE95276D3658140844190B485D26564  : public RuntimeObject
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
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_RelativeVelocity_4;
	// System.Int32 UnityEngine.Collision2D::m_Enabled
	int32_t ___m_Enabled_5;
	// System.Int32 UnityEngine.Collision2D::m_ContactCount
	int32_t ___m_ContactCount_6;
	// UnityEngine.ContactPoint2D[] UnityEngine.Collision2D::m_ReusedContacts
	ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* ___m_ReusedContacts_7;
	// UnityEngine.ContactPoint2D[] UnityEngine.Collision2D::m_LegacyContacts
	ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* ___m_LegacyContacts_8;

public:
	inline static int32_t get_offset_of_m_Collider_0() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_Collider_0)); }
	inline int32_t get_m_Collider_0() const { return ___m_Collider_0; }
	inline int32_t* get_address_of_m_Collider_0() { return &___m_Collider_0; }
	inline void set_m_Collider_0(int32_t value)
	{
		___m_Collider_0 = value;
	}

	inline static int32_t get_offset_of_m_OtherCollider_1() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_OtherCollider_1)); }
	inline int32_t get_m_OtherCollider_1() const { return ___m_OtherCollider_1; }
	inline int32_t* get_address_of_m_OtherCollider_1() { return &___m_OtherCollider_1; }
	inline void set_m_OtherCollider_1(int32_t value)
	{
		___m_OtherCollider_1 = value;
	}

	inline static int32_t get_offset_of_m_Rigidbody_2() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_Rigidbody_2)); }
	inline int32_t get_m_Rigidbody_2() const { return ___m_Rigidbody_2; }
	inline int32_t* get_address_of_m_Rigidbody_2() { return &___m_Rigidbody_2; }
	inline void set_m_Rigidbody_2(int32_t value)
	{
		___m_Rigidbody_2 = value;
	}

	inline static int32_t get_offset_of_m_OtherRigidbody_3() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_OtherRigidbody_3)); }
	inline int32_t get_m_OtherRigidbody_3() const { return ___m_OtherRigidbody_3; }
	inline int32_t* get_address_of_m_OtherRigidbody_3() { return &___m_OtherRigidbody_3; }
	inline void set_m_OtherRigidbody_3(int32_t value)
	{
		___m_OtherRigidbody_3 = value;
	}

	inline static int32_t get_offset_of_m_RelativeVelocity_4() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_RelativeVelocity_4)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_m_RelativeVelocity_4() const { return ___m_RelativeVelocity_4; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_m_RelativeVelocity_4() { return &___m_RelativeVelocity_4; }
	inline void set_m_RelativeVelocity_4(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___m_RelativeVelocity_4 = value;
	}

	inline static int32_t get_offset_of_m_Enabled_5() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_Enabled_5)); }
	inline int32_t get_m_Enabled_5() const { return ___m_Enabled_5; }
	inline int32_t* get_address_of_m_Enabled_5() { return &___m_Enabled_5; }
	inline void set_m_Enabled_5(int32_t value)
	{
		___m_Enabled_5 = value;
	}

	inline static int32_t get_offset_of_m_ContactCount_6() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_ContactCount_6)); }
	inline int32_t get_m_ContactCount_6() const { return ___m_ContactCount_6; }
	inline int32_t* get_address_of_m_ContactCount_6() { return &___m_ContactCount_6; }
	inline void set_m_ContactCount_6(int32_t value)
	{
		___m_ContactCount_6 = value;
	}

	inline static int32_t get_offset_of_m_ReusedContacts_7() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_ReusedContacts_7)); }
	inline ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* get_m_ReusedContacts_7() const { return ___m_ReusedContacts_7; }
	inline ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277** get_address_of_m_ReusedContacts_7() { return &___m_ReusedContacts_7; }
	inline void set_m_ReusedContacts_7(ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* value)
	{
		___m_ReusedContacts_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ReusedContacts_7), (void*)value);
	}

	inline static int32_t get_offset_of_m_LegacyContacts_8() { return static_cast<int32_t>(offsetof(Collision2D_t95B5FD331CE95276D3658140844190B485D26564, ___m_LegacyContacts_8)); }
	inline ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* get_m_LegacyContacts_8() const { return ___m_LegacyContacts_8; }
	inline ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277** get_address_of_m_LegacyContacts_8() { return &___m_LegacyContacts_8; }
	inline void set_m_LegacyContacts_8(ContactPoint2DU5BU5D_t7AE0F95E9BFC90DE859575689AA76B503D433277* value)
	{
		___m_LegacyContacts_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_LegacyContacts_8), (void*)value);
	}
};

// Native definition for P/Invoke marshalling of UnityEngine.Collision2D
struct Collision2D_t95B5FD331CE95276D3658140844190B485D26564_marshaled_pinvoke
{
	int32_t ___m_Collider_0;
	int32_t ___m_OtherCollider_1;
	int32_t ___m_Rigidbody_2;
	int32_t ___m_OtherRigidbody_3;
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_RelativeVelocity_4;
	int32_t ___m_Enabled_5;
	int32_t ___m_ContactCount_6;
	ContactPoint2D_t5A4C242ABAE740C565BF01A35CEE279058E66A62 * ___m_ReusedContacts_7;
	ContactPoint2D_t5A4C242ABAE740C565BF01A35CEE279058E66A62 * ___m_LegacyContacts_8;
};
// Native definition for COM marshalling of UnityEngine.Collision2D
struct Collision2D_t95B5FD331CE95276D3658140844190B485D26564_marshaled_com
{
	int32_t ___m_Collider_0;
	int32_t ___m_OtherCollider_1;
	int32_t ___m_Rigidbody_2;
	int32_t ___m_OtherRigidbody_3;
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_RelativeVelocity_4;
	int32_t ___m_Enabled_5;
	int32_t ___m_ContactCount_6;
	ContactPoint2D_t5A4C242ABAE740C565BF01A35CEE279058E66A62 * ___m_ReusedContacts_7;
	ContactPoint2D_t5A4C242ABAE740C565BF01A35CEE279058E66A62 * ___m_LegacyContacts_8;
};

// UnityEngine.Object
struct  Object_tF2F3778131EFF286AF62B7B013A170F95A91571A  : public RuntimeObject
{
public:
	// System.IntPtr UnityEngine.Object::m_CachedPtr
	intptr_t ___m_CachedPtr_0;

public:
	inline static int32_t get_offset_of_m_CachedPtr_0() { return static_cast<int32_t>(offsetof(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A, ___m_CachedPtr_0)); }
	inline intptr_t get_m_CachedPtr_0() const { return ___m_CachedPtr_0; }
	inline intptr_t* get_address_of_m_CachedPtr_0() { return &___m_CachedPtr_0; }
	inline void set_m_CachedPtr_0(intptr_t value)
	{
		___m_CachedPtr_0 = value;
	}
};

struct Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_StaticFields
{
public:
	// System.Int32 UnityEngine.Object::OffsetOfInstanceIDInCPlusPlusObject
	int32_t ___OffsetOfInstanceIDInCPlusPlusObject_1;

public:
	inline static int32_t get_offset_of_OffsetOfInstanceIDInCPlusPlusObject_1() { return static_cast<int32_t>(offsetof(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_StaticFields, ___OffsetOfInstanceIDInCPlusPlusObject_1)); }
	inline int32_t get_OffsetOfInstanceIDInCPlusPlusObject_1() const { return ___OffsetOfInstanceIDInCPlusPlusObject_1; }
	inline int32_t* get_address_of_OffsetOfInstanceIDInCPlusPlusObject_1() { return &___OffsetOfInstanceIDInCPlusPlusObject_1; }
	inline void set_OffsetOfInstanceIDInCPlusPlusObject_1(int32_t value)
	{
		___OffsetOfInstanceIDInCPlusPlusObject_1 = value;
	}
};

// Native definition for P/Invoke marshalling of UnityEngine.Object
struct Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_marshaled_pinvoke
{
	intptr_t ___m_CachedPtr_0;
};
// Native definition for COM marshalling of UnityEngine.Object
struct Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_marshaled_com
{
	intptr_t ___m_CachedPtr_0;
};

// UnityEngine.RaycastHit2D
struct  RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 
{
public:
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Centroid
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_Centroid_0;
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Point
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_Point_1;
	// UnityEngine.Vector2 UnityEngine.RaycastHit2D::m_Normal
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___m_Normal_2;
	// System.Single UnityEngine.RaycastHit2D::m_Distance
	float ___m_Distance_3;
	// System.Single UnityEngine.RaycastHit2D::m_Fraction
	float ___m_Fraction_4;
	// System.Int32 UnityEngine.RaycastHit2D::m_Collider
	int32_t ___m_Collider_5;

public:
	inline static int32_t get_offset_of_m_Centroid_0() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Centroid_0)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_m_Centroid_0() const { return ___m_Centroid_0; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_m_Centroid_0() { return &___m_Centroid_0; }
	inline void set_m_Centroid_0(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___m_Centroid_0 = value;
	}

	inline static int32_t get_offset_of_m_Point_1() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Point_1)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_m_Point_1() const { return ___m_Point_1; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_m_Point_1() { return &___m_Point_1; }
	inline void set_m_Point_1(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___m_Point_1 = value;
	}

	inline static int32_t get_offset_of_m_Normal_2() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Normal_2)); }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  get_m_Normal_2() const { return ___m_Normal_2; }
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * get_address_of_m_Normal_2() { return &___m_Normal_2; }
	inline void set_m_Normal_2(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		___m_Normal_2 = value;
	}

	inline static int32_t get_offset_of_m_Distance_3() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Distance_3)); }
	inline float get_m_Distance_3() const { return ___m_Distance_3; }
	inline float* get_address_of_m_Distance_3() { return &___m_Distance_3; }
	inline void set_m_Distance_3(float value)
	{
		___m_Distance_3 = value;
	}

	inline static int32_t get_offset_of_m_Fraction_4() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Fraction_4)); }
	inline float get_m_Fraction_4() const { return ___m_Fraction_4; }
	inline float* get_address_of_m_Fraction_4() { return &___m_Fraction_4; }
	inline void set_m_Fraction_4(float value)
	{
		___m_Fraction_4 = value;
	}

	inline static int32_t get_offset_of_m_Collider_5() { return static_cast<int32_t>(offsetof(RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4, ___m_Collider_5)); }
	inline int32_t get_m_Collider_5() const { return ___m_Collider_5; }
	inline int32_t* get_address_of_m_Collider_5() { return &___m_Collider_5; }
	inline void set_m_Collider_5(int32_t value)
	{
		___m_Collider_5 = value;
	}
};


// DG.Tweening.Core.ABSSequentiable
struct  ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76  : public RuntimeObject
{
public:
	// DG.Tweening.TweenType DG.Tweening.Core.ABSSequentiable::tweenType
	int32_t ___tweenType_0;
	// System.Single DG.Tweening.Core.ABSSequentiable::sequencedPosition
	float ___sequencedPosition_1;
	// System.Single DG.Tweening.Core.ABSSequentiable::sequencedEndPosition
	float ___sequencedEndPosition_2;
	// DG.Tweening.TweenCallback DG.Tweening.Core.ABSSequentiable::onStart
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onStart_3;

public:
	inline static int32_t get_offset_of_tweenType_0() { return static_cast<int32_t>(offsetof(ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76, ___tweenType_0)); }
	inline int32_t get_tweenType_0() const { return ___tweenType_0; }
	inline int32_t* get_address_of_tweenType_0() { return &___tweenType_0; }
	inline void set_tweenType_0(int32_t value)
	{
		___tweenType_0 = value;
	}

	inline static int32_t get_offset_of_sequencedPosition_1() { return static_cast<int32_t>(offsetof(ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76, ___sequencedPosition_1)); }
	inline float get_sequencedPosition_1() const { return ___sequencedPosition_1; }
	inline float* get_address_of_sequencedPosition_1() { return &___sequencedPosition_1; }
	inline void set_sequencedPosition_1(float value)
	{
		___sequencedPosition_1 = value;
	}

	inline static int32_t get_offset_of_sequencedEndPosition_2() { return static_cast<int32_t>(offsetof(ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76, ___sequencedEndPosition_2)); }
	inline float get_sequencedEndPosition_2() const { return ___sequencedEndPosition_2; }
	inline float* get_address_of_sequencedEndPosition_2() { return &___sequencedEndPosition_2; }
	inline void set_sequencedEndPosition_2(float value)
	{
		___sequencedEndPosition_2 = value;
	}

	inline static int32_t get_offset_of_onStart_3() { return static_cast<int32_t>(offsetof(ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76, ___onStart_3)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onStart_3() const { return ___onStart_3; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onStart_3() { return &___onStart_3; }
	inline void set_onStart_3(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onStart_3 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onStart_3), (void*)value);
	}
};


// DG.Tweening.Plugins.Options.VectorOptions
struct  VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB 
{
public:
	// DG.Tweening.AxisConstraint DG.Tweening.Plugins.Options.VectorOptions::axisConstraint
	int32_t ___axisConstraint_0;
	// System.Boolean DG.Tweening.Plugins.Options.VectorOptions::snapping
	bool ___snapping_1;

public:
	inline static int32_t get_offset_of_axisConstraint_0() { return static_cast<int32_t>(offsetof(VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB, ___axisConstraint_0)); }
	inline int32_t get_axisConstraint_0() const { return ___axisConstraint_0; }
	inline int32_t* get_address_of_axisConstraint_0() { return &___axisConstraint_0; }
	inline void set_axisConstraint_0(int32_t value)
	{
		___axisConstraint_0 = value;
	}

	inline static int32_t get_offset_of_snapping_1() { return static_cast<int32_t>(offsetof(VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB, ___snapping_1)); }
	inline bool get_snapping_1() const { return ___snapping_1; }
	inline bool* get_address_of_snapping_1() { return &___snapping_1; }
	inline void set_snapping_1(bool value)
	{
		___snapping_1 = value;
	}
};

// Native definition for P/Invoke marshalling of DG.Tweening.Plugins.Options.VectorOptions
struct VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB_marshaled_pinvoke
{
	int32_t ___axisConstraint_0;
	int32_t ___snapping_1;
};
// Native definition for COM marshalling of DG.Tweening.Plugins.Options.VectorOptions
struct VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB_marshaled_com
{
	int32_t ___axisConstraint_0;
	int32_t ___snapping_1;
};

// LitJson.JsonData
struct  JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E  : public RuntimeObject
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
	inline static int32_t get_offset_of_inst_array_0() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_array_0)); }
	inline RuntimeObject* get_inst_array_0() const { return ___inst_array_0; }
	inline RuntimeObject** get_address_of_inst_array_0() { return &___inst_array_0; }
	inline void set_inst_array_0(RuntimeObject* value)
	{
		___inst_array_0 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_array_0), (void*)value);
	}

	inline static int32_t get_offset_of_inst_boolean_1() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_boolean_1)); }
	inline bool get_inst_boolean_1() const { return ___inst_boolean_1; }
	inline bool* get_address_of_inst_boolean_1() { return &___inst_boolean_1; }
	inline void set_inst_boolean_1(bool value)
	{
		___inst_boolean_1 = value;
	}

	inline static int32_t get_offset_of_inst_double_2() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_double_2)); }
	inline double get_inst_double_2() const { return ___inst_double_2; }
	inline double* get_address_of_inst_double_2() { return &___inst_double_2; }
	inline void set_inst_double_2(double value)
	{
		___inst_double_2 = value;
	}

	inline static int32_t get_offset_of_inst_int_3() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_int_3)); }
	inline int32_t get_inst_int_3() const { return ___inst_int_3; }
	inline int32_t* get_address_of_inst_int_3() { return &___inst_int_3; }
	inline void set_inst_int_3(int32_t value)
	{
		___inst_int_3 = value;
	}

	inline static int32_t get_offset_of_inst_long_4() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_long_4)); }
	inline int64_t get_inst_long_4() const { return ___inst_long_4; }
	inline int64_t* get_address_of_inst_long_4() { return &___inst_long_4; }
	inline void set_inst_long_4(int64_t value)
	{
		___inst_long_4 = value;
	}

	inline static int32_t get_offset_of_inst_object_5() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_object_5)); }
	inline RuntimeObject* get_inst_object_5() const { return ___inst_object_5; }
	inline RuntimeObject** get_address_of_inst_object_5() { return &___inst_object_5; }
	inline void set_inst_object_5(RuntimeObject* value)
	{
		___inst_object_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_object_5), (void*)value);
	}

	inline static int32_t get_offset_of_inst_string_6() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___inst_string_6)); }
	inline String_t* get_inst_string_6() const { return ___inst_string_6; }
	inline String_t** get_address_of_inst_string_6() { return &___inst_string_6; }
	inline void set_inst_string_6(String_t* value)
	{
		___inst_string_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___inst_string_6), (void*)value);
	}

	inline static int32_t get_offset_of_json_7() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___json_7)); }
	inline String_t* get_json_7() const { return ___json_7; }
	inline String_t** get_address_of_json_7() { return &___json_7; }
	inline void set_json_7(String_t* value)
	{
		___json_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___json_7), (void*)value);
	}

	inline static int32_t get_offset_of_type_8() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___type_8)); }
	inline int32_t get_type_8() const { return ___type_8; }
	inline int32_t* get_address_of_type_8() { return &___type_8; }
	inline void set_type_8(int32_t value)
	{
		___type_8 = value;
	}

	inline static int32_t get_offset_of_object_list_9() { return static_cast<int32_t>(offsetof(JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E, ___object_list_9)); }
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
	DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* ___delegates_11;

public:
	inline static int32_t get_offset_of_delegates_11() { return static_cast<int32_t>(offsetof(MulticastDelegate_t, ___delegates_11)); }
	inline DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* get_delegates_11() const { return ___delegates_11; }
	inline DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8** get_address_of_delegates_11() { return &___delegates_11; }
	inline void set_delegates_11(DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* value)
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
struct  Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684  : public Object_tF2F3778131EFF286AF62B7B013A170F95A91571A
{
public:

public:
};


// UnityEngine.GameObject
struct  GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319  : public Object_tF2F3778131EFF286AF62B7B013A170F95A91571A
{
public:

public:
};


// UnityEngine.PhysicsMaterial2D
struct  PhysicsMaterial2D_tBB400C4D07B2AA7F4D3B7060E588C6D46B63EBBD  : public Object_tF2F3778131EFF286AF62B7B013A170F95A91571A
{
public:

public:
};


// ColliderListener_Callback
struct  Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589  : public MulticastDelegate_t
{
public:

public:
};


// DG.Tweening.Tween
struct  Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941  : public ABSSequentiable_t74F7F9AFFD39EE435A16A3E202A7872B46DA6C76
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
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onPlay_12;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onPause
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onPause_13;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onRewind
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onRewind_14;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onUpdate
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onUpdate_15;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onStepComplete
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onStepComplete_16;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onComplete
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onComplete_17;
	// DG.Tweening.TweenCallback DG.Tweening.Tween::onKill
	TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * ___onKill_18;
	// DG.Tweening.TweenCallback`1<System.Int32> DG.Tweening.Tween::onWaypointChange
	TweenCallback_1_t145CD5D30F08B617B445D2B1B79A7BAADC305B9B * ___onWaypointChange_19;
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
	EaseFunction_tC7ECEFDCAE4EC041E6FD7AC7C021E7B7680EFEB9 * ___customEase_31;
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
	Sequence_tE01FFFCA34A537CE2FF32EDAF451CDEC55A1399E * ___sequenceParent_40;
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
	inline static int32_t get_offset_of_timeScale_4() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___timeScale_4)); }
	inline float get_timeScale_4() const { return ___timeScale_4; }
	inline float* get_address_of_timeScale_4() { return &___timeScale_4; }
	inline void set_timeScale_4(float value)
	{
		___timeScale_4 = value;
	}

	inline static int32_t get_offset_of_isBackwards_5() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isBackwards_5)); }
	inline bool get_isBackwards_5() const { return ___isBackwards_5; }
	inline bool* get_address_of_isBackwards_5() { return &___isBackwards_5; }
	inline void set_isBackwards_5(bool value)
	{
		___isBackwards_5 = value;
	}

	inline static int32_t get_offset_of_id_6() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___id_6)); }
	inline RuntimeObject * get_id_6() const { return ___id_6; }
	inline RuntimeObject ** get_address_of_id_6() { return &___id_6; }
	inline void set_id_6(RuntimeObject * value)
	{
		___id_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___id_6), (void*)value);
	}

	inline static int32_t get_offset_of_stringId_7() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___stringId_7)); }
	inline String_t* get_stringId_7() const { return ___stringId_7; }
	inline String_t** get_address_of_stringId_7() { return &___stringId_7; }
	inline void set_stringId_7(String_t* value)
	{
		___stringId_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___stringId_7), (void*)value);
	}

	inline static int32_t get_offset_of_intId_8() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___intId_8)); }
	inline int32_t get_intId_8() const { return ___intId_8; }
	inline int32_t* get_address_of_intId_8() { return &___intId_8; }
	inline void set_intId_8(int32_t value)
	{
		___intId_8 = value;
	}

	inline static int32_t get_offset_of_target_9() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___target_9)); }
	inline RuntimeObject * get_target_9() const { return ___target_9; }
	inline RuntimeObject ** get_address_of_target_9() { return &___target_9; }
	inline void set_target_9(RuntimeObject * value)
	{
		___target_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___target_9), (void*)value);
	}

	inline static int32_t get_offset_of_updateType_10() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___updateType_10)); }
	inline int32_t get_updateType_10() const { return ___updateType_10; }
	inline int32_t* get_address_of_updateType_10() { return &___updateType_10; }
	inline void set_updateType_10(int32_t value)
	{
		___updateType_10 = value;
	}

	inline static int32_t get_offset_of_isIndependentUpdate_11() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isIndependentUpdate_11)); }
	inline bool get_isIndependentUpdate_11() const { return ___isIndependentUpdate_11; }
	inline bool* get_address_of_isIndependentUpdate_11() { return &___isIndependentUpdate_11; }
	inline void set_isIndependentUpdate_11(bool value)
	{
		___isIndependentUpdate_11 = value;
	}

	inline static int32_t get_offset_of_onPlay_12() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onPlay_12)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onPlay_12() const { return ___onPlay_12; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onPlay_12() { return &___onPlay_12; }
	inline void set_onPlay_12(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onPlay_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPlay_12), (void*)value);
	}

	inline static int32_t get_offset_of_onPause_13() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onPause_13)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onPause_13() const { return ___onPause_13; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onPause_13() { return &___onPause_13; }
	inline void set_onPause_13(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onPause_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPause_13), (void*)value);
	}

	inline static int32_t get_offset_of_onRewind_14() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onRewind_14)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onRewind_14() const { return ___onRewind_14; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onRewind_14() { return &___onRewind_14; }
	inline void set_onRewind_14(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onRewind_14 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onRewind_14), (void*)value);
	}

	inline static int32_t get_offset_of_onUpdate_15() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onUpdate_15)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onUpdate_15() const { return ___onUpdate_15; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onUpdate_15() { return &___onUpdate_15; }
	inline void set_onUpdate_15(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onUpdate_15 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onUpdate_15), (void*)value);
	}

	inline static int32_t get_offset_of_onStepComplete_16() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onStepComplete_16)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onStepComplete_16() const { return ___onStepComplete_16; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onStepComplete_16() { return &___onStepComplete_16; }
	inline void set_onStepComplete_16(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onStepComplete_16 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onStepComplete_16), (void*)value);
	}

	inline static int32_t get_offset_of_onComplete_17() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onComplete_17)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onComplete_17() const { return ___onComplete_17; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onComplete_17() { return &___onComplete_17; }
	inline void set_onComplete_17(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onComplete_17 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onComplete_17), (void*)value);
	}

	inline static int32_t get_offset_of_onKill_18() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onKill_18)); }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * get_onKill_18() const { return ___onKill_18; }
	inline TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB ** get_address_of_onKill_18() { return &___onKill_18; }
	inline void set_onKill_18(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * value)
	{
		___onKill_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onKill_18), (void*)value);
	}

	inline static int32_t get_offset_of_onWaypointChange_19() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___onWaypointChange_19)); }
	inline TweenCallback_1_t145CD5D30F08B617B445D2B1B79A7BAADC305B9B * get_onWaypointChange_19() const { return ___onWaypointChange_19; }
	inline TweenCallback_1_t145CD5D30F08B617B445D2B1B79A7BAADC305B9B ** get_address_of_onWaypointChange_19() { return &___onWaypointChange_19; }
	inline void set_onWaypointChange_19(TweenCallback_1_t145CD5D30F08B617B445D2B1B79A7BAADC305B9B * value)
	{
		___onWaypointChange_19 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onWaypointChange_19), (void*)value);
	}

	inline static int32_t get_offset_of_isFrom_20() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isFrom_20)); }
	inline bool get_isFrom_20() const { return ___isFrom_20; }
	inline bool* get_address_of_isFrom_20() { return &___isFrom_20; }
	inline void set_isFrom_20(bool value)
	{
		___isFrom_20 = value;
	}

	inline static int32_t get_offset_of_isBlendable_21() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isBlendable_21)); }
	inline bool get_isBlendable_21() const { return ___isBlendable_21; }
	inline bool* get_address_of_isBlendable_21() { return &___isBlendable_21; }
	inline void set_isBlendable_21(bool value)
	{
		___isBlendable_21 = value;
	}

	inline static int32_t get_offset_of_isRecyclable_22() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isRecyclable_22)); }
	inline bool get_isRecyclable_22() const { return ___isRecyclable_22; }
	inline bool* get_address_of_isRecyclable_22() { return &___isRecyclable_22; }
	inline void set_isRecyclable_22(bool value)
	{
		___isRecyclable_22 = value;
	}

	inline static int32_t get_offset_of_isSpeedBased_23() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isSpeedBased_23)); }
	inline bool get_isSpeedBased_23() const { return ___isSpeedBased_23; }
	inline bool* get_address_of_isSpeedBased_23() { return &___isSpeedBased_23; }
	inline void set_isSpeedBased_23(bool value)
	{
		___isSpeedBased_23 = value;
	}

	inline static int32_t get_offset_of_autoKill_24() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___autoKill_24)); }
	inline bool get_autoKill_24() const { return ___autoKill_24; }
	inline bool* get_address_of_autoKill_24() { return &___autoKill_24; }
	inline void set_autoKill_24(bool value)
	{
		___autoKill_24 = value;
	}

	inline static int32_t get_offset_of_duration_25() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___duration_25)); }
	inline float get_duration_25() const { return ___duration_25; }
	inline float* get_address_of_duration_25() { return &___duration_25; }
	inline void set_duration_25(float value)
	{
		___duration_25 = value;
	}

	inline static int32_t get_offset_of_loops_26() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___loops_26)); }
	inline int32_t get_loops_26() const { return ___loops_26; }
	inline int32_t* get_address_of_loops_26() { return &___loops_26; }
	inline void set_loops_26(int32_t value)
	{
		___loops_26 = value;
	}

	inline static int32_t get_offset_of_loopType_27() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___loopType_27)); }
	inline int32_t get_loopType_27() const { return ___loopType_27; }
	inline int32_t* get_address_of_loopType_27() { return &___loopType_27; }
	inline void set_loopType_27(int32_t value)
	{
		___loopType_27 = value;
	}

	inline static int32_t get_offset_of_delay_28() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___delay_28)); }
	inline float get_delay_28() const { return ___delay_28; }
	inline float* get_address_of_delay_28() { return &___delay_28; }
	inline void set_delay_28(float value)
	{
		___delay_28 = value;
	}

	inline static int32_t get_offset_of_U3CisRelativeU3Ek__BackingField_29() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___U3CisRelativeU3Ek__BackingField_29)); }
	inline bool get_U3CisRelativeU3Ek__BackingField_29() const { return ___U3CisRelativeU3Ek__BackingField_29; }
	inline bool* get_address_of_U3CisRelativeU3Ek__BackingField_29() { return &___U3CisRelativeU3Ek__BackingField_29; }
	inline void set_U3CisRelativeU3Ek__BackingField_29(bool value)
	{
		___U3CisRelativeU3Ek__BackingField_29 = value;
	}

	inline static int32_t get_offset_of_easeType_30() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___easeType_30)); }
	inline int32_t get_easeType_30() const { return ___easeType_30; }
	inline int32_t* get_address_of_easeType_30() { return &___easeType_30; }
	inline void set_easeType_30(int32_t value)
	{
		___easeType_30 = value;
	}

	inline static int32_t get_offset_of_customEase_31() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___customEase_31)); }
	inline EaseFunction_tC7ECEFDCAE4EC041E6FD7AC7C021E7B7680EFEB9 * get_customEase_31() const { return ___customEase_31; }
	inline EaseFunction_tC7ECEFDCAE4EC041E6FD7AC7C021E7B7680EFEB9 ** get_address_of_customEase_31() { return &___customEase_31; }
	inline void set_customEase_31(EaseFunction_tC7ECEFDCAE4EC041E6FD7AC7C021E7B7680EFEB9 * value)
	{
		___customEase_31 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___customEase_31), (void*)value);
	}

	inline static int32_t get_offset_of_easeOvershootOrAmplitude_32() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___easeOvershootOrAmplitude_32)); }
	inline float get_easeOvershootOrAmplitude_32() const { return ___easeOvershootOrAmplitude_32; }
	inline float* get_address_of_easeOvershootOrAmplitude_32() { return &___easeOvershootOrAmplitude_32; }
	inline void set_easeOvershootOrAmplitude_32(float value)
	{
		___easeOvershootOrAmplitude_32 = value;
	}

	inline static int32_t get_offset_of_easePeriod_33() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___easePeriod_33)); }
	inline float get_easePeriod_33() const { return ___easePeriod_33; }
	inline float* get_address_of_easePeriod_33() { return &___easePeriod_33; }
	inline void set_easePeriod_33(float value)
	{
		___easePeriod_33 = value;
	}

	inline static int32_t get_offset_of_debugTargetId_34() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___debugTargetId_34)); }
	inline String_t* get_debugTargetId_34() const { return ___debugTargetId_34; }
	inline String_t** get_address_of_debugTargetId_34() { return &___debugTargetId_34; }
	inline void set_debugTargetId_34(String_t* value)
	{
		___debugTargetId_34 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___debugTargetId_34), (void*)value);
	}

	inline static int32_t get_offset_of_typeofT1_35() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___typeofT1_35)); }
	inline Type_t * get_typeofT1_35() const { return ___typeofT1_35; }
	inline Type_t ** get_address_of_typeofT1_35() { return &___typeofT1_35; }
	inline void set_typeofT1_35(Type_t * value)
	{
		___typeofT1_35 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofT1_35), (void*)value);
	}

	inline static int32_t get_offset_of_typeofT2_36() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___typeofT2_36)); }
	inline Type_t * get_typeofT2_36() const { return ___typeofT2_36; }
	inline Type_t ** get_address_of_typeofT2_36() { return &___typeofT2_36; }
	inline void set_typeofT2_36(Type_t * value)
	{
		___typeofT2_36 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofT2_36), (void*)value);
	}

	inline static int32_t get_offset_of_typeofTPlugOptions_37() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___typeofTPlugOptions_37)); }
	inline Type_t * get_typeofTPlugOptions_37() const { return ___typeofTPlugOptions_37; }
	inline Type_t ** get_address_of_typeofTPlugOptions_37() { return &___typeofTPlugOptions_37; }
	inline void set_typeofTPlugOptions_37(Type_t * value)
	{
		___typeofTPlugOptions_37 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___typeofTPlugOptions_37), (void*)value);
	}

	inline static int32_t get_offset_of_U3CactiveU3Ek__BackingField_38() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___U3CactiveU3Ek__BackingField_38)); }
	inline bool get_U3CactiveU3Ek__BackingField_38() const { return ___U3CactiveU3Ek__BackingField_38; }
	inline bool* get_address_of_U3CactiveU3Ek__BackingField_38() { return &___U3CactiveU3Ek__BackingField_38; }
	inline void set_U3CactiveU3Ek__BackingField_38(bool value)
	{
		___U3CactiveU3Ek__BackingField_38 = value;
	}

	inline static int32_t get_offset_of_isSequenced_39() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isSequenced_39)); }
	inline bool get_isSequenced_39() const { return ___isSequenced_39; }
	inline bool* get_address_of_isSequenced_39() { return &___isSequenced_39; }
	inline void set_isSequenced_39(bool value)
	{
		___isSequenced_39 = value;
	}

	inline static int32_t get_offset_of_sequenceParent_40() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___sequenceParent_40)); }
	inline Sequence_tE01FFFCA34A537CE2FF32EDAF451CDEC55A1399E * get_sequenceParent_40() const { return ___sequenceParent_40; }
	inline Sequence_tE01FFFCA34A537CE2FF32EDAF451CDEC55A1399E ** get_address_of_sequenceParent_40() { return &___sequenceParent_40; }
	inline void set_sequenceParent_40(Sequence_tE01FFFCA34A537CE2FF32EDAF451CDEC55A1399E * value)
	{
		___sequenceParent_40 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___sequenceParent_40), (void*)value);
	}

	inline static int32_t get_offset_of_activeId_41() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___activeId_41)); }
	inline int32_t get_activeId_41() const { return ___activeId_41; }
	inline int32_t* get_address_of_activeId_41() { return &___activeId_41; }
	inline void set_activeId_41(int32_t value)
	{
		___activeId_41 = value;
	}

	inline static int32_t get_offset_of_specialStartupMode_42() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___specialStartupMode_42)); }
	inline int32_t get_specialStartupMode_42() const { return ___specialStartupMode_42; }
	inline int32_t* get_address_of_specialStartupMode_42() { return &___specialStartupMode_42; }
	inline void set_specialStartupMode_42(int32_t value)
	{
		___specialStartupMode_42 = value;
	}

	inline static int32_t get_offset_of_creationLocked_43() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___creationLocked_43)); }
	inline bool get_creationLocked_43() const { return ___creationLocked_43; }
	inline bool* get_address_of_creationLocked_43() { return &___creationLocked_43; }
	inline void set_creationLocked_43(bool value)
	{
		___creationLocked_43 = value;
	}

	inline static int32_t get_offset_of_startupDone_44() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___startupDone_44)); }
	inline bool get_startupDone_44() const { return ___startupDone_44; }
	inline bool* get_address_of_startupDone_44() { return &___startupDone_44; }
	inline void set_startupDone_44(bool value)
	{
		___startupDone_44 = value;
	}

	inline static int32_t get_offset_of_U3CplayedOnceU3Ek__BackingField_45() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___U3CplayedOnceU3Ek__BackingField_45)); }
	inline bool get_U3CplayedOnceU3Ek__BackingField_45() const { return ___U3CplayedOnceU3Ek__BackingField_45; }
	inline bool* get_address_of_U3CplayedOnceU3Ek__BackingField_45() { return &___U3CplayedOnceU3Ek__BackingField_45; }
	inline void set_U3CplayedOnceU3Ek__BackingField_45(bool value)
	{
		___U3CplayedOnceU3Ek__BackingField_45 = value;
	}

	inline static int32_t get_offset_of_U3CpositionU3Ek__BackingField_46() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___U3CpositionU3Ek__BackingField_46)); }
	inline float get_U3CpositionU3Ek__BackingField_46() const { return ___U3CpositionU3Ek__BackingField_46; }
	inline float* get_address_of_U3CpositionU3Ek__BackingField_46() { return &___U3CpositionU3Ek__BackingField_46; }
	inline void set_U3CpositionU3Ek__BackingField_46(float value)
	{
		___U3CpositionU3Ek__BackingField_46 = value;
	}

	inline static int32_t get_offset_of_fullDuration_47() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___fullDuration_47)); }
	inline float get_fullDuration_47() const { return ___fullDuration_47; }
	inline float* get_address_of_fullDuration_47() { return &___fullDuration_47; }
	inline void set_fullDuration_47(float value)
	{
		___fullDuration_47 = value;
	}

	inline static int32_t get_offset_of_completedLoops_48() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___completedLoops_48)); }
	inline int32_t get_completedLoops_48() const { return ___completedLoops_48; }
	inline int32_t* get_address_of_completedLoops_48() { return &___completedLoops_48; }
	inline void set_completedLoops_48(int32_t value)
	{
		___completedLoops_48 = value;
	}

	inline static int32_t get_offset_of_isPlaying_49() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isPlaying_49)); }
	inline bool get_isPlaying_49() const { return ___isPlaying_49; }
	inline bool* get_address_of_isPlaying_49() { return &___isPlaying_49; }
	inline void set_isPlaying_49(bool value)
	{
		___isPlaying_49 = value;
	}

	inline static int32_t get_offset_of_isComplete_50() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___isComplete_50)); }
	inline bool get_isComplete_50() const { return ___isComplete_50; }
	inline bool* get_address_of_isComplete_50() { return &___isComplete_50; }
	inline void set_isComplete_50(bool value)
	{
		___isComplete_50 = value;
	}

	inline static int32_t get_offset_of_elapsedDelay_51() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___elapsedDelay_51)); }
	inline float get_elapsedDelay_51() const { return ___elapsedDelay_51; }
	inline float* get_address_of_elapsedDelay_51() { return &___elapsedDelay_51; }
	inline void set_elapsedDelay_51(float value)
	{
		___elapsedDelay_51 = value;
	}

	inline static int32_t get_offset_of_delayComplete_52() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___delayComplete_52)); }
	inline bool get_delayComplete_52() const { return ___delayComplete_52; }
	inline bool* get_address_of_delayComplete_52() { return &___delayComplete_52; }
	inline void set_delayComplete_52(bool value)
	{
		___delayComplete_52 = value;
	}

	inline static int32_t get_offset_of_miscInt_53() { return static_cast<int32_t>(offsetof(Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941, ___miscInt_53)); }
	inline int32_t get_miscInt_53() const { return ___miscInt_53; }
	inline int32_t* get_address_of_miscInt_53() { return &___miscInt_53; }
	inline void set_miscInt_53(int32_t value)
	{
		___miscInt_53 = value;
	}
};


// DG.Tweening.TweenCallback
struct  TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB  : public MulticastDelegate_t
{
public:

public:
};


// LineManager_OnTouchDown
struct  OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B  : public MulticastDelegate_t
{
public:

public:
};


// System.Action
struct  Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6  : public MulticastDelegate_t
{
public:

public:
};


// System.Action`1<System.Single>
struct  Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9  : public MulticastDelegate_t
{
public:

public:
};


// System.AsyncCallback
struct  AsyncCallback_tA7921BEF974919C46FF8F9D9867C567B200BB0EA  : public MulticastDelegate_t
{
public:

public:
};


// TriggerListener_Callback
struct  Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A  : public MulticastDelegate_t
{
public:

public:
};


// UnityEngine.Behaviour
struct  Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9  : public Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684
{
public:

public:
};


// UnityEngine.Renderer
struct  Renderer_t58147AB5B00224FE1460FD47542DC0DA7EC9378C  : public Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684
{
public:

public:
};


// UnityEngine.Rigidbody2D
struct  Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5  : public Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684
{
public:

public:
};


// UnityEngine.Transform
struct  Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1  : public Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684
{
public:

public:
};


// DG.Tweening.Tweener
struct  Tweener_tFC8507DF103792DB165B74C4179B772F3B637CA8  : public Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941
{
public:
	// System.Boolean DG.Tweening.Tweener::hasManuallySetStartValue
	bool ___hasManuallySetStartValue_54;
	// System.Boolean DG.Tweening.Tweener::isFromAllowed
	bool ___isFromAllowed_55;

public:
	inline static int32_t get_offset_of_hasManuallySetStartValue_54() { return static_cast<int32_t>(offsetof(Tweener_tFC8507DF103792DB165B74C4179B772F3B637CA8, ___hasManuallySetStartValue_54)); }
	inline bool get_hasManuallySetStartValue_54() const { return ___hasManuallySetStartValue_54; }
	inline bool* get_address_of_hasManuallySetStartValue_54() { return &___hasManuallySetStartValue_54; }
	inline void set_hasManuallySetStartValue_54(bool value)
	{
		___hasManuallySetStartValue_54 = value;
	}

	inline static int32_t get_offset_of_isFromAllowed_55() { return static_cast<int32_t>(offsetof(Tweener_tFC8507DF103792DB165B74C4179B772F3B637CA8, ___isFromAllowed_55)); }
	inline bool get_isFromAllowed_55() const { return ___isFromAllowed_55; }
	inline bool* get_address_of_isFromAllowed_55() { return &___isFromAllowed_55; }
	inline void set_isFromAllowed_55(bool value)
	{
		___isFromAllowed_55 = value;
	}
};


// UnityEngine.Camera
struct  Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C  : public Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9
{
public:

public:
};

struct Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_StaticFields
{
public:
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPreCull
	CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * ___onPreCull_4;
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPreRender
	CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * ___onPreRender_5;
	// UnityEngine.Camera_CameraCallback UnityEngine.Camera::onPostRender
	CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * ___onPostRender_6;

public:
	inline static int32_t get_offset_of_onPreCull_4() { return static_cast<int32_t>(offsetof(Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_StaticFields, ___onPreCull_4)); }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * get_onPreCull_4() const { return ___onPreCull_4; }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D ** get_address_of_onPreCull_4() { return &___onPreCull_4; }
	inline void set_onPreCull_4(CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * value)
	{
		___onPreCull_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPreCull_4), (void*)value);
	}

	inline static int32_t get_offset_of_onPreRender_5() { return static_cast<int32_t>(offsetof(Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_StaticFields, ___onPreRender_5)); }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * get_onPreRender_5() const { return ___onPreRender_5; }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D ** get_address_of_onPreRender_5() { return &___onPreRender_5; }
	inline void set_onPreRender_5(CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * value)
	{
		___onPreRender_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPreRender_5), (void*)value);
	}

	inline static int32_t get_offset_of_onPostRender_6() { return static_cast<int32_t>(offsetof(Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_StaticFields, ___onPostRender_6)); }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * get_onPostRender_6() const { return ___onPostRender_6; }
	inline CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D ** get_address_of_onPostRender_6() { return &___onPostRender_6; }
	inline void set_onPostRender_6(CameraCallback_tD9E7B69E561CE2EFDEEDB0E7F1406AC52247160D * value)
	{
		___onPostRender_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onPostRender_6), (void*)value);
	}
};


// UnityEngine.Collider2D
struct  Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722  : public Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9
{
public:

public:
};


// UnityEngine.LineRenderer
struct  LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967  : public Renderer_t58147AB5B00224FE1460FD47542DC0DA7EC9378C
{
public:

public:
};


// UnityEngine.MonoBehaviour
struct  MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A  : public Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9
{
public:

public:
};


// UnityEngine.SpriteRenderer
struct  SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF  : public Renderer_t58147AB5B00224FE1460FD47542DC0DA7EC9378C
{
public:

public:
};


// BaseLevelManager
struct  BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// System.Boolean BaseLevelManager::_complete
	bool ____complete_4;

public:
	inline static int32_t get_offset_of__complete_4() { return static_cast<int32_t>(offsetof(BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53, ____complete_4)); }
	inline bool get__complete_4() const { return ____complete_4; }
	inline bool* get_address_of__complete_4() { return &____complete_4; }
	inline void set__complete_4(bool value)
	{
		____complete_4 = value;
	}
};


// CameraManager
struct  CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.Camera CameraManager::_camera
	Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * ____camera_8;

public:
	inline static int32_t get_offset_of__camera_8() { return static_cast<int32_t>(offsetof(CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A, ____camera_8)); }
	inline Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * get__camera_8() const { return ____camera_8; }
	inline Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C ** get_address_of__camera_8() { return &____camera_8; }
	inline void set__camera_8(Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * value)
	{
		____camera_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____camera_8), (void*)value);
	}
};


// ColliderListener
struct  ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// ColliderListener_Callback ColliderListener::onCollisionEnter
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * ___onCollisionEnter_4;
	// ColliderListener_Callback ColliderListener::onCollisionStay
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * ___onCollisionStay_5;
	// ColliderListener_Callback ColliderListener::onCollisionExit
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * ___onCollisionExit_6;

public:
	inline static int32_t get_offset_of_onCollisionEnter_4() { return static_cast<int32_t>(offsetof(ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75, ___onCollisionEnter_4)); }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * get_onCollisionEnter_4() const { return ___onCollisionEnter_4; }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 ** get_address_of_onCollisionEnter_4() { return &___onCollisionEnter_4; }
	inline void set_onCollisionEnter_4(Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * value)
	{
		___onCollisionEnter_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionEnter_4), (void*)value);
	}

	inline static int32_t get_offset_of_onCollisionStay_5() { return static_cast<int32_t>(offsetof(ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75, ___onCollisionStay_5)); }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * get_onCollisionStay_5() const { return ___onCollisionStay_5; }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 ** get_address_of_onCollisionStay_5() { return &___onCollisionStay_5; }
	inline void set_onCollisionStay_5(Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * value)
	{
		___onCollisionStay_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionStay_5), (void*)value);
	}

	inline static int32_t get_offset_of_onCollisionExit_6() { return static_cast<int32_t>(offsetof(ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75, ___onCollisionExit_6)); }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * get_onCollisionExit_6() const { return ___onCollisionExit_6; }
	inline Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 ** get_address_of_onCollisionExit_6() { return &___onCollisionExit_6; }
	inline void set_onCollisionExit_6(Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * value)
	{
		___onCollisionExit_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onCollisionExit_6), (void*)value);
	}
};


// CountdownTimeManager
struct  CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.UI.Text CountdownTimeManager::countdownTimeText
	Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * ___countdownTimeText_5;
	// Timer CountdownTimeManager::_timer
	Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * ____timer_6;

public:
	inline static int32_t get_offset_of_countdownTimeText_5() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843, ___countdownTimeText_5)); }
	inline Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * get_countdownTimeText_5() const { return ___countdownTimeText_5; }
	inline Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 ** get_address_of_countdownTimeText_5() { return &___countdownTimeText_5; }
	inline void set_countdownTimeText_5(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * value)
	{
		___countdownTimeText_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___countdownTimeText_5), (void*)value);
	}

	inline static int32_t get_offset_of__timer_6() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843, ____timer_6)); }
	inline Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * get__timer_6() const { return ____timer_6; }
	inline Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A ** get_address_of__timer_6() { return &____timer_6; }
	inline void set__timer_6(Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * value)
	{
		____timer_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____timer_6), (void*)value);
	}
};

struct CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields
{
public:
	// CountdownTimeManager CountdownTimeManager::instance
	CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * ___instance_4;

public:
	inline static int32_t get_offset_of_instance_4() { return static_cast<int32_t>(offsetof(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields, ___instance_4)); }
	inline CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * get_instance_4() const { return ___instance_4; }
	inline CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 ** get_address_of_instance_4() { return &___instance_4; }
	inline void set_instance_4(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * value)
	{
		___instance_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___instance_4), (void*)value);
	}
};


// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions>
struct  TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4  : public Tweener_tFC8507DF103792DB165B74C4179B772F3B637CA8
{
public:
	// T2 DG.Tweening.Core.TweenerCore`3::startValue
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___startValue_56;
	// T2 DG.Tweening.Core.TweenerCore`3::endValue
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___endValue_57;
	// T2 DG.Tweening.Core.TweenerCore`3::changeValue
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___changeValue_58;
	// TPlugOptions DG.Tweening.Core.TweenerCore`3::plugOptions
	VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB  ___plugOptions_59;
	// DG.Tweening.Core.DOGetter`1<T1> DG.Tweening.Core.TweenerCore`3::getter
	DOGetter_1_tE8D2419A0219EB945463B02351F4905C77235E1A * ___getter_60;
	// DG.Tweening.Core.DOSetter`1<T1> DG.Tweening.Core.TweenerCore`3::setter
	DOSetter_1_tAEE38AA9321AE4A0A4A4E5D496EA753BFB746B85 * ___setter_61;
	// DG.Tweening.Plugins.Core.ABSTweenPlugin`3<T1,T2,TPlugOptions> DG.Tweening.Core.TweenerCore`3::tweenPlugin
	ABSTweenPlugin_3_t386D9A789641A64FBE9159E47534C6F504DF6BDD * ___tweenPlugin_62;

public:
	inline static int32_t get_offset_of_startValue_56() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___startValue_56)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_startValue_56() const { return ___startValue_56; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_startValue_56() { return &___startValue_56; }
	inline void set_startValue_56(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___startValue_56 = value;
	}

	inline static int32_t get_offset_of_endValue_57() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___endValue_57)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_endValue_57() const { return ___endValue_57; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_endValue_57() { return &___endValue_57; }
	inline void set_endValue_57(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___endValue_57 = value;
	}

	inline static int32_t get_offset_of_changeValue_58() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___changeValue_58)); }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  get_changeValue_58() const { return ___changeValue_58; }
	inline Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * get_address_of_changeValue_58() { return &___changeValue_58; }
	inline void set_changeValue_58(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  value)
	{
		___changeValue_58 = value;
	}

	inline static int32_t get_offset_of_plugOptions_59() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___plugOptions_59)); }
	inline VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB  get_plugOptions_59() const { return ___plugOptions_59; }
	inline VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB * get_address_of_plugOptions_59() { return &___plugOptions_59; }
	inline void set_plugOptions_59(VectorOptions_t75B437FFE9996394BC720A3F95ABFF81F338B0AB  value)
	{
		___plugOptions_59 = value;
	}

	inline static int32_t get_offset_of_getter_60() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___getter_60)); }
	inline DOGetter_1_tE8D2419A0219EB945463B02351F4905C77235E1A * get_getter_60() const { return ___getter_60; }
	inline DOGetter_1_tE8D2419A0219EB945463B02351F4905C77235E1A ** get_address_of_getter_60() { return &___getter_60; }
	inline void set_getter_60(DOGetter_1_tE8D2419A0219EB945463B02351F4905C77235E1A * value)
	{
		___getter_60 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___getter_60), (void*)value);
	}

	inline static int32_t get_offset_of_setter_61() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___setter_61)); }
	inline DOSetter_1_tAEE38AA9321AE4A0A4A4E5D496EA753BFB746B85 * get_setter_61() const { return ___setter_61; }
	inline DOSetter_1_tAEE38AA9321AE4A0A4A4E5D496EA753BFB746B85 ** get_address_of_setter_61() { return &___setter_61; }
	inline void set_setter_61(DOSetter_1_tAEE38AA9321AE4A0A4A4E5D496EA753BFB746B85 * value)
	{
		___setter_61 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___setter_61), (void*)value);
	}

	inline static int32_t get_offset_of_tweenPlugin_62() { return static_cast<int32_t>(offsetof(TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4, ___tweenPlugin_62)); }
	inline ABSTweenPlugin_3_t386D9A789641A64FBE9159E47534C6F504DF6BDD * get_tweenPlugin_62() const { return ___tweenPlugin_62; }
	inline ABSTweenPlugin_3_t386D9A789641A64FBE9159E47534C6F504DF6BDD ** get_address_of_tweenPlugin_62() { return &___tweenPlugin_62; }
	inline void set_tweenPlugin_62(ABSTweenPlugin_3_t386D9A789641A64FBE9159E47534C6F504DF6BDD * value)
	{
		___tweenPlugin_62 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___tweenPlugin_62), (void*)value);
	}
};


// GameManager
struct  GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.GameObject GameManager::_levelObj
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ____levelObj_9;
	// System.Int32 GameManager::_msgId
	int32_t ____msgId_10;
	// System.String GameManager::_levelId
	String_t* ____levelId_11;
	// System.String GameManager::_guiText
	String_t* ____guiText_13;

public:
	inline static int32_t get_offset_of__levelObj_9() { return static_cast<int32_t>(offsetof(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1, ____levelObj_9)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get__levelObj_9() const { return ____levelObj_9; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of__levelObj_9() { return &____levelObj_9; }
	inline void set__levelObj_9(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		____levelObj_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____levelObj_9), (void*)value);
	}

	inline static int32_t get_offset_of__msgId_10() { return static_cast<int32_t>(offsetof(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1, ____msgId_10)); }
	inline int32_t get__msgId_10() const { return ____msgId_10; }
	inline int32_t* get_address_of__msgId_10() { return &____msgId_10; }
	inline void set__msgId_10(int32_t value)
	{
		____msgId_10 = value;
	}

	inline static int32_t get_offset_of__levelId_11() { return static_cast<int32_t>(offsetof(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1, ____levelId_11)); }
	inline String_t* get__levelId_11() const { return ____levelId_11; }
	inline String_t** get_address_of__levelId_11() { return &____levelId_11; }
	inline void set__levelId_11(String_t* value)
	{
		____levelId_11 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____levelId_11), (void*)value);
	}

	inline static int32_t get_offset_of__guiText_13() { return static_cast<int32_t>(offsetof(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1, ____guiText_13)); }
	inline String_t* get__guiText_13() const { return ____guiText_13; }
	inline String_t** get_address_of__guiText_13() { return &____guiText_13; }
	inline void set__guiText_13(String_t* value)
	{
		____guiText_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____guiText_13), (void*)value);
	}
};

struct GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_StaticFields
{
public:
	// GameManager GameManager::instance
	GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * ___instance_8;

public:
	inline static int32_t get_offset_of_instance_8() { return static_cast<int32_t>(offsetof(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_StaticFields, ___instance_8)); }
	inline GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * get_instance_8() const { return ___instance_8; }
	inline GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 ** get_address_of_instance_8() { return &___instance_8; }
	inline void set_instance_8(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * value)
	{
		___instance_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___instance_8), (void*)value);
	}
};


// Lean.Localization.LeanLocalization
struct  LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// System.String Lean.Localization.LeanLocalization::DefaultLanguage
	String_t* ___DefaultLanguage_10;
	// Lean.Localization.LeanLocalization_DetectType Lean.Localization.LeanLocalization::DetectLanguage
	int32_t ___DetectLanguage_11;
	// System.Boolean Lean.Localization.LeanLocalization::SaveLanguage
	bool ___SaveLanguage_12;
	// System.Collections.Generic.List`1<Lean.Localization.LeanLanguage> Lean.Localization.LeanLocalization::languages
	List_1_tBC006DE383FC3009407933D46239E87A4558B8BD * ___languages_13;
	// System.Collections.Generic.List`1<Lean.Localization.LeanPrefab> Lean.Localization.LeanLocalization::prefabs
	List_1_tBED3B4685D5FBE7FF1AE8DE27606610283BBEEBC * ___prefabs_14;

public:
	inline static int32_t get_offset_of_DefaultLanguage_10() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A, ___DefaultLanguage_10)); }
	inline String_t* get_DefaultLanguage_10() const { return ___DefaultLanguage_10; }
	inline String_t** get_address_of_DefaultLanguage_10() { return &___DefaultLanguage_10; }
	inline void set_DefaultLanguage_10(String_t* value)
	{
		___DefaultLanguage_10 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___DefaultLanguage_10), (void*)value);
	}

	inline static int32_t get_offset_of_DetectLanguage_11() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A, ___DetectLanguage_11)); }
	inline int32_t get_DetectLanguage_11() const { return ___DetectLanguage_11; }
	inline int32_t* get_address_of_DetectLanguage_11() { return &___DetectLanguage_11; }
	inline void set_DetectLanguage_11(int32_t value)
	{
		___DetectLanguage_11 = value;
	}

	inline static int32_t get_offset_of_SaveLanguage_12() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A, ___SaveLanguage_12)); }
	inline bool get_SaveLanguage_12() const { return ___SaveLanguage_12; }
	inline bool* get_address_of_SaveLanguage_12() { return &___SaveLanguage_12; }
	inline void set_SaveLanguage_12(bool value)
	{
		___SaveLanguage_12 = value;
	}

	inline static int32_t get_offset_of_languages_13() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A, ___languages_13)); }
	inline List_1_tBC006DE383FC3009407933D46239E87A4558B8BD * get_languages_13() const { return ___languages_13; }
	inline List_1_tBC006DE383FC3009407933D46239E87A4558B8BD ** get_address_of_languages_13() { return &___languages_13; }
	inline void set_languages_13(List_1_tBC006DE383FC3009407933D46239E87A4558B8BD * value)
	{
		___languages_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___languages_13), (void*)value);
	}

	inline static int32_t get_offset_of_prefabs_14() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A, ___prefabs_14)); }
	inline List_1_tBED3B4685D5FBE7FF1AE8DE27606610283BBEEBC * get_prefabs_14() const { return ___prefabs_14; }
	inline List_1_tBED3B4685D5FBE7FF1AE8DE27606610283BBEEBC ** get_address_of_prefabs_14() { return &___prefabs_14; }
	inline void set_prefabs_14(List_1_tBED3B4685D5FBE7FF1AE8DE27606610283BBEEBC * value)
	{
		___prefabs_14 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___prefabs_14), (void*)value);
	}
};

struct LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields
{
public:
	// System.Collections.Generic.List`1<Lean.Localization.LeanLocalization> Lean.Localization.LeanLocalization::Instances
	List_1_tC31BFE00801971FAC7E07E6164BFD959E0FB4646 * ___Instances_6;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanToken> Lean.Localization.LeanLocalization::CurrentTokens
	Dictionary_2_tA163BDA495829EA72DEEED1DD0B11D491BC760EB * ___CurrentTokens_7;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage> Lean.Localization.LeanLocalization::CurrentLanguages
	Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * ___CurrentLanguages_8;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation> Lean.Localization.LeanLocalization::CurrentTranslations
	Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * ___CurrentTranslations_9;
	// System.Action Lean.Localization.LeanLocalization::OnLocalizationChanged
	Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ___OnLocalizationChanged_15;
	// System.String Lean.Localization.LeanLocalization::currentLanguage
	String_t* ___currentLanguage_16;
	// System.Boolean Lean.Localization.LeanLocalization::pendingUpdates
	bool ___pendingUpdates_17;
	// System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanTranslation> Lean.Localization.LeanLocalization::tempTranslations
	Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * ___tempTranslations_18;

public:
	inline static int32_t get_offset_of_Instances_6() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___Instances_6)); }
	inline List_1_tC31BFE00801971FAC7E07E6164BFD959E0FB4646 * get_Instances_6() const { return ___Instances_6; }
	inline List_1_tC31BFE00801971FAC7E07E6164BFD959E0FB4646 ** get_address_of_Instances_6() { return &___Instances_6; }
	inline void set_Instances_6(List_1_tC31BFE00801971FAC7E07E6164BFD959E0FB4646 * value)
	{
		___Instances_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___Instances_6), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentTokens_7() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___CurrentTokens_7)); }
	inline Dictionary_2_tA163BDA495829EA72DEEED1DD0B11D491BC760EB * get_CurrentTokens_7() const { return ___CurrentTokens_7; }
	inline Dictionary_2_tA163BDA495829EA72DEEED1DD0B11D491BC760EB ** get_address_of_CurrentTokens_7() { return &___CurrentTokens_7; }
	inline void set_CurrentTokens_7(Dictionary_2_tA163BDA495829EA72DEEED1DD0B11D491BC760EB * value)
	{
		___CurrentTokens_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentTokens_7), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentLanguages_8() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___CurrentLanguages_8)); }
	inline Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * get_CurrentLanguages_8() const { return ___CurrentLanguages_8; }
	inline Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF ** get_address_of_CurrentLanguages_8() { return &___CurrentLanguages_8; }
	inline void set_CurrentLanguages_8(Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * value)
	{
		___CurrentLanguages_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentLanguages_8), (void*)value);
	}

	inline static int32_t get_offset_of_CurrentTranslations_9() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___CurrentTranslations_9)); }
	inline Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * get_CurrentTranslations_9() const { return ___CurrentTranslations_9; }
	inline Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 ** get_address_of_CurrentTranslations_9() { return &___CurrentTranslations_9; }
	inline void set_CurrentTranslations_9(Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * value)
	{
		___CurrentTranslations_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___CurrentTranslations_9), (void*)value);
	}

	inline static int32_t get_offset_of_OnLocalizationChanged_15() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___OnLocalizationChanged_15)); }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * get_OnLocalizationChanged_15() const { return ___OnLocalizationChanged_15; }
	inline Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 ** get_address_of_OnLocalizationChanged_15() { return &___OnLocalizationChanged_15; }
	inline void set_OnLocalizationChanged_15(Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * value)
	{
		___OnLocalizationChanged_15 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___OnLocalizationChanged_15), (void*)value);
	}

	inline static int32_t get_offset_of_currentLanguage_16() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___currentLanguage_16)); }
	inline String_t* get_currentLanguage_16() const { return ___currentLanguage_16; }
	inline String_t** get_address_of_currentLanguage_16() { return &___currentLanguage_16; }
	inline void set_currentLanguage_16(String_t* value)
	{
		___currentLanguage_16 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___currentLanguage_16), (void*)value);
	}

	inline static int32_t get_offset_of_pendingUpdates_17() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___pendingUpdates_17)); }
	inline bool get_pendingUpdates_17() const { return ___pendingUpdates_17; }
	inline bool* get_address_of_pendingUpdates_17() { return &___pendingUpdates_17; }
	inline void set_pendingUpdates_17(bool value)
	{
		___pendingUpdates_17 = value;
	}

	inline static int32_t get_offset_of_tempTranslations_18() { return static_cast<int32_t>(offsetof(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields, ___tempTranslations_18)); }
	inline Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * get_tempTranslations_18() const { return ___tempTranslations_18; }
	inline Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 ** get_address_of_tempTranslations_18() { return &___tempTranslations_18; }
	inline void set_tempTranslations_18(Dictionary_2_t168717EA62DB8FD4AB79F4B8D1F534B31EC34146 * value)
	{
		___tempTranslations_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___tempTranslations_18), (void*)value);
	}
};


// Line
struct  Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.LineRenderer Line::_lineRenderer
	LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * ____lineRenderer_4;
	// UnityEngine.PolygonCollider2D Line::_polygonCollider2D
	PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * ____polygonCollider2D_5;
	// UnityEngine.Rigidbody2D Line::_rigidbody2D
	Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * ____rigidbody2D_6;
	// UnityEngine.GameObject Line::_beginCirclePoint
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ____beginCirclePoint_7;
	// UnityEngine.GameObject Line::_endCirclePoint
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ____endCirclePoint_8;
	// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::_pointList
	List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * ____pointList_9;
	// System.Single Line::_radius
	float ____radius_10;
	// System.Int32 Line::_layer
	int32_t ____layer_11;

public:
	inline static int32_t get_offset_of__lineRenderer_4() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____lineRenderer_4)); }
	inline LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * get__lineRenderer_4() const { return ____lineRenderer_4; }
	inline LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 ** get_address_of__lineRenderer_4() { return &____lineRenderer_4; }
	inline void set__lineRenderer_4(LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * value)
	{
		____lineRenderer_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineRenderer_4), (void*)value);
	}

	inline static int32_t get_offset_of__polygonCollider2D_5() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____polygonCollider2D_5)); }
	inline PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * get__polygonCollider2D_5() const { return ____polygonCollider2D_5; }
	inline PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D ** get_address_of__polygonCollider2D_5() { return &____polygonCollider2D_5; }
	inline void set__polygonCollider2D_5(PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * value)
	{
		____polygonCollider2D_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____polygonCollider2D_5), (void*)value);
	}

	inline static int32_t get_offset_of__rigidbody2D_6() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____rigidbody2D_6)); }
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * get__rigidbody2D_6() const { return ____rigidbody2D_6; }
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 ** get_address_of__rigidbody2D_6() { return &____rigidbody2D_6; }
	inline void set__rigidbody2D_6(Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * value)
	{
		____rigidbody2D_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____rigidbody2D_6), (void*)value);
	}

	inline static int32_t get_offset_of__beginCirclePoint_7() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____beginCirclePoint_7)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get__beginCirclePoint_7() const { return ____beginCirclePoint_7; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of__beginCirclePoint_7() { return &____beginCirclePoint_7; }
	inline void set__beginCirclePoint_7(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		____beginCirclePoint_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____beginCirclePoint_7), (void*)value);
	}

	inline static int32_t get_offset_of__endCirclePoint_8() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____endCirclePoint_8)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get__endCirclePoint_8() const { return ____endCirclePoint_8; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of__endCirclePoint_8() { return &____endCirclePoint_8; }
	inline void set__endCirclePoint_8(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		____endCirclePoint_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____endCirclePoint_8), (void*)value);
	}

	inline static int32_t get_offset_of__pointList_9() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____pointList_9)); }
	inline List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * get__pointList_9() const { return ____pointList_9; }
	inline List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 ** get_address_of__pointList_9() { return &____pointList_9; }
	inline void set__pointList_9(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * value)
	{
		____pointList_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____pointList_9), (void*)value);
	}

	inline static int32_t get_offset_of__radius_10() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____radius_10)); }
	inline float get__radius_10() const { return ____radius_10; }
	inline float* get_address_of__radius_10() { return &____radius_10; }
	inline void set__radius_10(float value)
	{
		____radius_10 = value;
	}

	inline static int32_t get_offset_of__layer_11() { return static_cast<int32_t>(offsetof(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A, ____layer_11)); }
	inline int32_t get__layer_11() const { return ____layer_11; }
	inline int32_t* get_address_of__layer_11() { return &____layer_11; }
	inline void set__layer_11(int32_t value)
	{
		____layer_11 = value;
	}
};


// LineManager
struct  LineManager_tA2082DD0E526890137CB63339340AAF233E12A47  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.Transform LineManager::_lineGroup
	Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ____lineGroup_4;
	// UnityEngine.GameObject LineManager::_lineObj
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ____lineObj_5;
	// UnityEngine.GameObject LineManager::_tempLineObj
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ____tempLineObj_6;
	// Line LineManager::_line
	Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * ____line_7;
	// TempLine LineManager::_tempLine
	TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * ____tempLine_8;
	// System.Collections.Generic.List`1<Line> LineManager::_lineList
	List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * ____lineList_9;
	// System.Boolean LineManager::_down
	bool ____down_10;
	// System.Single LineManager::strokeWidth
	float ___strokeWidth_11;
	// LineManager_OnTouchDown LineManager::onTouchDown
	OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * ___onTouchDown_12;

public:
	inline static int32_t get_offset_of__lineGroup_4() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____lineGroup_4)); }
	inline Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * get__lineGroup_4() const { return ____lineGroup_4; }
	inline Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 ** get_address_of__lineGroup_4() { return &____lineGroup_4; }
	inline void set__lineGroup_4(Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * value)
	{
		____lineGroup_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineGroup_4), (void*)value);
	}

	inline static int32_t get_offset_of__lineObj_5() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____lineObj_5)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get__lineObj_5() const { return ____lineObj_5; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of__lineObj_5() { return &____lineObj_5; }
	inline void set__lineObj_5(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		____lineObj_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineObj_5), (void*)value);
	}

	inline static int32_t get_offset_of__tempLineObj_6() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____tempLineObj_6)); }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * get__tempLineObj_6() const { return ____tempLineObj_6; }
	inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 ** get_address_of__tempLineObj_6() { return &____tempLineObj_6; }
	inline void set__tempLineObj_6(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * value)
	{
		____tempLineObj_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____tempLineObj_6), (void*)value);
	}

	inline static int32_t get_offset_of__line_7() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____line_7)); }
	inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * get__line_7() const { return ____line_7; }
	inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A ** get_address_of__line_7() { return &____line_7; }
	inline void set__line_7(Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * value)
	{
		____line_7 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____line_7), (void*)value);
	}

	inline static int32_t get_offset_of__tempLine_8() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____tempLine_8)); }
	inline TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * get__tempLine_8() const { return ____tempLine_8; }
	inline TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC ** get_address_of__tempLine_8() { return &____tempLine_8; }
	inline void set__tempLine_8(TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * value)
	{
		____tempLine_8 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____tempLine_8), (void*)value);
	}

	inline static int32_t get_offset_of__lineList_9() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____lineList_9)); }
	inline List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * get__lineList_9() const { return ____lineList_9; }
	inline List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 ** get_address_of__lineList_9() { return &____lineList_9; }
	inline void set__lineList_9(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * value)
	{
		____lineList_9 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineList_9), (void*)value);
	}

	inline static int32_t get_offset_of__down_10() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ____down_10)); }
	inline bool get__down_10() const { return ____down_10; }
	inline bool* get_address_of__down_10() { return &____down_10; }
	inline void set__down_10(bool value)
	{
		____down_10 = value;
	}

	inline static int32_t get_offset_of_strokeWidth_11() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ___strokeWidth_11)); }
	inline float get_strokeWidth_11() const { return ___strokeWidth_11; }
	inline float* get_address_of_strokeWidth_11() { return &___strokeWidth_11; }
	inline void set_strokeWidth_11(float value)
	{
		___strokeWidth_11 = value;
	}

	inline static int32_t get_offset_of_onTouchDown_12() { return static_cast<int32_t>(offsetof(LineManager_tA2082DD0E526890137CB63339340AAF233E12A47, ___onTouchDown_12)); }
	inline OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * get_onTouchDown_12() const { return ___onTouchDown_12; }
	inline OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B ** get_address_of_onTouchDown_12() { return &___onTouchDown_12; }
	inline void set_onTouchDown_12(OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * value)
	{
		___onTouchDown_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTouchDown_12), (void*)value);
	}
};


// TempLine
struct  TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// UnityEngine.LineRenderer TempLine::_lineRenderer
	LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * ____lineRenderer_4;

public:
	inline static int32_t get_offset_of__lineRenderer_4() { return static_cast<int32_t>(offsetof(TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC, ____lineRenderer_4)); }
	inline LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * get__lineRenderer_4() const { return ____lineRenderer_4; }
	inline LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 ** get_address_of__lineRenderer_4() { return &____lineRenderer_4; }
	inline void set__lineRenderer_4(LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * value)
	{
		____lineRenderer_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&____lineRenderer_4), (void*)value);
	}
};


// TouchDownGravity
struct  TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Rigidbody2D> TouchDownGravity::rigidbodyList
	List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * ___rigidbodyList_4;

public:
	inline static int32_t get_offset_of_rigidbodyList_4() { return static_cast<int32_t>(offsetof(TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9, ___rigidbodyList_4)); }
	inline List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * get_rigidbodyList_4() const { return ___rigidbodyList_4; }
	inline List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 ** get_address_of_rigidbodyList_4() { return &___rigidbodyList_4; }
	inline void set_rigidbodyList_4(List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * value)
	{
		___rigidbodyList_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___rigidbodyList_4), (void*)value);
	}
};


// TriggerListener
struct  TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:
	// TriggerListener_Callback TriggerListener::onTriggerEnter
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * ___onTriggerEnter_4;
	// TriggerListener_Callback TriggerListener::onTriggerStay
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * ___onTriggerStay_5;
	// TriggerListener_Callback TriggerListener::onTriggerExit
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * ___onTriggerExit_6;

public:
	inline static int32_t get_offset_of_onTriggerEnter_4() { return static_cast<int32_t>(offsetof(TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86, ___onTriggerEnter_4)); }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * get_onTriggerEnter_4() const { return ___onTriggerEnter_4; }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A ** get_address_of_onTriggerEnter_4() { return &___onTriggerEnter_4; }
	inline void set_onTriggerEnter_4(Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * value)
	{
		___onTriggerEnter_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerEnter_4), (void*)value);
	}

	inline static int32_t get_offset_of_onTriggerStay_5() { return static_cast<int32_t>(offsetof(TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86, ___onTriggerStay_5)); }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * get_onTriggerStay_5() const { return ___onTriggerStay_5; }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A ** get_address_of_onTriggerStay_5() { return &___onTriggerStay_5; }
	inline void set_onTriggerStay_5(Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * value)
	{
		___onTriggerStay_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerStay_5), (void*)value);
	}

	inline static int32_t get_offset_of_onTriggerExit_6() { return static_cast<int32_t>(offsetof(TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86, ___onTriggerExit_6)); }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * get_onTriggerExit_6() const { return ___onTriggerExit_6; }
	inline Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A ** get_address_of_onTriggerExit_6() { return &___onTriggerExit_6; }
	inline void set_onTriggerExit_6(Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * value)
	{
		___onTriggerExit_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___onTriggerExit_6), (void*)value);
	}
};


// UnityEngine.CircleCollider2D
struct  CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913  : public Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722
{
public:

public:
};


// UnityEngine.EventSystems.UIBehaviour
struct  UIBehaviour_tD1C6E2D542222546D68510ECE74036EFBC3C3B0E  : public MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A
{
public:

public:
};


// UnityEngine.PolygonCollider2D
struct  PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D  : public Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722
{
public:

public:
};


// AngleRange
struct  AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269  : public BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53
{
public:
	// UnityEngine.Transform AngleRange::rotateTransform
	Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___rotateTransform_5;
	// System.Single AngleRange::targetAngleZ
	float ___targetAngleZ_6;
	// System.Single AngleRange::offsetAngle
	float ___offsetAngle_7;
	// System.Boolean AngleRange::_flag
	bool ____flag_8;

public:
	inline static int32_t get_offset_of_rotateTransform_5() { return static_cast<int32_t>(offsetof(AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269, ___rotateTransform_5)); }
	inline Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * get_rotateTransform_5() const { return ___rotateTransform_5; }
	inline Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 ** get_address_of_rotateTransform_5() { return &___rotateTransform_5; }
	inline void set_rotateTransform_5(Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * value)
	{
		___rotateTransform_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___rotateTransform_5), (void*)value);
	}

	inline static int32_t get_offset_of_targetAngleZ_6() { return static_cast<int32_t>(offsetof(AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269, ___targetAngleZ_6)); }
	inline float get_targetAngleZ_6() const { return ___targetAngleZ_6; }
	inline float* get_address_of_targetAngleZ_6() { return &___targetAngleZ_6; }
	inline void set_targetAngleZ_6(float value)
	{
		___targetAngleZ_6 = value;
	}

	inline static int32_t get_offset_of_offsetAngle_7() { return static_cast<int32_t>(offsetof(AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269, ___offsetAngle_7)); }
	inline float get_offsetAngle_7() const { return ___offsetAngle_7; }
	inline float* get_address_of_offsetAngle_7() { return &___offsetAngle_7; }
	inline void set_offsetAngle_7(float value)
	{
		___offsetAngle_7 = value;
	}

	inline static int32_t get_offset_of__flag_8() { return static_cast<int32_t>(offsetof(AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269, ____flag_8)); }
	inline bool get__flag_8() const { return ____flag_8; }
	inline bool* get_address_of__flag_8() { return &____flag_8; }
	inline void set__flag_8(bool value)
	{
		____flag_8 = value;
	}
};


// TagCollisionBox
struct  TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08  : public BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Collider2D> TagCollisionBox::colliderBoxList
	List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * ___colliderBoxList_5;
	// System.String TagCollisionBox::otherTag
	String_t* ___otherTag_6;
	// System.Boolean TagCollisionBox::completeEnableSprite
	bool ___completeEnableSprite_7;

public:
	inline static int32_t get_offset_of_colliderBoxList_5() { return static_cast<int32_t>(offsetof(TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08, ___colliderBoxList_5)); }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * get_colliderBoxList_5() const { return ___colliderBoxList_5; }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 ** get_address_of_colliderBoxList_5() { return &___colliderBoxList_5; }
	inline void set_colliderBoxList_5(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * value)
	{
		___colliderBoxList_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___colliderBoxList_5), (void*)value);
	}

	inline static int32_t get_offset_of_otherTag_6() { return static_cast<int32_t>(offsetof(TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08, ___otherTag_6)); }
	inline String_t* get_otherTag_6() const { return ___otherTag_6; }
	inline String_t** get_address_of_otherTag_6() { return &___otherTag_6; }
	inline void set_otherTag_6(String_t* value)
	{
		___otherTag_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___otherTag_6), (void*)value);
	}

	inline static int32_t get_offset_of_completeEnableSprite_7() { return static_cast<int32_t>(offsetof(TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08, ___completeEnableSprite_7)); }
	inline bool get_completeEnableSprite_7() const { return ___completeEnableSprite_7; }
	inline bool* get_address_of_completeEnableSprite_7() { return &___completeEnableSprite_7; }
	inline void set_completeEnableSprite_7(bool value)
	{
		___completeEnableSprite_7 = value;
	}
};


// TagTriggerBox
struct  TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B  : public BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53
{
public:
	// System.Collections.Generic.List`1<UnityEngine.Collider2D> TagTriggerBox::triggerBoxList
	List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * ___triggerBoxList_5;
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
	inline static int32_t get_offset_of_triggerBoxList_5() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ___triggerBoxList_5)); }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * get_triggerBoxList_5() const { return ___triggerBoxList_5; }
	inline List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 ** get_address_of_triggerBoxList_5() { return &___triggerBoxList_5; }
	inline void set_triggerBoxList_5(List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * value)
	{
		___triggerBoxList_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___triggerBoxList_5), (void*)value);
	}

	inline static int32_t get_offset_of_otherTag_6() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ___otherTag_6)); }
	inline String_t* get_otherTag_6() const { return ___otherTag_6; }
	inline String_t** get_address_of_otherTag_6() { return &___otherTag_6; }
	inline void set_otherTag_6(String_t* value)
	{
		___otherTag_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___otherTag_6), (void*)value);
	}

	inline static int32_t get_offset_of_operatorType_7() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ___operatorType_7)); }
	inline int32_t get_operatorType_7() const { return ___operatorType_7; }
	inline int32_t* get_address_of_operatorType_7() { return &___operatorType_7; }
	inline void set_operatorType_7(int32_t value)
	{
		___operatorType_7 = value;
	}

	inline static int32_t get_offset_of_count_8() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ___count_8)); }
	inline int32_t get_count_8() const { return ___count_8; }
	inline int32_t* get_address_of_count_8() { return &___count_8; }
	inline void set_count_8(int32_t value)
	{
		___count_8 = value;
	}

	inline static int32_t get_offset_of_isCountdown_9() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ___isCountdown_9)); }
	inline bool get_isCountdown_9() const { return ___isCountdown_9; }
	inline bool* get_address_of_isCountdown_9() { return &___isCountdown_9; }
	inline void set_isCountdown_9(bool value)
	{
		___isCountdown_9 = value;
	}

	inline static int32_t get_offset_of__currentCount_10() { return static_cast<int32_t>(offsetof(TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B, ____currentCount_10)); }
	inline int32_t get__currentCount_10() const { return ____currentCount_10; }
	inline int32_t* get_address_of__currentCount_10() { return &____currentCount_10; }
	inline void set__currentCount_10(int32_t value)
	{
		____currentCount_10 = value;
	}
};


// UnityEngine.UI.Graphic
struct  Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24  : public UIBehaviour_tD1C6E2D542222546D68510ECE74036EFBC3C3B0E
{
public:
	// UnityEngine.Material UnityEngine.UI.Graphic::m_Material
	Material_t8927C00353A72755313F046D0CE85178AE8218EE * ___m_Material_6;
	// UnityEngine.Color UnityEngine.UI.Graphic::m_Color
	Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659  ___m_Color_7;
	// System.Boolean UnityEngine.UI.Graphic::m_SkipLayoutUpdate
	bool ___m_SkipLayoutUpdate_8;
	// System.Boolean UnityEngine.UI.Graphic::m_SkipMaterialUpdate
	bool ___m_SkipMaterialUpdate_9;
	// System.Boolean UnityEngine.UI.Graphic::m_RaycastTarget
	bool ___m_RaycastTarget_10;
	// UnityEngine.Vector4 UnityEngine.UI.Graphic::m_RaycastPadding
	Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  ___m_RaycastPadding_11;
	// UnityEngine.RectTransform UnityEngine.UI.Graphic::m_RectTransform
	RectTransform_t8A6A306FB29A6C8C22010CF9040E319753571072 * ___m_RectTransform_12;
	// UnityEngine.CanvasRenderer UnityEngine.UI.Graphic::m_CanvasRenderer
	CanvasRenderer_tCF8ABE659F7C3A6ED0D99A988D0BDFB651310F0E * ___m_CanvasRenderer_13;
	// UnityEngine.Canvas UnityEngine.UI.Graphic::m_Canvas
	Canvas_t2B7E56B7BDC287962E092755372E214ACB6393EA * ___m_Canvas_14;
	// System.Boolean UnityEngine.UI.Graphic::m_VertsDirty
	bool ___m_VertsDirty_15;
	// System.Boolean UnityEngine.UI.Graphic::m_MaterialDirty
	bool ___m_MaterialDirty_16;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyLayoutCallback
	UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * ___m_OnDirtyLayoutCallback_17;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyVertsCallback
	UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * ___m_OnDirtyVertsCallback_18;
	// UnityEngine.Events.UnityAction UnityEngine.UI.Graphic::m_OnDirtyMaterialCallback
	UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * ___m_OnDirtyMaterialCallback_19;
	// UnityEngine.Mesh UnityEngine.UI.Graphic::m_CachedMesh
	Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * ___m_CachedMesh_22;
	// UnityEngine.Vector2[] UnityEngine.UI.Graphic::m_CachedUvs
	Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* ___m_CachedUvs_23;
	// UnityEngine.UI.CoroutineTween.TweenRunner`1<UnityEngine.UI.CoroutineTween.ColorTween> UnityEngine.UI.Graphic::m_ColorTweenRunner
	TweenRunner_1_tD84B9953874682FCC36990AF2C54D748293908F3 * ___m_ColorTweenRunner_24;
	// System.Boolean UnityEngine.UI.Graphic::<useLegacyMeshGeneration>k__BackingField
	bool ___U3CuseLegacyMeshGenerationU3Ek__BackingField_25;

public:
	inline static int32_t get_offset_of_m_Material_6() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_Material_6)); }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE * get_m_Material_6() const { return ___m_Material_6; }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE ** get_address_of_m_Material_6() { return &___m_Material_6; }
	inline void set_m_Material_6(Material_t8927C00353A72755313F046D0CE85178AE8218EE * value)
	{
		___m_Material_6 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Material_6), (void*)value);
	}

	inline static int32_t get_offset_of_m_Color_7() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_Color_7)); }
	inline Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659  get_m_Color_7() const { return ___m_Color_7; }
	inline Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659 * get_address_of_m_Color_7() { return &___m_Color_7; }
	inline void set_m_Color_7(Color_tF40DAF76C04FFECF3FE6024F85A294741C9CC659  value)
	{
		___m_Color_7 = value;
	}

	inline static int32_t get_offset_of_m_SkipLayoutUpdate_8() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_SkipLayoutUpdate_8)); }
	inline bool get_m_SkipLayoutUpdate_8() const { return ___m_SkipLayoutUpdate_8; }
	inline bool* get_address_of_m_SkipLayoutUpdate_8() { return &___m_SkipLayoutUpdate_8; }
	inline void set_m_SkipLayoutUpdate_8(bool value)
	{
		___m_SkipLayoutUpdate_8 = value;
	}

	inline static int32_t get_offset_of_m_SkipMaterialUpdate_9() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_SkipMaterialUpdate_9)); }
	inline bool get_m_SkipMaterialUpdate_9() const { return ___m_SkipMaterialUpdate_9; }
	inline bool* get_address_of_m_SkipMaterialUpdate_9() { return &___m_SkipMaterialUpdate_9; }
	inline void set_m_SkipMaterialUpdate_9(bool value)
	{
		___m_SkipMaterialUpdate_9 = value;
	}

	inline static int32_t get_offset_of_m_RaycastTarget_10() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_RaycastTarget_10)); }
	inline bool get_m_RaycastTarget_10() const { return ___m_RaycastTarget_10; }
	inline bool* get_address_of_m_RaycastTarget_10() { return &___m_RaycastTarget_10; }
	inline void set_m_RaycastTarget_10(bool value)
	{
		___m_RaycastTarget_10 = value;
	}

	inline static int32_t get_offset_of_m_RaycastPadding_11() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_RaycastPadding_11)); }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  get_m_RaycastPadding_11() const { return ___m_RaycastPadding_11; }
	inline Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7 * get_address_of_m_RaycastPadding_11() { return &___m_RaycastPadding_11; }
	inline void set_m_RaycastPadding_11(Vector4_tA56A37FC5661BCC89C3DDC24BE12BA5BCB6A02C7  value)
	{
		___m_RaycastPadding_11 = value;
	}

	inline static int32_t get_offset_of_m_RectTransform_12() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_RectTransform_12)); }
	inline RectTransform_t8A6A306FB29A6C8C22010CF9040E319753571072 * get_m_RectTransform_12() const { return ___m_RectTransform_12; }
	inline RectTransform_t8A6A306FB29A6C8C22010CF9040E319753571072 ** get_address_of_m_RectTransform_12() { return &___m_RectTransform_12; }
	inline void set_m_RectTransform_12(RectTransform_t8A6A306FB29A6C8C22010CF9040E319753571072 * value)
	{
		___m_RectTransform_12 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_RectTransform_12), (void*)value);
	}

	inline static int32_t get_offset_of_m_CanvasRenderer_13() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_CanvasRenderer_13)); }
	inline CanvasRenderer_tCF8ABE659F7C3A6ED0D99A988D0BDFB651310F0E * get_m_CanvasRenderer_13() const { return ___m_CanvasRenderer_13; }
	inline CanvasRenderer_tCF8ABE659F7C3A6ED0D99A988D0BDFB651310F0E ** get_address_of_m_CanvasRenderer_13() { return &___m_CanvasRenderer_13; }
	inline void set_m_CanvasRenderer_13(CanvasRenderer_tCF8ABE659F7C3A6ED0D99A988D0BDFB651310F0E * value)
	{
		___m_CanvasRenderer_13 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CanvasRenderer_13), (void*)value);
	}

	inline static int32_t get_offset_of_m_Canvas_14() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_Canvas_14)); }
	inline Canvas_t2B7E56B7BDC287962E092755372E214ACB6393EA * get_m_Canvas_14() const { return ___m_Canvas_14; }
	inline Canvas_t2B7E56B7BDC287962E092755372E214ACB6393EA ** get_address_of_m_Canvas_14() { return &___m_Canvas_14; }
	inline void set_m_Canvas_14(Canvas_t2B7E56B7BDC287962E092755372E214ACB6393EA * value)
	{
		___m_Canvas_14 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Canvas_14), (void*)value);
	}

	inline static int32_t get_offset_of_m_VertsDirty_15() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_VertsDirty_15)); }
	inline bool get_m_VertsDirty_15() const { return ___m_VertsDirty_15; }
	inline bool* get_address_of_m_VertsDirty_15() { return &___m_VertsDirty_15; }
	inline void set_m_VertsDirty_15(bool value)
	{
		___m_VertsDirty_15 = value;
	}

	inline static int32_t get_offset_of_m_MaterialDirty_16() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_MaterialDirty_16)); }
	inline bool get_m_MaterialDirty_16() const { return ___m_MaterialDirty_16; }
	inline bool* get_address_of_m_MaterialDirty_16() { return &___m_MaterialDirty_16; }
	inline void set_m_MaterialDirty_16(bool value)
	{
		___m_MaterialDirty_16 = value;
	}

	inline static int32_t get_offset_of_m_OnDirtyLayoutCallback_17() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_OnDirtyLayoutCallback_17)); }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * get_m_OnDirtyLayoutCallback_17() const { return ___m_OnDirtyLayoutCallback_17; }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 ** get_address_of_m_OnDirtyLayoutCallback_17() { return &___m_OnDirtyLayoutCallback_17; }
	inline void set_m_OnDirtyLayoutCallback_17(UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * value)
	{
		___m_OnDirtyLayoutCallback_17 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyLayoutCallback_17), (void*)value);
	}

	inline static int32_t get_offset_of_m_OnDirtyVertsCallback_18() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_OnDirtyVertsCallback_18)); }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * get_m_OnDirtyVertsCallback_18() const { return ___m_OnDirtyVertsCallback_18; }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 ** get_address_of_m_OnDirtyVertsCallback_18() { return &___m_OnDirtyVertsCallback_18; }
	inline void set_m_OnDirtyVertsCallback_18(UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * value)
	{
		___m_OnDirtyVertsCallback_18 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyVertsCallback_18), (void*)value);
	}

	inline static int32_t get_offset_of_m_OnDirtyMaterialCallback_19() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_OnDirtyMaterialCallback_19)); }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * get_m_OnDirtyMaterialCallback_19() const { return ___m_OnDirtyMaterialCallback_19; }
	inline UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 ** get_address_of_m_OnDirtyMaterialCallback_19() { return &___m_OnDirtyMaterialCallback_19; }
	inline void set_m_OnDirtyMaterialCallback_19(UnityAction_t22E545F8BE0A62EE051C6A83E209587A0DB1C099 * value)
	{
		___m_OnDirtyMaterialCallback_19 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnDirtyMaterialCallback_19), (void*)value);
	}

	inline static int32_t get_offset_of_m_CachedMesh_22() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_CachedMesh_22)); }
	inline Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * get_m_CachedMesh_22() const { return ___m_CachedMesh_22; }
	inline Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 ** get_address_of_m_CachedMesh_22() { return &___m_CachedMesh_22; }
	inline void set_m_CachedMesh_22(Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * value)
	{
		___m_CachedMesh_22 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CachedMesh_22), (void*)value);
	}

	inline static int32_t get_offset_of_m_CachedUvs_23() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_CachedUvs_23)); }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* get_m_CachedUvs_23() const { return ___m_CachedUvs_23; }
	inline Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA** get_address_of_m_CachedUvs_23() { return &___m_CachedUvs_23; }
	inline void set_m_CachedUvs_23(Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* value)
	{
		___m_CachedUvs_23 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_CachedUvs_23), (void*)value);
	}

	inline static int32_t get_offset_of_m_ColorTweenRunner_24() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___m_ColorTweenRunner_24)); }
	inline TweenRunner_1_tD84B9953874682FCC36990AF2C54D748293908F3 * get_m_ColorTweenRunner_24() const { return ___m_ColorTweenRunner_24; }
	inline TweenRunner_1_tD84B9953874682FCC36990AF2C54D748293908F3 ** get_address_of_m_ColorTweenRunner_24() { return &___m_ColorTweenRunner_24; }
	inline void set_m_ColorTweenRunner_24(TweenRunner_1_tD84B9953874682FCC36990AF2C54D748293908F3 * value)
	{
		___m_ColorTweenRunner_24 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ColorTweenRunner_24), (void*)value);
	}

	inline static int32_t get_offset_of_U3CuseLegacyMeshGenerationU3Ek__BackingField_25() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24, ___U3CuseLegacyMeshGenerationU3Ek__BackingField_25)); }
	inline bool get_U3CuseLegacyMeshGenerationU3Ek__BackingField_25() const { return ___U3CuseLegacyMeshGenerationU3Ek__BackingField_25; }
	inline bool* get_address_of_U3CuseLegacyMeshGenerationU3Ek__BackingField_25() { return &___U3CuseLegacyMeshGenerationU3Ek__BackingField_25; }
	inline void set_U3CuseLegacyMeshGenerationU3Ek__BackingField_25(bool value)
	{
		___U3CuseLegacyMeshGenerationU3Ek__BackingField_25 = value;
	}
};

struct Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24_StaticFields
{
public:
	// UnityEngine.Material UnityEngine.UI.Graphic::s_DefaultUI
	Material_t8927C00353A72755313F046D0CE85178AE8218EE * ___s_DefaultUI_4;
	// UnityEngine.Texture2D UnityEngine.UI.Graphic::s_WhiteTexture
	Texture2D_t9B604D0D8E28032123641A7E7338FA872E2698BF * ___s_WhiteTexture_5;
	// UnityEngine.Mesh UnityEngine.UI.Graphic::s_Mesh
	Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * ___s_Mesh_20;
	// UnityEngine.UI.VertexHelper UnityEngine.UI.Graphic::s_VertexHelper
	VertexHelper_tDE8B67D3B076061C4F8DF325B0D63ED2E5367E55 * ___s_VertexHelper_21;

public:
	inline static int32_t get_offset_of_s_DefaultUI_4() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24_StaticFields, ___s_DefaultUI_4)); }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE * get_s_DefaultUI_4() const { return ___s_DefaultUI_4; }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE ** get_address_of_s_DefaultUI_4() { return &___s_DefaultUI_4; }
	inline void set_s_DefaultUI_4(Material_t8927C00353A72755313F046D0CE85178AE8218EE * value)
	{
		___s_DefaultUI_4 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_DefaultUI_4), (void*)value);
	}

	inline static int32_t get_offset_of_s_WhiteTexture_5() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24_StaticFields, ___s_WhiteTexture_5)); }
	inline Texture2D_t9B604D0D8E28032123641A7E7338FA872E2698BF * get_s_WhiteTexture_5() const { return ___s_WhiteTexture_5; }
	inline Texture2D_t9B604D0D8E28032123641A7E7338FA872E2698BF ** get_address_of_s_WhiteTexture_5() { return &___s_WhiteTexture_5; }
	inline void set_s_WhiteTexture_5(Texture2D_t9B604D0D8E28032123641A7E7338FA872E2698BF * value)
	{
		___s_WhiteTexture_5 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_WhiteTexture_5), (void*)value);
	}

	inline static int32_t get_offset_of_s_Mesh_20() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24_StaticFields, ___s_Mesh_20)); }
	inline Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * get_s_Mesh_20() const { return ___s_Mesh_20; }
	inline Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 ** get_address_of_s_Mesh_20() { return &___s_Mesh_20; }
	inline void set_s_Mesh_20(Mesh_t2F5992DBA650D5862B43D3823ACD997132A57DA6 * value)
	{
		___s_Mesh_20 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_Mesh_20), (void*)value);
	}

	inline static int32_t get_offset_of_s_VertexHelper_21() { return static_cast<int32_t>(offsetof(Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24_StaticFields, ___s_VertexHelper_21)); }
	inline VertexHelper_tDE8B67D3B076061C4F8DF325B0D63ED2E5367E55 * get_s_VertexHelper_21() const { return ___s_VertexHelper_21; }
	inline VertexHelper_tDE8B67D3B076061C4F8DF325B0D63ED2E5367E55 ** get_address_of_s_VertexHelper_21() { return &___s_VertexHelper_21; }
	inline void set_s_VertexHelper_21(VertexHelper_tDE8B67D3B076061C4F8DF325B0D63ED2E5367E55 * value)
	{
		___s_VertexHelper_21 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_VertexHelper_21), (void*)value);
	}
};


// UnityEngine.UI.MaskableGraphic
struct  MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE  : public Graphic_tF07D777035055CF93BA5F46F77ED5EDFEFF9AE24
{
public:
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_ShouldRecalculateStencil
	bool ___m_ShouldRecalculateStencil_26;
	// UnityEngine.Material UnityEngine.UI.MaskableGraphic::m_MaskMaterial
	Material_t8927C00353A72755313F046D0CE85178AE8218EE * ___m_MaskMaterial_27;
	// UnityEngine.UI.RectMask2D UnityEngine.UI.MaskableGraphic::m_ParentMask
	RectMask2D_tD909811991B341D752E4C978C89EFB80FA7A2B15 * ___m_ParentMask_28;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_Maskable
	bool ___m_Maskable_29;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_IsMaskingGraphic
	bool ___m_IsMaskingGraphic_30;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_IncludeForMasking
	bool ___m_IncludeForMasking_31;
	// UnityEngine.UI.MaskableGraphic_CullStateChangedEvent UnityEngine.UI.MaskableGraphic::m_OnCullStateChanged
	CullStateChangedEvent_t9B69755DEBEF041C3CC15C3604610BDD72856BD4 * ___m_OnCullStateChanged_32;
	// System.Boolean UnityEngine.UI.MaskableGraphic::m_ShouldRecalculate
	bool ___m_ShouldRecalculate_33;
	// System.Int32 UnityEngine.UI.MaskableGraphic::m_StencilValue
	int32_t ___m_StencilValue_34;
	// UnityEngine.Vector3[] UnityEngine.UI.MaskableGraphic::m_Corners
	Vector3U5BU5D_t5FB88EAA33E46838BDC2ABDAEA3E8727491CB9E4* ___m_Corners_35;

public:
	inline static int32_t get_offset_of_m_ShouldRecalculateStencil_26() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_ShouldRecalculateStencil_26)); }
	inline bool get_m_ShouldRecalculateStencil_26() const { return ___m_ShouldRecalculateStencil_26; }
	inline bool* get_address_of_m_ShouldRecalculateStencil_26() { return &___m_ShouldRecalculateStencil_26; }
	inline void set_m_ShouldRecalculateStencil_26(bool value)
	{
		___m_ShouldRecalculateStencil_26 = value;
	}

	inline static int32_t get_offset_of_m_MaskMaterial_27() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_MaskMaterial_27)); }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE * get_m_MaskMaterial_27() const { return ___m_MaskMaterial_27; }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE ** get_address_of_m_MaskMaterial_27() { return &___m_MaskMaterial_27; }
	inline void set_m_MaskMaterial_27(Material_t8927C00353A72755313F046D0CE85178AE8218EE * value)
	{
		___m_MaskMaterial_27 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_MaskMaterial_27), (void*)value);
	}

	inline static int32_t get_offset_of_m_ParentMask_28() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_ParentMask_28)); }
	inline RectMask2D_tD909811991B341D752E4C978C89EFB80FA7A2B15 * get_m_ParentMask_28() const { return ___m_ParentMask_28; }
	inline RectMask2D_tD909811991B341D752E4C978C89EFB80FA7A2B15 ** get_address_of_m_ParentMask_28() { return &___m_ParentMask_28; }
	inline void set_m_ParentMask_28(RectMask2D_tD909811991B341D752E4C978C89EFB80FA7A2B15 * value)
	{
		___m_ParentMask_28 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_ParentMask_28), (void*)value);
	}

	inline static int32_t get_offset_of_m_Maskable_29() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_Maskable_29)); }
	inline bool get_m_Maskable_29() const { return ___m_Maskable_29; }
	inline bool* get_address_of_m_Maskable_29() { return &___m_Maskable_29; }
	inline void set_m_Maskable_29(bool value)
	{
		___m_Maskable_29 = value;
	}

	inline static int32_t get_offset_of_m_IsMaskingGraphic_30() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_IsMaskingGraphic_30)); }
	inline bool get_m_IsMaskingGraphic_30() const { return ___m_IsMaskingGraphic_30; }
	inline bool* get_address_of_m_IsMaskingGraphic_30() { return &___m_IsMaskingGraphic_30; }
	inline void set_m_IsMaskingGraphic_30(bool value)
	{
		___m_IsMaskingGraphic_30 = value;
	}

	inline static int32_t get_offset_of_m_IncludeForMasking_31() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_IncludeForMasking_31)); }
	inline bool get_m_IncludeForMasking_31() const { return ___m_IncludeForMasking_31; }
	inline bool* get_address_of_m_IncludeForMasking_31() { return &___m_IncludeForMasking_31; }
	inline void set_m_IncludeForMasking_31(bool value)
	{
		___m_IncludeForMasking_31 = value;
	}

	inline static int32_t get_offset_of_m_OnCullStateChanged_32() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_OnCullStateChanged_32)); }
	inline CullStateChangedEvent_t9B69755DEBEF041C3CC15C3604610BDD72856BD4 * get_m_OnCullStateChanged_32() const { return ___m_OnCullStateChanged_32; }
	inline CullStateChangedEvent_t9B69755DEBEF041C3CC15C3604610BDD72856BD4 ** get_address_of_m_OnCullStateChanged_32() { return &___m_OnCullStateChanged_32; }
	inline void set_m_OnCullStateChanged_32(CullStateChangedEvent_t9B69755DEBEF041C3CC15C3604610BDD72856BD4 * value)
	{
		___m_OnCullStateChanged_32 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_OnCullStateChanged_32), (void*)value);
	}

	inline static int32_t get_offset_of_m_ShouldRecalculate_33() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_ShouldRecalculate_33)); }
	inline bool get_m_ShouldRecalculate_33() const { return ___m_ShouldRecalculate_33; }
	inline bool* get_address_of_m_ShouldRecalculate_33() { return &___m_ShouldRecalculate_33; }
	inline void set_m_ShouldRecalculate_33(bool value)
	{
		___m_ShouldRecalculate_33 = value;
	}

	inline static int32_t get_offset_of_m_StencilValue_34() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_StencilValue_34)); }
	inline int32_t get_m_StencilValue_34() const { return ___m_StencilValue_34; }
	inline int32_t* get_address_of_m_StencilValue_34() { return &___m_StencilValue_34; }
	inline void set_m_StencilValue_34(int32_t value)
	{
		___m_StencilValue_34 = value;
	}

	inline static int32_t get_offset_of_m_Corners_35() { return static_cast<int32_t>(offsetof(MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE, ___m_Corners_35)); }
	inline Vector3U5BU5D_t5FB88EAA33E46838BDC2ABDAEA3E8727491CB9E4* get_m_Corners_35() const { return ___m_Corners_35; }
	inline Vector3U5BU5D_t5FB88EAA33E46838BDC2ABDAEA3E8727491CB9E4** get_address_of_m_Corners_35() { return &___m_Corners_35; }
	inline void set_m_Corners_35(Vector3U5BU5D_t5FB88EAA33E46838BDC2ABDAEA3E8727491CB9E4* value)
	{
		___m_Corners_35 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Corners_35), (void*)value);
	}
};


// UnityEngine.UI.Text
struct  Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1  : public MaskableGraphic_t0DB59E37E3C8AD2F5A4FB7FB091630CB21370CCE
{
public:
	// UnityEngine.UI.FontData UnityEngine.UI.Text::m_FontData
	FontData_t0F1E9B3ED8136CD40782AC9A6AFB69CAD127C738 * ___m_FontData_36;
	// System.String UnityEngine.UI.Text::m_Text
	String_t* ___m_Text_37;
	// UnityEngine.TextGenerator UnityEngine.UI.Text::m_TextCache
	TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * ___m_TextCache_38;
	// UnityEngine.TextGenerator UnityEngine.UI.Text::m_TextCacheForLayout
	TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * ___m_TextCacheForLayout_39;
	// System.Boolean UnityEngine.UI.Text::m_DisableFontTextureRebuiltCallback
	bool ___m_DisableFontTextureRebuiltCallback_41;
	// UnityEngine.UIVertex[] UnityEngine.UI.Text::m_TempVerts
	UIVertexU5BU5D_tE3D523C48DFEBC775876720DE2539A79FB7E5E5A* ___m_TempVerts_42;

public:
	inline static int32_t get_offset_of_m_FontData_36() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_FontData_36)); }
	inline FontData_t0F1E9B3ED8136CD40782AC9A6AFB69CAD127C738 * get_m_FontData_36() const { return ___m_FontData_36; }
	inline FontData_t0F1E9B3ED8136CD40782AC9A6AFB69CAD127C738 ** get_address_of_m_FontData_36() { return &___m_FontData_36; }
	inline void set_m_FontData_36(FontData_t0F1E9B3ED8136CD40782AC9A6AFB69CAD127C738 * value)
	{
		___m_FontData_36 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_FontData_36), (void*)value);
	}

	inline static int32_t get_offset_of_m_Text_37() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_Text_37)); }
	inline String_t* get_m_Text_37() const { return ___m_Text_37; }
	inline String_t** get_address_of_m_Text_37() { return &___m_Text_37; }
	inline void set_m_Text_37(String_t* value)
	{
		___m_Text_37 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_Text_37), (void*)value);
	}

	inline static int32_t get_offset_of_m_TextCache_38() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_TextCache_38)); }
	inline TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * get_m_TextCache_38() const { return ___m_TextCache_38; }
	inline TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 ** get_address_of_m_TextCache_38() { return &___m_TextCache_38; }
	inline void set_m_TextCache_38(TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * value)
	{
		___m_TextCache_38 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TextCache_38), (void*)value);
	}

	inline static int32_t get_offset_of_m_TextCacheForLayout_39() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_TextCacheForLayout_39)); }
	inline TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * get_m_TextCacheForLayout_39() const { return ___m_TextCacheForLayout_39; }
	inline TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 ** get_address_of_m_TextCacheForLayout_39() { return &___m_TextCacheForLayout_39; }
	inline void set_m_TextCacheForLayout_39(TextGenerator_t893F256D3587633108E00E5731CDC5A77AFF1B70 * value)
	{
		___m_TextCacheForLayout_39 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TextCacheForLayout_39), (void*)value);
	}

	inline static int32_t get_offset_of_m_DisableFontTextureRebuiltCallback_41() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_DisableFontTextureRebuiltCallback_41)); }
	inline bool get_m_DisableFontTextureRebuiltCallback_41() const { return ___m_DisableFontTextureRebuiltCallback_41; }
	inline bool* get_address_of_m_DisableFontTextureRebuiltCallback_41() { return &___m_DisableFontTextureRebuiltCallback_41; }
	inline void set_m_DisableFontTextureRebuiltCallback_41(bool value)
	{
		___m_DisableFontTextureRebuiltCallback_41 = value;
	}

	inline static int32_t get_offset_of_m_TempVerts_42() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1, ___m_TempVerts_42)); }
	inline UIVertexU5BU5D_tE3D523C48DFEBC775876720DE2539A79FB7E5E5A* get_m_TempVerts_42() const { return ___m_TempVerts_42; }
	inline UIVertexU5BU5D_tE3D523C48DFEBC775876720DE2539A79FB7E5E5A** get_address_of_m_TempVerts_42() { return &___m_TempVerts_42; }
	inline void set_m_TempVerts_42(UIVertexU5BU5D_tE3D523C48DFEBC775876720DE2539A79FB7E5E5A* value)
	{
		___m_TempVerts_42 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___m_TempVerts_42), (void*)value);
	}
};

struct Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1_StaticFields
{
public:
	// UnityEngine.Material UnityEngine.UI.Text::s_DefaultText
	Material_t8927C00353A72755313F046D0CE85178AE8218EE * ___s_DefaultText_40;

public:
	inline static int32_t get_offset_of_s_DefaultText_40() { return static_cast<int32_t>(offsetof(Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1_StaticFields, ___s_DefaultText_40)); }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE * get_s_DefaultText_40() const { return ___s_DefaultText_40; }
	inline Material_t8927C00353A72755313F046D0CE85178AE8218EE ** get_address_of_s_DefaultText_40() { return &___s_DefaultText_40; }
	inline void set_s_DefaultText_40(Material_t8927C00353A72755313F046D0CE85178AE8218EE * value)
	{
		___s_DefaultText_40 = value;
		Il2CppCodeGenWriteBarrier((void**)(&___s_DefaultText_40), (void*)value);
	}
};

#ifdef __clang__
#pragma clang diagnostic pop
#endif
// UnityEngine.Rigidbody2D[]
struct Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * m_Items[1];

public:
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 ** GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 ** GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * value)
	{
		m_Items[index] = value;
		Il2CppCodeGenWriteBarrier((void**)m_Items + index, (void*)value);
	}
};
// UnityEngine.RaycastHit2D[]
struct RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  m_Items[1];

public:
	inline RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 * GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
	}
	inline RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 * GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  value)
	{
		m_Items[index] = value;
	}
};
// System.Delegate[]
struct DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8  : public RuntimeArray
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
// UnityEngine.Vector2[]
struct Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA  : public RuntimeArray
{
public:
	ALIGN_FIELD (8) Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  m_Items[1];

public:
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  GetAt(il2cpp_array_size_t index) const
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items[index];
	}
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * GetAddressAt(il2cpp_array_size_t index)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		return m_Items + index;
	}
	inline void SetAt(il2cpp_array_size_t index, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		IL2CPP_ARRAY_BOUNDS_CHECK(index, (uint32_t)(this)->max_length);
		m_Items[index] = value;
	}
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  GetAtUnchecked(il2cpp_array_size_t index) const
	{
		return m_Items[index];
	}
	inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * GetAddressAtUnchecked(il2cpp_array_size_t index)
	{
		return m_Items + index;
	}
	inline void SetAtUnchecked(il2cpp_array_size_t index, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  value)
	{
		m_Items[index] = value;
	}
};


// !!0 UnityEngine.Component::GetComponent<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method);
// !!0[] UnityEngine.Component::GetComponentsInChildren<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR ObjectU5BU5D_tC1F4EE0DB0B7300255F5FD4AF64FE4C585CF5ADE* Component_GetComponentsInChildren_TisRuntimeObject_mCA5B356D4B0824C6DE60A8E90E6A6D4188C56C2F_gshared (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method);
// System.Void System.Action`1<System.Single>::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3_gshared (Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// !!0 UnityEngine.Resources::Load<System.Object>(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Resources_Load_TisRuntimeObject_m39B6A35CFE684CD1FFF77873E20D7297B36A55E8_gshared (String_t* ___path0, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<System.Object>(!!0,UnityEngine.Vector3,UnityEngine.Quaternion,UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Object_Instantiate_TisRuntimeObject_m7B696202BBB75B9EABAEA52D2D463236406A6302_gshared (RuntimeObject * ___original0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___position1, Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  ___rotation2, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___parent3, const RuntimeMethod* method);
// System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> System.Collections.Generic.Dictionary`2<System.Object,System.Object>::get_Keys()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR KeyCollection_tCA4820F8266AF4059CC5A14888D8195F0D797499 * Dictionary_2_get_Keys_m771BB389A4CB93B7EDBDC71F503B50049B8999C7_gshared (Dictionary_2_tBD1E3221EBD04CEBDA49B84779912E91F56B958D * __this, const RuntimeMethod* method);
// System.Boolean System.Linq.Enumerable::Contains<System.Object>(System.Collections.Generic.IEnumerable`1<!!0>,!!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Enumerable_Contains_TisRuntimeObject_mD323B6AB5F5CE44D9FECAA37D9134CBA42586B45_gshared (RuntimeObject* ___source0, RuntimeObject * ___value1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.Object,System.Object>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Dictionary_2__ctor_m2C8EE5C13636D67F6C451C4935049F534AEC658F_gshared (Dictionary_2_tBD1E3221EBD04CEBDA49B84779912E91F56B958D * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.Object,System.Object>::set_Item(!0,!1)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Dictionary_2_set_Item_mE6BF870B04922441F9F2760E782DEE6EE682615A_gshared (Dictionary_2_tBD1E3221EBD04CEBDA49B84779912E91F56B958D * __this, RuntimeObject * ___key0, RuntimeObject * ___value1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Add(!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_gshared (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___item0, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Item(System.Int32)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_gshared_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, int32_t ___index0, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Count()
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR int32_t List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_gshared_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<System.Object>()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53_gshared (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Insert(System.Int32,!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222_gshared (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, int32_t ___index0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___item1, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<System.Object>(!!0,UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject * Object_Instantiate_TisRuntimeObject_mD211EB15E9E128684605B4CC7277F10840F8E8CF_gshared (RuntimeObject * ___original0, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___parent1, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<System.Object>::get_Count()
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m5D847939ABB9A78203B062CAFFE975792174D00F_gshared_inline (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::Add(!0)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Add_mE5B3CBB3A625606D9BC4337FEAAF1D66BCB6F96E_gshared (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, RuntimeObject * ___item0, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<System.Object>::GetEnumerator()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6  List_1_GetEnumerator_m1739A5E25DF502A6984F9B98CFCAC2D3FABCF233_gshared (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1/Enumerator<System.Object>::get_Current()
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR RuntimeObject * Enumerator_get_Current_m9C4EBBD2108B51885E750F927D7936290C8E20EE_gshared_inline (Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6 * __this, const RuntimeMethod* method);
// System.Boolean System.Collections.Generic.List`1/Enumerator<System.Object>::MoveNext()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Enumerator_MoveNext_m2E56233762839CE55C67E00AC8DD3D4D3F6C0DF0_gshared (Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1/Enumerator<System.Object>::Dispose()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Enumerator_Dispose_mCFB225D9E5E597A1CC8F958E53BEA1367D8AC7B8_gshared (Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::Clear()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1_Clear_m5FB5A9C59D8625FDFB06876C4D8848F0F07ABFD0_gshared (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<System.Object>::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void List_1__ctor_m0F0E00088CF56FEACC9E32D8B7D91B93D91DAA3B_gshared (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, const RuntimeMethod* method);

// UnityEngine.Quaternion UnityEngine.Transform::get_rotation()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  Transform_get_rotation_m4AA3858C00DF4C9614B80352558C4C37D08D2200 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, const RuntimeMethod* method);
// System.Void BaseLevelManager::StartCountdown(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, bool ___reset0, const RuntimeMethod* method);
// System.Void BaseLevelManager::CancelCountdown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method);
// System.Void BaseLevelManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager__ctor_mD30C4C2EAB9AB4CA046DCF2FB005EF78F7912CC1 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method);
// System.Void GameManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Complete_m8B0480F6578FD458AA5928954E5B71565BC6A913 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<LineManager>()
inline LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// System.Void UnityEngine.Behaviour::set_enabled(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Behaviour_set_enabled_mDE415591B28853D1CD764C53CB499A2142247F32 (Behaviour_t1A3DDDCF73B4627928FBFE02ED52B7251777DBD9 * __this, bool ___value0, const RuntimeMethod* method);
// !!0[] UnityEngine.Component::GetComponentsInChildren<UnityEngine.Rigidbody2D>()
inline Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* Component_GetComponentsInChildren_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_mACF0E07ADEA1089A0F21EA9B0D17FBDC1EE7AB66 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponentsInChildren_TisRuntimeObject_mCA5B356D4B0824C6DE60A8E90E6A6D4188C56C2F_gshared)(__this, method);
}
// System.Void UnityEngine.Rigidbody2D::Sleep()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Rigidbody2D_Sleep_m700DBC9CD3E121F443A2AD33D81DA7858A524429 (Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * __this, const RuntimeMethod* method);
// System.Void System.Action::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action__ctor_m07BE5EE8A629FBBA52AE6356D57A0D371BE2574B (Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Void CountdownTimeManager::StartTimer(System.Single,System.Action,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_StartTimer_m68A56C5DBBEBDC29F76389EF488BF30A008E9DF7 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, float ___duration0, Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ___onComplete1, bool ___reset2, const RuntimeMethod* method);
// System.Void CountdownTimeManager::CancelTimer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_CancelTimer_mDA9CBC1D5F69B66D52AA72CF0DB2E38092906466 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.MonoBehaviour::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED (MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.Camera>()
inline Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * Component_GetComponent_TisCamera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_mE17146EF5B0D8E9F9D2D2D94567BF211AD00D320 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// System.Void CameraManager::SetCamera()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_SetCamera_m437032C237A00CD3DFE5844BF7759C4219AB2D61 (CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A * __this, const RuntimeMethod* method);
// System.Int32 UnityEngine.Screen::get_height()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Screen_get_height_m110C90A573EE67895DC4F59E9165235EA22039EE (const RuntimeMethod* method);
// System.Int32 UnityEngine.Screen::get_width()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Screen_get_width_m52188F76E8AAF57BE373018CB14083BB74C43C1C (const RuntimeMethod* method);
// System.Void UnityEngine.Camera::set_orthographicSize(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Camera_set_orthographicSize_mFC4BBB0BB0097A5FE13E99D8388DF3008971085F (Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * __this, float ___value0, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Component::get_transform()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method);
// System.Void ColliderListener/Callback::Invoke(UnityEngine.Transform,UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_mD082823451F4EAA6CFBCB852AE014E58C5351BD8 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other1, const RuntimeMethod* method);
// System.Void CountdownTimeManager/<>c__DisplayClass4_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0__ctor_mDC79E09AFAD100D92DEA6F63A1A2A72C7E8DA713 (U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * __this, const RuntimeMethod* method);
// System.Void System.Action`1<System.Single>::.ctor(System.Object,System.IntPtr)
inline void Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3 (Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	((  void (*) (Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 *, RuntimeObject *, intptr_t, const RuntimeMethod*))Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3_gshared)(__this, ___object0, ___method1, method);
}
// Timer Timer::Register(System.Single,System.Action,System.Action`1<System.Single>,System.Boolean,System.Boolean,UnityEngine.MonoBehaviour)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * Timer_Register_m8B525FB5543A452EC17EBAFBAEF22609C0668D13 (float ___duration0, Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ___onComplete1, Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * ___onUpdate2, bool ___isLooped3, bool ___useRealTime4, MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A * ___autoDestroyOwner5, const RuntimeMethod* method);
// System.Void CountdownTimeManager::HideText()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method);
// System.Void Timer::Cancel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Timer_Cancel_mC26833D280CCC0B6B21B45E7096CB067E083D332 (Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Object::op_Equality(UnityEngine.Object,UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54 (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * ___x0, Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * ___y1, const RuntimeMethod* method);
// FlutterUnityPlugin.Message FlutterUnityPlugin.Messages::Receive(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F (String_t* ___data0, const RuntimeMethod* method);
// LitJson.JsonData LitJson.JsonMapper::ToObject(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF (String_t* ___json0, const RuntimeMethod* method);
// LitJson.JsonData LitJson.JsonData::get_Item(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9 (JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * __this, String_t* ___prop_name0, const RuntimeMethod* method);
// System.String LitJson.JsonData::op_Explicit(LitJson.JsonData)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* JsonData_op_Explicit_m0952DB32B301AF2E0EB6D4FA4EC31FFE39A0EACB (JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * ___data0, const RuntimeMethod* method);
// System.Void GameManager::_SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetLanguage_m5101BE54E55D24D6A4DBE20FFF85C452ECB878D1 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___language0, const RuntimeMethod* method);
// System.Boolean LitJson.JsonData::op_Explicit(LitJson.JsonData)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool JsonData_op_Explicit_m1F2641E51753E5A94EED4B39CBF55317235B7B17 (JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * ___data0, const RuntimeMethod* method);
// System.Void GameManager::_StartLevel(System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, bool ___tipStatus1, const RuntimeMethod* method);
// System.Void GameManager/<>c__DisplayClass13_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0__ctor_m4C60245B47560A2411D3D00CEADE9E02BD2DD427 (U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * __this, const RuntimeMethod* method);
// UnityEngine.Camera UnityEngine.Camera::get_main()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * Camera_get_main_mC337C621B91591CEF89504C97EF64D717C12871C (const RuntimeMethod* method);
// System.Single UnityEngine.Camera::get_orthographicSize()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Camera_get_orthographicSize_m970DC87D428A71EDF30F9ED7D0E76E08B1BE4EFE (Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * __this, const RuntimeMethod* method);
// System.Single UnityEngine.Camera::get_aspect()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Camera_get_aspect_mD0A1FC8F998473DA08866FF9CD61C02E6D5F4987 (Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Vector3::.ctor(System.Single,System.Single,System.Single)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR void Vector3__ctor_m57495F692C6CE1CEF278CAD9A98221165D37E636_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * __this, float ___x0, float ___y1, float ___z2, const RuntimeMethod* method);
// UnityEngine.GameObject GameManager::GenerateLevel(System.String,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___offset1, const RuntimeMethod* method);
// System.Void GameManager::_SetTipStatus(UnityEngine.GameObject,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___obj0, String_t* ___levelId1, bool ___status2, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.GameObject::get_transform()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// DG.Tweening.Core.TweenerCore`3<UnityEngine.Vector3,UnityEngine.Vector3,DG.Tweening.Plugins.Options.VectorOptions> DG.Tweening.ShortcutExtensions::DOMoveX(UnityEngine.Transform,System.Single,System.Single,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4 * ShortcutExtensions_DOMoveX_m053222F7761113F960D88125EB9A1DABEF93F00F (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___target0, float ___endValue1, float ___duration2, bool ___snapping3, const RuntimeMethod* method);
// System.Void DG.Tweening.TweenCallback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TweenCallback__ctor_m595231CFB0B8CD35F6377EA2A88CB98A8E905662 (TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Boolean UnityEngine.Object::op_Inequality(UnityEngine.Object,UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90 (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * ___x0, Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * ___y1, const RuntimeMethod* method);
// System.Void GameManager::_Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__Reset_m31D6F6927CB80E688B9A85384218555096A1B4A8 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::SetActive(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_SetActive_mCF1EEF2A314F3AE85DA581FF52EB06ACEF2FFF86 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, bool ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.Object::Destroy(UnityEngine.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30 (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * ___obj0, const RuntimeMethod* method);
// System.String System.String::Concat(System.String,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B (String_t* ___str00, String_t* ___str11, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Transform::Find(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * Transform_Find_mB1687901A4FB0D562C44A93CC67CD35DCFCAABA1 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, String_t* ___n0, const RuntimeMethod* method);
// UnityEngine.GameObject UnityEngine.Component::get_gameObject()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.GameObject::get_activeSelf()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool GameObject_get_activeSelf_m4865097C24FB29F3C31F5C30619AF242297F23EE (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// System.Void GameManager::_GenerateTip(UnityEngine.GameObject,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__GenerateTip_mDBD2AB40E13D2A70D6101D982633F621F54D828A (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___obj0, String_t* ___levelId1, const RuntimeMethod* method);
// !!0 UnityEngine.Resources::Load<UnityEngine.GameObject>(System.String)
inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C (String_t* ___path0, const RuntimeMethod* method)
{
	return ((  GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * (*) (String_t*, const RuntimeMethod*))Resources_Load_TisRuntimeObject_m39B6A35CFE684CD1FFF77873E20D7297B36A55E8_gshared)(___path0, method);
}
// System.Void GameManager::SendErrorMessage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___message0, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Transform::get_position()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Transform_get_position_m40A8A9895568D56FFC687B57F30E8D53CB5EA341 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, const RuntimeMethod* method);
// UnityEngine.Quaternion UnityEngine.Quaternion::get_identity()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  Quaternion_get_identity_mF2E565DBCE793A1AE6208056D42CA7C59D83A702 (const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<UnityEngine.GameObject>(!!0,UnityEngine.Vector3,UnityEngine.Quaternion,UnityEngine.Transform)
inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___original0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___position1, Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  ___rotation2, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___parent3, const RuntimeMethod* method)
{
	return ((  GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E , Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4 , Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, const RuntimeMethod*))Object_Instantiate_TisRuntimeObject_m7B696202BBB75B9EABAEA52D2D463236406A6302_gshared)(___original0, ___position1, ___rotation2, ___parent3, method);
}
// System.String UnityEngine.Object::get_name()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* Object_get_name_m0C7BC870ED2F0DC5A2FB09628136CD7D1CB82CFB (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Object::set_name(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object_set_name_m87C4006618ADB325ABE5439DF159E10DD8DD0781 (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A * __this, String_t* ___value0, const RuntimeMethod* method);
// System.Boolean System.String::IsNullOrEmpty(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool String_IsNullOrEmpty_m9AFBB5335B441B94E884B8A9D4A27AD60E3D7F7C (String_t* ___value0, const RuntimeMethod* method);
// System.Collections.Generic.Dictionary`2/KeyCollection<!0,!1> System.Collections.Generic.Dictionary`2<System.String,Lean.Localization.LeanLanguage>::get_Keys()
inline KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * Dictionary_2_get_Keys_m7F18709AD4125575C21A262DB4C3306ED278E97E (Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * __this, const RuntimeMethod* method)
{
	return ((  KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * (*) (Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF *, const RuntimeMethod*))Dictionary_2_get_Keys_m771BB389A4CB93B7EDBDC71F503B50049B8999C7_gshared)(__this, method);
}
// System.Boolean System.Linq.Enumerable::Contains<System.String>(System.Collections.Generic.IEnumerable`1<!!0>,!!0)
inline bool Enumerable_Contains_TisString_t_mF5D1CEB77894D995EA265973B316CB977F08FDC5 (RuntimeObject* ___source0, String_t* ___value1, const RuntimeMethod* method)
{
	return ((  bool (*) (RuntimeObject*, String_t*, const RuntimeMethod*))Enumerable_Contains_TisRuntimeObject_mD323B6AB5F5CE44D9FECAA37D9134CBA42586B45_gshared)(___source0, ___value1, method);
}
// System.Void Lean.Localization.LeanLocalization::set_CurrentLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LeanLocalization_set_CurrentLanguage_mC1D52BCAA969A9848D7560E5005955A0BF3EFC90 (String_t* ___value0, const RuntimeMethod* method);
// System.Void GameManager::DestroyLevel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method);
// System.Void GameManager::_UpdateLevelTitle()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method);
// System.String Lean.Localization.LeanLocalization::GetTranslationText(System.String,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* LeanLocalization_GetTranslationText_m41EA822D12F95B66DE6CD43C85EC8A8437BC2B0F (String_t* ___name0, String_t* ___fallback1, bool ___replaceTokens2, const RuntimeMethod* method);
// System.Void UnityEngine.Debug::Log(System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Debug_Log_mC26E5AD0D8D156C7FFD173AA15827F69225E9DB8 (RuntimeObject * ___message0, const RuntimeMethod* method);
// System.Void GameManager::SendLevelTitle(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendLevelTitle_mAD5A030604554F16D79D69D6A014778CBF70D654 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___title0, const RuntimeMethod* method);
// System.Void GameManager::SendShow()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendShow_m8958675CF7F88FE47B4EEED9698FA0A26A056012 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::op_Addition(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_op_Addition_mEE4F672B923CCB184C39AABCA33443DB218E50E0_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___a0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___b1, const RuntimeMethod* method);
// System.Void GameManager::SendComplete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendComplete_mEE657EF7B48BE39DAB1409929A721AD3047B775D (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.Object>::.ctor()
inline void Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63 (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * __this, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *, const RuntimeMethod*))Dictionary_2__ctor_m2C8EE5C13636D67F6C451C4935049F534AEC658F_gshared)(__this, method);
}
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.Object>::set_Item(!0,!1)
inline void Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9 (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * __this, String_t* ___key0, RuntimeObject * ___value1, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *, String_t*, RuntimeObject *, const RuntimeMethod*))Dictionary_2_set_Item_mE6BF870B04922441F9F2760E782DEE6EE682615A_gshared)(__this, ___key0, ___value1, method);
}
// System.Void GameManager::Send(System.String,System.Collections.Generic.Dictionary`2<System.String,System.Object>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___type0, Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * ___data1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.String>::.ctor()
inline void Dictionary_2__ctor_mA6747E78BD4DF1D09D9091C1B3EBAE0FDB200666 (Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * __this, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 *, const RuntimeMethod*))Dictionary_2__ctor_m2C8EE5C13636D67F6C451C4935049F534AEC658F_gshared)(__this, method);
}
// System.Void System.Collections.Generic.Dictionary`2<System.String,System.String>::set_Item(!0,!1)
inline void Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668 (Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * __this, String_t* ___key0, String_t* ___value1, const RuntimeMethod* method)
{
	((  void (*) (Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 *, String_t*, String_t*, const RuntimeMethod*))Dictionary_2_set_Item_mE6BF870B04922441F9F2760E782DEE6EE682615A_gshared)(__this, ___key0, ___value1, method);
}
// System.String LitJson.JsonMapper::ToJson(System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* JsonMapper_ToJson_m03070E667F6DDEB1176E223F58E3298BA4F4C4CD (RuntimeObject * ___obj0, const RuntimeMethod* method);
// System.Void FlutterUnityPlugin.Message::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Message__ctor_mF3D95E608990D6BC9B78785B6863DE8552C6FCBB (Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * __this, const RuntimeMethod* method);
// System.Void FlutterUnityPlugin.Messages::Send(FlutterUnityPlugin.Message)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Messages_Send_mB5959C56295B4D1A6F79AB5380984F8F5312DE57 (Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * ___message0, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.LineRenderer>()
inline LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// !!0 UnityEngine.Component::GetComponent<UnityEngine.PolygonCollider2D>()
inline PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * Component_GetComponent_TisPolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D_m393AF5BD6B7E304443B69CBF5E6828814EFC0C55 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// !!0 UnityEngine.Component::GetComponent<UnityEngine.Rigidbody2D>()
inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * Component_GetComponent_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_m4E9E5E48D529420FAC117599819C02DB73FC7487 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// UnityEngine.GameObject Line::GenerateCircleCollider(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, String_t* ___name0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_startWidth(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_startWidth_mD88B562DD413EE9861FB254963C7EDCB5199C1DF (LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * __this, float ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_endWidth(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_endWidth_m3DCD4FFCC3944DD6DC0737C8AF8C7EDB5A6CF59A (LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * __this, float ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::set_positionCount(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_set_positionCount_mA8B73AC2B9151473E94F3713E1041AA34D758AE5 (LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * __this, int32_t ___value0, const RuntimeMethod* method);
// System.Void UnityEngine.Rigidbody2D::set_isKinematic(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Rigidbody2D_set_isKinematic_m82FBA7C4F4EB2569AC77D4767061F9CE0F8C3FEB (Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * __this, bool ___value0, const RuntimeMethod* method);
// System.Int32 UnityEngine.GameObject::get_layer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t GameObject_get_layer_m9D4C23A2FD105AF9964445BF18A77E8A49012F9F (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// System.Int32 UnityEngine.LayerMask::NameToLayer(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t LayerMask_NameToLayer_m6A2BBB60EC90F7EC48A6A91CA98149C547A04C0A (String_t* ___layerName0, const RuntimeMethod* method);
// System.Void Line::SetLayerMask(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetLayerMask_mD048983CD000786F942D0FCAEC5EC1ACB9D36EDC (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, int32_t ___layer0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::set_layer(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_set_layer_m2F946916ACB41A59C46346F5243F2BAC235A36A6 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, int32_t ___value0, const RuntimeMethod* method);
// UnityEngine.Transform UnityEngine.Transform::GetChild(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * Transform_GetChild_mA7D94BEFF0144F76561D9B8FED61C5C939EC1F1C (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, int32_t ___index0, const RuntimeMethod* method);
// System.Int32 UnityEngine.Transform::get_childCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t Transform_get_childCount_mCBED4F6D3F6A7386C4D97C2C3FD25C383A0BCD05 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Implicit(UnityEngine.Vector3)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___v0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Add(!0)
inline void List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___item0, const RuntimeMethod* method)
{
	((  void (*) (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 , const RuntimeMethod*))List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_gshared)(__this, ___item0, method);
}
// System.Int32 UnityEngine.LineRenderer::get_positionCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR int32_t LineRenderer_get_positionCount_m599A1E6BE97C3E5C88164D171628D38D86F09E01 (LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.LineRenderer::SetPosition(System.Int32,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineRenderer_SetPosition_mD37DBE4B3E13A838FFD09289BC77DEDB423D620F (LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * __this, int32_t ___index0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___position1, const RuntimeMethod* method);
// System.Void Line::SetCollision()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetCollision_mD88A1A212D85EBFDBC75D85CEB1C1BD29C9557F4 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method);
// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::GetColliderPath(System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * Line_GetColliderPath_m03715AE6151DDF99631949F4D113818F28465953 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * ___pointList0, const RuntimeMethod* method);
// System.Void UnityEngine.PolygonCollider2D::SetPath(System.Int32,System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void PolygonCollider2D_SetPath_mBD2018528D00F3609C7B90FE73462E3A821A2EFA (PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * __this, int32_t ___index0, List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * ___points1, const RuntimeMethod* method);
// !0 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Item(System.Int32)
inline Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, int32_t ___index0, const RuntimeMethod* method)
{
	return ((  Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  (*) (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *, int32_t, const RuntimeMethod*))List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_gshared_inline)(__this, ___index0, method);
}
// UnityEngine.Vector3 UnityEngine.Vector2::op_Implicit(UnityEngine.Vector2)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___v0, const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_position(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_position_mB169E52D57EEAC1E3F22C5395968714E4F00AC91 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___value0, const RuntimeMethod* method);
// UnityEngine.Vector2 Line::LastPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method);
// System.Int32 System.Collections.Generic.List`1<UnityEngine.Vector2>::get_Count()
inline int32_t List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, const RuntimeMethod* method)
{
	return ((  int32_t (*) (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *, const RuntimeMethod*))List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_gshared_inline)(__this, method);
}
// UnityEngine.Vector2 UnityEngine.Vector2::get_zero()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_get_zero_m621041B9DF5FAE86C1EF4CB28C224FEA089CB828 (const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::.ctor(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject__ctor_mDF8BF31EAE3E03F24421531B25FB4BEDB7C87144 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, String_t* ___name0, const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_parent(UnityEngine.Transform)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_parent_mEAE304E1A804E8B83054CEECB5BF1E517196EC13 (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___value0, const RuntimeMethod* method);
// System.String UnityEngine.GameObject::get_tag()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* GameObject_get_tag_mC21F33D368C18A631040F2887036C678B96ABC33 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::set_tag(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject_set_tag_m0EBA46574304C71E047A33BDD5F5D49E9D9A25BE (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, String_t* ___value0, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<UnityEngine.CircleCollider2D>()
inline CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913 * GameObject_AddComponent_TisCircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913_m30519347A747BEA31C5BC5AEB78071A2CFD5DF2D (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method)
{
	return ((  CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913 * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared)(__this, method);
}
// System.Void UnityEngine.CircleCollider2D::set_radius(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CircleCollider2D_set_radius_m0E86B81A48B46983E4CF6688F903CBDBD9681ABF (CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913 * __this, float ___value0, const RuntimeMethod* method);
// UnityEngine.PhysicsMaterial2D UnityEngine.Collider2D::get_sharedMaterial()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR PhysicsMaterial2D_tBB400C4D07B2AA7F4D3B7060E588C6D46B63EBBD * Collider2D_get_sharedMaterial_m19DAEEC946E0CF611DF4D1AD7214B80004166AEE (Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * __this, const RuntimeMethod* method);
// System.Void UnityEngine.Collider2D::set_sharedMaterial(UnityEngine.PhysicsMaterial2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Collider2D_set_sharedMaterial_m5DF75EB2B6BE7C7A36D791BDFDCDEDDCFE9E4117 (Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * __this, PhysicsMaterial2D_tBB400C4D07B2AA7F4D3B7060E588C6D46B63EBBD * ___value0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::.ctor()
inline void List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53 (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *, const RuntimeMethod*))List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53_gshared)(__this, method);
}
// UnityEngine.Vector2 UnityEngine.Vector2::op_Subtraction(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___b1, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_forward()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_get_forward_m3082920F8A24AA02E4F542B6771EB0B63A91AC90 (const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::Cross(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_Cross_m63414F0C545EBB616F339FF8830D37F9230736A4 (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___lhs0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___rhs1, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_normalized()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_get_normalized_m2FA6DF38F97BDA4CCBDAE12B9FE913A241DAC8D5 (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * __this, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Multiply(System.Single,UnityEngine.Vector2)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline (float ___d0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a1, const RuntimeMethod* method);
// UnityEngine.Vector2 UnityEngine.Vector2::op_Addition(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Addition_m5EACC2AEA80FEE29F380397CF1F4B11D04BE71CC_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___b1, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<UnityEngine.Vector2>::Insert(System.Int32,!0)
inline void List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222 (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, int32_t ___index0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___item1, const RuntimeMethod* method)
{
	((  void (*) (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *, int32_t, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 , const RuntimeMethod*))List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222_gshared)(__this, ___index0, ___item1, method);
}
// UnityEngine.Vector3 UnityEngine.Input::get_mousePosition()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Input_get_mousePosition_m79528BC2F30C57054641F709C855130AE586AC0E (const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Camera::ScreenToWorldPoint(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Camera_ScreenToWorldPoint_m7EE1C8665F9BB089581FA225BB4BFF411B5301B6 (Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___position0, const RuntimeMethod* method);
// System.Void UnityEngine.GameObject::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameObject__ctor_mACDBD7A1F25B33D006A60F67EF901B33DD3D52E9 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 UnityEngine.Vector3::get_zero()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_get_zero_m1A8F7993167785F750B6B01762D22C2597C84EF6 (const RuntimeMethod* method);
// System.Void UnityEngine.Transform::set_localPosition(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Transform_set_localPosition_m2A2B0033EF079077FAE7C65196078EAF5D041AFC (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___value0, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButtonDown(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButtonDown_m466D81FDCC87C9CB07557B39DCB435EB691F1EF3 (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButton(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButton_m27BF2DDBF38A38787B83A13D3E6F0F88F7C834C1 (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchMove()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchMove_mCB22BC47DDBD7C4E90C72E40DD908942ECFB5C67 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Input::GetMouseButtonUp(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Input_GetMouseButtonUp_m2BA562F8C4FE8364EEC93970093E776371DF4022 (int32_t ___button0, const RuntimeMethod* method);
// System.Void LineManager::TouchUp()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchUp_m8C432717B1EDF856FC354AEFD6373AE8716E1DAE (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// UnityEngine.Vector3 LineManager::get_TouchPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  LineManager_get_TouchPoint_m0795671437BBDE7EEE93727C8C1F07CFAF8092C2 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// System.Boolean LineManager::IsValidDown(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidDown_m65046435E04B501A8379AD2F4FB878441B7EEC12 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___point0, const RuntimeMethod* method);
// System.Void LineManager/OnTouchDown::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_Invoke_m53C7330A90EFA80022984637530FCCE83D6119B1 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, const RuntimeMethod* method);
// System.Void LineManager::GenerateLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateLine_m89B5C25F8807BF9073C7316E92C37B6AFF484B82 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// System.Void Line::AddPosition(UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___point0, const RuntimeMethod* method);
// System.Boolean LineManager::IsValidMove(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidMove_mFBAAE75890959E7F142EFEC601AC3F40CEBF814B (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___point0, const RuntimeMethod* method);
// System.Void Line::ActiveRigidbody()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_ActiveRigidbody_m5DCFCC4D69F2CCB1862EBDC36895126A9774A63B (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method);
// System.Void LineManager::DestroyTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// UnityEngine.RaycastHit2D[] UnityEngine.Physics2D::CircleCastAll(UnityEngine.Vector2,System.Single,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* Physics2D_CircleCastAll_m8C6DA5CC984701D4713B324D02AF58E2413848E5 (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___origin0, float ___radius1, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___direction2, const RuntimeMethod* method);
// System.Boolean LineManager::IsTouch(UnityEngine.RaycastHit2D[])
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* ___hits0, const RuntimeMethod* method);
// System.Single UnityEngine.Vector2::Distance(UnityEngine.Vector2,UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR float Vector2_Distance_m7DFAD110E57AF0E903DDC47BDBD99D1CC62EA03F (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___b1, const RuntimeMethod* method);
// UnityEngine.RaycastHit2D[] UnityEngine.Physics2D::CircleCastAll(UnityEngine.Vector2,System.Single,UnityEngine.Vector2,System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* Physics2D_CircleCastAll_m17E08543ECA28B853FD867F6C7844985137FEF7F (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___origin0, float ___radius1, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___direction2, float ___distance3, const RuntimeMethod* method);
// System.Void LineManager::GenerateTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateTempLine_m2E0CCDB879648550EB525C7FE3483B21D272D350 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method);
// System.Void TempLine::UpdatePoints(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_UpdatePoints_mE18394F0DBA528297971FFB1B8CCC2D4904CDF4A (TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___startPoint0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___endPoint1, const RuntimeMethod* method);
// UnityEngine.Collider2D UnityEngine.RaycastHit2D::get_collider()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * RaycastHit2D_get_collider_m00F7EC55C36F39E2ED64B31354FB4D9C8938D563 (RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Object::Instantiate<UnityEngine.GameObject>(!!0,UnityEngine.Transform)
inline GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___original0, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___parent1, const RuntimeMethod* method)
{
	return ((  GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, const RuntimeMethod*))Object_Instantiate_TisRuntimeObject_mD211EB15E9E128684605B4CC7277F10840F8E8CF_gshared)(___original0, ___parent1, method);
}
// System.Int32 System.Collections.Generic.List`1<Line>::get_Count()
inline int32_t List_1_get_Count_m11D9E6348A2A71FCDB0DDE1EF1A9A12A9BFAC383_inline (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * __this, const RuntimeMethod* method)
{
	return ((  int32_t (*) (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *, const RuntimeMethod*))List_1_get_Count_m5D847939ABB9A78203B062CAFFE975792174D00F_gshared_inline)(__this, method);
}
// System.String System.String::Format(System.String,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* String_Format_mB3D38E5238C3164DB4D7D29339D9E225A4496D17 (String_t* ___format0, RuntimeObject * ___arg01, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<Line>()
inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * GameObject_AddComponent_TisLine_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A_mD5DB038AB2EAA32AC3389E3BF585EB80B8AB62DB (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method)
{
	return ((  Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared)(__this, method);
}
// System.Void Line::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_Init_m1E4CDDCA81F216211E81A4A4A55CD66892CD4B23 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, float ___strokeWidth0, const RuntimeMethod* method);
// System.Void System.Collections.Generic.List`1<Line>::Add(!0)
inline void List_1_Add_mA278023C4C9CE79307A26441CD62D1C9458DDEDF (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * __this, Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * ___item0, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *, Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A *, const RuntimeMethod*))List_1_Add_mE5B3CBB3A625606D9BC4337FEAAF1D66BCB6F96E_gshared)(__this, ___item0, method);
}
// !!0 UnityEngine.GameObject::AddComponent<TempLine>()
inline TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * GameObject_AddComponent_TisTempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC_m985D40A1FC699BDCAC68C2754C9AEBD0F5C3F613 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method)
{
	return ((  TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared)(__this, method);
}
// System.Void TempLine::Init(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_Init_m80D91628438D1D75B4309153E3EEC11A26A9C953 (TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * __this, float ___strokeWidth0, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<Line>::GetEnumerator()
inline Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE  List_1_GetEnumerator_m959185EBEB67665D94A178B2245A005CE4612210 (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE  (*) (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *, const RuntimeMethod*))List_1_GetEnumerator_m1739A5E25DF502A6984F9B98CFCAC2D3FABCF233_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<Line>::get_Current()
inline Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * Enumerator_get_Current_mEB20DFA38EC90072D5715FA9816CFAD298C24FAD_inline (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE * __this, const RuntimeMethod* method)
{
	return ((  Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * (*) (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *, const RuntimeMethod*))Enumerator_get_Current_m9C4EBBD2108B51885E750F927D7936290C8E20EE_gshared_inline)(__this, method);
}
// System.Boolean System.Collections.Generic.List`1/Enumerator<Line>::MoveNext()
inline bool Enumerator_MoveNext_m77A84A67EC65512A3F6A4EBD0D30BD578D80E3EC (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *, const RuntimeMethod*))Enumerator_MoveNext_m2E56233762839CE55C67E00AC8DD3D4D3F6C0DF0_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<Line>::Dispose()
inline void Enumerator_Dispose_m294D94445C6B1BCEC4787DFDFA96D4D2EC003F1B (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *, const RuntimeMethod*))Enumerator_Dispose_mCFB225D9E5E597A1CC8F958E53BEA1367D8AC7B8_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1<Line>::Clear()
inline void List_1_Clear_m83C824B451E84074F89C98CAA572E1610E6B4E3F (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *, const RuntimeMethod*))List_1_Clear_m5FB5A9C59D8625FDFB06876C4D8848F0F07ABFD0_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1<Line>::.ctor()
inline void List_1__ctor_mB00026ABED6F9D3FD0835F387684EF6E071248B1 (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * __this, const RuntimeMethod* method)
{
	((  void (*) (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *, const RuntimeMethod*))List_1__ctor_m0F0E00088CF56FEACC9E32D8B7D91B93D91DAA3B_gshared)(__this, method);
}
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<UnityEngine.Collider2D>::GetEnumerator()
inline Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832 (List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  (*) (List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 *, const RuntimeMethod*))List_1_GetEnumerator_m1739A5E25DF502A6984F9B98CFCAC2D3FABCF233_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::get_Current()
inline Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_inline (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF * __this, const RuntimeMethod* method)
{
	return ((  Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * (*) (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *, const RuntimeMethod*))Enumerator_get_Current_m9C4EBBD2108B51885E750F927D7936290C8E20EE_gshared_inline)(__this, method);
}
// !!0 UnityEngine.GameObject::AddComponent<ColliderListener>()
inline ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * GameObject_AddComponent_TisColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75_m9105F3053456E8A6EAFE19D353EB6E1CF358E50E (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method)
{
	return ((  ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared)(__this, method);
}
// System.Void ColliderListener/Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_mE8A52F9485FEC68539E9E273FEC082C9949DE178 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Boolean System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::MoveNext()
inline bool Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020 (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *, const RuntimeMethod*))Enumerator_MoveNext_m2E56233762839CE55C67E00AC8DD3D4D3F6C0DF0_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<UnityEngine.Collider2D>::Dispose()
inline void Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00 (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *, const RuntimeMethod*))Enumerator_Dispose_mCFB225D9E5E597A1CC8F958E53BEA1367D8AC7B8_gshared)(__this, method);
}
// UnityEngine.Collider2D UnityEngine.Collision2D::get_collider()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * Collision2D_get_collider_mA7687EDB0D47A2F211BFE8DB89266B9AA05CFDDD (Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * __this, const RuntimeMethod* method);
// System.Boolean UnityEngine.Component::CompareTag(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool Component_CompareTag_m17D74EDCC81A10B18A0A588519F522E8DF1D7879 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, String_t* ___tag0, const RuntimeMethod* method);
// System.Void BaseLevelManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method);
// !!0 UnityEngine.Component::GetComponent<UnityEngine.SpriteRenderer>()
inline SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * Component_GetComponent_TisSpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF_m7224DFA0D29BF2205FEA6E432D9BCB4133F6E491 (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 * __this, const RuntimeMethod* method)
{
	return ((  SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * (*) (Component_t62FBC8D2420DA4BE9037AFE430740F6B3EECA684 *, const RuntimeMethod*))Component_GetComponent_TisRuntimeObject_m69D9C576D6DD024C709E29EEADBC8041299A3AA7_gshared)(__this, method);
}
// System.Void UnityEngine.Renderer::set_enabled(System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Renderer_set_enabled_mFFBA418C428C1B2B151C77B879DD10C393D9D95B (Renderer_t58147AB5B00224FE1460FD47542DC0DA7EC9378C * __this, bool ___value0, const RuntimeMethod* method);
// !!0 UnityEngine.GameObject::AddComponent<TriggerListener>()
inline TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * GameObject_AddComponent_TisTriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86_m0AEA863FB20B5905CA07870C51BADDBA5340BA69 (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * __this, const RuntimeMethod* method)
{
	return ((  TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * (*) (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *, const RuntimeMethod*))GameObject_AddComponent_TisRuntimeObject_mBDBD6EC58A4409E35E4C5D08757C36E4938256B1_gshared)(__this, method);
}
// System.Void TriggerListener/Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_m58AA390F83649A0550069C97853C648C50BAE27C (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Void TagTriggerBox::CheckCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_CheckCount_mA45AB67B008BEDCD5BC2FCEE9192D7BDF169BC9D (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method);
// System.Boolean TagTriggerBox::Check()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool TagTriggerBox_Check_mF0824AB1A637116271C52039F72B4BC5EDFBF989 (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method);
// System.Collections.Generic.List`1/Enumerator<!0> System.Collections.Generic.List`1<UnityEngine.Rigidbody2D>::GetEnumerator()
inline Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29 (List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * __this, const RuntimeMethod* method)
{
	return ((  Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  (*) (List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 *, const RuntimeMethod*))List_1_GetEnumerator_m1739A5E25DF502A6984F9B98CFCAC2D3FABCF233_gshared)(__this, method);
}
// !0 System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::get_Current()
inline Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_inline (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F * __this, const RuntimeMethod* method)
{
	return ((  Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * (*) (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *, const RuntimeMethod*))Enumerator_get_Current_m9C4EBBD2108B51885E750F927D7936290C8E20EE_gshared_inline)(__this, method);
}
// System.Boolean System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::MoveNext()
inline bool Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957 (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F * __this, const RuntimeMethod* method)
{
	return ((  bool (*) (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *, const RuntimeMethod*))Enumerator_MoveNext_m2E56233762839CE55C67E00AC8DD3D4D3F6C0DF0_gshared)(__this, method);
}
// System.Void System.Collections.Generic.List`1/Enumerator<UnityEngine.Rigidbody2D>::Dispose()
inline void Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4 (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F * __this, const RuntimeMethod* method)
{
	((  void (*) (Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *, const RuntimeMethod*))Enumerator_Dispose_mCFB225D9E5E597A1CC8F958E53BEA1367D8AC7B8_gshared)(__this, method);
}
// System.Void LineManager/OnTouchDown::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown__ctor_m73C7B8E2B41F6DB7BF8688AB3E27B4406C9E1CD7 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method);
// System.Delegate System.Delegate::Combine(System.Delegate,System.Delegate)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Delegate_t * Delegate_Combine_m631D10D6CFF81AB4F237B9D549B235A54F45FA55 (Delegate_t * ___a0, Delegate_t * ___b1, const RuntimeMethod* method);
// System.Void TriggerListener/Callback::Invoke(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_m2F9F11C18624AC7B58AEEF944F8D21F234D8D5C6 (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other1, const RuntimeMethod* method);
// System.Void System.Object::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Object__ctor_m88880E0413421D13FD95325EDCE231707CE1F405 (RuntimeObject * __this, const RuntimeMethod* method);
// System.Void System.Action::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Action_Invoke_m3FFA5BE3D64F0FF8E1E1CB6F953913FADB5EB89E (Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * __this, const RuntimeMethod* method);
// System.String System.Int32::ToString()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR String_t* Int32_ToString_m340C0A14D16799421EFDF8A81C8A16FA76D48411 (int32_t* __this, const RuntimeMethod* method);
// System.Void CountdownTimeManager::SetText(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_SetText_m6DB19449D9D27B1AEFC1A104220D928032E851C7 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, String_t* ___text0, const RuntimeMethod* method);
// System.Void GameManager::_NextLevel(System.String,UnityEngine.GameObject)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__NextLevel_mFD4336CF82B21900A8F1E8C9FDCA2CDE46688E40 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___levelObj1, const RuntimeMethod* method);
// System.Void UnityEngine.Vector2::.ctor(System.Single,System.Single)
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR void Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * __this, float ___x0, float ___y1, const RuntimeMethod* method);
// System.Void System.ThrowHelper::ThrowArgumentOutOfRangeException()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ThrowHelper_ThrowArgumentOutOfRangeException_m4841366ABC2B2AFA37C10900551D7E07522C0929 (const RuntimeMethod* method);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void AngleRange_Update_m18875039842049EC7333ECF5B3E691267D6AF5F8 (AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (AngleRange_Update_m18875039842049EC7333ECF5B3E691267D6AF5F8_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (Mathf.Abs(rotateTransform.rotation.z * Mathf.Rad2Deg - targetAngleZ) < offsetAngle)
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_0 = __this->get_rotateTransform_5();
		NullCheck(L_0);
		Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  L_1 = Transform_get_rotation_m4AA3858C00DF4C9614B80352558C4C37D08D2200(L_0, /*hidden argument*/NULL);
		float L_2 = L_1.get_z_2();
		float L_3 = __this->get_targetAngleZ_6();
		IL2CPP_RUNTIME_CLASS_INIT(Mathf_t4D4AC358D24F6DDC32EC291DDE1DF2C3B752A194_il2cpp_TypeInfo_var);
		float L_4 = fabsf(((float)il2cpp_codegen_subtract((float)((float)il2cpp_codegen_multiply((float)L_2, (float)(57.2957802f))), (float)L_3)));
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
		BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4(__this, (bool)0, /*hidden argument*/NULL);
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
		BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void AngleRange__ctor_m5A67C619B077A0BAF212DFADBF67ABCBB9D54B67 (AngleRange_t79ECA33C2D803C80E4A87A09B09B40A786565269 * __this, const RuntimeMethod* method)
{
	{
		// public float offsetAngle = 3f;
		__this->set_offsetAngle_7((3.0f));
		BaseLevelManager__ctor_mD30C4C2EAB9AB4CA046DCF2FB005EF78F7912CC1(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* V_0 = NULL;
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
		GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * L_1 = ((GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_StaticFields*)il2cpp_codegen_static_fields_for(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_il2cpp_TypeInfo_var))->get_instance_8();
		NullCheck(L_1);
		GameManager_Complete_m8B0480F6578FD458AA5928954E5B71565BC6A913(L_1, /*hidden argument*/NULL);
		// GetComponent<LineManager>().enabled = false;
		LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * L_2 = Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53(__this, /*hidden argument*/Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53_RuntimeMethod_var);
		NullCheck(L_2);
		Behaviour_set_enabled_mDE415591B28853D1CD764C53CB499A2142247F32(L_2, (bool)0, /*hidden argument*/NULL);
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* L_3 = Component_GetComponentsInChildren_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_mACF0E07ADEA1089A0F21EA9B0D17FBDC1EE7AB66(__this, /*hidden argument*/Component_GetComponentsInChildren_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_mACF0E07ADEA1089A0F21EA9B0D17FBDC1EE7AB66_RuntimeMethod_var);
		V_0 = L_3;
		V_1 = 0;
		goto IL_003d;
	}

IL_0031:
	{
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* L_4 = V_0;
		int32_t L_5 = V_1;
		NullCheck(L_4);
		int32_t L_6 = L_5;
		Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_7 = (L_4)->GetAt(static_cast<il2cpp_array_size_t>(L_6));
		// rb.Sleep();
		NullCheck(L_7);
		Rigidbody2D_Sleep_m700DBC9CD3E121F443A2AD33D81DA7858A524429(L_7, /*hidden argument*/NULL);
		int32_t L_8 = V_1;
		V_1 = ((int32_t)il2cpp_codegen_add((int32_t)L_8, (int32_t)1));
	}

IL_003d:
	{
		// foreach (var rb in GetComponentsInChildren<Rigidbody2D>())
		int32_t L_9 = V_1;
		Rigidbody2DU5BU5D_t9CE3D06C92F81A1266F9DDF9BE6180FE19CC5CEF* L_10 = V_0;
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, bool ___reset0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.StartTimer(3, Complete, reset);
		CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * L_0 = ((CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_il2cpp_TypeInfo_var))->get_instance_4();
		Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * L_1 = (Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 *)il2cpp_codegen_object_new(Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6_il2cpp_TypeInfo_var);
		Action__ctor_m07BE5EE8A629FBBA52AE6356D57A0D371BE2574B(L_1, __this, (intptr_t)((intptr_t)BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2_RuntimeMethod_var), /*hidden argument*/NULL);
		bool L_2 = ___reset0;
		NullCheck(L_0);
		CountdownTimeManager_StartTimer_m68A56C5DBBEBDC29F76389EF488BF30A008E9DF7(L_0, (3.0f), L_1, L_2, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::CancelCountdown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.CancelTimer();
		CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * L_0 = ((CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_il2cpp_TypeInfo_var))->get_instance_4();
		NullCheck(L_0);
		CountdownTimeManager_CancelTimer_mDA9CBC1D5F69B66D52AA72CF0DB2E38092906466(L_0, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::OnDestroy()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager_OnDestroy_mD5DEFD50EA969CA13DD90BB78F48189E1A3EA589 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (BaseLevelManager_OnDestroy_mD5DEFD50EA969CA13DD90BB78F48189E1A3EA589_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// CountdownTimeManager.instance.CancelTimer();
		CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * L_0 = ((CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_il2cpp_TypeInfo_var))->get_instance_4();
		NullCheck(L_0);
		CountdownTimeManager_CancelTimer_mDA9CBC1D5F69B66D52AA72CF0DB2E38092906466(L_0, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void BaseLevelManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void BaseLevelManager__ctor_mD30C4C2EAB9AB4CA046DCF2FB005EF78F7912CC1 (BaseLevelManager_tC5D889B750B0D2392B5D2D2EBA9812C52B264E53 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_Start_m3A8F66B836B9A9BC419B62EF88451549BBC9CCD0 (CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CameraManager_Start_m3A8F66B836B9A9BC419B62EF88451549BBC9CCD0_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _camera = GetComponent<Camera>();
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_0 = Component_GetComponent_TisCamera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_mE17146EF5B0D8E9F9D2D2D94567BF211AD00D320(__this, /*hidden argument*/Component_GetComponent_TisCamera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C_mE17146EF5B0D8E9F9D2D2D94567BF211AD00D320_RuntimeMethod_var);
		__this->set__camera_8(L_0);
		// SetCamera();
		CameraManager_SetCamera_m437032C237A00CD3DFE5844BF7759C4219AB2D61(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::LateUpdate()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_LateUpdate_m7B860E5D25B2BD99502E2D4618F547983514C613 (CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A * __this, const RuntimeMethod* method)
{
	{
		// SetCamera();
		CameraManager_SetCamera_m437032C237A00CD3DFE5844BF7759C4219AB2D61(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::SetCamera()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager_SetCamera_m437032C237A00CD3DFE5844BF7759C4219AB2D61 (CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A * __this, const RuntimeMethod* method)
{
	float V_0 = 0.0f;
	{
		// var screenRatio = Screen.height / (float) Screen.width;
		int32_t L_0 = Screen_get_height_m110C90A573EE67895DC4F59E9165235EA22039EE(/*hidden argument*/NULL);
		int32_t L_1 = Screen_get_width_m52188F76E8AAF57BE373018CB14083BB74C43C1C(/*hidden argument*/NULL);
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
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_3 = __this->get__camera_8();
		float L_4 = V_0;
		NullCheck(L_3);
		Camera_set_orthographicSize_mFC4BBB0BB0097A5FE13E99D8388DF3008971085F(L_3, ((float)((float)((float)il2cpp_codegen_multiply((float)(6.10500002f), (float)L_4))/(float)(1.13055551f))), /*hidden argument*/NULL);
		// }
		return;
	}

IL_002f:
	{
		// _camera.orthographicSize = _effectiveOrthographicSize;
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_5 = __this->get__camera_8();
		NullCheck(L_5);
		Camera_set_orthographicSize_mFC4BBB0BB0097A5FE13E99D8388DF3008971085F(L_5, (6.10500002f), /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CameraManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CameraManager__ctor_m932EDBCBAE89115380AA929ED5BC9823B9371185 (CameraManager_t8E36175FB066C9E1F863A5D7B3A300EAC805D01A * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionEnter2D_m1F45DF457DDCB11DE07883BC76F71DADB63A1650 (ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * __this, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other0, const RuntimeMethod* method)
{
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B2_0 = NULL;
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B1_0 = NULL;
	{
		// onCollisionEnter?.Invoke(transform, other);
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_0 = __this->get_onCollisionEnter_4();
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mD082823451F4EAA6CFBCB852AE014E58C5351BD8(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::OnCollisionStay2D(UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionStay2D_m3669D3598E57BB23306D049B8928B0EE0C00FBFE (ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * __this, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other0, const RuntimeMethod* method)
{
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B2_0 = NULL;
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B1_0 = NULL;
	{
		// onCollisionStay?.Invoke(transform, other);
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_0 = __this->get_onCollisionStay_5();
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mD082823451F4EAA6CFBCB852AE014E58C5351BD8(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::OnCollisionExit2D(UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener_OnCollisionExit2D_m1498DB9CB4EE675A32A2CA7B95FDDA4F3CC4ABB5 (ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * __this, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other0, const RuntimeMethod* method)
{
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B2_0 = NULL;
	Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * G_B1_0 = NULL;
	{
		// onCollisionExit?.Invoke(transform, other);
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_0 = __this->get_onCollisionExit_6();
		Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_mD082823451F4EAA6CFBCB852AE014E58C5351BD8(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void ColliderListener::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void ColliderListener__ctor_mD1250AD457EF5CD44E769B8A36CC549158DF7222 (ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
// System.Void CountdownTimeManager::Awake()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_Awake_m7A80C769D0119F8A40BBD557599763B55F747642 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_Awake_m7A80C769D0119F8A40BBD557599763B55F747642_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// instance = this;
		((CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_StaticFields*)il2cpp_codegen_static_fields_for(CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843_il2cpp_TypeInfo_var))->set_instance_4(__this);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::StartTimer(System.Single,System.Action,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_StartTimer_m68A56C5DBBEBDC29F76389EF488BF30A008E9DF7 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, float ___duration0, Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * ___onComplete1, bool ___reset2, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_StartTimer_m68A56C5DBBEBDC29F76389EF488BF30A008E9DF7_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * V_0 = NULL;
	{
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_0 = (U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 *)il2cpp_codegen_object_new(U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142_il2cpp_TypeInfo_var);
		U3CU3Ec__DisplayClass4_0__ctor_mDC79E09AFAD100D92DEA6F63A1A2A72C7E8DA713(L_0, /*hidden argument*/NULL);
		V_0 = L_0;
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_1 = V_0;
		Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * L_2 = ___onComplete1;
		NullCheck(L_1);
		L_1->set_onComplete_0(L_2);
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_3 = V_0;
		NullCheck(L_3);
		L_3->set_U3CU3E4__this_1(__this);
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_4 = V_0;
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
		CountdownTimeManager_CancelTimer_mDA9CBC1D5F69B66D52AA72CF0DB2E38092906466(__this, /*hidden argument*/NULL);
	}

IL_0024:
	{
		// if (_timer != null) return;
		Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * L_7 = __this->get__timer_6();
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
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_8 = V_0;
		NullCheck(L_8);
		float L_9 = L_8->get_duration_2();
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_10 = V_0;
		Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * L_11 = (Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 *)il2cpp_codegen_object_new(Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6_il2cpp_TypeInfo_var);
		Action__ctor_m07BE5EE8A629FBBA52AE6356D57A0D371BE2574B(L_11, L_10, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m3577779F43CC6A071159D3B0EC9391E784A8036E_RuntimeMethod_var), /*hidden argument*/NULL);
		U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * L_12 = V_0;
		Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 * L_13 = (Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9 *)il2cpp_codegen_object_new(Action_1_t14225BCEFEF7A87B9836BA1CC40C611E313112D9_il2cpp_TypeInfo_var);
		Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3(L_13, L_12, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m0E991AA01AF0F0AD345550D9FB1A30D719118428_RuntimeMethod_var), /*hidden argument*/Action_1__ctor_m7514CC492FC5E63D7FA62E0FB54CF5E5956D8EC3_RuntimeMethod_var);
		Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * L_14 = Timer_Register_m8B525FB5543A452EC17EBAFBAEF22609C0668D13(L_9, L_11, L_13, (bool)0, (bool)0, (MonoBehaviour_t37A501200D970A8257124B0EAE00A0FF3DDC354A *)NULL, /*hidden argument*/NULL);
		__this->set__timer_6(L_14);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::CancelTimer()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_CancelTimer_mDA9CBC1D5F69B66D52AA72CF0DB2E38092906466 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method)
{
	{
		// if (_timer == null) return;
		Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * L_0 = __this->get__timer_6();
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
		CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399(__this, /*hidden argument*/NULL);
		// _timer.Cancel();
		Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A * L_1 = __this->get__timer_6();
		NullCheck(L_1);
		Timer_Cancel_mC26833D280CCC0B6B21B45E7096CB067E083D332(L_1, /*hidden argument*/NULL);
		// _timer = null;
		__this->set__timer_6((Timer_t3396755ED596238AFC9E2DB3AB7A5B9800B9103A *)NULL);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::SetText(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_SetText_m6DB19449D9D27B1AEFC1A104220D928032E851C7 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, String_t* ___text0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_SetText_m6DB19449D9D27B1AEFC1A104220D928032E851C7_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (countdownTimeText == null) return;
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_0 = __this->get_countdownTimeText_5();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_2 = __this->get_countdownTimeText_5();
		String_t* L_3 = ___text0;
		NullCheck(L_2);
		VirtActionInvoker1< String_t* >::Invoke(75 /* System.Void UnityEngine.UI.Text::set_text(System.String) */, L_2, L_3);
		// countdownTimeText.enabled = true;
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_4 = __this->get_countdownTimeText_5();
		NullCheck(L_4);
		Behaviour_set_enabled_mDE415591B28853D1CD764C53CB499A2142247F32(L_4, (bool)1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::HideText()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (countdownTimeText == null) return;
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_0 = __this->get_countdownTimeText_5();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_2 = __this->get_countdownTimeText_5();
		NullCheck(L_2);
		Behaviour_set_enabled_mDE415591B28853D1CD764C53CB499A2142247F32(L_2, (bool)0, /*hidden argument*/NULL);
		// countdownTimeText.text = "";
		Text_t6A2339DA6C05AE2646FC1A6C8FCC127391BE7FA1 * L_3 = __this->get_countdownTimeText_5();
		NullCheck(L_3);
		VirtActionInvoker1< String_t* >::Invoke(75 /* System.Void UnityEngine.UI.Text::set_text(System.String) */, L_3, _stringLiteralDA39A3EE5E6B4B0D3255BFEF95601890AFD80709);
		// }
		return;
	}
}
// System.Void CountdownTimeManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void CountdownTimeManager__ctor_m3462BCC16D7526711875689C5177836924DA1D67 (CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Awake_m22F42B2A82708B10F652CAD8F2E0A4767110FF30 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Awake_m22F42B2A82708B10F652CAD8F2E0A4767110FF30_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// instance = this;
		((GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_StaticFields*)il2cpp_codegen_static_fields_for(GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1_il2cpp_TypeInfo_var))->set_instance_8(__this);
		// }
		return;
	}
}
// System.Void GameManager::SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SetLanguage_m385E8F0CC888877ED89CA2413922D1EF27E3515E (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SetLanguage_m385E8F0CC888877ED89CA2413922D1EF27E3515E_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	String_t* V_0 = NULL;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_1 = Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F(L_0, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_1);
		String_t* L_2 = L_1->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_3 = JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF(L_2, /*hidden argument*/NULL);
		// var language = (string) json["language"];
		NullCheck(L_3);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_4 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_3, _stringLiteralCC1F7052057A1EC518E41F548AA4C5A4BA47C59D, /*hidden argument*/NULL);
		String_t* L_5 = JsonData_op_Explicit_m0952DB32B301AF2E0EB6D4FA4EC31FFE39A0EACB(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		// _SetLanguage(language);
		String_t* L_6 = V_0;
		GameManager__SetLanguage_m5101BE54E55D24D6A4DBE20FFF85C452ECB878D1(__this, L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::StartLevel(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_StartLevel_m9D1EA11A6E80E3CA794482B6FCB63BD9F90F5BB1 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_StartLevel_m9D1EA11A6E80E3CA794482B6FCB63BD9F90F5BB1_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * V_0 = NULL;
	String_t* V_1 = NULL;
	bool V_2 = false;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_1 = Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F(L_0, /*hidden argument*/NULL);
		V_0 = L_1;
		// _msgId = message.id;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_2 = V_0;
		NullCheck(L_2);
		int32_t L_3 = L_2->get_id_0();
		__this->set__msgId_10(L_3);
		// var json = JsonMapper.ToObject(message.data);
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_4 = V_0;
		NullCheck(L_4);
		String_t* L_5 = L_4->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_6 = JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF(L_5, /*hidden argument*/NULL);
		// var levelId = (string) json["levelId"];
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_7 = L_6;
		NullCheck(L_7);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_8 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_7, _stringLiteral8BAEDEC7D458D63B2CB8F478B5C286840693EAEF, /*hidden argument*/NULL);
		String_t* L_9 = JsonData_op_Explicit_m0952DB32B301AF2E0EB6D4FA4EC31FFE39A0EACB(L_8, /*hidden argument*/NULL);
		V_1 = L_9;
		// var tipStatus = (bool) json["tipStatus"];
		NullCheck(L_7);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_10 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_7, _stringLiteralB2F3DA70C2CE72773CE37910D1EFC29ED48DCADA, /*hidden argument*/NULL);
		bool L_11 = JsonData_op_Explicit_m1F2641E51753E5A94EED4B39CBF55317235B7B17(L_10, /*hidden argument*/NULL);
		V_2 = L_11;
		// _StartLevel(levelId, tipStatus);
		String_t* L_12 = V_1;
		bool L_13 = V_2;
		GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::NextLevel(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_NextLevel_mF9B93F76112CE491F524EC65C6173A5D0A6B82EC (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_NextLevel_mF9B93F76112CE491F524EC65C6173A5D0A6B82EC_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * V_0 = NULL;
	JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * V_1 = NULL;
	bool V_2 = false;
	Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * V_3 = NULL;
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_4;
	memset((&V_4), 0, sizeof(V_4));
	{
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_0 = (U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A *)il2cpp_codegen_object_new(U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A_il2cpp_TypeInfo_var);
		U3CU3Ec__DisplayClass13_0__ctor_m4C60245B47560A2411D3D00CEADE9E02BD2DD427(L_0, /*hidden argument*/NULL);
		V_0 = L_0;
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_1 = V_0;
		NullCheck(L_1);
		L_1->set_U3CU3E4__this_0(__this);
		// var message = Messages.Receive(data);
		String_t* L_2 = ___data0;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_3 = Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F(L_2, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_3);
		String_t* L_4 = L_3->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_5 = JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF(L_4, /*hidden argument*/NULL);
		V_1 = L_5;
		// var levelId = (string) json["levelId"];
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_6 = V_0;
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_7 = V_1;
		NullCheck(L_7);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_8 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_7, _stringLiteral8BAEDEC7D458D63B2CB8F478B5C286840693EAEF, /*hidden argument*/NULL);
		String_t* L_9 = JsonData_op_Explicit_m0952DB32B301AF2E0EB6D4FA4EC31FFE39A0EACB(L_8, /*hidden argument*/NULL);
		NullCheck(L_6);
		L_6->set_levelId_1(L_9);
		// var tipStatus = (bool) json["tipStatus"];
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_10 = V_1;
		NullCheck(L_10);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_11 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_10, _stringLiteralB2F3DA70C2CE72773CE37910D1EFC29ED48DCADA, /*hidden argument*/NULL);
		bool L_12 = JsonData_op_Explicit_m1F2641E51753E5A94EED4B39CBF55317235B7B17(L_11, /*hidden argument*/NULL);
		V_2 = L_12;
		// var camera = Camera.main;
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_13 = Camera_get_main_mC337C621B91591CEF89504C97EF64D717C12871C(/*hidden argument*/NULL);
		V_3 = L_13;
		// var offset = new Vector3(x: camera.orthographicSize * 2 * camera.aspect, 0, 0);
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_14 = V_3;
		NullCheck(L_14);
		float L_15 = Camera_get_orthographicSize_m970DC87D428A71EDF30F9ED7D0E76E08B1BE4EFE(L_14, /*hidden argument*/NULL);
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_16 = V_3;
		NullCheck(L_16);
		float L_17 = Camera_get_aspect_mD0A1FC8F998473DA08866FF9CD61C02E6D5F4987(L_16, /*hidden argument*/NULL);
		Vector3__ctor_m57495F692C6CE1CEF278CAD9A98221165D37E636_inline((Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E *)(&V_4), ((float)il2cpp_codegen_multiply((float)((float)il2cpp_codegen_multiply((float)L_15, (float)(2.0f))), (float)L_17)), (0.0f), (0.0f), /*hidden argument*/NULL);
		// var nextLevelObj = GenerateLevel(levelId, offset);
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_18 = V_0;
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_19 = V_0;
		NullCheck(L_19);
		String_t* L_20 = L_19->get_levelId_1();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_21 = V_4;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_22 = GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D(__this, L_20, L_21, /*hidden argument*/NULL);
		NullCheck(L_18);
		L_18->set_nextLevelObj_2(L_22);
		// if (nextLevelObj == null) return;
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_23 = V_0;
		NullCheck(L_23);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_24 = L_23->get_nextLevelObj_2();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_25 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_24, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_26 = V_0;
		NullCheck(L_26);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_27 = L_26->get_nextLevelObj_2();
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_28 = V_0;
		NullCheck(L_28);
		String_t* L_29 = L_28->get_levelId_1();
		bool L_30 = V_2;
		GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01(__this, L_27, L_29, L_30, /*hidden argument*/NULL);
		// nextLevelObj.transform.DOMoveX(0, _movePageDuration).onComplete = () => _NextLevel(levelId, nextLevelObj);
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_31 = V_0;
		NullCheck(L_31);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_32 = L_31->get_nextLevelObj_2();
		NullCheck(L_32);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_33 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_32, /*hidden argument*/NULL);
		TweenerCore_3_tEF2398744853D982DB885085C5B9A3AD4B0F84A4 * L_34 = ShortcutExtensions_DOMoveX_m053222F7761113F960D88125EB9A1DABEF93F00F(L_33, (0.0f), (0.25f), (bool)0, /*hidden argument*/NULL);
		U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * L_35 = V_0;
		TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB * L_36 = (TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB *)il2cpp_codegen_object_new(TweenCallback_tCAA7F86252EC47FCDD15C81B4AEE6EEA72DC15CB_il2cpp_TypeInfo_var);
		TweenCallback__ctor_m595231CFB0B8CD35F6377EA2A88CB98A8E905662(L_36, L_35, (intptr_t)((intptr_t)U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_m2E7A2B85FCA296236B80536E36CEE03DB65566A1_RuntimeMethod_var), /*hidden argument*/NULL);
		NullCheck(L_34);
		((Tween_tF17E40B3AD65D4E0C7E78D43A9224C6A1FC4C941 *)L_34)->set_onComplete_17(L_36);
		// if (_levelObj != null) _levelObj.transform.DOMoveX(-offset.x, _movePageDuration);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_37 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_38 = Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90(L_37, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_38)
		{
			goto IL_00fe;
		}
	}
	{
		// if (_levelObj != null) _levelObj.transform.DOMoveX(-offset.x, _movePageDuration);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_39 = __this->get__levelObj_9();
		NullCheck(L_39);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_40 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_39, /*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_41 = V_4;
		float L_42 = L_41.get_x_2();
		ShortcutExtensions_DOMoveX_m053222F7761113F960D88125EB9A1DABEF93F00F(L_40, ((-L_42)), (0.25f), (bool)0, /*hidden argument*/NULL);
	}

IL_00fe:
	{
		// }
		return;
	}
}
// System.Void GameManager::Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Reset_mDB5964116D50761C3A15271C21CDB3E0340205FE (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Reset_mDB5964116D50761C3A15271C21CDB3E0340205FE_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * V_0 = NULL;
	String_t* V_1 = NULL;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_1 = Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F(L_0, /*hidden argument*/NULL);
		V_0 = L_1;
		// _msgId = message.id;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_2 = V_0;
		NullCheck(L_2);
		int32_t L_3 = L_2->get_id_0();
		__this->set__msgId_10(L_3);
		// var json = JsonMapper.ToObject(message.data);
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_4 = V_0;
		NullCheck(L_4);
		String_t* L_5 = L_4->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_6 = JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF(L_5, /*hidden argument*/NULL);
		// var levelId = (string) json["levelId"];
		NullCheck(L_6);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_7 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_6, _stringLiteral8BAEDEC7D458D63B2CB8F478B5C286840693EAEF, /*hidden argument*/NULL);
		String_t* L_8 = JsonData_op_Explicit_m0952DB32B301AF2E0EB6D4FA4EC31FFE39A0EACB(L_7, /*hidden argument*/NULL);
		V_1 = L_8;
		// _Reset(levelId);
		String_t* L_9 = V_1;
		GameManager__Reset_m31D6F6927CB80E688B9A85384218555096A1B4A8(__this, L_9, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SetLevelTipStatus(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SetLevelTipStatus_mFDFA336FC9C46D5AC15A9CEBFBEAF2DB162FEB1F (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___data0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SetLevelTipStatus_mFDFA336FC9C46D5AC15A9CEBFBEAF2DB162FEB1F_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	bool V_0 = false;
	{
		// var message = Messages.Receive(data);
		String_t* L_0 = ___data0;
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_1 = Messages_Receive_m81310EEFDC94EB6F63408262F96014A22B69B31F(L_0, /*hidden argument*/NULL);
		// var json = JsonMapper.ToObject(message.data);
		NullCheck(L_1);
		String_t* L_2 = L_1->get_data_1();
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_3 = JsonMapper_ToObject_mAE14FFF2D51E3BAAAD0B6E5F7EC2B55144D261FF(L_2, /*hidden argument*/NULL);
		// var status = (bool) json["tipStatus"];
		NullCheck(L_3);
		JsonData_tE1E21F0B443190C6C72C93846495B5BC4263A59E * L_4 = JsonData_get_Item_mF64F68AD71069238034FAEE5F9D56145E681CBA9(L_3, _stringLiteralB2F3DA70C2CE72773CE37910D1EFC29ED48DCADA, /*hidden argument*/NULL);
		bool L_5 = JsonData_op_Explicit_m1F2641E51753E5A94EED4B39CBF55317235B7B17(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		// _SetTipStatus(_levelObj, _levelId, status);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_6 = __this->get__levelObj_9();
		String_t* L_7 = __this->get__levelId_11();
		bool L_8 = V_0;
		GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01(__this, L_6, L_7, L_8, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::DestroyLevel()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (_levelObj == null) return;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = __this->get__levelObj_9();
		NullCheck(L_2);
		GameObject_SetActive_mCF1EEF2A314F3AE85DA581FF52EB06ACEF2FFF86(L_2, (bool)0, /*hidden argument*/NULL);
		// Destroy(_levelObj);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30(L_3, /*hidden argument*/NULL);
		// _levelObj = null;
		__this->set__levelObj_9((GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *)NULL);
		// }
		return;
	}
}
// System.Void GameManager::_Reset(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__Reset_m31D6F6927CB80E688B9A85384218555096A1B4A8 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__Reset_m31D6F6927CB80E688B9A85384218555096A1B4A8_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * V_0 = NULL;
	bool V_1 = false;
	int32_t G_B5_0 = 0;
	{
		// if (_levelObj == null) return;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = __this->get__levelObj_9();
		NullCheck(L_2);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_3 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_2, /*hidden argument*/NULL);
		String_t* L_4 = ___levelId0;
		String_t* L_5 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral567121DC2C7CF7007C3952417075FC6D0C78C517, L_4, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_6 = Transform_Find_mB1687901A4FB0D562C44A93CC67CD35DCFCAABA1(L_3, L_5, /*hidden argument*/NULL);
		V_0 = L_6;
		// var tipStatus = tipTransform != null && tipTransform.gameObject.activeSelf;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_7 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_8 = Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90(L_7, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_8)
		{
			goto IL_0041;
		}
	}
	{
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_9 = V_0;
		NullCheck(L_9);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_10 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_9, /*hidden argument*/NULL);
		NullCheck(L_10);
		bool L_11 = GameObject_get_activeSelf_m4865097C24FB29F3C31F5C30619AF242297F23EE(L_10, /*hidden argument*/NULL);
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
		GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_SetTipStatus(UnityEngine.GameObject,System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___obj0, String_t* ___levelId1, bool ___status2, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * V_0 = NULL;
	{
		// if (obj == null) return;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = ___obj0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = ___obj0;
		NullCheck(L_2);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_3 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_2, /*hidden argument*/NULL);
		String_t* L_4 = ___levelId1;
		String_t* L_5 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral567121DC2C7CF7007C3952417075FC6D0C78C517, L_4, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_6 = Transform_Find_mB1687901A4FB0D562C44A93CC67CD35DCFCAABA1(L_3, L_5, /*hidden argument*/NULL);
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_8 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_9 = Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90(L_8, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_9)
		{
			goto IL_0038;
		}
	}
	{
		// if (tipTransform != null) Destroy(tipTransform.gameObject);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_10 = V_0;
		NullCheck(L_10);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_11 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_10, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30(L_11, /*hidden argument*/NULL);
	}

IL_0038:
	{
		// _GenerateTip(obj, levelId);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_12 = ___obj0;
		String_t* L_13 = ___levelId1;
		GameManager__GenerateTip_mDBD2AB40E13D2A70D6101D982633F621F54D828A(__this, L_12, L_13, /*hidden argument*/NULL);
		// }
		return;
	}

IL_0041:
	{
		// else if (tipTransform != null)
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_14 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_15 = Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90(L_14, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_15)
		{
			goto IL_0055;
		}
	}
	{
		// Destroy(tipTransform.gameObject);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_16 = V_0;
		NullCheck(L_16);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_17 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_16, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30(L_17, /*hidden argument*/NULL);
	}

IL_0055:
	{
		// }
		return;
	}
}
// System.Void GameManager::_GenerateTip(UnityEngine.GameObject,System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__GenerateTip_mDBD2AB40E13D2A70D6101D982633F621F54D828A (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___obj0, String_t* ___levelId1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__GenerateTip_mDBD2AB40E13D2A70D6101D982633F621F54D828A_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * V_0 = NULL;
	{
		// var tipPrefab = Resources.Load<GameObject>($"Prefabs/Level Tip/Tip_{levelId}");
		String_t* L_0 = ___levelId1;
		String_t* L_1 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral74F6339622C989F3CA24CBBDC34A5609D7E00D57, L_0, /*hidden argument*/NULL);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C(L_1, /*hidden argument*/Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C_RuntimeMethod_var);
		V_0 = L_2;
		// if (tipPrefab == null)
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_4 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_3, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_4)
		{
			goto IL_002c;
		}
	}
	{
		// SendErrorMessage($"????? levelId: {levelId}");
		String_t* L_5 = ___levelId1;
		String_t* L_6 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral24666D12B26D83CDA472A1D4CB190888AF45663D, L_5, /*hidden argument*/NULL);
		GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F(__this, L_6, /*hidden argument*/NULL);
		// return;
		return;
	}

IL_002c:
	{
		// var tipObj = Instantiate(tipPrefab, obj.transform.position, Quaternion.identity, obj.transform);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_7 = V_0;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_8 = ___obj0;
		NullCheck(L_8);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_9 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_8, /*hidden argument*/NULL);
		NullCheck(L_9);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_10 = Transform_get_position_m40A8A9895568D56FFC687B57F30E8D53CB5EA341(L_9, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4_il2cpp_TypeInfo_var);
		Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  L_11 = Quaternion_get_identity_mF2E565DBCE793A1AE6208056D42CA7C59D83A702(/*hidden argument*/NULL);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_12 = ___obj0;
		NullCheck(L_12);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_13 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_12, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_14 = Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8(L_7, L_10, L_11, L_13, /*hidden argument*/Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8_RuntimeMethod_var);
		// tipObj.name = tipPrefab.name;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_15 = V_0;
		NullCheck(L_15);
		String_t* L_16 = Object_get_name_m0C7BC870ED2F0DC5A2FB09628136CD7D1CB82CFB(L_15, /*hidden argument*/NULL);
		NullCheck(L_14);
		Object_set_name_m87C4006618ADB325ABE5439DF159E10DD8DD0781(L_14, L_16, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_SetLanguage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__SetLanguage_m5101BE54E55D24D6A4DBE20FFF85C452ECB878D1 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___language0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__SetLanguage_m5101BE54E55D24D6A4DBE20FFF85C452ECB878D1_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (string.IsNullOrEmpty(language) || !LeanLocalization.CurrentLanguages.Keys.Contains(language)) language = "en";
		String_t* L_0 = ___language0;
		bool L_1 = String_IsNullOrEmpty_m9AFBB5335B441B94E884B8A9D4A27AD60E3D7F7C(L_0, /*hidden argument*/NULL);
		if (L_1)
		{
			goto IL_001a;
		}
	}
	{
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_il2cpp_TypeInfo_var);
		Dictionary_2_tE9B44FF8FD83502C26A2C17B184A94B14BBE16DF * L_2 = ((LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_StaticFields*)il2cpp_codegen_static_fields_for(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_il2cpp_TypeInfo_var))->get_CurrentLanguages_8();
		NullCheck(L_2);
		KeyCollection_t43BD7D2557215DD8A4DCC47549098B75EF1B32CE * L_3 = Dictionary_2_get_Keys_m7F18709AD4125575C21A262DB4C3306ED278E97E(L_2, /*hidden argument*/Dictionary_2_get_Keys_m7F18709AD4125575C21A262DB4C3306ED278E97E_RuntimeMethod_var);
		String_t* L_4 = ___language0;
		bool L_5 = Enumerable_Contains_TisString_t_mF5D1CEB77894D995EA265973B316CB977F08FDC5(L_3, L_4, /*hidden argument*/Enumerable_Contains_TisString_t_mF5D1CEB77894D995EA265973B316CB977F08FDC5_RuntimeMethod_var);
		if (L_5)
		{
			goto IL_0021;
		}
	}

IL_001a:
	{
		// if (string.IsNullOrEmpty(language) || !LeanLocalization.CurrentLanguages.Keys.Contains(language)) language = "en";
		___language0 = _stringLiteralC6DE535D828F30C374EB3BE3FFDE520228FC3096;
	}

IL_0021:
	{
		// LeanLocalization.CurrentLanguage = language;
		String_t* L_6 = ___language0;
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_il2cpp_TypeInfo_var);
		LeanLocalization_set_CurrentLanguage_mC1D52BCAA969A9848D7560E5005955A0BF3EFC90(L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_StartLevel(System.String,System.Boolean)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, bool ___tipStatus1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__StartLevel_m70F05FD99B870F0F2E3E72AEC5F6DF2EA6D8CA81_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		// DestroyLevel();
		GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589(__this, /*hidden argument*/NULL);
		// _levelId = levelId;
		String_t* L_0 = ___levelId0;
		__this->set__levelId_11(L_0);
		// _levelObj = GenerateLevel(levelId);
		String_t* L_1 = ___levelId0;
		il2cpp_codegen_initobj((&V_0), sizeof(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E ));
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_2 = V_0;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D(__this, L_1, L_2, /*hidden argument*/NULL);
		__this->set__levelObj_9(L_3);
		// if(_levelObj == null) return;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_4 = __this->get__levelObj_9();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_5 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_4, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_6 = __this->get__levelObj_9();
		String_t* L_7 = __this->get__levelId_11();
		bool L_8 = ___tipStatus1;
		GameManager__SetTipStatus_m550410D3909341BA6E65501934A7AD937CE89A01(__this, L_6, L_7, L_8, /*hidden argument*/NULL);
		// _UpdateLevelTitle();
		GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_NextLevel(System.String,UnityEngine.GameObject)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__NextLevel_mFD4336CF82B21900A8F1E8C9FDCA2CDE46688E40 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * ___levelObj1, const RuntimeMethod* method)
{
	{
		// DestroyLevel();
		GameManager_DestroyLevel_m199FD98B7C94D361493273FB910C7674AF390589(__this, /*hidden argument*/NULL);
		// _levelId = levelId;
		String_t* L_0 = ___levelId0;
		__this->set__levelId_11(L_0);
		// _levelObj = levelObj;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_1 = ___levelObj1;
		__this->set__levelObj_9(L_1);
		// _UpdateLevelTitle();
		GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::_UpdateLevelTitle()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager__UpdateLevelTitle_mC0DD80C5BC7A0E102E20D208073710941B92622F_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	String_t* V_0 = NULL;
	{
		// var levelTitle = LeanLocalization.GetTranslationText($"{_levelId}_Title");
		String_t* L_0 = __this->get__levelId_11();
		String_t* L_1 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(L_0, _stringLiteral40520C6C0CC348857831C2B3A39A239335359FDD, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(LeanLocalization_tDA095215FFB39F0126A804FA8A55B6934D42F92A_il2cpp_TypeInfo_var);
		String_t* L_2 = LeanLocalization_GetTranslationText_m41EA822D12F95B66DE6CD43C85EC8A8437BC2B0F(L_1, (String_t*)NULL, (bool)1, /*hidden argument*/NULL);
		V_0 = L_2;
		// Debug.Log($"LevelTitle:  {levelTitle}");
		String_t* L_3 = V_0;
		String_t* L_4 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral14806325BEB685D079B8F0D3521BE2ECDEA7B2D9, L_3, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Debug_tEB68BCBEB8EFD60F8043C67146DC05E7F50F374B_il2cpp_TypeInfo_var);
		Debug_Log_mC26E5AD0D8D156C7FFD173AA15827F69225E9DB8(L_4, /*hidden argument*/NULL);
		// _guiText = levelTitle;
		String_t* L_5 = V_0;
		__this->set__guiText_13(L_5);
		// SendLevelTitle(levelTitle);
		String_t* L_6 = V_0;
		GameManager_SendLevelTitle_mAD5A030604554F16D79D69D6A014778CBF70D654(__this, L_6, /*hidden argument*/NULL);
		// SendShow();
		GameManager_SendShow_m8958675CF7F88FE47B4EEED9698FA0A26A056012(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// UnityEngine.GameObject GameManager::GenerateLevel(System.String,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___levelId0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___offset1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_GenerateLevel_m4849E72634BE92E70FB03A186BB0D3258ACA134D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * V_0 = NULL;
	{
		// var levelPrefab = Resources.Load<GameObject>($"Prefabs/Level/{levelId}");
		String_t* L_0 = ___levelId0;
		String_t* L_1 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral3B54D5F0F03ACBE9840196804CEC9C66F0027068, L_0, /*hidden argument*/NULL);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C(L_1, /*hidden argument*/Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C_RuntimeMethod_var);
		V_0 = L_2;
		// if (levelPrefab == null)
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_4 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_3, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_4)
		{
			goto IL_002d;
		}
	}
	{
		// SendErrorMessage($"????? levelId: {levelId}");
		String_t* L_5 = ___levelId0;
		String_t* L_6 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral496025BE2639A7BBB035F1C89A00FD40990F451E, L_5, /*hidden argument*/NULL);
		GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F(__this, L_6, /*hidden argument*/NULL);
		// return null;
		return (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *)NULL;
	}

IL_002d:
	{
		// var obj = Instantiate(levelPrefab, transform.position + offset, Quaternion.identity, transform);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_7 = V_0;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_8 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		NullCheck(L_8);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_9 = Transform_get_position_m40A8A9895568D56FFC687B57F30E8D53CB5EA341(L_8, /*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_10 = ___offset1;
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_il2cpp_TypeInfo_var);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_11 = Vector3_op_Addition_mEE4F672B923CCB184C39AABCA33443DB218E50E0_inline(L_9, L_10, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4_il2cpp_TypeInfo_var);
		Quaternion_t6D28618CF65156D4A0AD747370DDFD0C514A31B4  L_12 = Quaternion_get_identity_mF2E565DBCE793A1AE6208056D42CA7C59D83A702(/*hidden argument*/NULL);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_13 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_14 = Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8(L_7, L_11, L_12, L_13, /*hidden argument*/Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m87DD2C8A0FED85A2D3A0A7DF1F459E01C62DADC8_RuntimeMethod_var);
		// obj.name = levelPrefab.name;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_15 = L_14;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_16 = V_0;
		NullCheck(L_16);
		String_t* L_17 = Object_get_name_m0C7BC870ED2F0DC5A2FB09628136CD7D1CB82CFB(L_16, /*hidden argument*/NULL);
		NullCheck(L_15);
		Object_set_name_m87C4006618ADB325ABE5439DF159E10DD8DD0781(L_15, L_17, /*hidden argument*/NULL);
		// return obj;
		return L_15;
	}
}
// System.Void GameManager::Complete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Complete_m8B0480F6578FD458AA5928954E5B71565BC6A913 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Complete_m8B0480F6578FD458AA5928954E5B71565BC6A913_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Debug.Log("??");
		IL2CPP_RUNTIME_CLASS_INIT(Debug_tEB68BCBEB8EFD60F8043C67146DC05E7F50F374B_il2cpp_TypeInfo_var);
		Debug_Log_mC26E5AD0D8D156C7FFD173AA15827F69225E9DB8(_stringLiteral5D8680035BE790925076A087AB73E9FB073A0772, /*hidden argument*/NULL);
		// SendComplete();
		GameManager_SendComplete_mEE657EF7B48BE39DAB1409929A721AD3047B775D(__this, /*hidden argument*/NULL);
		// _guiText = "??";
		__this->set__guiText_13(_stringLiteral5D8680035BE790925076A087AB73E9FB073A0772);
		// }
		return;
	}
}
// System.Void GameManager::SendLevelTitle(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendLevelTitle_mAD5A030604554F16D79D69D6A014778CBF70D654 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___title0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendLevelTitle_mAD5A030604554F16D79D69D6A014778CBF70D654_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_SET_LEVEL_TITLE, new Dictionary<string, object> {["title"] = title});
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_0 = (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *)il2cpp_codegen_object_new(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63(L_0, /*hidden argument*/Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63_RuntimeMethod_var);
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_1 = L_0;
		String_t* L_2 = ___title0;
		NullCheck(L_1);
		Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9(L_1, _stringLiteralC7B4D926EF9532A71B25AEC040A33D52C926425F, L_2, /*hidden argument*/Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9_RuntimeMethod_var);
		GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED(__this, _stringLiteral349FA204CA86D945AD80C6094949F73A2C8A919E, L_1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SendComplete()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendComplete_mEE657EF7B48BE39DAB1409929A721AD3047B775D (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendComplete_mEE657EF7B48BE39DAB1409929A721AD3047B775D_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_COMPLETE);
		GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED(__this, _stringLiteralFCA001B0ACD7E9D57F0E0B7CB87A4B810138F72E, (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *)NULL, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::SendErrorMessage(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___message0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendErrorMessage_m330B940628D4CB621A9C9793E46E5A4B9D76C07F_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_ERROR_MESSAGE, new Dictionary<string, object> {["message"] = message});
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_0 = (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *)il2cpp_codegen_object_new(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63(L_0, /*hidden argument*/Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63_RuntimeMethod_var);
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_1 = L_0;
		String_t* L_2 = ___message0;
		NullCheck(L_1);
		Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9(L_1, _stringLiteralD559C6D97E819D8E4EF7ACDC34C4E8D3DD314964, L_2, /*hidden argument*/Dictionary_2_set_Item_mD86FD5EED3CEB42690DDFEB80B2494A5A48A3EB9_RuntimeMethod_var);
		GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED(__this, _stringLiteral23DE1E906F1FC76998185695007FB138A32E707D, L_1, /*hidden argument*/NULL);
		// _guiText = $"Error: {message}";
		String_t* L_3 = ___message0;
		String_t* L_4 = String_Concat_m4B4AB72618348C5DFBFBA8DED84B9E2EBDB55E1B(_stringLiteral73ED92A2DE5120A5716646E377BB552B3B4E51AF, L_3, /*hidden argument*/NULL);
		__this->set__guiText_13(L_4);
		// }
		return;
	}
}
// System.Void GameManager::SendShow()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_SendShow_m8958675CF7F88FE47B4EEED9698FA0A26A056012 (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_SendShow_m8958675CF7F88FE47B4EEED9698FA0A26A056012_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// Send(TYPE_SHOW);
		GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED(__this, _stringLiteral42737D67B57D1AED1E18C475494BB867AD0AA192, (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *)NULL, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::Send(System.String,System.Collections.Generic.Dictionary`2<System.String,System.Object>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, String_t* ___type0, Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * ___data1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (GameManager_Send_m54B40B891843C155BE41F0818DC0FFC7D23606ED_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * V_0 = NULL;
	{
		// if (data == null) data = new Dictionary<string, object>();
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_0 = ___data1;
		if (L_0)
		{
			goto IL_000a;
		}
	}
	{
		// if (data == null) data = new Dictionary<string, object>();
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_1 = (Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 *)il2cpp_codegen_object_new(Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63(L_1, /*hidden argument*/Dictionary_2__ctor_mCD0C2F0325B7677B9BC340A60AA3FB9C7A88FF63_RuntimeMethod_var);
		___data1 = L_1;
	}

IL_000a:
	{
		// var map = new Dictionary<string, string> {["type"] = type, ["data"] = JsonMapper.ToJson(data)};
		Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * L_2 = (Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 *)il2cpp_codegen_object_new(Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5_il2cpp_TypeInfo_var);
		Dictionary_2__ctor_mA6747E78BD4DF1D09D9091C1B3EBAE0FDB200666(L_2, /*hidden argument*/Dictionary_2__ctor_mA6747E78BD4DF1D09D9091C1B3EBAE0FDB200666_RuntimeMethod_var);
		Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * L_3 = L_2;
		String_t* L_4 = ___type0;
		NullCheck(L_3);
		Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668(L_3, _stringLiteralF3C6C902DBF80139640F6554F0C3392016A8ADF7, L_4, /*hidden argument*/Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668_RuntimeMethod_var);
		Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * L_5 = L_3;
		Dictionary_2_t692011309BA94F599C6042A381FC9F8B3CB08399 * L_6 = ___data1;
		IL2CPP_RUNTIME_CLASS_INIT(JsonMapper_t902FBCB107E67D3BA896CBB45605741E7A832559_il2cpp_TypeInfo_var);
		String_t* L_7 = JsonMapper_ToJson_m03070E667F6DDEB1176E223F58E3298BA4F4C4CD(L_6, /*hidden argument*/NULL);
		NullCheck(L_5);
		Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668(L_5, _stringLiteralA44A39671D4B7FA8FBE50D795EAB52248D5C5469, L_7, /*hidden argument*/Dictionary_2_set_Item_m31C41E4FE938066440DAFD1E667C2F3986549668_RuntimeMethod_var);
		V_0 = L_5;
		// Messages.Send(new Message {id = _msgId, data = JsonMapper.ToJson(map)});
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_8 = (Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E *)il2cpp_codegen_object_new(Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E_il2cpp_TypeInfo_var);
		Message__ctor_mF3D95E608990D6BC9B78785B6863DE8552C6FCBB(L_8, /*hidden argument*/NULL);
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_9 = L_8;
		int32_t L_10 = __this->get__msgId_10();
		NullCheck(L_9);
		L_9->set_id_0(L_10);
		Message_t44D7A1C7C13FB7B4BC980D3302E72BC13479DD8E * L_11 = L_9;
		Dictionary_2_tDE3227CA5E7A32F5070BD24C69F42204A3ADE9D5 * L_12 = V_0;
		String_t* L_13 = JsonMapper_ToJson_m03070E667F6DDEB1176E223F58E3298BA4F4C4CD(L_12, /*hidden argument*/NULL);
		NullCheck(L_11);
		L_11->set_data_1(L_13);
		Messages_Send_mB5959C56295B4D1A6F79AB5380984F8F5312DE57(L_11, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void GameManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void GameManager__ctor_mE8666F6D0CA9C31E16B719F79780DC4B0245B64D (GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_Init_m1E4CDDCA81F216211E81A4A4A55CD66892CD4B23 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, float ___strokeWidth0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_Init_m1E4CDDCA81F216211E81A4A4A55CD66892CD4B23_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineRenderer = GetComponent<LineRenderer>();
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_0 = Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A(__this, /*hidden argument*/Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A_RuntimeMethod_var);
		__this->set__lineRenderer_4(L_0);
		// _polygonCollider2D = GetComponent<PolygonCollider2D>();
		PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * L_1 = Component_GetComponent_TisPolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D_m393AF5BD6B7E304443B69CBF5E6828814EFC0C55(__this, /*hidden argument*/Component_GetComponent_TisPolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D_m393AF5BD6B7E304443B69CBF5E6828814EFC0C55_RuntimeMethod_var);
		__this->set__polygonCollider2D_5(L_1);
		// _rigidbody2D = GetComponent<Rigidbody2D>();
		Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_2 = Component_GetComponent_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_m4E9E5E48D529420FAC117599819C02DB73FC7487(__this, /*hidden argument*/Component_GetComponent_TisRigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5_m4E9E5E48D529420FAC117599819C02DB73FC7487_RuntimeMethod_var);
		__this->set__rigidbody2D_6(L_2);
		// _radius = strokeWidth / 2;
		float L_3 = ___strokeWidth0;
		__this->set__radius_10(((float)((float)L_3/(float)(2.0f))));
		// _beginCirclePoint = GenerateCircleCollider("begin point");
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_4 = Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0(__this, _stringLiteralB44F9C0AA7E0F29D9F26D9105A569C3CAC196A0C, /*hidden argument*/NULL);
		__this->set__beginCirclePoint_7(L_4);
		// _endCirclePoint = GenerateCircleCollider("end point");
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_5 = Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0(__this, _stringLiteralFB88456979AD39CC790508242A50D5814ABCF0C2, /*hidden argument*/NULL);
		__this->set__endCirclePoint_8(L_5);
		// _lineRenderer.startWidth = strokeWidth;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_6 = __this->get__lineRenderer_4();
		float L_7 = ___strokeWidth0;
		NullCheck(L_6);
		LineRenderer_set_startWidth_mD88B562DD413EE9861FB254963C7EDCB5199C1DF(L_6, L_7, /*hidden argument*/NULL);
		// _lineRenderer.endWidth = strokeWidth;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_8 = __this->get__lineRenderer_4();
		float L_9 = ___strokeWidth0;
		NullCheck(L_8);
		LineRenderer_set_endWidth_m3DCD4FFCC3944DD6DC0737C8AF8C7EDB5A6CF59A(L_8, L_9, /*hidden argument*/NULL);
		// _lineRenderer.positionCount = 0;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_10 = __this->get__lineRenderer_4();
		NullCheck(L_10);
		LineRenderer_set_positionCount_mA8B73AC2B9151473E94F3713E1041AA34D758AE5(L_10, 0, /*hidden argument*/NULL);
		// _rigidbody2D.isKinematic = true;
		Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_11 = __this->get__rigidbody2D_6();
		NullCheck(L_11);
		Rigidbody2D_set_isKinematic_m82FBA7C4F4EB2569AC77D4767061F9CE0F8C3FEB(L_11, (bool)1, /*hidden argument*/NULL);
		// _layer = gameObject.layer;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_12 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(__this, /*hidden argument*/NULL);
		NullCheck(L_12);
		int32_t L_13 = GameObject_get_layer_m9D4C23A2FD105AF9964445BF18A77E8A49012F9F(L_12, /*hidden argument*/NULL);
		__this->set__layer_11(L_13);
		// SetLayerMask(LayerMask.NameToLayer("Touch Area"));
		int32_t L_14 = LayerMask_NameToLayer_m6A2BBB60EC90F7EC48A6A91CA98149C547A04C0A(_stringLiteral4273B2AF645DA34F6A364A3D6F20C414FC23A41B, /*hidden argument*/NULL);
		Line_SetLayerMask_mD048983CD000786F942D0FCAEC5EC1ACB9D36EDC(__this, L_14, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::SetLayerMask(System.Int32)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetLayerMask_mD048983CD000786F942D0FCAEC5EC1ACB9D36EDC (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, int32_t ___layer0, const RuntimeMethod* method)
{
	int32_t V_0 = 0;
	{
		// gameObject.layer = layer;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(__this, /*hidden argument*/NULL);
		int32_t L_1 = ___layer0;
		NullCheck(L_0);
		GameObject_set_layer_m2F946916ACB41A59C46346F5243F2BAC235A36A6(L_0, L_1, /*hidden argument*/NULL);
		// for (int i = 0; i < transform.childCount; i++)
		V_0 = 0;
		goto IL_002b;
	}

IL_0010:
	{
		// transform.GetChild(i).gameObject.layer = layer;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		int32_t L_3 = V_0;
		NullCheck(L_2);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_4 = Transform_GetChild_mA7D94BEFF0144F76561D9B8FED61C5C939EC1F1C(L_2, L_3, /*hidden argument*/NULL);
		NullCheck(L_4);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_5 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_4, /*hidden argument*/NULL);
		int32_t L_6 = ___layer0;
		NullCheck(L_5);
		GameObject_set_layer_m2F946916ACB41A59C46346F5243F2BAC235A36A6(L_5, L_6, /*hidden argument*/NULL);
		// for (int i = 0; i < transform.childCount; i++)
		int32_t L_7 = V_0;
		V_0 = ((int32_t)il2cpp_codegen_add((int32_t)L_7, (int32_t)1));
	}

IL_002b:
	{
		// for (int i = 0; i < transform.childCount; i++)
		int32_t L_8 = V_0;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_9 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		NullCheck(L_9);
		int32_t L_10 = Transform_get_childCount_mCBED4F6D3F6A7386C4D97C2C3FD25C383A0BCD05(L_9, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	int32_t V_0 = 0;
	{
		// point.z = -0.1f;
		(&___point0)->set_z_4((-0.100000001f));
		// _pointList.Add(point);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_0 = __this->get__pointList_9();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_1 = ___point0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline(L_1, /*hidden argument*/NULL);
		NullCheck(L_0);
		List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE(L_0, L_2, /*hidden argument*/List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_RuntimeMethod_var);
		// _lineRenderer.positionCount++;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_3 = __this->get__lineRenderer_4();
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_4 = L_3;
		NullCheck(L_4);
		int32_t L_5 = LineRenderer_get_positionCount_m599A1E6BE97C3E5C88164D171628D38D86F09E01(L_4, /*hidden argument*/NULL);
		V_0 = L_5;
		int32_t L_6 = V_0;
		NullCheck(L_4);
		LineRenderer_set_positionCount_mA8B73AC2B9151473E94F3713E1041AA34D758AE5(L_4, ((int32_t)il2cpp_codegen_add((int32_t)L_6, (int32_t)1)), /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(_lineRenderer.positionCount - 1, point);
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_7 = __this->get__lineRenderer_4();
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_8 = __this->get__lineRenderer_4();
		NullCheck(L_8);
		int32_t L_9 = LineRenderer_get_positionCount_m599A1E6BE97C3E5C88164D171628D38D86F09E01(L_8, /*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_10 = ___point0;
		NullCheck(L_7);
		LineRenderer_SetPosition_mD37DBE4B3E13A838FFD09289BC77DEDB423D620F(L_7, ((int32_t)il2cpp_codegen_subtract((int32_t)L_9, (int32_t)1)), L_10, /*hidden argument*/NULL);
		// SetCollision();
		Line_SetCollision_mD88A1A212D85EBFDBC75D85CEB1C1BD29C9557F4(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::SetCollision()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_SetCollision_mD88A1A212D85EBFDBC75D85CEB1C1BD29C9557F4 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_SetCollision_mD88A1A212D85EBFDBC75D85CEB1C1BD29C9557F4_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _polygonCollider2D.SetPath(0, GetColliderPath(_pointList));
		PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * L_0 = __this->get__polygonCollider2D_5();
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_1 = __this->get__pointList_9();
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_2 = Line_GetColliderPath_m03715AE6151DDF99631949F4D113818F28465953(__this, L_1, /*hidden argument*/NULL);
		NullCheck(L_0);
		PolygonCollider2D_SetPath_mBD2018528D00F3609C7B90FE73462E3A821A2EFA(L_0, 0, L_2, /*hidden argument*/NULL);
		// _beginCirclePoint.transform.position = _pointList[0];
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = __this->get__beginCirclePoint_7();
		NullCheck(L_3);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_4 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_3, /*hidden argument*/NULL);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_5 = __this->get__pointList_9();
		NullCheck(L_5);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_6 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_5, 0, /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_7 = Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline(L_6, /*hidden argument*/NULL);
		NullCheck(L_4);
		Transform_set_position_mB169E52D57EEAC1E3F22C5395968714E4F00AC91(L_4, L_7, /*hidden argument*/NULL);
		// _endCirclePoint.transform.position = LastPoint();
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_8 = __this->get__endCirclePoint_8();
		NullCheck(L_8);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_9 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_8, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_10 = Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60(__this, /*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_11 = Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline(L_10, /*hidden argument*/NULL);
		NullCheck(L_9);
		Transform_set_position_mB169E52D57EEAC1E3F22C5395968714E4F00AC91(L_9, L_11, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void Line::ActiveRigidbody()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line_ActiveRigidbody_m5DCFCC4D69F2CCB1862EBDC36895126A9774A63B (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method)
{
	{
		// _rigidbody2D.isKinematic = false;
		Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_0 = __this->get__rigidbody2D_6();
		NullCheck(L_0);
		Rigidbody2D_set_isKinematic_m82FBA7C4F4EB2569AC77D4767061F9CE0F8C3FEB(L_0, (bool)0, /*hidden argument*/NULL);
		// SetLayerMask(_layer);
		int32_t L_1 = __this->get__layer_11();
		Line_SetLayerMask_mD048983CD000786F942D0FCAEC5EC1ACB9D36EDC(__this, L_1, /*hidden argument*/NULL);
		// }
		return;
	}
}
// UnityEngine.Vector2 Line::LastPoint()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// return _pointList.Count - 1 < 0 ? Vector2.zero : _pointList[_pointList.Count - 1];
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_0 = __this->get__pointList_9();
		NullCheck(L_0);
		int32_t L_1 = List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_inline(L_0, /*hidden argument*/List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_RuntimeMethod_var);
		if ((((int32_t)((int32_t)il2cpp_codegen_subtract((int32_t)L_1, (int32_t)1))) < ((int32_t)0)))
		{
			goto IL_0029;
		}
	}
	{
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_2 = __this->get__pointList_9();
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_3 = __this->get__pointList_9();
		NullCheck(L_3);
		int32_t L_4 = List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_inline(L_3, /*hidden argument*/List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_RuntimeMethod_var);
		NullCheck(L_2);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_5 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_2, ((int32_t)il2cpp_codegen_subtract((int32_t)L_4, (int32_t)1)), /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		return L_5;
	}

IL_0029:
	{
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_6 = Vector2_get_zero_m621041B9DF5FAE86C1EF4CB28C224FEA089CB828(/*hidden argument*/NULL);
		return L_6;
	}
}
// UnityEngine.GameObject Line::GenerateCircleCollider(System.String)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, String_t* ___name0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_GenerateCircleCollider_mDA88F67D87732E3B0CA64D71FDE847115242B9D0_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// var obj = new GameObject(name);
		String_t* L_0 = ___name0;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_1 = (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *)il2cpp_codegen_object_new(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_il2cpp_TypeInfo_var);
		GameObject__ctor_mDF8BF31EAE3E03F24421531B25FB4BEDB7C87144(L_1, L_0, /*hidden argument*/NULL);
		// obj.transform.parent = transform;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = L_1;
		NullCheck(L_2);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_3 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_2, /*hidden argument*/NULL);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_4 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_set_parent_mEAE304E1A804E8B83054CEECB5BF1E517196EC13(L_3, L_4, /*hidden argument*/NULL);
		// obj.tag = gameObject.tag;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_5 = L_2;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_6 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(__this, /*hidden argument*/NULL);
		NullCheck(L_6);
		String_t* L_7 = GameObject_get_tag_mC21F33D368C18A631040F2887036C678B96ABC33(L_6, /*hidden argument*/NULL);
		NullCheck(L_5);
		GameObject_set_tag_m0EBA46574304C71E047A33BDD5F5D49E9D9A25BE(L_5, L_7, /*hidden argument*/NULL);
		// var circleCollider2D = obj.AddComponent<CircleCollider2D>();
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_8 = L_5;
		NullCheck(L_8);
		CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913 * L_9 = GameObject_AddComponent_TisCircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913_m30519347A747BEA31C5BC5AEB78071A2CFD5DF2D(L_8, /*hidden argument*/GameObject_AddComponent_TisCircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913_m30519347A747BEA31C5BC5AEB78071A2CFD5DF2D_RuntimeMethod_var);
		// circleCollider2D.radius = _radius;
		CircleCollider2D_tD909965F1FE89EA6CAF32E86E3675F16A79EB913 * L_10 = L_9;
		float L_11 = __this->get__radius_10();
		NullCheck(L_10);
		CircleCollider2D_set_radius_m0E86B81A48B46983E4CF6688F903CBDBD9681ABF(L_10, L_11, /*hidden argument*/NULL);
		// circleCollider2D.sharedMaterial = _polygonCollider2D.sharedMaterial;
		PolygonCollider2D_t0DE3E0562D6B75598DFDB71D7605BD8A1761835D * L_12 = __this->get__polygonCollider2D_5();
		NullCheck(L_12);
		PhysicsMaterial2D_tBB400C4D07B2AA7F4D3B7060E588C6D46B63EBBD * L_13 = Collider2D_get_sharedMaterial_m19DAEEC946E0CF611DF4D1AD7214B80004166AEE(L_12, /*hidden argument*/NULL);
		NullCheck(L_10);
		Collider2D_set_sharedMaterial_m5DF75EB2B6BE7C7A36D791BDFDCDEDDCFE9E4117(L_10, L_13, /*hidden argument*/NULL);
		// return obj;
		return L_8;
	}
}
// System.Collections.Generic.List`1<UnityEngine.Vector2> Line::GetColliderPath(System.Collections.Generic.List`1<UnityEngine.Vector2>)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * Line_GetColliderPath_m03715AE6151DDF99631949F4D113818F28465953 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * ___pointList0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line_GetColliderPath_m03715AE6151DDF99631949F4D113818F28465953_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	float V_0 = 0.0f;
	List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * V_1 = NULL;
	int32_t V_2 = 0;
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_3;
	memset((&V_3), 0, sizeof(V_3));
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_4;
	memset((&V_4), 0, sizeof(V_4));
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_5;
	memset((&V_5), 0, sizeof(V_5));
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_6;
	memset((&V_6), 0, sizeof(V_6));
	{
		// var colliderWidth = _radius * 2;
		float L_0 = __this->get__radius_10();
		V_0 = ((float)il2cpp_codegen_multiply((float)L_0, (float)(2.0f)));
		// var edgePointList = new List<Vector2>();
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_1 = (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *)il2cpp_codegen_object_new(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9_il2cpp_TypeInfo_var);
		List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53(L_1, /*hidden argument*/List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53_RuntimeMethod_var);
		V_1 = L_1;
		// for (int j = 1; j < pointList.Count; j++)
		V_2 = 1;
		goto IL_00f2;
	}

IL_001a:
	{
		// var distanceVector = pointList[j - 1] - pointList[j];
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_2 = ___pointList0;
		int32_t L_3 = V_2;
		NullCheck(L_2);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_4 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_2, ((int32_t)il2cpp_codegen_subtract((int32_t)L_3, (int32_t)1)), /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_5 = ___pointList0;
		int32_t L_6 = V_2;
		NullCheck(L_5);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_7 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_5, L_6, /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_8 = Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline(L_4, L_7, /*hidden argument*/NULL);
		// var crossVector = Vector3.Cross(distanceVector, Vector3.forward);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_9 = Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline(L_8, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_il2cpp_TypeInfo_var);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_10 = Vector3_get_forward_m3082920F8A24AA02E4F542B6771EB0B63A91AC90(/*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_11 = Vector3_Cross_m63414F0C545EBB616F339FF8830D37F9230736A4(L_9, L_10, /*hidden argument*/NULL);
		V_3 = L_11;
		// Vector2 offsetVector = crossVector.normalized;
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_12 = Vector3_get_normalized_m2FA6DF38F97BDA4CCBDAE12B9FE913A241DAC8D5((Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E *)(&V_3), /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_13 = Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline(L_12, /*hidden argument*/NULL);
		V_4 = L_13;
		// var up = pointList[j - 1] + 0.5f * colliderWidth * offsetVector;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_14 = ___pointList0;
		int32_t L_15 = V_2;
		NullCheck(L_14);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_16 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_14, ((int32_t)il2cpp_codegen_subtract((int32_t)L_15, (int32_t)1)), /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		float L_17 = V_0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_18 = V_4;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_19 = Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_17)), L_18, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_20 = Vector2_op_Addition_m5EACC2AEA80FEE29F380397CF1F4B11D04BE71CC_inline(L_16, L_19, /*hidden argument*/NULL);
		V_5 = L_20;
		// var down = pointList[j - 1] - 0.5f * colliderWidth * offsetVector;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_21 = ___pointList0;
		int32_t L_22 = V_2;
		NullCheck(L_21);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_23 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_21, ((int32_t)il2cpp_codegen_subtract((int32_t)L_22, (int32_t)1)), /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		float L_24 = V_0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_25 = V_4;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_26 = Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_24)), L_25, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_27 = Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline(L_23, L_26, /*hidden argument*/NULL);
		V_6 = L_27;
		// edgePointList.Insert(0, down);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_28 = V_1;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_29 = V_6;
		NullCheck(L_28);
		List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222(L_28, 0, L_29, /*hidden argument*/List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222_RuntimeMethod_var);
		// edgePointList.Add(up);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_30 = V_1;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_31 = V_5;
		NullCheck(L_30);
		List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE(L_30, L_31, /*hidden argument*/List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_RuntimeMethod_var);
		// if (j == pointList.Count - 1)
		int32_t L_32 = V_2;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_33 = ___pointList0;
		NullCheck(L_33);
		int32_t L_34 = List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_inline(L_33, /*hidden argument*/List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_RuntimeMethod_var);
		if ((!(((uint32_t)L_32) == ((uint32_t)((int32_t)il2cpp_codegen_subtract((int32_t)L_34, (int32_t)1))))))
		{
			goto IL_00ee;
		}
	}
	{
		// up = pointList[j] + 0.5f * colliderWidth * offsetVector;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_35 = ___pointList0;
		int32_t L_36 = V_2;
		NullCheck(L_35);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_37 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_35, L_36, /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		float L_38 = V_0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_39 = V_4;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_40 = Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_38)), L_39, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_41 = Vector2_op_Addition_m5EACC2AEA80FEE29F380397CF1F4B11D04BE71CC_inline(L_37, L_40, /*hidden argument*/NULL);
		V_5 = L_41;
		// down = pointList[j] - 0.5f * colliderWidth * offsetVector;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_42 = ___pointList0;
		int32_t L_43 = V_2;
		NullCheck(L_42);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_44 = List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_inline(L_42, L_43, /*hidden argument*/List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_RuntimeMethod_var);
		float L_45 = V_0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_46 = V_4;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_47 = Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline(((float)il2cpp_codegen_multiply((float)(0.5f), (float)L_45)), L_46, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_48 = Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline(L_44, L_47, /*hidden argument*/NULL);
		V_6 = L_48;
		// edgePointList.Insert(0, down);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_49 = V_1;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_50 = V_6;
		NullCheck(L_49);
		List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222(L_49, 0, L_50, /*hidden argument*/List_1_Insert_m166BC1B43347CD1DE22497566E72A56A8BAED222_RuntimeMethod_var);
		// edgePointList.Add(up);
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_51 = V_1;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_52 = V_5;
		NullCheck(L_51);
		List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE(L_51, L_52, /*hidden argument*/List_1_Add_m6C4CDF2E6D3B2347704D0BBC108D0893C1ABBEAE_RuntimeMethod_var);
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
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_55 = ___pointList0;
		NullCheck(L_55);
		int32_t L_56 = List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_inline(L_55, /*hidden argument*/List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_RuntimeMethod_var);
		if ((((int32_t)L_54) < ((int32_t)L_56)))
		{
			goto IL_001a;
		}
	}
	{
		// return edgePointList;
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_57 = V_1;
		return L_57;
	}
}
// System.Void Line::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Line__ctor_mD00E98DCEF49AA7829CB45B3F987B25DA6AA4892 (Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (Line__ctor_mD00E98DCEF49AA7829CB45B3F987B25DA6AA4892_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// private List<Vector2> _pointList = new List<Vector2>();
		List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * L_0 = (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 *)il2cpp_codegen_object_new(List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9_il2cpp_TypeInfo_var);
		List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53(L_0, /*hidden argument*/List_1__ctor_m0ED1CF21DC6B8863BF9FB9E9CE08331E11258F53_RuntimeMethod_var);
		__this->set__pointList_9(L_0);
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  LineManager_get_TouchPoint_m0795671437BBDE7EEE93727C8C1F07CFAF8092C2 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	{
		// private Vector3 TouchPoint => Camera.main.ScreenToWorldPoint(Input.mousePosition);
		Camera_tC44E094BAB53AFC8A014C6F9CFCE11F4FC38006C * L_0 = Camera_get_main_mC337C621B91591CEF89504C97EF64D717C12871C(/*hidden argument*/NULL);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_1 = Input_get_mousePosition_m79528BC2F30C57054641F709C855130AE586AC0E(/*hidden argument*/NULL);
		NullCheck(L_0);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_2 = Camera_ScreenToWorldPoint_m7EE1C8665F9BB089581FA225BB4BFF411B5301B6(L_0, L_1, /*hidden argument*/NULL);
		return L_2;
	}
}
// System.Void LineManager::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_Start_mD8D8E4CCA1B5329A2290DF160AF607AE03419EC8 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_Start_mD8D8E4CCA1B5329A2290DF160AF607AE03419EC8_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineGroup = new GameObject {name = "LineGroup"}.transform;
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = (GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 *)il2cpp_codegen_object_new(GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_il2cpp_TypeInfo_var);
		GameObject__ctor_mACDBD7A1F25B33D006A60F67EF901B33DD3D52E9(L_0, /*hidden argument*/NULL);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_1 = L_0;
		NullCheck(L_1);
		Object_set_name_m87C4006618ADB325ABE5439DF159E10DD8DD0781(L_1, _stringLiteralBDB6C05B6359947C3D987B58F14DE8438A00585F, /*hidden argument*/NULL);
		NullCheck(L_1);
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = GameObject_get_transform_m16A80BB92B6C8C5AB696E447014D45EDF1E4DE34(L_1, /*hidden argument*/NULL);
		__this->set__lineGroup_4(L_2);
		// _lineGroup.parent = transform;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_3 = __this->get__lineGroup_4();
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_4 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		NullCheck(L_3);
		Transform_set_parent_mEAE304E1A804E8B83054CEECB5BF1E517196EC13(L_3, L_4, /*hidden argument*/NULL);
		// _lineGroup.localPosition = Vector3.zero;
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_5 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E_il2cpp_TypeInfo_var);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_6 = Vector3_get_zero_m1A8F7993167785F750B6B01762D22C2597C84EF6(/*hidden argument*/NULL);
		NullCheck(L_5);
		Transform_set_localPosition_m2A2B0033EF079077FAE7C65196078EAF5D041AFC(L_5, L_6, /*hidden argument*/NULL);
		// _lineObj = Resources.Load<GameObject>("Prefabs/Line/Line");
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_7 = Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C(_stringLiteral92750D6EA4EB0CB42233555D063A8263C7732C56, /*hidden argument*/Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C_RuntimeMethod_var);
		__this->set__lineObj_5(L_7);
		// _tempLineObj = Resources.Load<GameObject>("Prefabs/Line/Line Temp");
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_8 = Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C(_stringLiteral57EF13EEFA754AADD46B5F55F63F54CCBE2F5817, /*hidden argument*/Resources_Load_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_m2A4C89C1E5F65890D408978197DB125739C6000C_RuntimeMethod_var);
		__this->set__tempLineObj_6(L_8);
		// }
		return;
	}
}
// System.Void LineManager::Update()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_Update_m89A52DDD1336E2BF2D29BBEF20FC459ADF747693 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	{
		// if (Input.GetMouseButtonDown(0))
		bool L_0 = Input_GetMouseButtonDown_m466D81FDCC87C9CB07557B39DCB435EB691F1EF3(0, /*hidden argument*/NULL);
		if (!L_0)
		{
			goto IL_000f;
		}
	}
	{
		// TouchDown();
		LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_000f:
	{
		// else if (Input.GetMouseButton(0))
		bool L_1 = Input_GetMouseButton_m27BF2DDBF38A38787B83A13D3E6F0F88F7C834C1(0, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_001e;
		}
	}
	{
		// TouchMove();
		LineManager_TouchMove_mCB22BC47DDBD7C4E90C72E40DD908942ECFB5C67(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_001e:
	{
		// else if (Input.GetMouseButtonUp(0))
		bool L_2 = Input_GetMouseButtonUp_m2BA562F8C4FE8364EEC93970093E776371DF4022(0, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_002c;
		}
	}
	{
		// TouchUp();
		LineManager_TouchUp_m8C432717B1EDF856FC354AEFD6373AE8716E1DAE(__this, /*hidden argument*/NULL);
	}

IL_002c:
	{
		// }
		return;
	}
}
// System.Void LineManager::TouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * G_B4_0 = NULL;
	OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * G_B3_0 = NULL;
	{
		// var point = TouchPoint;
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_0 = LineManager_get_TouchPoint_m0795671437BBDE7EEE93727C8C1F07CFAF8092C2(__this, /*hidden argument*/NULL);
		V_0 = L_0;
		// if (!IsValidDown(point)) return;
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_1 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline(L_1, /*hidden argument*/NULL);
		bool L_3 = LineManager_IsValidDown_m65046435E04B501A8379AD2F4FB878441B7EEC12(__this, L_2, /*hidden argument*/NULL);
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
		OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * L_4 = __this->get_onTouchDown_12();
		OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * L_5 = L_4;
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
		OnTouchDown_Invoke_m53C7330A90EFA80022984637530FCCE83D6119B1(G_B4_0, /*hidden argument*/NULL);
	}

IL_002e:
	{
		// GenerateLine();
		LineManager_GenerateLine_m89B5C25F8807BF9073C7316E92C37B6AFF484B82(__this, /*hidden argument*/NULL);
		// _line.AddPosition(point);
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_6 = __this->get__line_7();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_7 = V_0;
		NullCheck(L_6);
		Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE(L_6, L_7, /*hidden argument*/NULL);
		// _line.AddPosition(point);
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_8 = __this->get__line_7();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_9 = V_0;
		NullCheck(L_8);
		Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE(L_8, L_9, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::TouchMove()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchMove_mCB22BC47DDBD7C4E90C72E40DD908942ECFB5C67 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchMove_mCB22BC47DDBD7C4E90C72E40DD908942ECFB5C67_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		// var point = TouchPoint;
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_0 = LineManager_get_TouchPoint_m0795671437BBDE7EEE93727C8C1F07CFAF8092C2(__this, /*hidden argument*/NULL);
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
		LineManager_TouchDown_mFA14E0CD95E91AC0E26F58BFCDB0C2F610D84C36(__this, /*hidden argument*/NULL);
		// return;
		return;
	}

IL_0016:
	{
		// if (_line == null) return;
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_2 = __this->get__line_7();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_3 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_2, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_4 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_5 = Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline(L_4, /*hidden argument*/NULL);
		bool L_6 = LineManager_IsValidMove_mFBAAE75890959E7F142EFEC601AC3F40CEBF814B(__this, L_5, /*hidden argument*/NULL);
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
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_7 = __this->get__line_7();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_8 = V_0;
		NullCheck(L_7);
		Line_AddPosition_mEB43BCFBEA8EDA4EAED3E5BF59410A48D80003EE(L_7, L_8, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::TouchUp()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_TouchUp_m8C432717B1EDF856FC354AEFD6373AE8716E1DAE (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_TouchUp_m8C432717B1EDF856FC354AEFD6373AE8716E1DAE_MetadataUsageId);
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
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_1 = __this->get__line_7();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_2 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_1, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_3 = __this->get__line_7();
		NullCheck(L_3);
		Line_ActiveRigidbody_m5DCFCC4D69F2CCB1862EBDC36895126A9774A63B(L_3, /*hidden argument*/NULL);
		// DestroyTempLine();
		LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Boolean LineManager::IsValidDown(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidDown_m65046435E04B501A8379AD2F4FB878441B7EEC12 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsValidDown_m65046435E04B501A8379AD2F4FB878441B7EEC12_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* V_0 = NULL;
	{
		// var hits = Physics2D.CircleCastAll(point, strokeWidth / 2, Vector2.zero);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___point0;
		float L_1 = __this->get_strokeWidth_11();
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = Vector2_get_zero_m621041B9DF5FAE86C1EF4CB28C224FEA089CB828(/*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Physics2D_t1C1ECE6BA2F958C5C1440DDB9E9A5DAAA8F86D92_il2cpp_TypeInfo_var);
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_3 = Physics2D_CircleCastAll_m8C6DA5CC984701D4713B324D02AF58E2413848E5(L_0, ((float)((float)L_1/(float)(2.0f))), L_2, /*hidden argument*/NULL);
		V_0 = L_3;
		// return IsTouch(hits);
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_4 = V_0;
		bool L_5 = LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC(__this, L_4, /*hidden argument*/NULL);
		return L_5;
	}
}
// System.Boolean LineManager::IsValidMove(UnityEngine.Vector2)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsValidMove_mFBAAE75890959E7F142EFEC601AC3F40CEBF814B (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___point0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsValidMove_mFBAAE75890959E7F142EFEC601AC3F40CEBF814B_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	float V_0 = 0.0f;
	RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* V_1 = NULL;
	{
		// var distance = Vector2.Distance(point, _line.LastPoint());
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___point0;
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_1 = __this->get__line_7();
		NullCheck(L_1);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60(L_1, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		float L_3 = Vector2_Distance_m7DFAD110E57AF0E903DDC47BDBD99D1CC62EA03F(L_0, L_2, /*hidden argument*/NULL);
		V_0 = L_3;
		// var hits = Physics2D.CircleCastAll(_line.LastPoint(), strokeWidth / 2, point - _line.LastPoint(), distance);
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_4 = __this->get__line_7();
		NullCheck(L_4);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_5 = Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60(L_4, /*hidden argument*/NULL);
		float L_6 = __this->get_strokeWidth_11();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_7 = ___point0;
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_8 = __this->get__line_7();
		NullCheck(L_8);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_9 = Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60(L_8, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_10 = Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline(L_7, L_9, /*hidden argument*/NULL);
		float L_11 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Physics2D_t1C1ECE6BA2F958C5C1440DDB9E9A5DAAA8F86D92_il2cpp_TypeInfo_var);
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_12 = Physics2D_CircleCastAll_m17E08543ECA28B853FD867F6C7844985137FEF7F(L_5, ((float)((float)L_6/(float)(2.0f))), L_10, L_11, /*hidden argument*/NULL);
		V_1 = L_12;
		// if (!IsTouch(hits))
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_13 = V_1;
		bool L_14 = LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC(__this, L_13, /*hidden argument*/NULL);
		if (L_14)
		{
			goto IL_0081;
		}
	}
	{
		// if (_tempLine == null) GenerateTempLine();
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_15 = __this->get__tempLine_8();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_16 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_15, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_16)
		{
			goto IL_005e;
		}
	}
	{
		// if (_tempLine == null) GenerateTempLine();
		LineManager_GenerateTempLine_m2E0CCDB879648550EB525C7FE3483B21D272D350(__this, /*hidden argument*/NULL);
	}

IL_005e:
	{
		// _tempLine.UpdatePoints(_line.LastPoint(), point);
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_17 = __this->get__tempLine_8();
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_18 = __this->get__line_7();
		NullCheck(L_18);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_19 = Line_LastPoint_m16982F34EB70AE193CD200557B13333B37D8BD60(L_18, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9_il2cpp_TypeInfo_var);
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_20 = Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline(L_19, /*hidden argument*/NULL);
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_21 = ___point0;
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_22 = Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline(L_21, /*hidden argument*/NULL);
		NullCheck(L_17);
		TempLine_UpdatePoints_mE18394F0DBA528297971FFB1B8CCC2D4904CDF4A(L_17, L_20, L_22, /*hidden argument*/NULL);
		// return false;
		return (bool)0;
	}

IL_0081:
	{
		// DestroyTempLine();
		LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7(__this, /*hidden argument*/NULL);
		// return true;
		return (bool)1;
	}
}
// System.Boolean LineManager::IsTouch(UnityEngine.RaycastHit2D[])
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* ___hits0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_IsTouch_m2F7D0E9F790A1A2EED3AF893EB29E5C5A5A725CC_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	bool V_0 = false;
	RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* V_1 = NULL;
	int32_t V_2 = 0;
	RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  V_3;
	memset((&V_3), 0, sizeof(V_3));
	{
		// bool status = hits.Length != 0;
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_0 = ___hits0;
		NullCheck(L_0);
		V_0 = (bool)((!(((uint32_t)(((RuntimeArray*)L_0)->max_length)) <= ((uint32_t)0)))? 1 : 0);
		// foreach (var hit in hits)
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_1 = ___hits0;
		V_1 = L_1;
		V_2 = 0;
		goto IL_004c;
	}

IL_000c:
	{
		// foreach (var hit in hits)
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_2 = V_1;
		int32_t L_3 = V_2;
		NullCheck(L_2);
		int32_t L_4 = L_3;
		RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4  L_5 = (L_2)->GetAt(static_cast<il2cpp_array_size_t>(L_4));
		V_3 = L_5;
		// if (hit.collider == null)
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_6 = RaycastHit2D_get_collider_m00F7EC55C36F39E2ED64B31354FB4D9C8938D563((RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 *)(&V_3), /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_7 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_6, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_8 = RaycastHit2D_get_collider_m00F7EC55C36F39E2ED64B31354FB4D9C8938D563((RaycastHit2D_t210878DAEBC96C1F69DF9883C454758724A106A4 *)(&V_3), /*hidden argument*/NULL);
		NullCheck(L_8);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_9 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_8, /*hidden argument*/NULL);
		NullCheck(L_9);
		int32_t L_10 = GameObject_get_layer_m9D4C23A2FD105AF9964445BF18A77E8A49012F9F(L_9, /*hidden argument*/NULL);
		// if (layer != LayerMask.NameToLayer("Touch Area"))
		int32_t L_11 = LayerMask_NameToLayer_m6A2BBB60EC90F7EC48A6A91CA98149C547A04C0A(_stringLiteral4273B2AF645DA34F6A364A3D6F20C414FC23A41B, /*hidden argument*/NULL);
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
		RaycastHit2DU5BU5D_tDEABD9FBBA32C695C932A32A1B8FB9C06A496F09* L_14 = V_1;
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateLine_m89B5C25F8807BF9073C7316E92C37B6AFF484B82 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_GenerateLine_m89B5C25F8807BF9073C7316E92C37B6AFF484B82_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * V_0 = NULL;
	{
		// var obj = Instantiate(_lineObj, _lineGroup);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = __this->get__lineObj_5();
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_1 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8(L_0, L_1, /*hidden argument*/Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8_RuntimeMethod_var);
		V_0 = L_2;
		// obj.name = $"Line {_lineList.Count}";
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = V_0;
		List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * L_4 = __this->get__lineList_9();
		NullCheck(L_4);
		int32_t L_5 = List_1_get_Count_m11D9E6348A2A71FCDB0DDE1EF1A9A12A9BFAC383_inline(L_4, /*hidden argument*/List_1_get_Count_m11D9E6348A2A71FCDB0DDE1EF1A9A12A9BFAC383_RuntimeMethod_var);
		int32_t L_6 = L_5;
		RuntimeObject * L_7 = Box(Int32_tFDE5F8CD43D10453F6A2E0C77FE48C6CC7009046_il2cpp_TypeInfo_var, &L_6);
		String_t* L_8 = String_Format_mB3D38E5238C3164DB4D7D29339D9E225A4496D17(_stringLiteral6669BE156DDE2C96481B324DF679DE9673764E73, L_7, /*hidden argument*/NULL);
		NullCheck(L_3);
		Object_set_name_m87C4006618ADB325ABE5439DF159E10DD8DD0781(L_3, L_8, /*hidden argument*/NULL);
		// _line = obj.AddComponent<Line>();
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_9 = V_0;
		NullCheck(L_9);
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_10 = GameObject_AddComponent_TisLine_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A_mD5DB038AB2EAA32AC3389E3BF585EB80B8AB62DB(L_9, /*hidden argument*/GameObject_AddComponent_TisLine_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A_mD5DB038AB2EAA32AC3389E3BF585EB80B8AB62DB_RuntimeMethod_var);
		__this->set__line_7(L_10);
		// _line.Init(strokeWidth);
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_11 = __this->get__line_7();
		float L_12 = __this->get_strokeWidth_11();
		NullCheck(L_11);
		Line_Init_m1E4CDDCA81F216211E81A4A4A55CD66892CD4B23(L_11, L_12, /*hidden argument*/NULL);
		// _lineList.Add(_line);
		List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * L_13 = __this->get__lineList_9();
		Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_14 = __this->get__line_7();
		NullCheck(L_13);
		List_1_Add_mA278023C4C9CE79307A26441CD62D1C9458DDEDF(L_13, L_14, /*hidden argument*/List_1_Add_mA278023C4C9CE79307A26441CD62D1C9458DDEDF_RuntimeMethod_var);
		// }
		return;
	}
}
// System.Void LineManager::GenerateTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_GenerateTempLine_m2E0CCDB879648550EB525C7FE3483B21D272D350 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_GenerateTempLine_m2E0CCDB879648550EB525C7FE3483B21D272D350_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * V_0 = NULL;
	{
		// var obj = Instantiate(_tempLineObj, _lineGroup);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_0 = __this->get__tempLineObj_6();
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_1 = __this->get__lineGroup_4();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8(L_0, L_1, /*hidden argument*/Object_Instantiate_TisGameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319_mF131D53AB04E75E849487A7ACF79A8B27527F4B8_RuntimeMethod_var);
		V_0 = L_2;
		// _tempLine = obj.AddComponent<TempLine>();
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = V_0;
		NullCheck(L_3);
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_4 = GameObject_AddComponent_TisTempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC_m985D40A1FC699BDCAC68C2754C9AEBD0F5C3F613(L_3, /*hidden argument*/GameObject_AddComponent_TisTempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC_m985D40A1FC699BDCAC68C2754C9AEBD0F5C3F613_RuntimeMethod_var);
		__this->set__tempLine_8(L_4);
		// _tempLine.Init(strokeWidth);
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_5 = __this->get__tempLine_8();
		float L_6 = __this->get_strokeWidth_11();
		NullCheck(L_5);
		TempLine_Init_m80D91628438D1D75B4309153E3EEC11A26A9C953(L_5, L_6, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::DestroyTempLine()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// if (_tempLine == null) return;
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_0 = __this->get__tempLine_8();
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_1 = Object_op_Equality_mEE9EC7EB5C7DC3E95B94AB904E1986FC4D566D54(L_0, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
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
		TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * L_2 = __this->get__tempLine_8();
		NullCheck(L_2);
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_2, /*hidden argument*/NULL);
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30(L_3, /*hidden argument*/NULL);
		// _tempLine = null;
		__this->set__tempLine_8((TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC *)NULL);
		// }
		return;
	}
}
// System.Void LineManager::ClearAll()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager_ClearAll_mF90B9C2D189B8F6DD5817542A41AEF8A942CC473 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager_ClearAll_mF90B9C2D189B8F6DD5817542A41AEF8A942CC473_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE  V_0;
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
		List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * L_0 = __this->get__lineList_9();
		NullCheck(L_0);
		Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE  L_1 = List_1_GetEnumerator_m959185EBEB67665D94A178B2245A005CE4612210(L_0, /*hidden argument*/List_1_GetEnumerator_m959185EBEB67665D94A178B2245A005CE4612210_RuntimeMethod_var);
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
			Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A * L_2 = Enumerator_get_Current_mEB20DFA38EC90072D5715FA9816CFAD298C24FAD_inline((Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *)(&V_0), /*hidden argument*/Enumerator_get_Current_mEB20DFA38EC90072D5715FA9816CFAD298C24FAD_RuntimeMethod_var);
			// Destroy(line.gameObject);
			NullCheck(L_2);
			GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_2, /*hidden argument*/NULL);
			IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
			Object_Destroy_m3EEDB6ECD49A541EC826EA8E1C8B599F7AF67D30(L_3, /*hidden argument*/NULL);
		}

IL_001f:
		{
			// foreach (var line in _lineList)
			bool L_4 = Enumerator_MoveNext_m77A84A67EC65512A3F6A4EBD0D30BD578D80E3EC((Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m77A84A67EC65512A3F6A4EBD0D30BD578D80E3EC_RuntimeMethod_var);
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
		Enumerator_Dispose_m294D94445C6B1BCEC4787DFDFA96D4D2EC003F1B((Enumerator_t6C174BF91AE71BC3A8C09145B8E7EFD3098DC8AE *)(&V_0), /*hidden argument*/Enumerator_Dispose_m294D94445C6B1BCEC4787DFDFA96D4D2EC003F1B_RuntimeMethod_var);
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
		List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * L_5 = __this->get__lineList_9();
		NullCheck(L_5);
		List_1_Clear_m83C824B451E84074F89C98CAA572E1610E6B4E3F(L_5, /*hidden argument*/List_1_Clear_m83C824B451E84074F89C98CAA572E1610E6B4E3F_RuntimeMethod_var);
		// _line = null;
		__this->set__line_7((Line_t57C54D858CA72DAE79A0CA36963C7CDF17AA982A *)NULL);
		// DestroyTempLine();
		LineManager_DestroyTempLine_m237499B8E623BCD5C4EAD05D7889531A0060C5B7(__this, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void LineManager::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void LineManager__ctor_m5DFCBA7F0C41264E2AF591AEC20B4336A74FE4B3 (LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (LineManager__ctor_m5DFCBA7F0C41264E2AF591AEC20B4336A74FE4B3_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// private List<Line> _lineList = new List<Line>();
		List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 * L_0 = (List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8 *)il2cpp_codegen_object_new(List_1_t4C28892B36BC58108BCDA106C40AD9144516D0C8_il2cpp_TypeInfo_var);
		List_1__ctor_mB00026ABED6F9D3FD0835F387684EF6E071248B1(L_0, /*hidden argument*/List_1__ctor_mB00026ABED6F9D3FD0835F387684EF6E071248B1_RuntimeMethod_var);
		__this->set__lineList_9(L_0);
		// private float strokeWidth = 0.25f;
		__this->set_strokeWidth_11((0.25f));
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
#ifdef __clang__
#pragma clang diagnostic pop
#endif
#ifdef __clang__
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Winvalid-offsetof"
#pragma clang diagnostic ignored "-Wunused-variable"
#endif
// System.Void TagCollisionBox::Start()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox_Start_mA36111CEE675DB9DD0C40A25DBCEC97D0D011DF0 (TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagCollisionBox_Start_mA36111CEE675DB9DD0C40A25DBCEC97D0D011DF0_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  V_0;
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
		List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * L_0 = __this->get_colliderBoxList_5();
		NullCheck(L_0);
		Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  L_1 = List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832(L_0, /*hidden argument*/List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832_RuntimeMethod_var);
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
			Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_2 = Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_inline((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_RuntimeMethod_var);
			// var triggerListener = collider2D.gameObject.AddComponent<ColliderListener>();
			NullCheck(L_2);
			GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_2, /*hidden argument*/NULL);
			NullCheck(L_3);
			ColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75 * L_4 = GameObject_AddComponent_TisColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75_m9105F3053456E8A6EAFE19D353EB6E1CF358E50E(L_3, /*hidden argument*/GameObject_AddComponent_TisColliderListener_t1CF638E407321078DA594DC371ADA48865B03E75_m9105F3053456E8A6EAFE19D353EB6E1CF358E50E_RuntimeMethod_var);
			// triggerListener.onCollisionEnter = CollisionEnter;
			Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * L_5 = (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 *)il2cpp_codegen_object_new(Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589_il2cpp_TypeInfo_var);
			Callback__ctor_mE8A52F9485FEC68539E9E273FEC082C9949DE178(L_5, __this, (intptr_t)((intptr_t)TagCollisionBox_CollisionEnter_m9580D31DC50F336542ED9939BC3C392C3A62C708_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_4);
			L_4->set_onCollisionEnter_4(L_5);
		}

IL_0030:
		{
			// foreach (var collider2D in colliderBoxList)
			bool L_6 = Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020_RuntimeMethod_var);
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
		Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00_RuntimeMethod_var);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox_CollisionEnter_m9580D31DC50F336542ED9939BC3C392C3A62C708 (TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08 * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other1, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagCollisionBox_CollisionEnter_m9580D31DC50F336542ED9939BC3C392C3A62C708_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * V_0 = NULL;
	{
		// if (other.collider.CompareTag(otherTag))
		Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * L_0 = ___other1;
		NullCheck(L_0);
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_1 = Collision2D_get_collider_mA7687EDB0D47A2F211BFE8DB89266B9AA05CFDDD(L_0, /*hidden argument*/NULL);
		String_t* L_2 = __this->get_otherTag_6();
		NullCheck(L_1);
		bool L_3 = Component_CompareTag_m17D74EDCC81A10B18A0A588519F522E8DF1D7879(L_1, L_2, /*hidden argument*/NULL);
		if (!L_3)
		{
			goto IL_0038;
		}
	}
	{
		// Complete();
		BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2(__this, /*hidden argument*/NULL);
		// if (completeEnableSprite)
		bool L_4 = __this->get_completeEnableSprite_7();
		if (!L_4)
		{
			goto IL_0038;
		}
	}
	{
		// var spriteRenderer = self.GetComponent<SpriteRenderer>();
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_5 = ___self0;
		NullCheck(L_5);
		SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * L_6 = Component_GetComponent_TisSpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF_m7224DFA0D29BF2205FEA6E432D9BCB4133F6E491(L_5, /*hidden argument*/Component_GetComponent_TisSpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF_m7224DFA0D29BF2205FEA6E432D9BCB4133F6E491_RuntimeMethod_var);
		V_0 = L_6;
		// if (spriteRenderer != null) spriteRenderer.enabled = true;
		SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * L_7 = V_0;
		IL2CPP_RUNTIME_CLASS_INIT(Object_tF2F3778131EFF286AF62B7B013A170F95A91571A_il2cpp_TypeInfo_var);
		bool L_8 = Object_op_Inequality_mE1F187520BD83FB7D86A6D850710C4D42B864E90(L_7, (Object_tF2F3778131EFF286AF62B7B013A170F95A91571A *)NULL, /*hidden argument*/NULL);
		if (!L_8)
		{
			goto IL_0038;
		}
	}
	{
		// if (spriteRenderer != null) spriteRenderer.enabled = true;
		SpriteRenderer_t3F35AD5498243C170B46F5FFDB582AAEF78615EF * L_9 = V_0;
		NullCheck(L_9);
		Renderer_set_enabled_mFFBA418C428C1B2B151C77B879DD10C393D9D95B(L_9, (bool)1, /*hidden argument*/NULL);
	}

IL_0038:
	{
		// }
		return;
	}
}
// System.Void TagCollisionBox::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagCollisionBox__ctor_mE3B37C38AC3C17163271B650E4DCDD5529A5F6F1 (TagCollisionBox_t9C94D610499B54622B081EDDCFF113B0D605CC08 * __this, const RuntimeMethod* method)
{
	{
		// [HideInInspector] public bool completeEnableSprite = true;
		__this->set_completeEnableSprite_7((bool)1);
		BaseLevelManager__ctor_mD30C4C2EAB9AB4CA046DCF2FB005EF78F7912CC1(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_Start_m79FBB750E084058E69A502BFC4AA52D745AA51D2 (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TagTriggerBox_Start_m79FBB750E084058E69A502BFC4AA52D745AA51D2_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  V_0;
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
		List_1_t103D91044D260C2ED8E0166A083D8989CD4AD998 * L_0 = __this->get_triggerBoxList_5();
		NullCheck(L_0);
		Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF  L_1 = List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832(L_0, /*hidden argument*/List_1_GetEnumerator_mD8D7C68A60CD863DA862E95059F389DB8124A832_RuntimeMethod_var);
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
			Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_2 = Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_inline((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_get_Current_m0A70844914B44D07D72545BB0A129608901197C8_RuntimeMethod_var);
			// var triggerListener = collider2D.gameObject.AddComponent<TriggerListener>();
			NullCheck(L_2);
			GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_3 = Component_get_gameObject_m55DC35B149AFB9157582755383BA954655FE0C5B(L_2, /*hidden argument*/NULL);
			NullCheck(L_3);
			TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * L_4 = GameObject_AddComponent_TisTriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86_m0AEA863FB20B5905CA07870C51BADDBA5340BA69(L_3, /*hidden argument*/GameObject_AddComponent_TisTriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86_m0AEA863FB20B5905CA07870C51BADDBA5340BA69_RuntimeMethod_var);
			// triggerListener.onTriggerEnter = TriggerEnter;
			TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * L_5 = L_4;
			Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_6 = (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A *)il2cpp_codegen_object_new(Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A_il2cpp_TypeInfo_var);
			Callback__ctor_m58AA390F83649A0550069C97853C648C50BAE27C(L_6, __this, (intptr_t)((intptr_t)TagTriggerBox_TriggerEnter_m7D91B3F79D6A0140A3D5F6E7E33911D5658BC5F3_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_5);
			L_5->set_onTriggerEnter_4(L_6);
			// triggerListener.onTriggerExit = TriggerExit;
			Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_7 = (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A *)il2cpp_codegen_object_new(Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A_il2cpp_TypeInfo_var);
			Callback__ctor_m58AA390F83649A0550069C97853C648C50BAE27C(L_7, __this, (intptr_t)((intptr_t)TagTriggerBox_TriggerExit_m484BC0D9B8FEE185C6E6D5FF89250ACFFE8BA6D9_RuntimeMethod_var), /*hidden argument*/NULL);
			NullCheck(L_5);
			L_5->set_onTriggerExit_6(L_7);
		}

IL_0042:
		{
			// foreach (var collider2D in triggerBoxList)
			bool L_8 = Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m1D51DA2AA0C9DB907E059D507D0A24FAFCEA6020_RuntimeMethod_var);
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
		Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00((Enumerator_t8645E534BE553CC278A9109B2FA6A79674723ECF *)(&V_0), /*hidden argument*/Enumerator_Dispose_m03FDD96CE07EFD8FADF9769AF2B14EC4C1092C00_RuntimeMethod_var);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_TriggerEnter_m7D91B3F79D6A0140A3D5F6E7E33911D5658BC5F3 (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other1, const RuntimeMethod* method)
{
	{
		// if (other.CompareTag(otherTag))
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_0 = ___other1;
		String_t* L_1 = __this->get_otherTag_6();
		NullCheck(L_0);
		bool L_2 = Component_CompareTag_m17D74EDCC81A10B18A0A588519F522E8DF1D7879(L_0, L_1, /*hidden argument*/NULL);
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
		TagTriggerBox_CheckCount_mA45AB67B008BEDCD5BC2FCEE9192D7BDF169BC9D(__this, /*hidden argument*/NULL);
	}

IL_0022:
	{
		// }
		return;
	}
}
// System.Void TagTriggerBox::TriggerExit(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_TriggerExit_m484BC0D9B8FEE185C6E6D5FF89250ACFFE8BA6D9 (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other1, const RuntimeMethod* method)
{
	{
		// if (other.CompareTag(otherTag))
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_0 = ___other1;
		String_t* L_1 = __this->get_otherTag_6();
		NullCheck(L_0);
		bool L_2 = Component_CompareTag_m17D74EDCC81A10B18A0A588519F522E8DF1D7879(L_0, L_1, /*hidden argument*/NULL);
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
		TagTriggerBox_CheckCount_mA45AB67B008BEDCD5BC2FCEE9192D7BDF169BC9D(__this, /*hidden argument*/NULL);
	}

IL_0022:
	{
		// }
		return;
	}
}
// System.Void TagTriggerBox::CheckCount()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox_CheckCount_mA45AB67B008BEDCD5BC2FCEE9192D7BDF169BC9D (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method)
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
		bool L_1 = TagTriggerBox_Check_mF0824AB1A637116271C52039F72B4BC5EDFBF989(__this, /*hidden argument*/NULL);
		if (!L_1)
		{
			goto IL_0018;
		}
	}
	{
		// StartCountdown();
		BaseLevelManager_StartCountdown_mA9B872F92C6A8810BFD5CE0AE4E387C26F2CE6E4(__this, (bool)0, /*hidden argument*/NULL);
		// }
		return;
	}

IL_0018:
	{
		// CancelCountdown();
		BaseLevelManager_CancelCountdown_mC244EBB893A933E006F56B21272CC73E08E60297(__this, /*hidden argument*/NULL);
		// }
		return;
	}

IL_001f:
	{
		// if (Check())
		bool L_2 = TagTriggerBox_Check_mF0824AB1A637116271C52039F72B4BC5EDFBF989(__this, /*hidden argument*/NULL);
		if (!L_2)
		{
			goto IL_002d;
		}
	}
	{
		// Complete();
		BaseLevelManager_Complete_mC8A60CC5B06A0A8E54F72F943EB021DA244029B2(__this, /*hidden argument*/NULL);
	}

IL_002d:
	{
		// }
		return;
	}
}
// System.Boolean TagTriggerBox::Check()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR bool TagTriggerBox_Check_mF0824AB1A637116271C52039F72B4BC5EDFBF989 (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method)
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TagTriggerBox__ctor_m0599BC39515EC0879B2AB72BE686FCF2E90EFE6C (TagTriggerBox_t296F727CF8E57E658C8752CFE33951522FD5954B * __this, const RuntimeMethod* method)
{
	{
		// [HideInInspector] public bool isCountdown = true;
		__this->set_isCountdown_9((bool)1);
		BaseLevelManager__ctor_mD30C4C2EAB9AB4CA046DCF2FB005EF78F7912CC1(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_Init_m80D91628438D1D75B4309153E3EEC11A26A9C953 (TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * __this, float ___strokeWidth0, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TempLine_Init_m80D91628438D1D75B4309153E3EEC11A26A9C953_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	{
		// _lineRenderer = GetComponent<LineRenderer>();
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_0 = Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A(__this, /*hidden argument*/Component_GetComponent_TisLineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967_mD5BC9EADE1AA529A5299A4D8B020FB49663DAC3A_RuntimeMethod_var);
		__this->set__lineRenderer_4(L_0);
		// _lineRenderer.startWidth = strokeWidth;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_1 = __this->get__lineRenderer_4();
		float L_2 = ___strokeWidth0;
		NullCheck(L_1);
		LineRenderer_set_startWidth_mD88B562DD413EE9861FB254963C7EDCB5199C1DF(L_1, L_2, /*hidden argument*/NULL);
		// _lineRenderer.endWidth = strokeWidth;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_3 = __this->get__lineRenderer_4();
		float L_4 = ___strokeWidth0;
		NullCheck(L_3);
		LineRenderer_set_endWidth_m3DCD4FFCC3944DD6DC0737C8AF8C7EDB5A6CF59A(L_3, L_4, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TempLine::UpdatePoints(UnityEngine.Vector3,UnityEngine.Vector3)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine_UpdatePoints_mE18394F0DBA528297971FFB1B8CCC2D4904CDF4A (TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * __this, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___startPoint0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___endPoint1, const RuntimeMethod* method)
{
	{
		// startPoint.z = -0.1f;
		(&___startPoint0)->set_z_4((-0.100000001f));
		// endPoint.z = -0.1f;
		(&___endPoint1)->set_z_4((-0.100000001f));
		// _lineRenderer.positionCount = 2;
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_0 = __this->get__lineRenderer_4();
		NullCheck(L_0);
		LineRenderer_set_positionCount_mA8B73AC2B9151473E94F3713E1041AA34D758AE5(L_0, 2, /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(0, startPoint);
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_1 = __this->get__lineRenderer_4();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_2 = ___startPoint0;
		NullCheck(L_1);
		LineRenderer_SetPosition_mD37DBE4B3E13A838FFD09289BC77DEDB423D620F(L_1, 0, L_2, /*hidden argument*/NULL);
		// _lineRenderer.SetPosition(1, endPoint);
		LineRenderer_t237E878F3E77C127A540DE7AC4681B3706727967 * L_3 = __this->get__lineRenderer_4();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_4 = ___endPoint1;
		NullCheck(L_3);
		LineRenderer_SetPosition_mD37DBE4B3E13A838FFD09289BC77DEDB423D620F(L_3, 1, L_4, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TempLine::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TempLine__ctor_mA67AC3BA60049DC27162AD92ABC718A8039C4428 (TempLine_t7B9ABE8DBB61E07EBA43C5C0CA97BC7214C61DBC * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity_Start_m34E4EC64CBA1ED9D6D728885EE9D2F30CC3C1936 (TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TouchDownGravity_Start_m34E4EC64CBA1ED9D6D728885EE9D2F30CC3C1936_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  V_0;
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
		List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * L_0 = __this->get_rigidbodyList_4();
		NullCheck(L_0);
		Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  L_1 = List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29(L_0, /*hidden argument*/List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29_RuntimeMethod_var);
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
			Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_2 = Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_inline((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_RuntimeMethod_var);
			// rigidbody2D.isKinematic = true;
			NullCheck(L_2);
			Rigidbody2D_set_isKinematic_m82FBA7C4F4EB2569AC77D4767061F9CE0F8C3FEB(L_2, (bool)1, /*hidden argument*/NULL);
		}

IL_001b:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			bool L_3 = Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957_RuntimeMethod_var);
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
		Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4_RuntimeMethod_var);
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
		LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * L_4 = Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53(__this, /*hidden argument*/Component_GetComponent_TisLineManager_tA2082DD0E526890137CB63339340AAF233E12A47_m3CA9C5F5848756DDC72D2461C565FDB79D60EC53_RuntimeMethod_var);
		LineManager_tA2082DD0E526890137CB63339340AAF233E12A47 * L_5 = L_4;
		NullCheck(L_5);
		OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * L_6 = L_5->get_onTouchDown_12();
		OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * L_7 = (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B *)il2cpp_codegen_object_new(OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B_il2cpp_TypeInfo_var);
		OnTouchDown__ctor_m73C7B8E2B41F6DB7BF8688AB3E27B4406C9E1CD7(L_7, __this, (intptr_t)((intptr_t)TouchDownGravity_OnTouchDown_m652A8AB99FFA3B6353CB607FC7C5D2F367211845_RuntimeMethod_var), /*hidden argument*/NULL);
		Delegate_t * L_8 = Delegate_Combine_m631D10D6CFF81AB4F237B9D549B235A54F45FA55(L_6, L_7, /*hidden argument*/NULL);
		NullCheck(L_5);
		L_5->set_onTouchDown_12(((OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B *)CastclassSealed((RuntimeObject*)L_8, OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B_il2cpp_TypeInfo_var)));
		// }
		return;
	}
}
// System.Void TouchDownGravity::OnTouchDown()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity_OnTouchDown_m652A8AB99FFA3B6353CB607FC7C5D2F367211845 (TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9 * __this, const RuntimeMethod* method)
{
	static bool s_Il2CppMethodInitialized;
	if (!s_Il2CppMethodInitialized)
	{
		il2cpp_codegen_initialize_method (TouchDownGravity_OnTouchDown_m652A8AB99FFA3B6353CB607FC7C5D2F367211845_MetadataUsageId);
		s_Il2CppMethodInitialized = true;
	}
	Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  V_0;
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
		List_1_t61A36FEC0532A7CC39DB1770BFA5C1967348FAC1 * L_0 = __this->get_rigidbodyList_4();
		NullCheck(L_0);
		Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F  L_1 = List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29(L_0, /*hidden argument*/List_1_GetEnumerator_m65E3639A65A00DD395AEC2CDECB171A3EED48D29_RuntimeMethod_var);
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
			Rigidbody2D_tD23204FEE9CB4A36737043B97FD409DE05D5DCE5 * L_2 = Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_inline((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_get_Current_m7AB937D29F86C8D0D97F5FC6F84A8C5EC53BE9A9_RuntimeMethod_var);
			// rigidbody2D.isKinematic = false;
			NullCheck(L_2);
			Rigidbody2D_set_isKinematic_m82FBA7C4F4EB2569AC77D4767061F9CE0F8C3FEB(L_2, (bool)0, /*hidden argument*/NULL);
		}

IL_001b:
		{
			// foreach (var rigidbody2D in rigidbodyList)
			bool L_3 = Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_MoveNext_m586AA740CC88E7CF052024F3048AA580E2E70957_RuntimeMethod_var);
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
		Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4((Enumerator_t2BE1C49D9C4AA64690B90C40A6696F8C8C85CF9F *)(&V_0), /*hidden argument*/Enumerator_Dispose_mF8C05394C226EC6FFE73040702D656E1F78901A4_RuntimeMethod_var);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TouchDownGravity__ctor_m9B034CECAC2A0ACB163AB485B6301E58BF014E02 (TouchDownGravity_t1A6774DBE6F57A4AA7738E019E44D9C993DAF8A9 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerEnter2D_mB1877B5A6E544BAB74ACC3075480177A836A9787 (TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * __this, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other0, const RuntimeMethod* method)
{
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B2_0 = NULL;
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B1_0 = NULL;
	{
		// onTriggerEnter?.Invoke(transform, other);
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_0 = __this->get_onTriggerEnter_4();
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m2F9F11C18624AC7B58AEEF944F8D21F234D8D5C6(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::OnTriggerStay2D(UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerStay2D_mBBB04D36C6EE8570289C5103294DA689AD3A647E (TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * __this, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other0, const RuntimeMethod* method)
{
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B2_0 = NULL;
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B1_0 = NULL;
	{
		// onTriggerStay?.Invoke(transform, other);
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_0 = __this->get_onTriggerStay_5();
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m2F9F11C18624AC7B58AEEF944F8D21F234D8D5C6(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::OnTriggerExit2D(UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener_OnTriggerExit2D_m0174267E0179F6965B8469E25E85435C061A3D8D (TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * __this, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other0, const RuntimeMethod* method)
{
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B2_0 = NULL;
	Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * G_B1_0 = NULL;
	{
		// onTriggerExit?.Invoke(transform, other);
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_0 = __this->get_onTriggerExit_6();
		Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * L_1 = L_0;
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
		Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * L_2 = Component_get_transform_mE8496EBC45BEB1BADB5F314960F1DF1C952FA11F(__this, /*hidden argument*/NULL);
		Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * L_3 = ___other0;
		NullCheck(G_B2_0);
		Callback_Invoke_m2F9F11C18624AC7B58AEEF944F8D21F234D8D5C6(G_B2_0, L_2, L_3, /*hidden argument*/NULL);
		// }
		return;
	}
}
// System.Void TriggerListener::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void TriggerListener__ctor_m5809AD3E7D9D2366B371D158719CD5524DC685EF (TriggerListener_tC1625D2C6F32BF04AB373B1A9477BF9B058F1A86 * __this, const RuntimeMethod* method)
{
	{
		MonoBehaviour__ctor_mC0995D847F6A95B1A553652636C38A2AA8B13BED(__this, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_mE8A52F9485FEC68539E9E273FEC082C9949DE178 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void ColliderListener_Callback::Invoke(UnityEngine.Transform,UnityEngine.Collision2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_mD082823451F4EAA6CFBCB852AE014E58C5351BD8 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other1, const RuntimeMethod* method)
{
	DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* delegateArrayToInvoke = __this->get_delegates_11();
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
				typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
			else
			{
				// closed
				typedef void (*FunctionPointerType) (void*, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
			}
		}
		else if (___parameterCount != 2)
		{
			// open
			if (il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker1< Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(targetMethod, ___self0, ___other1);
					else
						GenericVirtActionInvoker1< Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(targetMethod, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker1< Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), ___self0, ___other1);
					else
						VirtActionInvoker1< Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___other1) - 1), targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
			}
		}
		else
		{
			// closed
			if (il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (targetThis == NULL)
				{
					typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
				else if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
					else
						GenericVirtActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), targetThis, ___self0, ___other1);
					else
						VirtActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), targetThis, ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___self0) - 1), ___other1, targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (void*, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
				}
			}
		}
	}
}
// System.IAsyncResult ColliderListener_Callback::BeginInvoke(UnityEngine.Transform,UnityEngine.Collision2D,System.AsyncCallback,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* Callback_BeginInvoke_m57E86CF2D8E776699FF4DCBA94B0344C90289886 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collision2D_t95B5FD331CE95276D3658140844190B485D26564 * ___other1, AsyncCallback_tA7921BEF974919C46FF8F9D9867C567B200BB0EA * ___callback2, RuntimeObject * ___object3, const RuntimeMethod* method)
{
	void *__d_args[3] = {0};
	__d_args[0] = ___self0;
	__d_args[1] = ___other1;
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback2, (RuntimeObject*)___object3);
}
// System.Void ColliderListener_Callback::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_EndInvoke_m3E02E40BF4837CA470C0ECAA491837D1EEC05DA6 (Callback_tE1BD2B330D31047F3F0FF40DE73486F39FD1F589 * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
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
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0__ctor_mDC79E09AFAD100D92DEA6F63A1A2A72C7E8DA713 (U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * __this, const RuntimeMethod* method)
{
	{
		Object__ctor_m88880E0413421D13FD95325EDCE231707CE1F405(__this, /*hidden argument*/NULL);
		return;
	}
}
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::<StartTimer>b__0()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__0_m3577779F43CC6A071159D3B0EC9391E784A8036E (U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * __this, const RuntimeMethod* method)
{
	{
		// onComplete();
		Action_tAF41423D285AE0862865348CF6CE51CD085ABBA6 * L_0 = __this->get_onComplete_0();
		NullCheck(L_0);
		Action_Invoke_m3FFA5BE3D64F0FF8E1E1CB6F953913FADB5EB89E(L_0, /*hidden argument*/NULL);
		// HideText();
		CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * L_1 = __this->get_U3CU3E4__this_1();
		NullCheck(L_1);
		CountdownTimeManager_HideText_m3234C05504E9B62262A7BB6AEA93F9E5C3504399(L_1, /*hidden argument*/NULL);
		// }, time =>
		return;
	}
}
// System.Void CountdownTimeManager_<>c__DisplayClass4_0::<StartTimer>b__1(System.Single)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass4_0_U3CStartTimerU3Eb__1_m0E991AA01AF0F0AD345550D9FB1A30D719118428 (U3CU3Ec__DisplayClass4_0_t574DB2F48B0E8ACC8DE3D08B8F0535DAE6CD5142 * __this, float ___time0, const RuntimeMethod* method)
{
	int32_t V_0 = 0;
	{
		// int text = (int) (duration - time) + 1;
		float L_0 = __this->get_duration_2();
		float L_1 = ___time0;
		V_0 = ((int32_t)il2cpp_codegen_add((int32_t)(((int32_t)((int32_t)((float)il2cpp_codegen_subtract((float)L_0, (float)L_1))))), (int32_t)1));
		// SetText(text.ToString());
		CountdownTimeManager_tAECCD624C99E8661968E0D19C1E68FA5C5B44843 * L_2 = __this->get_U3CU3E4__this_1();
		String_t* L_3 = Int32_ToString_m340C0A14D16799421EFDF8A81C8A16FA76D48411((int32_t*)(&V_0), /*hidden argument*/NULL);
		NullCheck(L_2);
		CountdownTimeManager_SetText_m6DB19449D9D27B1AEFC1A104220D928032E851C7(L_2, L_3, /*hidden argument*/NULL);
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
// System.Void GameManager_<>c__DisplayClass13_0::.ctor()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0__ctor_m4C60245B47560A2411D3D00CEADE9E02BD2DD427 (U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * __this, const RuntimeMethod* method)
{
	{
		Object__ctor_m88880E0413421D13FD95325EDCE231707CE1F405(__this, /*hidden argument*/NULL);
		return;
	}
}
// System.Void GameManager_<>c__DisplayClass13_0::<NextLevel>b__0()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void U3CU3Ec__DisplayClass13_0_U3CNextLevelU3Eb__0_m2E7A2B85FCA296236B80536E36CEE03DB65566A1 (U3CU3Ec__DisplayClass13_0_t719F13876CC8BA9B7AE8BE49257ECC45DBA85E8A * __this, const RuntimeMethod* method)
{
	{
		// nextLevelObj.transform.DOMoveX(0, _movePageDuration).onComplete = () => _NextLevel(levelId, nextLevelObj);
		GameManager_t9013B33302D2B40A51D0E8059DEE0DC180218AA1 * L_0 = __this->get_U3CU3E4__this_0();
		String_t* L_1 = __this->get_levelId_1();
		GameObject_tC000A2E1A7CF1E10FD7BA08863287C072207C319 * L_2 = __this->get_nextLevelObj_2();
		NullCheck(L_0);
		GameManager__NextLevel_mFD4336CF82B21900A8F1E8C9FDCA2CDE46688E40(L_0, L_1, L_2, /*hidden argument*/NULL);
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
IL2CPP_EXTERN_C  void DelegatePInvokeWrapper_OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, const RuntimeMethod* method)
{
	typedef void (DEFAULT_CALL *PInvokeFunc)();
	PInvokeFunc il2cppPInvokeFunc = reinterpret_cast<PInvokeFunc>(il2cpp_codegen_get_method_pointer(((RuntimeDelegate*)__this)->method));

	// Native function invocation
	il2cppPInvokeFunc();

}
// System.Void LineManager_OnTouchDown::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown__ctor_m73C7B8E2B41F6DB7BF8688AB3E27B4406C9E1CD7 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void LineManager_OnTouchDown::Invoke()
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_Invoke_m53C7330A90EFA80022984637530FCCE83D6119B1 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, const RuntimeMethod* method)
{
	DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* delegateArrayToInvoke = __this->get_delegates_11();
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
			if (il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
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
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* OnTouchDown_BeginInvoke_m8CC27580B3CA10E3CC6545861FA726A3C92F9511 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, AsyncCallback_tA7921BEF974919C46FF8F9D9867C567B200BB0EA * ___callback0, RuntimeObject * ___object1, const RuntimeMethod* method)
{
	void *__d_args[1] = {0};
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback0, (RuntimeObject*)___object1);
}
// System.Void LineManager_OnTouchDown::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void OnTouchDown_EndInvoke_m71BC5946A066CB133FBAB63DE0331029EB6BD485 (OnTouchDown_tE22092821B27F7E8BB6CC3AC881C07CF84F7575B * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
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
// System.Void TriggerListener_Callback::.ctor(System.Object,System.IntPtr)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback__ctor_m58AA390F83649A0550069C97853C648C50BAE27C (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, RuntimeObject * ___object0, intptr_t ___method1, const RuntimeMethod* method)
{
	__this->set_method_ptr_0(il2cpp_codegen_get_method_pointer((RuntimeMethod*)___method1));
	__this->set_method_3(___method1);
	__this->set_m_target_2(___object0);
}
// System.Void TriggerListener_Callback::Invoke(UnityEngine.Transform,UnityEngine.Collider2D)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_Invoke_m2F9F11C18624AC7B58AEEF944F8D21F234D8D5C6 (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other1, const RuntimeMethod* method)
{
	DelegateU5BU5D_t677D8FE08A5F99E8EE49150B73966CD6E9BF7DB8* delegateArrayToInvoke = __this->get_delegates_11();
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
				typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
			}
			else
			{
				// closed
				typedef void (*FunctionPointerType) (void*, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
				((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
			}
		}
		else if (___parameterCount != 2)
		{
			// open
			if (il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker1< Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(targetMethod, ___self0, ___other1);
					else
						GenericVirtActionInvoker1< Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(targetMethod, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker1< Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), ___self0, ___other1);
					else
						VirtActionInvoker1< Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___other1) - 1), targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
			}
		}
		else
		{
			// closed
			if (il2cpp_codegen_method_is_virtual(targetMethod) && !il2cpp_codegen_object_is_of_sealed_type(targetThis) && il2cpp_codegen_delegate_has_invoker((Il2CppDelegate*)__this))
			{
				if (targetThis == NULL)
				{
					typedef void (*FunctionPointerType) (Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(___self0, ___other1, targetMethod);
				}
				else if (il2cpp_codegen_method_is_generic_instance(targetMethod))
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						GenericInterfaceActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
					else
						GenericVirtActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(targetMethod, targetThis, ___self0, ___other1);
				}
				else
				{
					if (il2cpp_codegen_method_is_interface_method(targetMethod))
						InterfaceActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), il2cpp_codegen_method_get_declaring_type(targetMethod), targetThis, ___self0, ___other1);
					else
						VirtActionInvoker2< Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * >::Invoke(il2cpp_codegen_method_get_slot(targetMethod), targetThis, ___self0, ___other1);
				}
			}
			else
			{
				if (targetThis == NULL && il2cpp_codegen_class_is_value_type(il2cpp_codegen_method_get_declaring_type(targetMethod)))
				{
					typedef void (*FunctionPointerType) (RuntimeObject*, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)((reinterpret_cast<RuntimeObject*>(___self0) - 1), ___other1, targetMethod);
				}
				else
				{
					typedef void (*FunctionPointerType) (void*, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 *, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 *, const RuntimeMethod*);
					((FunctionPointerType)targetMethodPointer)(targetThis, ___self0, ___other1, targetMethod);
				}
			}
		}
	}
}
// System.IAsyncResult TriggerListener_Callback::BeginInvoke(UnityEngine.Transform,UnityEngine.Collider2D,System.AsyncCallback,System.Object)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR RuntimeObject* Callback_BeginInvoke_mBA898CAA21DA0E56CB760826BB472BBD54F2FF24 (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, Transform_tA8193BB29D4D2C7EC04918F3ED1816345186C3F1 * ___self0, Collider2D_tDDBF081328B83D21D0BA3B5036D77B32528BA722 * ___other1, AsyncCallback_tA7921BEF974919C46FF8F9D9867C567B200BB0EA * ___callback2, RuntimeObject * ___object3, const RuntimeMethod* method)
{
	void *__d_args[3] = {0};
	__d_args[0] = ___self0;
	__d_args[1] = ___other1;
	return (RuntimeObject*)il2cpp_codegen_delegate_begin_invoke((RuntimeDelegate*)__this, __d_args, (RuntimeDelegate*)___callback2, (RuntimeObject*)___object3);
}
// System.Void TriggerListener_Callback::EndInvoke(System.IAsyncResult)
IL2CPP_EXTERN_C IL2CPP_METHOD_ATTR void Callback_EndInvoke_mA98115C7662F49020C71708D0E02C10CFC9F961B (Callback_t1E0D41720B2E29459006FDBB584B7E1370461F1A * __this, RuntimeObject* ___result0, const RuntimeMethod* method)
{
	il2cpp_codegen_delegate_end_invoke((Il2CppAsyncResult*) ___result0, 0);
}
#ifdef __clang__
#pragma clang diagnostic pop
#endif
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR void Vector3__ctor_m57495F692C6CE1CEF278CAD9A98221165D37E636_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E * __this, float ___x0, float ___y1, float ___z2, const RuntimeMethod* method)
{
	{
		float L_0 = ___x0;
		__this->set_x_2(L_0);
		float L_1 = ___y1;
		__this->set_y_3(L_1);
		float L_2 = ___z2;
		__this->set_z_4(L_2);
		return;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector3_op_Addition_mEE4F672B923CCB184C39AABCA33443DB218E50E0_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___a0, Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___b1, const RuntimeMethod* method)
{
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_0 = ___a0;
		float L_1 = L_0.get_x_2();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_2 = ___b1;
		float L_3 = L_2.get_x_2();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_4 = ___a0;
		float L_5 = L_4.get_y_3();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_6 = ___b1;
		float L_7 = L_6.get_y_3();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_8 = ___a0;
		float L_9 = L_8.get_z_4();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_10 = ___b1;
		float L_11 = L_10.get_z_4();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_12;
		memset((&L_12), 0, sizeof(L_12));
		Vector3__ctor_m57495F692C6CE1CEF278CAD9A98221165D37E636_inline((&L_12), ((float)il2cpp_codegen_add((float)L_1, (float)L_3)), ((float)il2cpp_codegen_add((float)L_5, (float)L_7)), ((float)il2cpp_codegen_add((float)L_9, (float)L_11)), /*hidden argument*/NULL);
		V_0 = L_12;
		goto IL_0030;
	}

IL_0030:
	{
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_13 = V_0;
		return L_13;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Implicit_mE407CAF7446E342E059B00AA9EDB301AEC5B7B1A_inline (Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  ___v0, const RuntimeMethod* method)
{
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_0 = ___v0;
		float L_1 = L_0.get_x_2();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_2 = ___v0;
		float L_3 = L_2.get_y_3();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_4;
		memset((&L_4), 0, sizeof(L_4));
		Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline((&L_4), L_1, L_3, /*hidden argument*/NULL);
		V_0 = L_4;
		goto IL_0015;
	}

IL_0015:
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_5 = V_0;
		return L_5;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  Vector2_op_Implicit_m4FA146E613DBFE6C1C4B0E9B461D622E6F2FC294_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___v0, const RuntimeMethod* method)
{
	Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___v0;
		float L_1 = L_0.get_x_0();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = ___v0;
		float L_3 = L_2.get_y_1();
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_4;
		memset((&L_4), 0, sizeof(L_4));
		Vector3__ctor_m57495F692C6CE1CEF278CAD9A98221165D37E636_inline((&L_4), L_1, L_3, (0.0f), /*hidden argument*/NULL);
		V_0 = L_4;
		goto IL_001a;
	}

IL_001a:
	{
		Vector3_t65B972D6A585A0A5B63153CF1177A90D3C90D65E  L_5 = V_0;
		return L_5;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Subtraction_m6E536A8C72FEAA37FF8D5E26E11D6E71EB59599A_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___b1, const RuntimeMethod* method)
{
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___a0;
		float L_1 = L_0.get_x_0();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = ___b1;
		float L_3 = L_2.get_x_0();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_4 = ___a0;
		float L_5 = L_4.get_y_1();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_6 = ___b1;
		float L_7 = L_6.get_y_1();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_8;
		memset((&L_8), 0, sizeof(L_8));
		Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline((&L_8), ((float)il2cpp_codegen_subtract((float)L_1, (float)L_3)), ((float)il2cpp_codegen_subtract((float)L_5, (float)L_7)), /*hidden argument*/NULL);
		V_0 = L_8;
		goto IL_0023;
	}

IL_0023:
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_9 = V_0;
		return L_9;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Multiply_m841D5292C48DAD9746A2F4EED9CE7A76CDB652EA_inline (float ___d0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a1, const RuntimeMethod* method)
{
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___a1;
		float L_1 = L_0.get_x_0();
		float L_2 = ___d0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_3 = ___a1;
		float L_4 = L_3.get_y_1();
		float L_5 = ___d0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_6;
		memset((&L_6), 0, sizeof(L_6));
		Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline((&L_6), ((float)il2cpp_codegen_multiply((float)L_1, (float)L_2)), ((float)il2cpp_codegen_multiply((float)L_4, (float)L_5)), /*hidden argument*/NULL);
		V_0 = L_6;
		goto IL_0019;
	}

IL_0019:
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_7 = V_0;
		return L_7;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  Vector2_op_Addition_m5EACC2AEA80FEE29F380397CF1F4B11D04BE71CC_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___a0, Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  ___b1, const RuntimeMethod* method)
{
	Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  V_0;
	memset((&V_0), 0, sizeof(V_0));
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_0 = ___a0;
		float L_1 = L_0.get_x_0();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_2 = ___b1;
		float L_3 = L_2.get_x_0();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_4 = ___a0;
		float L_5 = L_4.get_y_1();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_6 = ___b1;
		float L_7 = L_6.get_y_1();
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_8;
		memset((&L_8), 0, sizeof(L_8));
		Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline((&L_8), ((float)il2cpp_codegen_add((float)L_1, (float)L_3)), ((float)il2cpp_codegen_add((float)L_5, (float)L_7)), /*hidden argument*/NULL);
		V_0 = L_8;
		goto IL_0023;
	}

IL_0023:
	{
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_9 = V_0;
		return L_9;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  List_1_get_Item_m3E1AEDD64868D9F6901AFBF0FA6B0A7A0001BA1E_gshared_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, int32_t ___index0, const RuntimeMethod* method)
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
		ThrowHelper_ThrowArgumentOutOfRangeException_m4841366ABC2B2AFA37C10900551D7E07522C0929(/*hidden argument*/NULL);
	}

IL_000e:
	{
		Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA* L_2 = (Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA*)__this->get__items_1();
		int32_t L_3 = ___index0;
		Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9  L_4 = IL2CPP_ARRAY_UNSAFE_LOAD((Vector2U5BU5D_tE0F58A2D6D8592B5EC37D9CDEF09103A02E5D7FA*)L_2, (int32_t)L_3);
		return L_4;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR int32_t List_1_get_Count_mD6469330B5381EC92DDF375773100F6372E6114C_gshared_inline (List_1_t400048180333F4A09A4A727C9A666AA5D2BB27A9 * __this, const RuntimeMethod* method)
{
	{
		int32_t L_0 = (int32_t)__this->get__size_2();
		return L_0;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR int32_t List_1_get_Count_m5D847939ABB9A78203B062CAFFE975792174D00F_gshared_inline (List_1_t3F94120C77410A62EAE48421CF166B83AB95A2F5 * __this, const RuntimeMethod* method)
{
	{
		int32_t L_0 = (int32_t)__this->get__size_2();
		return L_0;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR RuntimeObject * Enumerator_get_Current_m9C4EBBD2108B51885E750F927D7936290C8E20EE_gshared_inline (Enumerator_tB6009981BD4E3881E3EC83627255A24198F902D6 * __this, const RuntimeMethod* method)
{
	{
		RuntimeObject * L_0 = (RuntimeObject *)__this->get_current_3();
		return L_0;
	}
}
IL2CPP_MANAGED_FORCE_INLINE IL2CPP_METHOD_ATTR void Vector2__ctor_m9F1F2D5EB5D1FF7091BB527AC8A72CBB309D115E_inline (Vector2_tBB32F2736AEC229A7BFBCE18197EC0F6AC7EC2D9 * __this, float ___x0, float ___y1, const RuntimeMethod* method)
{
	{
		float L_0 = ___x0;
		__this->set_x_0(L_0);
		float L_1 = ___y1;
		__this->set_y_1(L_1);
		return;
	}
}
