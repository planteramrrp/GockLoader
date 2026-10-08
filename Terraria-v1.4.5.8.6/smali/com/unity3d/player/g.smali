.class public final Lcom/unity3d/player/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/play/core/assetpacks/AssetPackStateUpdateListener;


# instance fields
.field public a:Ljava/util/HashSet;

.field public b:Landroid/os/Looper;

.field public final synthetic c:Lcom/unity3d/player/m;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x72

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/m;Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/g;->c:Lcom/unity3d/player/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/g;->a:Ljava/util/HashSet;

    invoke-virtual {p1, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iput-object p3, p0, Lcom/unity3d/player/g;->b:Landroid/os/Looper;

    return-void
.end method


# virtual methods
.method public final native declared-synchronized a(Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;)V
.end method

.method public final native onStateUpdate(Ljava/lang/Object;)V
.end method
