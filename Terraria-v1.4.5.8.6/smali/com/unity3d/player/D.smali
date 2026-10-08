.class public final Lcom/unity3d/player/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public a:Lcom/unity3d/player/IPermissionRequestCallbacks;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x8

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/IPermissionRequestCallbacks;Ljava/lang/String;IZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/D;->a:Lcom/unity3d/player/IPermissionRequestCallbacks;

    iput-object p2, p0, Lcom/unity3d/player/D;->b:Ljava/lang/String;

    iput p3, p0, Lcom/unity3d/player/D;->c:I

    iput-boolean p4, p0, Lcom/unity3d/player/D;->d:Z

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
