.class public final Lcom/unity3d/player/P;
.super Landroid/app/Dialog;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/unity3d/player/UnityPlayer;

.field public c:Lcom/unity3d/player/K;

.field public d:Lcom/unity3d/player/M;

.field public e:Lcom/unity3d/player/A;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x21

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/P;->c:Lcom/unity3d/player/K;

    iput-object v0, p0, Lcom/unity3d/player/P;->d:Lcom/unity3d/player/M;

    iput-object v0, p0, Lcom/unity3d/player/P;->e:Lcom/unity3d/player/A;

    iput-object p1, p0, Lcom/unity3d/player/P;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/unity3d/player/P;->b:Lcom/unity3d/player/UnityPlayer;

    return-void
.end method


# virtual methods
.method public final native a()Landroid/graphics/Rect;
.end method

.method public final native a(Lcom/unity3d/player/M;ZZ)V
.end method

.method public final native a(Z)V
.end method

.method public final native b()V
.end method

.method protected native createSoftInputView(Landroid/widget/EditText;)Lcom/unity3d/player/K;
.end method

.method public final native dispatchTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public final native onBackPressed()V
.end method

.method public final native onClick(Landroid/view/View;)V
.end method

.method public final native onStop()V
.end method
