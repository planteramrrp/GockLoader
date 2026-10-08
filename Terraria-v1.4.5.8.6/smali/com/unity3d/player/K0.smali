.class public final Lcom/unity3d/player/K0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Handler$Callback;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/L0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3d

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/L0;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/K0;->a:Lcom/unity3d/player/L0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native handleMessage(Landroid/os/Message;)Z
.end method
