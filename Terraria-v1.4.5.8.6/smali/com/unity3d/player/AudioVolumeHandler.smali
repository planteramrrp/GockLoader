.class public Lcom/unity3d/player/AudioVolumeHandler;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/o;


# instance fields
.field public a:Lcom/unity3d/player/p;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x1

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/unity3d/player/p;

    invoke-direct {v0, p1}, Lcom/unity3d/player/p;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/unity3d/player/AudioVolumeHandler;->a:Lcom/unity3d/player/p;

    invoke-virtual {v0, p0}, Lcom/unity3d/player/p;->a(Lcom/unity3d/player/o;)V

    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native onAudioVolumeChanged(I)V
.end method
