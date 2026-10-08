.class public Lcom/unity3d/player/MultiWindowSupport;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static s_LastMultiWindowMode:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3b

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native isInMultiWindowMode(Landroid/app/Activity;)Z
.end method

.method public static native isMultiWindowModeChangedToTrue(Landroid/app/Activity;)Z
.end method

.method public static native saveMultiWindowMode(Landroid/app/Activity;)V
.end method
