.class public final Lcom/unity3d/player/V;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/X;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x44

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/X;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/V;->a:Lcom/unity3d/player/X;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onCancel(Landroid/content/DialogInterface;)V
.end method
