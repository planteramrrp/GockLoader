.class public final Lcom/unity3d/player/D0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/view/Surface;

.field public final synthetic c:Ljava/util/concurrent/Semaphore;

.field public final synthetic d:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0xf

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;ILandroid/view/Surface;Ljava/util/concurrent/Semaphore;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/D0;->d:Lcom/unity3d/player/UnityPlayer;

    iput p2, p0, Lcom/unity3d/player/D0;->a:I

    iput-object p3, p0, Lcom/unity3d/player/D0;->b:Landroid/view/Surface;

    iput-object p4, p0, Lcom/unity3d/player/D0;->c:Ljava/util/concurrent/Semaphore;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
