.class public final synthetic Landroidx/loader/app/services/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Landroid/app/AlertDialog;


# direct methods
.method static constructor <clinit>()V
    .locals 52

    const v0, 0x10

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/app/AlertDialog;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Landroidx/loader/app/services/g;->a:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final native onClick(Landroid/view/View;)V
.end method
