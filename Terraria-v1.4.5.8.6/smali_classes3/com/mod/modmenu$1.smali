.class Lcom/mod/modmenu$1;
.super Ljava/lang/Object;
.source "modmenu.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mod/modmenu;->loadMenu(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 103
    iput-object p1, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Lcom/mod/modmenu$ResultFragment;Landroid/view/View;)V
    .registers 3

    .line 153
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 154
    const-string v0, "*/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 155
    const-string v0, ".tl pls~"

    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 156
    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/mod/modmenu$ResultFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 157
    return-void
.end method

.method static synthetic lambda$run$1(Landroid/view/View;)V
    .registers 1

    .line 159
    invoke-static {}, Lcom/mod/modmenu;->runMod()V

    .line 160
    return-void
.end method

.method static synthetic lambda$run$2(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager$LayoutParams;Landroid/view/View;)V
    .registers 4

    .line 162
    invoke-static {}, Lcom/mod/modmenu;->testop()V

    .line 164
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenuOpen()Z

    move-result p2

    if-nez p2, :cond_2f

    .line 165
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p2

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-interface {p2, v0, p0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p0

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetbtn()Landroid/widget/Button;

    move-result-object p2

    invoke-interface {p0, p2}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 168
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p0

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetbtn()Landroid/widget/Button;

    move-result-object p2

    invoke-interface {p0, p2, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    const/4 p0, 0x1

    invoke-static {p0}, Lcom/mod/modmenu;->-$$Nest$sfputmenuOpen(Z)V

    goto :goto_3e

    .line 172
    :cond_2f
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object p0

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V

    .line 173
    const/4 p0, 0x0

    invoke-static {p0}, Lcom/mod/modmenu;->-$$Nest$sfputmenuOpen(Z)V

    .line 175
    :goto_3e
    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    .line 106
    new-instance v0, Lcom/mod/modmenu$ResultFragment;

    invoke-direct {v0}, Lcom/mod/modmenu$ResultFragment;-><init>()V

    .line 107
    iget-object v1, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    const-string v2, "ResultFragment"

    invoke-virtual {v1, v0, v2}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 108
    iget-object v1, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentManager;->executePendingTransactions()Z

    .line 110
    iget-object v1, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-static {v1}, Lcom/mod/modmenu;->-$$Nest$sfputwm(Landroid/view/WindowManager;)V

    .line 112
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/mod/modmenu;->-$$Nest$sfputbtn(Landroid/widget/Button;)V

    .line 113
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetbtn()Landroid/widget/Button;

    move-result-object v1

    const-string v2, "Mods"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 115
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/mod/modmenu;->-$$Nest$sfputmenu(Landroid/widget/LinearLayout;)V

    .line 116
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 117
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 118
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v3, 0x32

    const/16 v4, 0x64

    invoke-virtual {v1, v3, v4, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 119
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 121
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 122
    const-string v2, "Meow"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/mod/modmenu;->-$$Nest$sfputfilebtn(Landroid/widget/Button;)V

    .line 126
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetfilebtn()Landroid/widget/Button;

    move-result-object v1

    const-string v2, "Load Mod"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 127
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetfilebtn()Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 129
    new-instance v1, Landroid/widget/Button;

    iget-object v2, p0, Lcom/mod/modmenu$1;->val$activity:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-static {v1}, Lcom/mod/modmenu;->-$$Nest$sfputrunbtn(Landroid/widget/Button;)V

    .line 130
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetrunbtn()Landroid/widget/Button;

    move-result-object v1

    const-string v2, "Run Mod~"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 131
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetmenu()Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetrunbtn()Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 133
    new-instance v3, Landroid/view/WindowManager$LayoutParams;

    const/16 v7, 0x8

    const/4 v8, -0x3

    const/4 v4, -0x2

    const/4 v5, -0x2

    const/4 v6, 0x2

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 140
    new-instance v4, Landroid/view/WindowManager$LayoutParams;

    const/16 v8, 0x8

    const/4 v9, -0x3

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, 0x2

    invoke-direct/range {v4 .. v9}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 148
    const/16 v1, 0x51

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 149
    const/4 v1, 0x0

    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->x:I

    .line 150
    iput v1, v3, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 152
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetfilebtn()Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/mod/modmenu$1$0;

    invoke-direct {v2, v0}, Lcom/mod/modmenu$1$0;-><init>(Lcom/mod/modmenu$ResultFragment;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetrunbtn()Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/mod/modmenu$1$1;

    invoke-direct {v1}, Lcom/mod/modmenu$1$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetbtn()Landroid/widget/Button;

    move-result-object v0

    new-instance v1, Lcom/mod/modmenu$1$2;

    invoke-direct {v1, v4, v3}, Lcom/mod/modmenu$1$2;-><init>(Landroid/view/WindowManager$LayoutParams;Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetwm()Landroid/view/WindowManager;

    move-result-object v0

    invoke-static {}, Lcom/mod/modmenu;->-$$Nest$sfgetbtn()Landroid/widget/Button;

    move-result-object v1

    invoke-interface {v0, v1, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    return-void
.end method
