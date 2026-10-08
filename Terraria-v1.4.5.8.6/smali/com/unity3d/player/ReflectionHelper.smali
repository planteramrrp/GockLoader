.class public final Lcom/unity3d/player/ReflectionHelper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static LOG:Z

.field public static final LOGV:Z

.field public static a:[Lcom/unity3d/player/H;

.field public static b:J

.field public static c:J

.field public static d:Z


# direct methods
.method public static bridge synthetic -$$Nest$sfgetb()J
    .locals 2

    sget-wide v0, Lcom/unity3d/player/ReflectionHelper;->b:J

    return-wide v0
.end method

.method public static bridge synthetic -$$Nest$smnativeProxyFinalize(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/unity3d/player/ReflectionHelper;->nativeProxyFinalize(J)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$smnativeProxyInvoke(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/unity3d/player/ReflectionHelper;->nativeProxyInvoke(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$smnativeProxyJNIFreeGCHandle(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/unity3d/player/ReflectionHelper;->nativeProxyJNIFreeGCHandle(J)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$smnativeProxyLogJNIInvokeException(J)V
    .locals 0

    invoke-static {p0, p1}, Lcom/unity3d/player/ReflectionHelper;->nativeProxyLogJNIInvokeException(J)V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x2f

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    const/16 v0, 0x1000

    new-array v0, v0, [Lcom/unity3d/player/H;

    sput-object v0, Lcom/unity3d/player/ReflectionHelper;->a:[Lcom/unity3d/player/H;

    return-void
.end method

.method public static native a(Ljava/lang/Class;[Ljava/lang/Class;[Ljava/lang/Class;)F
.end method

.method public static native a(Ljava/lang/String;[I)Ljava/lang/Class;
.end method

.method public static native declared-synchronized a(Lcom/unity3d/player/H;)Z
.end method

.method public static native a(Ljava/lang/String;)[Ljava/lang/Class;
.end method

.method public static native declared-synchronized beginProxyCall(J)Z
.end method

.method public static native createInvocationError(JZ)Ljava/lang/Object;
.end method

.method public static native declared-synchronized endProxyCall()V
.end method

.method public static native declared-synchronized endUnityLaunch()V
.end method

.method public static native getConstructorID(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Constructor;
.end method

.method public static native getFieldID(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/reflect/Field;
.end method

.method public static native getFieldSignature(Ljava/lang/reflect/Field;)Ljava/lang/String;
.end method

.method public static native getMethodID(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/reflect/Method;
.end method

.method public static native nativeProxyFinalize(J)V
.end method

.method public static native nativeProxyInvoke(JLjava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public static native nativeProxyJNIFreeGCHandle(J)V
.end method

.method public static native nativeProxyLogJNIInvokeException(J)V
.end method

.method public static native newProxyInstance(Lcom/unity3d/player/UnityPlayer;JLjava/lang/Class;)Ljava/lang/Object;
.end method

.method public static native newProxyInstance(Lcom/unity3d/player/UnityPlayer;J[Ljava/lang/Class;)Ljava/lang/Object;
.end method
