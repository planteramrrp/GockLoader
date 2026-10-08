.class public Lcom/unity3d/player/OrientationLockListener;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/Y;


# instance fields
.field public a:Lcom/unity3d/player/a0;

.field public b:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x20

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/OrientationLockListener;->b:Landroid/content/Context;

    new-instance v0, Lcom/unity3d/player/a0;

    invoke-direct {v0, p1}, Lcom/unity3d/player/a0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/unity3d/player/OrientationLockListener;->a:Lcom/unity3d/player/a0;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const/4 v0, 0x0

    sget-object v0, Lcom/google/android/gms/common/logging/eAF/hIMZneJvJEF;->lqpHZvqVmz:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/unity3d/player/OrientationLockListener;->nativeUpdateOrientationLockState(I)V

    iget-object p1, p0, Lcom/unity3d/player/OrientationLockListener;->a:Lcom/unity3d/player/a0;

    invoke-virtual {p1, p0}, Lcom/unity3d/player/a0;->a(Lcom/unity3d/player/Y;)V

    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native b()V
.end method

.method public final native nativeUpdateOrientationLockState(I)V
.end method
