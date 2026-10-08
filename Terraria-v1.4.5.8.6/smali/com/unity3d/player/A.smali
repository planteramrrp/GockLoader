.class public Lcom/unity3d/player/A;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lcom/unity3d/player/a/c;

.field public b:Ljava/lang/Runnable;

.field public c:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x0

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/unity3d/player/A;->a:Lcom/unity3d/player/a/c;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/unity3d/player/A;->c:Z

    iput-object p1, p0, Lcom/unity3d/player/A;->b:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected native registerOnBackPressedCallback()V
.end method

.method protected native unregisterOnBackPressedCallback()V
.end method
