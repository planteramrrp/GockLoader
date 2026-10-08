.class public final Lcom/unity3d/player/n;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public final a:Lcom/unity3d/player/o;

.field public final b:Landroid/media/AudioManager;

.field public final c:I

.field public d:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x60

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Landroid/media/AudioManager;Lcom/unity3d/player/o;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/unity3d/player/n;->b:Landroid/media/AudioManager;

    const/4 p1, 0x3

    iput p1, p0, Lcom/unity3d/player/n;->c:I

    iput-object p3, p0, Lcom/unity3d/player/n;->a:Lcom/unity3d/player/o;

    invoke-virtual {p2, p1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/n;->d:I

    return-void
.end method


# virtual methods
.method public final native deliverSelfNotifications()Z
.end method

.method public final native onChange(ZLandroid/net/Uri;)V
.end method
