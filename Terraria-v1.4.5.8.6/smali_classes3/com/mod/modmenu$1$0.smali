.class public final synthetic Lcom/mod/modmenu$1$0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation runtime Lcom/android/tools/r8/annotations/LambdaMethod;
    holder = "Lcom/mod/modmenu$1;"
    method = "lambda$run$0"
    proto = "(Lcom/mod/modmenu$ResultFragment;Landroid/view/View;)V"
.end annotation


# instance fields
.field public final synthetic f$0:Lcom/mod/modmenu$ResultFragment;


# direct methods
.method public synthetic constructor <init>(Lcom/mod/modmenu$ResultFragment;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mod/modmenu$1$0;->f$0:Lcom/mod/modmenu$ResultFragment;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mod/modmenu$1$0;->f$0:Lcom/mod/modmenu$ResultFragment;

    invoke-static {v0, p1}, Lcom/mod/modmenu$1;->lambda$run$0(Lcom/mod/modmenu$ResultFragment;Landroid/view/View;)V

    return-void
.end method
