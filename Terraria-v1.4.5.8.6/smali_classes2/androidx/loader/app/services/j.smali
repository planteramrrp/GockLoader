.class public final synthetic Landroidx/loader/app/services/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Lorg/json/JSONObject;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x13

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 51

    move-object/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Landroidx/loader/app/services/j;->a:Landroid/content/Context;

    iput-object v2, v0, Landroidx/loader/app/services/j;->b:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
