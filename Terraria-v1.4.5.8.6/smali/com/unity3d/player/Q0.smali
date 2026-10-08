.class public final Lcom/unity3d/player/Q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/unity3d/player/R0;

.field public b:Z


# direct methods
.method public static bridge synthetic -$$Nest$fputb(Lcom/unity3d/player/Q0;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/Q0;->b:Z

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x2c

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/R0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/Q0;->a:Lcom/unity3d/player/R0;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/unity3d/player/Q0;->b:Z

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
