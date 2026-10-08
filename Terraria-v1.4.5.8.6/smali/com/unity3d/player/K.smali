.class public final Lcom/unity3d/player/K;
.super Landroid/widget/RelativeLayout;
.source "SourceFile"


# instance fields
.field public a:Landroid/widget/Button;

.field public b:Landroid/widget/EditText;

.field public c:Landroid/content/Context;

.field public d:Landroid/graphics/Rect;

.field public e:Landroid/graphics/Rect;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3e

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/unity3d/player/K;->b:Landroid/widget/EditText;

    iput-object p1, p0, Lcom/unity3d/player/K;->c:Landroid/content/Context;

    new-instance p1, Landroid/graphics/Rect;

    const/16 p2, 0x10

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/unity3d/player/K;->d:Landroid/graphics/Rect;

    new-instance p1, Landroid/graphics/Rect;

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2, p2, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/unity3d/player/K;->e:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/unity3d/player/K;->createUI()V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method


# virtual methods
.method protected native createUI()V
.end method

.method public final native setOnClickListener(Landroid/view/View$OnClickListener;)V
.end method
