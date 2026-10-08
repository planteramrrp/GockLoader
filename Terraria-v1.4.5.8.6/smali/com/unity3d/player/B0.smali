.class public final Lcom/unity3d/player/B0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x2

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/B0;->a:Lcom/unity3d/player/UnityPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native surfaceChanged(Landroid/view/SurfaceHolder;III)V
.end method

.method public final native surfaceCreated(Landroid/view/SurfaceHolder;)V
.end method

.method public final native surfaceDestroyed(Landroid/view/SurfaceHolder;)V
.end method
