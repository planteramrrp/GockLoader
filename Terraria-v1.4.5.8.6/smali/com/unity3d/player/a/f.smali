.class public final Lcom/unity3d/player/a/f;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field final a:I

.field final b:I

.field c:Landroid/graphics/Bitmap;

.field d:Landroid/graphics/Bitmap;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x4c

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/unity3d/player/a/f;->a:I

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "unity_static_splash"

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/sqlite/AZe/sRXqOoDAnKbizi;->jarSpYfHo:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, p2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/unity3d/player/a/f;->b:I

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->forceLayout()V

    :cond_0
    return-void
.end method


# virtual methods
.method public final native onDetachedFromWindow()V
.end method

.method public final native onLayout(ZIIII)V
.end method
