.class public Lcom/unity3d/player/UnityCoreAssetPacksStatusCallbacks;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;
.implements Lcom/unity3d/player/IAssetPackManagerDownloadStatusCallback;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x57

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final native nativeStatusQueryResult(Ljava/lang/String;II)V
.end method


# virtual methods
.method public native onStatusResult(J[Ljava/lang/String;[I[I)V
.end method

.method public native onStatusUpdate(Ljava/lang/String;IJJII)V
.end method
