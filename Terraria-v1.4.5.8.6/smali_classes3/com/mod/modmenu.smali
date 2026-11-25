.class public Lcom/mod/modmenu;
.super Ljava/lang/Object;
.source "modmenu.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mod/modmenu$ResultFragment;
    }
.end annotation


# static fields
.field private static btn:Landroid/widget/Button;

.field private static filebtn:Landroid/widget/Button;

.field private static menu:Landroid/widget/LinearLayout;

.field private static menuOpen:Z

.field private static runbtn:Landroid/widget/Button;

.field private static wm:Landroid/view/WindowManager;


# direct methods
.method static bridge synthetic -$$Nest$sfgetbtn()Landroid/widget/Button;
    .registers 1

    sget-object v0, Lcom/mod/modmenu;->btn:Landroid/widget/Button;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetfilebtn()Landroid/widget/Button;
    .registers 1

    sget-object v0, Lcom/mod/modmenu;->filebtn:Landroid/widget/Button;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmenu()Landroid/widget/LinearLayout;
    .registers 1

    sget-object v0, Lcom/mod/modmenu;->menu:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetmenuOpen()Z
    .registers 1

    sget-boolean v0, Lcom/mod/modmenu;->menuOpen:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetrunbtn()Landroid/widget/Button;
    .registers 1

    sget-object v0, Lcom/mod/modmenu;->runbtn:Landroid/widget/Button;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetwm()Landroid/view/WindowManager;
    .registers 1

    sget-object v0, Lcom/mod/modmenu;->wm:Landroid/view/WindowManager;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputbtn(Landroid/widget/Button;)V
    .registers 1

    sput-object p0, Lcom/mod/modmenu;->btn:Landroid/widget/Button;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputfilebtn(Landroid/widget/Button;)V
    .registers 1

    sput-object p0, Lcom/mod/modmenu;->filebtn:Landroid/widget/Button;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmenu(Landroid/widget/LinearLayout;)V
    .registers 1

    sput-object p0, Lcom/mod/modmenu;->menu:Landroid/widget/LinearLayout;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputmenuOpen(Z)V
    .registers 1

    sput-boolean p0, Lcom/mod/modmenu;->menuOpen:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputrunbtn(Landroid/widget/Button;)V
    .registers 1

    sput-object p0, Lcom/mod/modmenu;->runbtn:Landroid/widget/Button;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputwm(Landroid/view/WindowManager;)V
    .registers 1

    sput-object p0, Lcom/mod/modmenu;->wm:Landroid/view/WindowManager;

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 35
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mod/modmenu;->menuOpen:Z

    .line 38
    const-string v0, "mod"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 39
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static loadMenu(Landroid/app/Activity;)V
    .registers 2

    .line 103
    new-instance v0, Lcom/mod/modmenu$1;

    invoke-direct {v0, p0}, Lcom/mod/modmenu$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 180
    return-void
.end method

.method public static native loadZip(Ljava/lang/String;)V
.end method

.method public static native runMod()V
.end method

.method public static native testop()V
.end method
