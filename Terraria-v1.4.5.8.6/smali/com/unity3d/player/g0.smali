.class public final Lcom/unity3d/player/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/unity3d/player/UnityPlayer;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Z

.field public final synthetic e:Z

.field public final synthetic f:Z

.field public final synthetic g:Z

.field public final synthetic h:Ljava/lang/String;

.field public final synthetic i:I

.field public final synthetic j:Z

.field public final synthetic k:Z

.field public final synthetic l:Lcom/unity3d/player/UnityPlayer;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x71

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Lcom/unity3d/player/UnityPlayer;Lcom/unity3d/player/UnityPlayer;Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
    .locals 0

    iput-object p1, p0, Lcom/unity3d/player/g0;->l:Lcom/unity3d/player/UnityPlayer;

    iput-object p2, p0, Lcom/unity3d/player/g0;->a:Lcom/unity3d/player/UnityPlayer;

    iput-object p3, p0, Lcom/unity3d/player/g0;->b:Ljava/lang/String;

    iput p4, p0, Lcom/unity3d/player/g0;->c:I

    iput-boolean p5, p0, Lcom/unity3d/player/g0;->d:Z

    iput-boolean p6, p0, Lcom/unity3d/player/g0;->e:Z

    iput-boolean p7, p0, Lcom/unity3d/player/g0;->f:Z

    iput-boolean p8, p0, Lcom/unity3d/player/g0;->g:Z

    iput-object p9, p0, Lcom/unity3d/player/g0;->h:Ljava/lang/String;

    iput p10, p0, Lcom/unity3d/player/g0;->i:I

    iput-boolean p11, p0, Lcom/unity3d/player/g0;->j:Z

    iput-boolean p12, p0, Lcom/unity3d/player/g0;->k:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final native run()V
.end method
