.class public final Lcom/unity3d/player/r0;
.super Lcom/unity3d/player/M0;
.source "SourceFile"


# instance fields
.field public final synthetic b:Z

.field public final synthetic c:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x6e

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;Z)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/r0;->c:Lcom/unity3d/player/UnityPlayer;

    iput-boolean p2, p0, Lcom/unity3d/player/r0;->b:Z

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/M0;-><init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/M0-IA;)V

    return-void
.end method


# virtual methods
.method public final native a()V
.end method
