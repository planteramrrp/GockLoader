.class public final Lcom/unity3d/player/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:[Ljava/lang/String;

.field public final synthetic b:Lcom/unity3d/player/PermissionFragment;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0xd

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/PermissionFragment;[Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/C;->b:Lcom/unity3d/player/PermissionFragment;

    iput-object p2, p0, Lcom/unity3d/player/C;->a:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
