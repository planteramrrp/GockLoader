.class public Lcom/unity3d/player/UnityPlayerActivity;
.super Landroid/app/Activity;
.source "UnityPlayerActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnGenericMotionListener;
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;


# instance fields
.field public MouseInside:Z

.field public MouseMode:I

.field public PressedStates:[Z

.field public mUnityPlayer:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x5a

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseMode:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->MouseInside:Z

    const/16 v0, 0x14a

    new-array v0, v0, [Z

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayerActivity;->PressedStates:[Z

    return-void
.end method

.method public static synthetic destroy$001(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->destroy()V

    return-void
.end method

.method public static synthetic getApplicationContext$015(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Context;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getAttributes$011(Landroid/view/Window;)Landroid/view/WindowManager$LayoutParams;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getBaseContext$018(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Context;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getDisplay$012(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/view/Display;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getDisplay()Landroid/view/Display;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getIntent$003(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getIntent$006(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getPackageManager$016(Landroid/content/Context;)Landroid/content/pm/PackageManager;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getStringExtra$004(Landroid/content/Intent;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic getSupportedModes$013(Landroid/view/Display;)[Landroid/view/Display$Mode;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    return-object v0
.end method

.method private native getSurfaceView()Landroid/view/SurfaceView;
.end method

.method public static synthetic getWindow$010(Lcom/unity3d/player/UnityPlayerActivity;)Landroid/view/Window;
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic hasSystemFeature$017(Landroid/content/pm/PackageManager;Ljava/lang/String;)Z
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static synthetic onCreate$002(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

	invoke-static {p0}, Lcom/mod/modmenu;->loadMenu(Landroid/app/Activity;)V

    return-void
.end method

.method public static synthetic onDestroy$002(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public static synthetic onPause$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public static synthetic onPause$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onPause()V

    return-void
.end method

.method public static synthetic onResume$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public static synthetic onResume$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onResume()V

    return-void
.end method

.method public static synthetic onStart$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method public static synthetic onStart$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onStart()V

    return-void
.end method

.method public static synthetic onStop$001(Landroid/app/Activity;)V
    .locals 1

    invoke-super/range {p0 .. p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public static synthetic onStop$002(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->onStop()V

    return-void
.end method

.method public static synthetic putExtra$007(Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 1

    invoke-virtual/range {p0 .. p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic requestFocus$009(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 1

    invoke-virtual/range {p0 .. p0}, Lcom/unity3d/player/UnityPlayer;->requestFocus()Z

    move-result v0

    return v0
.end method

.method public static synthetic requestWindowFeature$001(Lcom/unity3d/player/UnityPlayerActivity;I)Z
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->requestWindowFeature(I)Z

    move-result v0

    return v0
.end method

.method public static synthetic setAttributes$014(Landroid/view/Window;Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public static synthetic setContentView$008(Lcom/unity3d/player/UnityPlayerActivity;Landroid/view/View;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->setContentView(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic setOnGenericMotionListener$021(Lcom/unity3d/player/UnityPlayer;Landroid/view/View$OnGenericMotionListener;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setOnGenericMotionListener(Landroid/view/View$OnGenericMotionListener;)V

    return-void
.end method

.method public static synthetic setOnTouchListener$020(Lcom/unity3d/player/UnityPlayer;Landroid/view/View$OnTouchListener;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static synthetic setPointerIcon$019(Lcom/unity3d/player/UnityPlayer;Landroid/view/PointerIcon;)V
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayer;->setPointerIcon(Landroid/view/PointerIcon;)V

    return-void
.end method

.method public static synthetic updateUnityCommandLineArguments$005(Lcom/unity3d/player/UnityPlayerActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-virtual/range {p0 .. p1}, Lcom/unity3d/player/UnityPlayerActivity;->updateUnityCommandLineArguments(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method native GetUnityKeyCode(I)I
.end method

.method public native IsKeyPressed(I)Z
.end method

.method public native SetMouseCursorMode(I)V
.end method

.method public native SetSurfaceFrameRate(F)V
.end method

.method public native dispatchKeyEvent(Landroid/view/KeyEvent;)Z
.end method

.method public native onConfigurationChanged(Landroid/content/res/Configuration;)V
.end method

.method protected native onCreate(Landroid/os/Bundle;)V
.end method

.method protected native onDestroy()V
.end method

.method public native onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end method

.method public native onGenericMotionEvent(Landroid/view/MotionEvent;)Z
.end method

.method public native onKeyDown(ILandroid/view/KeyEvent;)Z
.end method

.method public native onKeyUp(ILandroid/view/KeyEvent;)Z
.end method

.method public native onLowMemory()V
.end method

.method protected native onNewIntent(Landroid/content/Intent;)V
.end method

.method protected native onPause()V
.end method

.method protected native onResume()V
.end method

.method protected native onStart()V
.end method

.method protected native onStop()V
.end method

.method public native onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
.end method

.method public native onTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public native onTrimMemory(I)V
.end method

.method public native onUnityPlayerQuitted()V
.end method

.method public native onUnityPlayerUnloaded()V
.end method

.method public native onWindowFocusChanged(Z)V
.end method

.method protected native updateUnityCommandLineArguments(Ljava/lang/String;)Ljava/lang/String;
.end method
