.class public final Lcom/unity3d/player/G;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# instance fields
.field public a:Ljava/lang/Runnable;

.field public b:Lcom/unity3d/player/UnityPlayer;

.field public c:J

.field public final synthetic d:J


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x36

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;J)V
    .locals 3

    iput-wide p2, p0, Lcom/unity3d/player/G;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/unity3d/player/J;

    invoke-static {}, Lcom/unity3d/player/ReflectionHelper;->-$$Nest$sfgetb()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p2, p3}, Lcom/unity3d/player/J;-><init>(JJ)V

    iput-object v0, p0, Lcom/unity3d/player/G;->a:Ljava/lang/Runnable;

    iput-object p1, p0, Lcom/unity3d/player/G;->b:Lcom/unity3d/player/UnityPlayer;

    iput-wide v1, p0, Lcom/unity3d/player/G;->c:J

    return-void
.end method

.method public static native a(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;Lcom/unity3d/player/I;)Ljava/lang/Object;
.end method


# virtual methods
.method protected native finalize()V
.end method

.method public final native invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
.end method
