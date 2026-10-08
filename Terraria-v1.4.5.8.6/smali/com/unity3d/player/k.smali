.class public final Lcom/unity3d/player/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

.field public b:J

.field public c:[Ljava/lang/String;

.field public d:[I

.field public e:[I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x7a

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;J[Ljava/lang/String;[I[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/k;->a:Lcom/unity3d/player/IAssetPackManagerStatusQueryCallback;

    iput-wide p2, p0, Lcom/unity3d/player/k;->b:J

    iput-object p4, p0, Lcom/unity3d/player/k;->c:[Ljava/lang/String;

    iput-object p5, p0, Lcom/unity3d/player/k;->d:[I

    iput-object p6, p0, Lcom/unity3d/player/k;->e:[I

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
