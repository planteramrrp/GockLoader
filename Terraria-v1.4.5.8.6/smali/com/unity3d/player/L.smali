.class public final Lcom/unity3d/player/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/M;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x38

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/M;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/L;->a:Lcom/unity3d/player/M;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
.end method
