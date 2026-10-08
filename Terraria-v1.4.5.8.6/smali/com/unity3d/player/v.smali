.class public final Lcom/unity3d/player/v;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static B:Landroid/hardware/camera2/CameraManager;

.field public static C:[Ljava/lang/String;

.field public static D:Ljava/util/concurrent/Semaphore;


# instance fields
.field public A:I

.field public a:Lcom/unity3d/player/a/b;

.field public b:Landroid/hardware/camera2/CameraDevice;

.field public c:Landroid/os/HandlerThread;

.field public d:Landroid/os/Handler;

.field public e:Landroid/graphics/Rect;

.field public f:Landroid/graphics/Rect;

.field public g:I

.field public h:I

.field public i:F

.field public j:F

.field public k:I

.field public l:I

.field public m:Z

.field public n:Landroid/util/Range;

.field public o:Landroid/media/ImageReader;

.field public p:Landroid/media/Image;

.field public q:Landroid/hardware/camera2/CaptureRequest$Builder;

.field public r:Landroid/hardware/camera2/CameraCaptureSession;

.field public s:Ljava/lang/Object;

.field public t:I

.field public u:Landroid/graphics/SurfaceTexture;

.field public v:Landroid/view/Surface;

.field public w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

.field public final x:Landroid/hardware/camera2/CameraDevice$StateCallback;

.field public final y:Landroid/media/ImageReader$OnImageAvailableListener;

.field public final z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;


# direct methods
.method public static bridge synthetic -$$Nest$fgeta(Lcom/unity3d/player/v;)Lcom/unity3d/player/a/b;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->a:Lcom/unity3d/player/a/b;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/v;)Landroid/hardware/camera2/CameraDevice;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->b:Landroid/hardware/camera2/CameraDevice;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetn(Lcom/unity3d/player/v;)Landroid/util/Range;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->n:Landroid/util/Range;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgeto(Lcom/unity3d/player/v;)Landroid/media/ImageReader;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->o:Landroid/media/ImageReader;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetp(Lcom/unity3d/player/v;)Landroid/media/Image;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->p:Landroid/media/Image;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetq(Lcom/unity3d/player/v;)Landroid/hardware/camera2/CaptureRequest$Builder;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgets(Lcom/unity3d/player/v;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->s:Ljava/lang/Object;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetv(Lcom/unity3d/player/v;)Landroid/view/Surface;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/v;->v:Landroid/view/Surface;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fputb(Lcom/unity3d/player/v;Landroid/hardware/camera2/CameraDevice;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/v;->b:Landroid/hardware/camera2/CameraDevice;

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputp(Lcom/unity3d/player/v;Landroid/media/Image;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/v;->p:Landroid/media/Image;

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputq(Lcom/unity3d/player/v;Landroid/hardware/camera2/CaptureRequest$Builder;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/v;->q:Landroid/hardware/camera2/CaptureRequest$Builder;

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputr(Lcom/unity3d/player/v;Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/v;->r:Landroid/hardware/camera2/CameraCaptureSession;

    return-void
.end method

.method public static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/v;Landroid/hardware/camera2/CameraDevice;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/v;->a(Landroid/hardware/camera2/CameraDevice;)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/v;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/v;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public static bridge synthetic -$$Nest$mg(Lcom/unity3d/player/v;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/v;->g()V

    return-void
.end method

.method public static bridge synthetic -$$Nest$sfgetD()Ljava/util/concurrent/Semaphore;
    .locals 1

    sget-object v0, Lcom/unity3d/player/v;->D:Ljava/util/concurrent/Semaphore;

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 2

    const v0, 0x97

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lcom/unity3d/player/v;->D:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/a/b;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/v;->a:Lcom/unity3d/player/a/b;

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lcom/unity3d/player/v;->i:F

    iput v1, p0, Lcom/unity3d/player/v;->j:F

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/unity3d/player/v;->m:Z

    iput-object v0, p0, Lcom/unity3d/player/v;->o:Landroid/media/ImageReader;

    iput-object v0, p0, Lcom/unity3d/player/v;->r:Landroid/hardware/camera2/CameraCaptureSession;

    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/unity3d/player/v;->s:Ljava/lang/Object;

    iput-object v0, p0, Lcom/unity3d/player/v;->v:Landroid/view/Surface;

    const/4 v0, 0x3

    iput v0, p0, Lcom/unity3d/player/v;->A:I

    new-instance v0, Lcom/unity3d/player/q;

    invoke-direct {v0, p0}, Lcom/unity3d/player/q;-><init>(Lcom/unity3d/player/v;)V

    iput-object v0, p0, Lcom/unity3d/player/v;->w:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    new-instance v0, Lcom/unity3d/player/s;

    invoke-direct {v0, p0}, Lcom/unity3d/player/s;-><init>(Lcom/unity3d/player/v;)V

    iput-object v0, p0, Lcom/unity3d/player/v;->x:Landroid/hardware/camera2/CameraDevice$StateCallback;

    new-instance v0, Lcom/unity3d/player/t;

    invoke-direct {v0, p0}, Lcom/unity3d/player/t;-><init>(Lcom/unity3d/player/v;)V

    iput-object v0, p0, Lcom/unity3d/player/v;->y:Landroid/media/ImageReader$OnImageAvailableListener;

    new-instance v0, Lcom/unity3d/player/u;

    invoke-direct {v0, p0}, Lcom/unity3d/player/u;-><init>(Lcom/unity3d/player/v;)V

    iput-object v0, p0, Lcom/unity3d/player/v;->z:Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;

    iput-object p1, p0, Lcom/unity3d/player/v;->a:Lcom/unity3d/player/a/b;

    invoke-direct {p0}, Lcom/unity3d/player/v;->e()V

    return-void
.end method

.method public static native a(Landroid/content/Context;)I
.end method

.method public static native a(Landroid/content/Context;I)I
.end method

.method private native a(Landroid/hardware/camera2/CameraDevice;)V
.end method

.method private native a(Ljava/lang/Object;)V
.end method

.method private native b()V
.end method

.method public static native b(Landroid/content/Context;I)[I
.end method

.method public static native b(Landroid/content/Context;)[Ljava/lang/String;
.end method

.method public static native c(Landroid/content/Context;I)I
.end method

.method public static native c(Landroid/content/Context;)Landroid/hardware/camera2/CameraManager;
.end method

.method public static native d(Landroid/content/Context;I)Z
.end method

.method private native e()V
.end method

.method public static native e(Landroid/content/Context;I)Z
.end method

.method private native f()V
.end method

.method private native g()V
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native a(FF)Z
.end method

.method public final native a(Landroid/content/Context;IIIII)Z
.end method

.method public final native c()Landroid/graphics/Rect;
.end method

.method public final native d()V
.end method

.method public native h()V
.end method

.method public final native i()V
.end method
