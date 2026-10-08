.class public final Lcom/unity3d/player/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/a/c;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x74

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/a/c;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/d;->a:Lcom/unity3d/player/a/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native onBackInvoked()V
.end method
