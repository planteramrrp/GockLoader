.class public final Lcom/unity3d/player/m;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static d:Lcom/unity3d/player/m;


# instance fields
.field public a:Lcom/google/android/play/core/assetpacks/AssetPackManager;

.field public b:Ljava/util/HashSet;

.field public c:Ljava/lang/Object;


# direct methods
.method public static bridge synthetic -$$Nest$fgeta(Lcom/unity3d/player/m;)Lcom/google/android/play/core/assetpacks/AssetPackManager;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/m;->a:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/m;)Ljava/util/HashSet;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/m;->b:Ljava/util/HashSet;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetc(Lcom/unity3d/player/m;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/m;->c:Ljava/lang/Object;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fputc(Lcom/unity3d/player/m;Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/m;->c:Ljava/lang/Object;

    return-void
.end method

.method public static bridge synthetic -$$Nest$sfgetd()Lcom/unity3d/player/m;
    .locals 1

    sget-object v0, Lcom/unity3d/player/m;->d:Lcom/unity3d/player/m;

    return-object v0
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x66

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/unity3d/player/m;->d:Lcom/unity3d/player/m;

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/google/android/play/core/assetpacks/AssetPackManagerFactory;->getInstance(Landroid/content/Context;)Lcom/google/android/play/core/assetpacks/AssetPackManager;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/m;->a:Lcom/google/android/play/core/assetpacks/AssetPackManager;

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/m;->b:Ljava/util/HashSet;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "AssetPackManagerWrapper should be created only once. Use getInstance() instead."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static native a(Landroid/content/Context;)Lcom/unity3d/player/m;
.end method


# virtual methods
.method public final native a(Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;)Ljava/lang/Object;
.end method

.method public final native a(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public final native a(Landroid/app/Activity;Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;)V
.end method

.method public final native a(Ljava/lang/Object;)V
.end method

.method public final native a([Ljava/lang/String;)V
.end method

.method public final native a([Ljava/lang/String;Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;)V
.end method

.method public final native a([Ljava/lang/String;Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;)V
.end method

.method public final native b(Ljava/lang/String;)V
.end method
