.class public final Lcom/unity3d/player/I;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:J

.field public b:Z


# direct methods
.method public static bridge synthetic -$$Nest$fgeta(Lcom/unity3d/player/I;)J
    .locals 2
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    iget-wide v0, p0, Lcom/unity3d/player/I;->a:J

    return-wide v0
.end method

.method public static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/I;)Z
    .locals 0
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    iget-boolean p0, p0, Lcom/unity3d/player/I;->b:Z

    return p0
.end method

.method public static bridge synthetic -$$Nest$fputa(Lcom/unity3d/player/I;J)V
    .locals 0
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    iput-wide p1, p0, Lcom/unity3d/player/I;->a:J

    return-void
.end method

.method public constructor <init>(JZ)V
    .locals 0
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/unity3d/player/I;->a:J

    iput-boolean p3, p0, Lcom/unity3d/player/I;->b:Z

    return-void
.end method
