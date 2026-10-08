.class public final Lcom/unity3d/player/Z;
.super Landroid/database/ContentObserver;
.source "SourceFile"


# instance fields
.field public a:Lcom/unity3d/player/Y;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x42

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/unity3d/player/Y;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lcom/unity3d/player/Z;->a:Lcom/unity3d/player/Y;

    return-void
.end method


# virtual methods
.method public final native deliverSelfNotifications()Z
.end method

.method public final native onChange(Z)V
.end method
