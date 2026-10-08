.class public abstract synthetic Landroidx/loader/app/services/d;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method public static bridge synthetic a(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;
    .locals 51
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
