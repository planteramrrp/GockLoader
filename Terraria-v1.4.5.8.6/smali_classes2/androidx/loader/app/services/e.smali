.class public abstract synthetic Landroidx/loader/app/services/e;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 52

    return-void
.end method

.method public static bridge synthetic a(Ljava/lang/String;I)Landroid/text/Spanned;
    .locals 51
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    move/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    return-object v0
.end method
