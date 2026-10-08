.class public final Lcom/unity3d/player/L0;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field public a:Landroid/os/Handler;

.field public b:Z

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field public final synthetic i:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/L0;Lcom/unity3d/player/J0;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/L0;->a(Lcom/unity3d/player/J0;)V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3f

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 1

    iput-object p1, p0, Lcom/unity3d/player/L0;->i:Lcom/unity3d/player/UnityPlayer;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/unity3d/player/L0;->b:Z

    iput-boolean p1, p0, Lcom/unity3d/player/L0;->c:Z

    const/4 v0, 0x2

    iput v0, p0, Lcom/unity3d/player/L0;->d:I

    iput p1, p0, Lcom/unity3d/player/L0;->e:I

    const/4 p1, 0x5

    iput p1, p0, Lcom/unity3d/player/L0;->h:I

    return-void
.end method

.method public synthetic constructor <init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/L0-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/unity3d/player/L0;-><init>(Lcom/unity3d/player/UnityPlayer;)V

    return-void
.end method

.method private native a(Lcom/unity3d/player/J0;)V
.end method


# virtual methods
.method public final native run()V
.end method
