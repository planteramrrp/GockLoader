.class public final Lcom/unity3d/player/U0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:I

.field public final synthetic e:Z

.field public final synthetic f:J

.field public final synthetic g:J

.field public final synthetic h:Lcom/unity3d/player/Z0;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x55

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/Z0;Ljava/lang/String;IIIZJJ)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/U0;->h:Lcom/unity3d/player/Z0;

    iput-object p2, p0, Lcom/unity3d/player/U0;->a:Ljava/lang/String;

    iput p3, p0, Lcom/unity3d/player/U0;->b:I

    iput p4, p0, Lcom/unity3d/player/U0;->c:I

    iput p5, p0, Lcom/unity3d/player/U0;->d:I

    iput-boolean p6, p0, Lcom/unity3d/player/U0;->e:Z

    iput-wide p7, p0, Lcom/unity3d/player/U0;->f:J

    iput-wide p9, p0, Lcom/unity3d/player/U0;->g:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
