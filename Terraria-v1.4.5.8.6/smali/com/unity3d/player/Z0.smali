.class public final Lcom/unity3d/player/Z0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/unity3d/player/UnityPlayer;

.field public b:Landroid/content/Context;

.field public c:Lcom/unity3d/player/Y0;

.field public final d:Ljava/util/concurrent/Semaphore;

.field public final e:Ljava/util/concurrent/locks/ReentrantLock;

.field public f:Lcom/unity3d/player/R0;

.field public g:I

.field public h:Z

.field public i:Z


# direct methods
.method public static bridge synthetic -$$Nest$fgeta(Lcom/unity3d/player/Z0;)Lcom/unity3d/player/UnityPlayer;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/UnityPlayer;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetb(Lcom/unity3d/player/Z0;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->b:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetc(Lcom/unity3d/player/Z0;)Lcom/unity3d/player/Y0;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->c:Lcom/unity3d/player/Y0;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetd(Lcom/unity3d/player/Z0;)Ljava/util/concurrent/Semaphore;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->d:Ljava/util/concurrent/Semaphore;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgete(Lcom/unity3d/player/Z0;)Ljava/util/concurrent/locks/ReentrantLock;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->e:Ljava/util/concurrent/locks/ReentrantLock;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgetf(Lcom/unity3d/player/Z0;)Lcom/unity3d/player/R0;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/Z0;->f:Lcom/unity3d/player/R0;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fgeti(Lcom/unity3d/player/Z0;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/unity3d/player/Z0;->i:Z

    return p0
.end method

.method public static bridge synthetic -$$Nest$fputf(Lcom/unity3d/player/Z0;Lcom/unity3d/player/R0;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/Z0;->f:Lcom/unity3d/player/R0;

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputg(Lcom/unity3d/player/Z0;I)V
    .locals 0

    iput p1, p0, Lcom/unity3d/player/Z0;->g:I

    return-void
.end method

.method public static bridge synthetic -$$Nest$fputi(Lcom/unity3d/player/Z0;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/unity3d/player/Z0;->i:Z

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x41

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/UnityPlayer;

    iput-object v0, p0, Lcom/unity3d/player/Z0;->b:Landroid/content/Context;

    new-instance v1, Ljava/util/concurrent/Semaphore;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v1, p0, Lcom/unity3d/player/Z0;->d:Ljava/util/concurrent/Semaphore;

    new-instance v1, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v1}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v1, p0, Lcom/unity3d/player/Z0;->e:Ljava/util/concurrent/locks/ReentrantLock;

    iput-object v0, p0, Lcom/unity3d/player/Z0;->f:Lcom/unity3d/player/R0;

    const/4 v0, 0x2

    iput v0, p0, Lcom/unity3d/player/Z0;->g:I

    iput-boolean v2, p0, Lcom/unity3d/player/Z0;->h:Z

    iput-boolean v2, p0, Lcom/unity3d/player/Z0;->i:Z

    iput-object p1, p0, Lcom/unity3d/player/Z0;->a:Lcom/unity3d/player/UnityPlayer;

    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native a(Landroid/content/Context;Ljava/lang/String;IIIZJJLcom/unity3d/player/Y0;)Z
.end method

.method public final native b()V
.end method

.method public final native c()V
.end method

.method protected native runOnUiThread(Ljava/lang/Runnable;)V
.end method
