.class public final Lcom/unity3d/player/p;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/media/AudioManager;

.field public c:Lcom/unity3d/player/n;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x63

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/p;->a:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/unity3d/player/p;->b:Landroid/media/AudioManager;

    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native a(Lcom/unity3d/player/o;)V
.end method
