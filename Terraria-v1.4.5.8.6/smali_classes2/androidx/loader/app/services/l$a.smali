.class public Landroidx/loader/app/services/l$a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/loader/app/services/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/loader/app/services/l;->k(Ljava/lang/Object;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x1d

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    iput-object v1, v0, Landroidx/loader/app/services/l$a;->a:Landroid/content/Context;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic c(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l$a;->g(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic d(Landroid/content/Context;Ljava/lang/Exception;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l$a;->h(Landroid/content/Context;Ljava/lang/Exception;)V

    return-void
.end method

.method public static synthetic e(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l$a;->f(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic f(Landroid/content/Context;Ljava/lang/Throwable;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l;->p(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static synthetic g(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l;->o(Landroid/content/Context;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic h(Landroid/content/Context;Ljava/lang/Exception;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l;->p(Landroid/content/Context;Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method public native a(Ljava/lang/Throwable;)V
.end method

.method public native b(Ljava/io/InputStream;)V
.end method
