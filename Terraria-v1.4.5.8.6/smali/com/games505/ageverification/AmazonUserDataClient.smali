.class public Lcom/games505/ageverification/AmazonUserDataClient;
.super Ljava/lang/Object;
.source "AmazonUserDataClient.java"


# static fields
.field public static final AUTHORITY:Ljava/lang/String; = "amzn_appstore"

.field private static final CONTENT_URI:Landroid/net/Uri;

.field private static final PATH:Ljava/lang/String; = "/getUserAgeData"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "content://amzn_appstore/getUserAgeData"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/games505/ageverification/AmazonUserDataClient;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$queryUserDataInternal$1(IILandroid/database/Cursor;)Lcom/games505/ageverification/AmazonUserData;
    .locals 8

    new-instance v7, Lcom/games505/ageverification/AmazonUserData;

    const/4 v0, 0x0

    sget-object v0, Lcom/google/firebase/hq/MLKzzoGR;->AMNTxHL:Ljava/lang/String;

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v0, "userStatus"

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {p2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p2, p0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_0

    invoke-interface {p2, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_0

    :cond_0
    move-object p0, v3

    :goto_0
    invoke-interface {p2, p1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getInt(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    move-object v4, p1

    goto :goto_1

    :cond_1
    move-object v4, v3

    :goto_1
    const/4 p1, 0x0

    sget-object p1, Lcom/google/android/gms/common/internal/AwdZ/LfvLkOTZzvyMmD;->eRVrCdNF:Ljava/lang/String;

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 p1, 0x0

    sget-object p1, Landroidx/lifecycle/livedata/kHI/zjbnNviTrZCyB;->PYBqZlAPnD:Ljava/lang/String;

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    invoke-interface {p2, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v0, v7

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/games505/ageverification/AmazonUserData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7
.end method

.method static synthetic lambda$queryUserDataInternal$2()Ljava/lang/RuntimeException;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/logging/eAF/hIMZneJvJEF;->bbthPypwkmqiTNS:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private queryUserDataInternal(Landroid/content/Context;Landroid/os/CancellationSignal;)Lcom/games505/ageverification/AmazonUserData;
    .locals 7

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/games505/ageverification/AmazonUserDataClient;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p2

    invoke-virtual/range {v0 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    const/4 p2, 0x0

    sget-object p2, Lbitter/jnibridge/xW/WwtffUAG;->bVNxlSGQkDOaLz:Ljava/lang/String;

    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    const/4 v0, 0x0

    sget-object v0, Landroidx/core/content/res/XR/lCKJLLlapYz;->uUqteAkJXKJiP:Ljava/lang/String;

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-static {p1}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->filter(Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;

    invoke-direct {v2, p2, v0}, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda1;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p2, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/games505/ageverification/AmazonUserData;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object p2

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_1

    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    const-string v0, "Query failed"

    invoke-direct {p2, v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method


# virtual methods
.method public getUserData(Landroid/content/Context;)Lcom/games505/ageverification/AmazonUserData;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;,
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    new-instance v1, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, v0}, Lcom/games505/ageverification/AmazonUserDataClient$$ExternalSyntheticLambda3;-><init>(Lcom/games505/ageverification/AmazonUserDataClient;Landroid/content/Context;Landroid/os/CancellationSignal;)V

    invoke-static {v1}, Ljava/util/concurrent/CompletableFuture;->supplyAsync(Ljava/util/function/Supplier;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x5

    invoke-virtual {p1, v2, v3, v1}, Ljava/util/concurrent/CompletableFuture;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/games505/ageverification/AmazonUserData;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    invoke-virtual {v0}, Landroid/os/CancellationSignal;->cancel()V

    throw p1
.end method

.method synthetic lambda$getUserData$0$com-games505-ageverification-AmazonUserDataClient(Landroid/content/Context;Landroid/os/CancellationSignal;)Lcom/games505/ageverification/AmazonUserData;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/games505/ageverification/AmazonUserDataClient;->queryUserDataInternal(Landroid/content/Context;Landroid/os/CancellationSignal;)Lcom/games505/ageverification/AmazonUserData;

    move-result-object p1

    return-object p1
.end method
