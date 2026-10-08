.class public Lcom/unity3d/player/HFPStatus;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Landroid/content/Context;

.field public b:Landroid/content/BroadcastReceiver;

.field public c:Z

.field public d:Landroid/media/AudioManager;

.field public e:Z

.field public f:I


# direct methods
.method public static bridge synthetic -$$Nest$fgetc(Lcom/unity3d/player/HFPStatus;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/unity3d/player/HFPStatus;->c:Z

    return p0
.end method

.method public static bridge synthetic -$$Nest$fgetd(Lcom/unity3d/player/HFPStatus;)Landroid/media/AudioManager;
    .locals 0

    iget-object p0, p0, Lcom/unity3d/player/HFPStatus;->d:Landroid/media/AudioManager;

    return-object p0
.end method

.method public static bridge synthetic -$$Nest$fputf(Lcom/unity3d/player/HFPStatus;I)V
    .locals 0

    iput p1, p0, Lcom/unity3d/player/HFPStatus;->f:I

    return-void
.end method

.method public static bridge synthetic -$$Nest$ma(Lcom/unity3d/player/HFPStatus;)V
    .locals 0

    invoke-direct {p0}, Lcom/unity3d/player/HFPStatus;->a()V

    return-void
.end method

.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x32

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/HFPStatus;->b:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/unity3d/player/HFPStatus;->c:Z

    iput-object v0, p0, Lcom/unity3d/player/HFPStatus;->d:Landroid/media/AudioManager;

    iput-boolean v1, p0, Lcom/unity3d/player/HFPStatus;->e:Z

    const/4 v0, 0x1

    iput v0, p0, Lcom/unity3d/player/HFPStatus;->f:I

    iput-object p1, p0, Lcom/unity3d/player/HFPStatus;->a:Landroid/content/Context;

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/unity3d/player/HFPStatus;->d:Landroid/media/AudioManager;

    invoke-direct {p0}, Lcom/unity3d/player/HFPStatus;->initHFPStatusJni()V

    return-void
.end method

.method private native a()V
.end method

.method private final native deinitHFPStatusJni()V
.end method

.method private final native initHFPStatusJni()V
.end method


# virtual methods
.method public final native b()V
.end method

.method protected native clearHFPStat()V
.end method

.method protected native getHFPStat()Z
.end method

.method protected native requestHFPStat()V
.end method

.method protected native setHFPRecordingStat(Z)V
.end method
