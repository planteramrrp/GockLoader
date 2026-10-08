.class public final synthetic Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lcom/games505/ageverification/AmazonUserDataClient;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/os/CancellationSignal;


# direct methods
.method public synthetic constructor <init>(Lcom/games505/ageverification/AmazonUserDataClient;Landroid/content/Context;Landroid/os/CancellationSignal;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$0:Lcom/games505/ageverification/AmazonUserDataClient;

    iput-object p2, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$2:Landroid/os/CancellationSignal;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$0:Lcom/games505/ageverification/AmazonUserDataClient;

    iget-object v1, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;->f$2:Landroid/os/CancellationSignal;

    invoke-virtual {v0, v1, v2}, Lcom/games505/ageverification/AmazonUserDataClient;->lambda$getUserData$0$com-games505-ageverification-AmazonUserDataClient(Landroid/content/Context;Landroid/os/CancellationSignal;)Lcom/games505/ageverification/AmazonUserData;

    move-result-object v0

    return-object v0
.end method
