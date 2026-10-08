.class public final synthetic Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;->f$0:I

    iput p2, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;->f$1:I

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;->f$0:I

    iget v1, p0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;->f$1:I

    check-cast p1, Landroid/database/Cursor;

    invoke-static {v0, v1, p1}, Lcom/games505/ageverification/AmazonUserDataClient;->lambda$queryUserDataInternal$1(IILandroid/database/Cursor;)Lcom/games505/ageverification/AmazonUserData;

    move-result-object p1

    return-object p1
.end method
