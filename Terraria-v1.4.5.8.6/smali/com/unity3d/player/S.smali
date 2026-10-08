.class public final Lcom/unity3d/player/S;
.super Landroid/widget/EditText;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/M;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x29

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/M;)V
    .locals 0

    iput-object p2, p0, Lcom/unity3d/player/S;->a:Lcom/unity3d/player/M;

    invoke-direct {p0, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final native onEditorAction(I)V
.end method

.method public final native onKeyPreIme(ILandroid/view/KeyEvent;)Z
.end method

.method protected native onSelectionChanged(II)V
.end method
