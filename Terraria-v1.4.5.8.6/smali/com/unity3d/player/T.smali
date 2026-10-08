.class public final Lcom/unity3d/player/T;
.super Lcom/unity3d/player/M;
.source "SourceFile"


# instance fields
.field public g:Z

.field public h:Landroid/os/Handler;

.field public i:Ljava/lang/Runnable;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x54

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/M;-><init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/unity3d/player/T;->g:Z

    return-void
.end method


# virtual methods
.method public final native a(Z)V
.end method

.method public final native c()V
.end method

.method protected native createEditText(Lcom/unity3d/player/M;)Landroid/widget/EditText;
.end method

.method public final native d()Z
.end method

.method public final native e()V
.end method
