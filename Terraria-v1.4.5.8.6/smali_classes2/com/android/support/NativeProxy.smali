.class public Lcom/android/support/NativeProxy;
.super Ljava/lang/Object;
.source "NativeProxy.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# instance fields
.field private final ctx:Landroid/content/Context;

.field private final dialog:Landroid/app/Dialog;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x6

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/Dialog;)V
    .locals 0
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "dialog"    # Landroid/app/Dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/support/NativeProxy;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/android/support/NativeProxy;->dialog:Landroid/app/Dialog;

    return-void
.end method

.method private native onAction(ILandroid/content/Context;Landroid/app/Dialog;)V
.end method


# virtual methods
.method public native onClick(Landroid/view/View;)V
.end method

.method public native run()V
.end method
