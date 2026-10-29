.class public final synthetic Lcom/mod/modmenu$1$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/mod/modmenu$1;"
    method = "lambda$run$2"
    proto = "(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Landroid/view/WindowManager$LayoutParams;

.field public final synthetic f$1:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method public synthetic constructor <init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager$LayoutParams;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mod/modmenu$1$2;->f$0:Landroid/view/WindowManager$LayoutParams;

    iput-object p2, p0, Lcom/mod/modmenu$1$2;->f$1:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/mod/modmenu$1$2;->f$0:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/mod/modmenu$1$2;->f$1:Landroid/view/WindowManager$LayoutParams;

    invoke-static {v0, v1, p1}, Lcom/mod/modmenu$1;->lambda$run$2(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V

    return-void
.end method
