.class public final Lcom/unity3d/player/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/ImageReader$OnImageAvailableListener;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/v;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x6b

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/v;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/t;->a:Lcom/unity3d/player/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onImageAvailable(Landroid/media/ImageReader;)V
.end method
