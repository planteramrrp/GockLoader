.class public Lcom/unity3d/player/PermissionFragment;
.super Landroid/app/Fragment;
.source "SourceFile"


# static fields
.field public static final PERMISSION_NAMES:Ljava/lang/String; = "PermissionNames"

.field public static final UNITY_PERMISSION_REQUEST_CODE:I = 0x178e9


# instance fields
.field public final m_Activity:Landroid/app/Activity;

.field public final m_Looper:Landroid/os/Looper;

.field public final m_ResultCallbacks:Lcom/unity3d/player/IPermissionRequestCallbacks;


# direct methods
.method public static bridge synthetic -$$Nest$mreportAllDenied(Lcom/unity3d/player/PermissionFragment;[Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/PermissionFragment;->reportAllDenied([Ljava/lang/String;)V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x22

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/PermissionFragment;->m_ResultCallbacks:Lcom/unity3d/player/IPermissionRequestCallbacks;

    iput-object v0, p0, Lcom/unity3d/player/PermissionFragment;->m_Activity:Landroid/app/Activity;

    iput-object v0, p0, Lcom/unity3d/player/PermissionFragment;->m_Looper:Landroid/os/Looper;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/unity3d/player/IPermissionRequestCallbacks;)V
    .locals 0

    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    iput-object p2, p0, Lcom/unity3d/player/PermissionFragment;->m_ResultCallbacks:Lcom/unity3d/player/IPermissionRequestCallbacks;

    iput-object p1, p0, Lcom/unity3d/player/PermissionFragment;->m_Activity:Landroid/app/Activity;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/PermissionFragment;->m_Looper:Landroid/os/Looper;

    return-void
.end method

.method private native reportAllDenied([Ljava/lang/String;)V
.end method


# virtual methods
.method public native onCreate(Landroid/os/Bundle;)V
.end method

.method public native onRequestPermissionsResult(I[Ljava/lang/String;[I)V
.end method
