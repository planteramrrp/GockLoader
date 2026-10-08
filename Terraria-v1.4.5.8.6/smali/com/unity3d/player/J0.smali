.class public final enum Lcom/unity3d/player/J0;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum a:Lcom/unity3d/player/J0;

.field public static final enum b:Lcom/unity3d/player/J0;

.field public static final enum c:Lcom/unity3d/player/J0;

.field public static final enum d:Lcom/unity3d/player/J0;

.field public static final enum e:Lcom/unity3d/player/J0;

.field public static final enum f:Lcom/unity3d/player/J0;

.field public static final enum g:Lcom/unity3d/player/J0;

.field public static final enum h:Lcom/unity3d/player/J0;

.field public static final enum i:Lcom/unity3d/player/J0;

.field public static final enum j:Lcom/unity3d/player/J0;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x0

    const-string v2, "PAUSE"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->a:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x1

    const-string v2, "RESUME"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->b:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x2

    const/4 v2, 0x0

    sget-object v2, Landroidx/core/internal/view/yV/svzXBYwav;->cCRNoHxSqw:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->c:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x3

    const-string v2, "SURFACE_LOST"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->d:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x4

    const-string v2, "SURFACE_ACQUIRED"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->e:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x5

    const-string v2, "FOCUS_LOST"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->f:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x6

    const-string v2, "FOCUS_GAINED"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->g:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/4 v1, 0x7

    const-string v2, "NEXT_FRAME"

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->h:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/16 v1, 0x8

    const/4 v2, 0x0

    sget-object v2, Landroidx/core/database/sqlite/WhCl/lwnRwpVLidhlsb;->NTs:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->i:Lcom/unity3d/player/J0;

    new-instance v0, Lcom/unity3d/player/J0;

    const/16 v1, 0x9

    const/4 v2, 0x0

    sget-object v2, Lcom/google/android/gms/common/stats/teLD/GaTHznEKWLn;->KTY:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/unity3d/player/J0;-><init>(ILjava/lang/String;)V

    sput-object v0, Lcom/unity3d/player/J0;->j:Lcom/unity3d/player/J0;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0
    .annotation runtime Lnp/dcc/Dex2C;
    .end annotation

    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method
