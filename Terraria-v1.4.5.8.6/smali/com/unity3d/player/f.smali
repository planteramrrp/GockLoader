.class public final Lcom/unity3d/player/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Ljava/util/Set;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:J

.field public e:J

.field public f:I

.field public g:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x70

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;Ljava/lang/String;IJJII)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/f;->a:Ljava/util/Set;

    iput-object p2, p0, Lcom/unity3d/player/f;->b:Ljava/lang/String;

    iput p3, p0, Lcom/unity3d/player/f;->c:I

    iput-wide p4, p0, Lcom/unity3d/player/f;->d:J

    iput-wide p6, p0, Lcom/unity3d/player/f;->e:J

    iput p8, p0, Lcom/unity3d/player/f;->f:I

    iput p9, p0, Lcom/unity3d/player/f;->g:I

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
