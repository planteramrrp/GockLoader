.class public Lcom/android/support/Launcher;
.super Landroid/app/Service;
.source "Launcher.java"


# instance fields
.field menu:Lcom/android/support/Menu;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private Thread()V
    .locals 2

    invoke-direct {p0}, Lcom/android/support/Launcher;->isNotInGame()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/android/support/Menu;->setVisibility(I)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/support/Menu;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/android/support/Launcher;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/support/Launcher;

    invoke-direct {p0}, Lcom/android/support/Launcher;->Thread()V

    return-void
.end method

.method private isNotInGame()Z
    .locals 3

    new-instance v0, Landroid/app/ActivityManager$RunningAppProcessInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .local v0, "runningAppProcessInfo":Landroid/app/ActivityManager$RunningAppProcessInfo;
    invoke-static {v0}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    iget v1, v0, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    const/16 v2, 0x64

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    new-instance v0, Lcom/android/support/Menu;

    invoke-direct {v0, p0}, Lcom/android/support/Menu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    iget-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    invoke-virtual {v0}, Lcom/android/support/Menu;->SetWindowManagerWindowService()V

    iget-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    invoke-virtual {v0}, Lcom/android/support/Menu;->ShowMenu()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .local v0, "handler":Landroid/os/Handler;
    new-instance v1, Lcom/android/support/Launcher$1;

    invoke-direct {v1, p0, v0}, Lcom/android/support/Launcher$1;-><init>(Lcom/android/support/Launcher;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-object v0, p0, Lcom/android/support/Launcher;->menu:Lcom/android/support/Menu;

    invoke-virtual {v0}, Lcom/android/support/Menu;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "i"    # I
    .param p3, "i2"    # I

    const/4 v0, 0x2

    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 2
    .param p1, "intent"    # Landroid/content/Intent;

    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    const-wide/16 v0, 0x64

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    invoke-virtual {p0}, Lcom/android/support/Launcher;->stopSelf()V

    return-void
.end method
