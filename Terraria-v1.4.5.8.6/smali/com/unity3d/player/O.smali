.class public final Lcom/unity3d/player/O;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/P;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x27

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/P;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/O;->a:Lcom/unity3d/player/P;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
