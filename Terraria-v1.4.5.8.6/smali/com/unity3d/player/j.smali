.class public final Lcom/unity3d/player/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnCompleteListener;


# instance fields
.field public a:Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;

.field public b:Landroid/os/Looper;

.field public c:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x78

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/unity3d/player/j;->a:Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    iput-object p2, p0, Lcom/unity3d/player/j;->b:Landroid/os/Looper;

    iput-object p1, p0, Lcom/unity3d/player/j;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final native onComplete(Lcom/google/android/gms/tasks/Task;)V
.end method
