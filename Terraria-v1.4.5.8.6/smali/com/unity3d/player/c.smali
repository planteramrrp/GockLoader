.class public abstract Lcom/unity3d/player/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[I

.field public static b:Landroid/widget/ProgressBar; = null

.field public static c:Landroid/view/View; = null

.field public static d:I = -0x1


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x4a

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/unity3d/player/c;->a:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x101007a
        0x1010289
        0x1010079
        0x1010288
    .end array-data
.end method

.method public static native a()V
.end method

.method public static native a(Landroid/app/Activity;Lcom/unity3d/player/UnityPlayer;I)V
.end method
