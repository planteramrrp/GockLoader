.class public final Lcom/unity3d/player/y;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "SourceFile"


# instance fields
.field public final synthetic a:Lcom/unity3d/player/NetworkConnectivity;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x9d

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/NetworkConnectivity;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/y;->a:Lcom/unity3d/player/NetworkConnectivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onAvailable(Landroid/net/Network;)V
.end method

.method public final native onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
.end method

.method public final native onLost(Landroid/net/Network;)V
.end method

.method public final native onUnavailable()V
.end method
