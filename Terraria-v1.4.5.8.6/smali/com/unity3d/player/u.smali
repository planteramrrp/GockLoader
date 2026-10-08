.class public final Lcom/unity3d/player/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x95

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/v;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/u;->a:Lcom/unity3d/player/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onFrameAvailable(Landroid/graphics/SurfaceTexture;)V
.end method
