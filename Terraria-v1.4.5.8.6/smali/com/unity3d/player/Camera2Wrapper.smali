.class public Lcom/unity3d/player/Camera2Wrapper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/a/b;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/unity3d/player/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0xe

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/Camera2Wrapper;->b:Lcom/unity3d/player/v;

    iput-object p1, p0, Lcom/unity3d/player/Camera2Wrapper;->a:Landroid/content/Context;

    invoke-direct {p0}, Lcom/unity3d/player/Camera2Wrapper;->initCamera2Jni()V

    return-void
.end method

.method private final native deinitCamera2Jni()V
.end method

.method private final native initCamera2Jni()V
.end method

.method private final native nativeFrameReady(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;III)V
.end method

.method private final native nativeSurfaceTextureReady(Ljava/lang/Object;)V
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native a(Ljava/lang/Object;)V
.end method

.method public final native a(Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;Ljava/nio/ByteBuffer;III)V
.end method

.method protected native closeCamera2()V
.end method

.method protected native getCamera2Count()I
.end method

.method protected native getCamera2FocalLengthEquivalent(I)I
.end method

.method protected native getCamera2Resolutions(I)[I
.end method

.method protected native getCamera2SensorOrientation(I)I
.end method

.method protected native getCameraFocusArea(FF)Ljava/lang/Object;
.end method

.method protected native getFrameSizeCamera2()Landroid/graphics/Rect;
.end method

.method protected native initializeCamera2(IIIII)Z
.end method

.method protected native isCamera2AutoFocusPointSupported(I)Z
.end method

.method protected native isCamera2FrontFacing(I)Z
.end method

.method protected native pauseCamera2()V
.end method

.method protected native setAutoFocusPoint(FF)Z
.end method

.method protected native startCamera2()V
.end method

.method protected native stopCamera2()V
.end method
