.class public final Lcom/unity3d/player/a0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/unity3d/player/Z;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x4d

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/a0;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final native a()V
.end method

.method public final native a(Lcom/unity3d/player/Y;)V
.end method
