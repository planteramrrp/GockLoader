.class public Lcom/unity3d/player/NetworkConnectivity;
.super Landroid/app/Activity;
.source "SourceFile"


# instance fields
.field public a:I

.field public b:Landroid/net/ConnectivityManager;

.field public final c:Landroid/net/ConnectivityManager$NetworkCallback;


# direct methods
.method public static bridge synthetic -$$Nest$fputa(Lcom/unity3d/player/NetworkConnectivity;I)V
    .locals 0

    iput p1, p0, Lcom/unity3d/player/NetworkConnectivity;->a:I

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x25

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/unity3d/player/NetworkConnectivity;->a:I

    new-instance v0, Lcom/unity3d/player/y;

    invoke-direct {v0, p0}, Lcom/unity3d/player/y;-><init>(Lcom/unity3d/player/NetworkConnectivity;)V

    iput-object v0, p0, Lcom/unity3d/player/NetworkConnectivity;->c:Landroid/net/ConnectivityManager$NetworkCallback;

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/api/internal/ZB/EMgmVPFP;->QiDmFhNtwaW:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/unity3d/player/NetworkConnectivity;->b:Landroid/net/ConnectivityManager;

    invoke-virtual {p1, v0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    iget-object p1, p0, Lcom/unity3d/player/NetworkConnectivity;->b:Landroid/net/ConnectivityManager;

    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/net/NetworkInfo;->getType()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x2

    :goto_0
    iput p1, p0, Lcom/unity3d/player/NetworkConnectivity;->a:I

    :cond_1
    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native b()I
.end method
