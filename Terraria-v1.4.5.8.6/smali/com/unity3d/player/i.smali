.class public final Lcom/unity3d/player/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public a:Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;

.field public b:Landroid/os/Looper;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x7e

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/i;->a:Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/i;->b:Landroid/os/Looper;

    return-void
.end method


# virtual methods
.method public final native onSuccess(Ljava/lang/Object;)V
.end method
