.class public Lcom/unity3d/player/UnityPermissions;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/unity3d/player/UnityPermissions$ModalWaitForPermissionResponse;
    }
.end annotation


# static fields
.field public static final SKIP_DIALOG_METADATA_NAME:Ljava/lang/String; = "unityplayer.SkipPermissionsDialog"


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x51

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native checkInfoForMetadata(Landroid/content/pm/PackageItemInfo;)Z
.end method

.method public static native hasUserAuthorizedPermission(Landroid/app/Activity;Ljava/lang/String;)Z
.end method

.method public static native requestUserPermissions(Landroid/app/Activity;[Ljava/lang/String;Lcom/unity3d/player/IPermissionRequestCallbacks;)V
.end method

.method public static native skipPermissionsDialog(Landroid/app/Activity;)Z
.end method
