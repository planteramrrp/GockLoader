.class public final Lcom/unity3d/player/W;
.super Landroid/widget/EditText;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/M;

.field public final synthetic b:Lcom/unity3d/player/X;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x46

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/X;Landroid/content/Context;Lcom/unity3d/player/M;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/W;->b:Lcom/unity3d/player/X;

    iput-object p3, p0, Lcom/unity3d/player/W;->a:Lcom/unity3d/player/M;

    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final native onKeyPreIme(ILandroid/view/KeyEvent;)Z
.end method

.method public final native onWindowFocusChanged(Z)V
.end method
