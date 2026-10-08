.class public final Lcom/unity3d/player/R0;
.super Landroid/widget/FrameLayout;
.source "SourceFile"

# interfaces
.implements Landroid/media/MediaPlayer$OnBufferingUpdateListener;
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnPreparedListener;
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;
.implements Landroid/view/SurfaceHolder$Callback;
.implements Landroid/widget/MediaController$MediaPlayerControl;


# static fields
.field public static final synthetic A:I


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Landroid/view/SurfaceView;

.field public final c:Landroid/view/SurfaceHolder;

.field public final d:Ljava/lang/String;

.field public final e:I

.field public final f:I

.field public final g:Z

.field public final h:J

.field public final i:J

.field public final j:Lcom/unity3d/player/R0;

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:Landroid/media/MediaPlayer;

.field public p:Landroid/widget/MediaController;

.field public q:Z

.field public r:Z

.field public s:I

.field public t:Z

.field public u:I

.field public v:Z

.field public w:Lcom/unity3d/player/A;

.field public x:Lcom/unity3d/player/P0;

.field public y:Lcom/unity3d/player/Q0;

.field public volatile z:I


# direct methods
.method public static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/R0;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/R0;->a(I)V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x2e

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;IIIZJJLcom/unity3d/player/P0;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/R0;->q:Z

    iput-boolean v0, p0, Lcom/unity3d/player/R0;->r:Z

    iput v0, p0, Lcom/unity3d/player/R0;->s:I

    iput-boolean v0, p0, Lcom/unity3d/player/R0;->t:Z

    iput v0, p0, Lcom/unity3d/player/R0;->u:I

    iput-boolean v0, p0, Lcom/unity3d/player/R0;->v:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/unity3d/player/R0;->w:Lcom/unity3d/player/A;

    iput v0, p0, Lcom/unity3d/player/R0;->z:I

    iput-object p12, p0, Lcom/unity3d/player/R0;->x:Lcom/unity3d/player/P0;

    iput-object p1, p0, Lcom/unity3d/player/R0;->a:Landroid/content/Context;

    iput-object p0, p0, Lcom/unity3d/player/R0;->j:Lcom/unity3d/player/R0;

    new-instance p12, Landroid/view/SurfaceView;

    invoke-direct {p12, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    iput-object p12, p0, Lcom/unity3d/player/R0;->b:Landroid/view/SurfaceView;

    invoke-virtual {p12}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/R0;->c:Landroid/view/SurfaceHolder;

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    invoke-virtual {p0, p4}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p0, p12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iput-object p3, p0, Lcom/unity3d/player/R0;->d:Ljava/lang/String;

    iput p5, p0, Lcom/unity3d/player/R0;->e:I

    iput p6, p0, Lcom/unity3d/player/R0;->f:I

    iput-boolean p7, p0, Lcom/unity3d/player/R0;->g:Z

    iput-wide p8, p0, Lcom/unity3d/player/R0;->h:J

    iput-wide p10, p0, Lcom/unity3d/player/R0;->i:J

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    new-instance p1, Lcom/unity3d/player/O0;

    invoke-direct {p1, p0}, Lcom/unity3d/player/O0;-><init>(Lcom/unity3d/player/R0;)V

    invoke-virtual {p2}, Lcom/unity3d/player/UnityPlayer;->getActivity()Landroid/app/Activity;

    move-result-object p2

    const p3, 0xf4240

    invoke-static {p2, p3, p1}, Lcom/unity3d/player/B;->a(Ljava/lang/Object;ILjava/lang/Runnable;)Lcom/unity3d/player/A;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/R0;->w:Lcom/unity3d/player/A;

    return-void
.end method

.method private native a(I)V
.end method


# virtual methods
.method final native a()Z
.end method

.method public native canPause()Z
.end method

.method public native canSeekBackward()Z
.end method

.method public native canSeekForward()Z
.end method

.method public native cancelOnPrepare()V
.end method

.method protected native destroyPlayer()V
.end method

.method protected native doCleanUp()V
.end method

.method public native exitOnKeypress(ILandroid/view/KeyEvent;)Z
.end method

.method public native getAudioSessionId()I
.end method

.method public native getBufferPercentage()I
.end method

.method public native getCurrentPosition()I
.end method

.method public native getDuration()I
.end method

.method public native isPlaying()Z
.end method

.method public native onBufferingUpdate(Landroid/media/MediaPlayer;I)V
.end method

.method public native onCompletion(Landroid/media/MediaPlayer;)V
.end method

.method public native onKeyDown(ILandroid/view/KeyEvent;)Z
.end method

.method public native onKeyUp(ILandroid/view/KeyEvent;)Z
.end method

.method public native onPrepared(Landroid/media/MediaPlayer;)V
.end method

.method public native onTouchEvent(Landroid/view/MotionEvent;)Z
.end method

.method public native onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
.end method

.method public native pause()V
.end method

.method public native seekTo(I)V
.end method

.method public native start()V
.end method

.method public native surfaceChanged(Landroid/view/SurfaceHolder;III)V
.end method

.method public native surfaceCreated(Landroid/view/SurfaceHolder;)V
.end method

.method public native surfaceDestroyed(Landroid/view/SurfaceHolder;)V
.end method

.method protected native updateVideoLayout()V
.end method
