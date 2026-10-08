.class public Landroidx/loader/app/services/b;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/loader/app/services/b$a;
    }
.end annotation


# static fields
.field private static final short:[S


# instance fields
.field public a:Ljava/net/HttpURLConnection;

.field public final b:Landroidx/loader/app/services/b$a;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x15

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    const v0, 0x17

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/loader/app/services/b;->short:[S

    return-void

    nop

    :array_0
    .array-data 2
        0xc7as
        0xc78s
        0xc69s
        0xaf9s
        0xac5s
        0xac7s
        0xacfs
        0xades
        0xac2s
        0xac3s
        0xac4s
        0xacds
        0xa8as
        0xadds
        0xacfs
        0xac4s
        0xades
        0xa8as
        0xadds
        0xad8s
        0xac5s
        0xac4s
        0xacds
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;Landroidx/loader/app/services/b$a;)V
    .locals 52

    move-object/from16 v3, p2

    move-object/from16 v2, p1

    move-object/from16 v1, p0

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, v1, Landroidx/loader/app/services/b;->a:Ljava/net/HttpURLConnection;

    iput-object v3, v1, Landroidx/loader/app/services/b;->b:Landroidx/loader/app/services/b$a;

    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    iput-object v2, v1, Landroidx/loader/app/services/b;->a:Ljava/net/HttpURLConnection;

    sget-object v20, Landroidx/loader/app/services/b;->short:[S

    const v23, 0xc3d

    const v21, 0x0

    const v22, 0x3

    invoke-static/range {v20 .. v23}, Landroidx/loader/app/services/ۡۤۡۦ;->ۣۧۤۨ([SIII)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v0, v20

    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-interface {v3, v2}, Landroidx/loader/app/services/b$a;->a(Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final native a()Z
.end method

.method public native b()V
.end method
