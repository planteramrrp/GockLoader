.class public final Lcom/unity3d/player/N0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static e:Z


# instance fields
.field public a:Z

.field public b:Z

.field public c:Z

.field public d:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x24

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/N0;->a:Z

    iput-boolean v0, p0, Lcom/unity3d/player/N0;->b:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/unity3d/player/N0;->c:Z

    iput-boolean v0, p0, Lcom/unity3d/player/N0;->d:Z

    return-void
.end method

.method public static native d()Z
.end method

.method public static native e()V
.end method

.method public static native f()V
.end method


# virtual methods
.method final native a()Z
.end method

.method final native a(Z)Z
.end method

.method final native b(Z)V
.end method

.method final native b()Z
.end method

.method final native c(Z)V
.end method

.method final native c()Z
.end method

.method final native d(Z)V
.end method

.method final native e(Z)V
.end method

.method public final native toString()Ljava/lang/String;
.end method
