.class public final Lcom/unity3d/player/B;
.super Lcom/unity3d/player/A;
.source "SourceFile"


# instance fields
.field public d:Landroid/window/OnBackInvokedCallback;

.field public e:Landroid/window/OnBackInvokedDispatcher;

.field public f:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/window/OnBackInvokedDispatcher;ILjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p3}, Lcom/unity3d/player/A;-><init>(Ljava/lang/Runnable;)V

    const/4 p3, 0x0

    iput-object p3, p0, Lcom/unity3d/player/B;->d:Landroid/window/OnBackInvokedCallback;

    iput p2, p0, Lcom/unity3d/player/B;->f:I

    iput-object p1, p0, Lcom/unity3d/player/B;->e:Landroid/window/OnBackInvokedDispatcher;

    return-void
.end method

.method public static native a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/A;
.end method


# virtual methods
.method protected native registerOnBackPressedCallback()V
.end method

.method protected native unregisterOnBackPressedCallback()V
.end method
