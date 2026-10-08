.class public final Lcom/unity3d/player/r;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x6f

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/v;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/r;->a:Lcom/unity3d/player/v;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
.end method

.method public native onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
.end method
