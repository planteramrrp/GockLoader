.class public Lcom/unity3d/player/UnityPlayer;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IUnityPlayerLifecycleEvents;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/player/UnityPlayer$SynchronizationTimeout;
    }
.end annotation


# static fields
.field public static final ARCORE_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.arcore-enable"

.field public static final AUTO_REPORT_FULLY_DRAWN_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.auto-report-fully-drawn"

.field public static final LAUNCH_FULLSCREEN:Ljava/lang/String; = "unity.launch-fullscreen"

.field public static final RUN_STATE_CHANGED_MSG_CODE:I = 0x8dd

.field public static final SPLASH_ENABLE_METADATA_NAME:Ljava/lang/String; = "unity.splash-enable"

.field public static final SPLASH_MODE_METADATA_NAME:Ljava/lang/String; = "unity.splash-mode"

.field public static currentActivity:Landroid/app/Activity;


# instance fields
.field public mActivity:Landroid/app/Activity;

.field public mContext:Landroid/content/Context;

.field public mGlView:Landroid/view/SurfaceView;

.field public mHandler:Landroid/os/Handler;

.field public mInitialScreenOrientation:I

.field public mIsFullscreen:Z

.field public mMainDisplayOverride:Z

.field public mNaturalOrientation:I

.field public mOrientationListener:Landroid/view/OrientationEventListener;

.field public mProcessKillRequested:Z

.field public mQuitting:Z

.field public mSoftInput:Lcom/unity3d/player/M;

.field public mState:Lcom/unity3d/player/N0;

.field public mVideoPlayerProxy:Lcom/unity3d/player/Z0;

.field public m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

.field public m_AddPhoneCallListener:Z

.field public m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

.field public m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

.field public m_ClipboardManager:Landroid/content/ClipboardManager;

.field public final m_Events:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field public m_FakeListener:Lcom/unity3d/player/H0;

.field public m_HFPStatus:Lcom/unity3d/player/HFPStatus;

.field public m_MainThread:Lcom/unity3d/player/L0;

.field public m_NetworkConnectivity:Lcom/unity3d/player/NetworkConnectivity;

.field public m_OnBackPressedDispatcher:Lcom/unity3d/player/A;

.field public m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

.field public m_PersistentUnitySurface:Lcom/unity3d/player/F;

.field public m_PhoneCallListener:Lcom/unity3d/player/I0;

.field public m_SplashScreen:Lcom/unity3d/player/a/f;

.field public m_TelephonyManager:Landroid/telephony/TelephonyManager;

.field public m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

.field public m_Window:Landroid/view/Window;

.field public m_launchUri:Landroid/net/Uri;

.field public prevConfig:Landroid/content/res/Configuration;


# direct methods
.method public static bridge synthetic -$$Nest$fgetmActivity(Lcom/unity3d/player/UnityPlayer;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetmContext(Lcom/unity3d/player/UnityPlayer;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetmGlView(Lcom/unity3d/player/UnityPlayer;)Landroid/view/SurfaceView;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->mGlView:Landroid/view/SurfaceView;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetmInitialScreenOrientation(Lcom/unity3d/player/UnityPlayer;)I
    .locals 0

    iget p0, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    return p0
.end method

.method public static bridge synthetic -$$Nest$fgetmMainDisplayOverride(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/unity3d/player/UnityPlayer;->mMainDisplayOverride:Z

    return p0
.end method

.method public static bridge synthetic -$$Nest$fgetmNaturalOrientation(Lcom/unity3d/player/UnityPlayer;)I
    .locals 0

    iget p0, p0, Lcom/unity3d/player/UnityPlayer;->mNaturalOrientation:I

    return p0
.end method

.method public static bridge synthetic -$$Nest$fgetm_PersistentUnitySurface(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/F;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->m_PersistentUnitySurface:Lcom/unity3d/player/F;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetm_SplashScreen(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/a/f;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/f;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetm_UnityPlayerLifecycleEvents(Lcom/unity3d/player/UnityPlayer;)Lcom/unity3d/player/IUnityPlayerLifecycleEvents;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fputmQuitting(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputmVideoPlayerProxy(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/Z0;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mVideoPlayerProxy:Lcom/unity3d/player/Z0;

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputm_SplashScreen(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/a/f;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/f;

    return-void
.end method

.method public static bridge synthetic -$$Nest$mDisableStaticSplashScreen(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->DisableStaticSplashScreen()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mfinish(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->finish()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mgetAutoReportFullyDrawnEnabled(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->getAutoReportFullyDrawnEnabled()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic -$$Nest$mgetSplashEnabled(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->getSplashEnabled()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic -$$Nest$mnativeFocusChanged(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeFocusChanged(Z)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeIsAutorotationOn(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeIsAutorotationOn()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic -$$Nest$mnativeLowMemory(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeLowMemory()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeMuteMasterAudio(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeMuteMasterAudio(Z)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeOrientationChanged(Lcom/unity3d/player/UnityPlayer;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->nativeOrientationChanged(II)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativePause(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativePause()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic -$$Nest$mnativeRecreateGfxState(Lcom/unity3d/player/UnityPlayer;ILandroid/view/Surface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->nativeRecreateGfxState(ILandroid/view/Surface;)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeRender(Lcom/unity3d/player/UnityPlayer;)Z
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeRender()Z

    move-result p0

    return p0
.end method

.method public static bridge synthetic -$$Nest$mnativeReportKeyboardConfigChanged(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeReportKeyboardConfigChanged()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeResume(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeResume()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSendSurfaceChangedEvent(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeSendSurfaceChangedEvent()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSetInputArea(Lcom/unity3d/player/UnityPlayer;IIII)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/unity3d/player/UnityPlayer;->nativeSetInputArea(IIII)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSetInputSelection(Lcom/unity3d/player/UnityPlayer;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->nativeSetInputSelection(II)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSetInputString(Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeSetInputString(Ljava/lang/String;)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSetKeyboardIsVisible(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeSetKeyboardIsVisible(Z)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSetLaunchURL(Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->nativeSetLaunchURL(Ljava/lang/String;)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSoftInputCanceled(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeSoftInputCanceled()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSoftInputClosed(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeSoftInputClosed()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mnativeSoftInputLostFocus(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->nativeSoftInputLostFocus()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mqueueDestroy(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->queueDestroy()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$msendSurfaceChangedEvent(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->sendSurfaceChangedEvent()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mshutdown(Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->shutdown()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mupdateGLDisplay(Lcom/unity3d/player/UnityPlayer;ILandroid/view/Surface;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/UnityPlayer;->updateGLDisplay(ILandroid/view/Surface;)V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x53

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    new-instance v0, Lcom/unity3d/player/b0;

    invoke-direct {v0}, Lcom/unity3d/player/b0;-><init>()V

    invoke-virtual {v0}, Lcom/unity3d/player/b0;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/unity3d/player/UnityPlayer;-><init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/IUnityPlayerLifecycleEvents;)V
    .locals 5

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/unity3d/player/UnityPlayer;->mHandler:Landroid/os/Handler;

    const/4 v0, -0x1

    iput v0, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mMainDisplayOverride:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayer;->mIsFullscreen:Z

    new-instance v2, Lcom/unity3d/player/N0;

    invoke-direct {v2}, Lcom/unity3d/player/N0;-><init>()V

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/N0;

    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_Events:Ljava/util/concurrent/ConcurrentLinkedQueue;

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mOrientationListener:Landroid/view/OrientationEventListener;

    new-instance v3, Lcom/unity3d/player/L0;

    invoke-direct {v3, p0, v2}, Lcom/unity3d/player/L0;-><init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/L0-IA;)V

    iput-object v3, p0, Lcom/unity3d/player/UnityPlayer;->m_MainThread:Lcom/unity3d/player/L0;

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->m_AddPhoneCallListener:Z

    new-instance v3, Lcom/unity3d/player/I0;

    invoke-direct {v3, p0, v2}, Lcom/unity3d/player/I0;-><init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/I0-IA;)V

    iput-object v3, p0, Lcom/unity3d/player/UnityPlayer;->m_PhoneCallListener:Lcom/unity3d/player/I0;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_ARCoreApi:Lcom/unity3d/player/GoogleARCoreApi;

    new-instance v3, Lcom/unity3d/player/H0;

    invoke-direct {v3}, Lcom/unity3d/player/H0;-><init>()V

    iput-object v3, p0, Lcom/unity3d/player/UnityPlayer;->m_FakeListener:Lcom/unity3d/player/H0;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_AudioVolumeHandler:Lcom/unity3d/player/AudioVolumeHandler;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_OrientationLockListener:Lcom/unity3d/player/OrientationLockListener;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_launchUri:Landroid/net/Uri;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_NetworkConnectivity:Lcom/unity3d/player/NetworkConnectivity;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/A;

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    iput-boolean v1, p0, Lcom/unity3d/player/UnityPlayer;->mProcessKillRequested:Z

    iput-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mSoftInput:Lcom/unity3d/player/M;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p0

    :goto_0
    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->m_UnityPlayerLifecycleEvents:Lcom/unity3d/player/IUnityPlayerLifecycleEvents;

    instance-of p2, p1, Landroid/app/Activity;

    if-eqz p2, :cond_1

    move-object p2, p1

    check-cast p2, Landroid/app/Activity;

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    sput-object p2, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result p2

    iput p2, p0, Lcom/unity3d/player/UnityPlayer;->mInitialScreenOrientation:I

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->m_launchUri:Landroid/net/Uri;

    :cond_1
    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->EarlyEnableFullScreenIfEnabled()V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->prevConfig:Landroid/content/res/Configuration;

    iget p2, p2, Landroid/content/res/Configuration;->orientation:I

    invoke-direct {p0, p2}, Lcom/unity3d/player/UnityPlayer;->getNaturalOrientation(I)I

    move-result p2

    iput p2, p0, Lcom/unity3d/player/UnityPlayer;->mNaturalOrientation:I

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz p2, :cond_2

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->getSplashEnabled()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lcom/unity3d/player/a/f;

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/unity3d/player/a/e;->a()[I

    move-result-object v3

    invoke-virtual {p0}, Lcom/unity3d/player/UnityPlayer;->getSplashMode()I

    move-result v4

    aget v3, v3, v4

    invoke-direct {p2, v2, v3}, Lcom/unity3d/player/a/f;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/f;

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_2
    sget-object p2, Lcom/unity3d/player/UnityPlayer;->currentActivity:Landroid/app/Activity;

    if-eqz p2, :cond_3

    new-instance p2, Lcom/unity3d/player/F;

    iget-object v2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p2, v2}, Lcom/unity3d/player/F;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->m_PersistentUnitySurface:Lcom/unity3d/player/F;

    :cond_3
    invoke-static {}, Lcom/unity3d/player/UnityPlayer;->preloadJavaPlugins()V

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-static {p2}, Lcom/unity3d/player/UnityPlayer;->getUnityNativeLibraryPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/unity3d/player/UnityPlayer;->loadNative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/unity3d/player/N0;->d()Z

    move-result v2

    if-nez v2, :cond_4

    const/4 p1, 0x6

    const-string v1, "Your hardware does not support this application."

    invoke-static {p1, v1}, Lcom/unity3d/player/x;->Log(ILjava/lang/String;)V

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/NnCE/dgwezsUuTgRJwJ;->ZkE:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcom/unity3d/player/n0;

    invoke-direct {v1, p0}, Lcom/unity3d/player/n0;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    const/4 v2, 0x0

    sget-object v2, Landroidx/core/content/pm/dPTJ/sKxslOrCH;->kBsSUR:Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Your hardware does not support this application.\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x0

    sget-object p2, Landroidx/core/view/inputmethod/Cop/ipmVjBQEmN;->iQVm:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void

    :cond_4
    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->initJni(Landroid/content/Context;)V

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mState:Lcom/unity3d/player/N0;

    invoke-virtual {p2, v1}, Lcom/unity3d/player/N0;->d(Z)V

    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->CreateGlView()Landroid/view/SurfaceView;

    move-result-object p2

    iput-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mGlView:Landroid/view/SurfaceView;

    invoke-direct {p0, p1}, Lcom/unity3d/player/UnityPlayer;->GetGlViewContentDescription(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/view/SurfaceView;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mGlView:Landroid/view/SurfaceView;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_SplashScreen:Lcom/unity3d/player/a/f;

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPlayer;->mQuitting:Z

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Window:Landroid/view/Window;

    :cond_5
    invoke-direct {p0}, Lcom/unity3d/player/UnityPlayer;->hideStatusBar()V

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string p2, "phone"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyManager;

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_TelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    const-string p2, "clipboard"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_ClipboardManager:Landroid/content/ClipboardManager;

    new-instance p1, Lcom/unity3d/player/Camera2Wrapper;

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/unity3d/player/Camera2Wrapper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_Camera2Wrapper:Lcom/unity3d/player/Camera2Wrapper;

    new-instance p1, Lcom/unity3d/player/HFPStatus;

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/unity3d/player/HFPStatus;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_HFPStatus:Lcom/unity3d/player/HFPStatus;

    iget-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_MainThread:Lcom/unity3d/player/L0;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p1, Lcom/unity3d/player/y0;

    invoke-direct {p1, p0}, Lcom/unity3d/player/y0;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    iget-object p2, p0, Lcom/unity3d/player/UnityPlayer;->mActivity:Landroid/app/Activity;

    invoke-static {p2, v1, p1}, Lcom/unity3d/player/B;->a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/A;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/UnityPlayer;->m_OnBackPressedDispatcher:Lcom/unity3d/player/A;

    return-void
.end method

.method private native CreateGlView()Landroid/view/SurfaceView;
.end method

.method private native DisableStaticSplashScreen()V
.end method

.method private native EarlyEnableFullScreenIfEnabled()V
.end method

.method private native GetGlViewContentDescription(Landroid/content/Context;)Ljava/lang/String;
.end method

.method private native IsWindowTranslucent()Z
.end method

.method public static native UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method private native checkResumePlayer()V
.end method

.method private native finish()V
.end method

.method private native getARCoreEnabled()Z
.end method

.method private native getApplicationInfo()Landroid/content/pm/ApplicationInfo;
.end method

.method private native getAutoReportFullyDrawnEnabled()Z
.end method

.method private native getLaunchFullscreen()Z
.end method

.method private native getNaturalOrientation(I)I
.end method

.method private native getProcessName()Ljava/lang/String;
.end method

.method private native getSplashEnabled()Z
.end method

.method public static native getUnityNativeLibraryPath(Landroid/content/Context;)Ljava/lang/String;
.end method

.method private native hidePreservedContent()V
.end method

.method private native hideStatusBar()V
.end method

.method private final native initJni(Landroid/content/Context;)V
.end method

.method public static native loadNative(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native logLoadLibMainError(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method private final native nativeApplicationUnload()V
.end method

.method private final native nativeDone()Z
.end method

.method private final native nativeFocusChanged(Z)V
.end method

.method private final native nativeHidePreservedContent()V
.end method

.method private final native nativeInjectEvent(Landroid/view/InputEvent;)Z
.end method

.method private final native nativeIsAutorotationOn()Z
.end method

.method private final native nativeLowMemory()V
.end method

.method private final native nativeMuteMasterAudio(Z)V
.end method

.method private final native nativeOrientationChanged(II)V
.end method

.method private final native nativePause()Z
.end method

.method private final native nativeRecreateGfxState(ILandroid/view/Surface;)V
.end method

.method private final native nativeRender()Z
.end method

.method private final native nativeReportKeyboardConfigChanged()V
.end method

.method private final native nativeResume()V
.end method

.method private final native nativeSendSurfaceChangedEvent()V
.end method

.method private final native nativeSetInputArea(IIII)V
.end method

.method private final native nativeSetInputSelection(II)V
.end method

.method private final native nativeSetInputString(Ljava/lang/String;)V
.end method

.method private final native nativeSetKeyboardIsVisible(Z)V
.end method

.method private final native nativeSetLaunchURL(Ljava/lang/String;)V
.end method

.method private final native nativeSoftInputCanceled()V
.end method

.method private final native nativeSoftInputClosed()V
.end method

.method private final native nativeSoftInputLostFocus()V
.end method

.method public static native nativeUnitySendMessage(Ljava/lang/String;Ljava/lang/String;[B)V
.end method

.method private native pauseUnity()V
.end method

.method public static native preloadJavaPlugins()V
.end method

.method private native queueDestroy()V
.end method

.method private native queueGLThreadEvent(Lcom/unity3d/player/M0;)V
.end method

.method private native sendSurfaceChangedEvent()V
.end method

.method private native setBackButtonLeavesApp(Z)V
.end method

.method private native shutdown()V
.end method

.method private native startActivityIndicator(I)V
.end method

.method private native stopActivityIndicator()V
.end method

.method private native swapViews(Landroid/view/View;Landroid/view/View;)V
.end method

.method public static native unloadNative()V
.end method

.method private native updateDisplayInternal(ILandroid/view/Surface;)Z
.end method

.method private native updateGLDisplay(ILandroid/view/Surface;)V
.end method


# virtual methods
.method protected native addPhoneCallListener()V
.end method

.method public native addViewToPlayer(Landroid/view/View;Z)Z
.end method

.method protected native canPauseUnity()Z
.end method

.method public native configurationChanged(Landroid/content/res/Configuration;)V
.end method

.method public native destroy()V
.end method

.method protected native disableLogger()V
.end method

.method public native displayChanged(ILandroid/view/Surface;)Z
.end method

.method protected native executeGLThreadJobs()V
.end method

.method native getActivity()Landroid/app/Activity;
.end method

.method protected native getClipboardText()Ljava/lang/String;
.end method

.method protected native getKeyboardLayout()Ljava/lang/String;
.end method

.method protected native getLaunchURL()Ljava/lang/String;
.end method

.method protected native getNetworkConnectivity()I
.end method

.method public native getNetworkProxySettings(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public native getScreenBrightness()F
.end method

.method public native getSettings()Landroid/os/Bundle;
.end method

.method protected native getSplashMode()I
.end method

.method protected native getUaaLLaunchProcessType()I
.end method

.method public native getView()Landroid/view/View;
.end method

.method protected native hideSoftInput()V
.end method

.method public native init(IZ)V
.end method

.method protected native initializeGoogleAr()Z
.end method

.method public native injectEvent(Landroid/view/InputEvent;)Z
.end method

.method protected native isFinishing()Z
.end method

.method protected native isUaaLUseCase()Z
.end method

.method protected native kill()V
.end method

.method protected native loadLibrary(Ljava/lang/String;)Z
.end method

.method public native lowMemory()V
.end method

.method public native newIntent(Landroid/content/Intent;)V
.end method

.method public native onGenericMotionEvent(Landroid/view/MotionEvent;)Z
.end method

.method public native onKeyDown(ILandroid/view/KeyEvent;)Z
.end method

.method public native onKeyLongPress(ILandroid/view/KeyEvent;)Z
.end method

.method public native onKeyMultiple(IILandroid/view/KeyEvent;)Z
.end method

.method public native onKeyUp(ILandroid/view/KeyEvent;)Z
.end method

.method public native onPause()V
.end method

.method public native onResume()V
.end method

.method public native onStart()V
.end method

.method public native onStop()V
.end method

.method public native onTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public native onUnityPlayerQuitted()V
.end method

.method public native onUnityPlayerUnloaded()V
.end method

.method public native pause()V
.end method

.method protected native pauseJavaAndCallUnloadCallback()V
.end method

.method native postOnUiThread(Ljava/lang/Runnable;)V
.end method

.method native queueGLThreadEvent(Ljava/lang/Runnable;)V
.end method

.method public native quit()V
.end method

.method public native removeViewFromPlayer(Landroid/view/View;)V
.end method

.method public native reportError(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method protected native reportSoftInputArea(Landroid/graphics/Rect;)V
.end method

.method protected native reportSoftInputIsVisible(Z)V
.end method

.method protected native reportSoftInputSelection(II)V
.end method

.method protected native reportSoftInputStr(Ljava/lang/String;IZ)V
.end method

.method protected native requestUserAuthorization(Ljava/lang/String;)V
.end method

.method public native resume()V
.end method

.method native runOnAnonymousThread(Ljava/lang/Runnable;)V
.end method

.method native runOnUiThread(Ljava/lang/Runnable;)V
.end method

.method protected native setCharacterLimit(I)V
.end method

.method protected native setClipboardText(Ljava/lang/String;)V
.end method

.method protected native setHideInputField(Z)V
.end method

.method public native setScreenBrightness(F)V
.end method

.method protected native setSelection(II)V
.end method

.method protected native setSoftInputStr(Ljava/lang/String;)V
.end method

.method protected native setupUnityToBePaused()V
.end method

.method protected native setupUnityToBeResumed()V
.end method

.method protected native showSoftInput(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
.end method

.method protected native showVideoPlayer(Ljava/lang/String;IIIZII)Z
.end method

.method protected native skipPermissionsDialog()Z
.end method

.method public native startOrientationListener(I)Z
.end method

.method public native stopOrientationListener()Z
.end method

.method protected native toggleGyroscopeSensor(Z)V
.end method

.method public native unload()V
.end method

.method public native windowFocusChanged(Z)V
.end method
