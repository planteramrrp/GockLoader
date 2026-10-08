.class public final Lcom/unity3d/player/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;

.field public b:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x7c

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/h;->a:Lcom/unity3d/player/IAssetPackManagerMobileDataConfirmationCallback;

    iput-boolean p2, p0, Lcom/unity3d/player/h;->b:Z

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
