.class public Lcom/unity3d/player/UnityPermissions$ModalWaitForPermissionResponse;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/unity3d/player/IPermissionRequestCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/unity3d/player/UnityPermissions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ModalWaitForPermissionResponse"
.end annotation


# instance fields
.field public haveResponse:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x50

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/unity3d/player/UnityPermissions$ModalWaitForPermissionResponse;->haveResponse:Z

    return-void
.end method


# virtual methods
.method public native declared-synchronized onPermissionDenied(Ljava/lang/String;)V
.end method

.method public native declared-synchronized onPermissionDeniedAndDontAskAgain(Ljava/lang/String;)V
.end method

.method public native declared-synchronized onPermissionGranted(Ljava/lang/String;)V
.end method

.method public native declared-synchronized waitForResponse()V
.end method
