.class public final Lcom/unity3d/player/o0;
.super Lcom/unity3d/player/M0;
.source "SourceFile"


# instance fields
.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:I

.field public final synthetic e:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x61

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;ZLjava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/o0;->e:Lcom/unity3d/player/UnityPlayer;

    iput-boolean p2, p0, Lcom/unity3d/player/o0;->b:Z

    iput-object p3, p0, Lcom/unity3d/player/o0;->c:Ljava/lang/String;

    iput p4, p0, Lcom/unity3d/player/o0;->d:I

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/unity3d/player/M0;-><init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/M0-IA;)V

    return-void
.end method


# virtual methods
.method public final native a()V
.end method
