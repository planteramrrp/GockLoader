.class public final Lcom/unity3d/player/s;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x69

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/v;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/s;->a:Lcom/unity3d/player/v;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onClosed(Landroid/hardware/camera2/CameraDevice;)V
.end method

.method public final native onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
.end method

.method public final native onError(Landroid/hardware/camera2/CameraDevice;I)V
.end method

.method public final native onOpened(Landroid/hardware/camera2/CameraDevice;)V
.end method
