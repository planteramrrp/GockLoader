.class public final enum Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unity3d/player/UnityPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SynchronizationTimeout"
.end annotation


# static fields
.field public static final synthetic $VALUES:[Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

.field public static final enum Destroy:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

.field public static final enum Pause:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

.field public static final enum SurfaceDetach:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;


# instance fields
.field public m_TimeoutMilliseconds:I

.field public final value:I


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    const v0, 0x52

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    new-instance v0, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    const-string v1, "Pause"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->Pause:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    new-instance v1, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    const/4 v3, 0x0

    sget-object v3, Lcom/google/firebase/hq/MLKzzoGR;->BZHRcDkXzjBeV:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->SurfaceDetach:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    new-instance v3, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    const/4 v5, 0x0

    sget-object v5, Lcom/google/firebase/hq/MLKzzoGR;->wkQQ:Ljava/lang/String;

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->Destroy:Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->$VALUES:[Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->value:I

    const/16 p1, 0x7d0

    iput p1, p0, Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;->m_TimeoutMilliseconds:I

    return-void
.end method

.method public static native setTimeoutForAll(I)V
.end method

.method public static native valueOf(Ljava/lang/String;)Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;
.end method

.method public static native values()[Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;
.end method


# virtual methods
.method public native getTimeout()I
.end method

.method public native setTimeout(I)V
.end method
