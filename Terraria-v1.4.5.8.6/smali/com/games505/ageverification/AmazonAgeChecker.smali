.class public Lcom/games505/ageverification/AmazonAgeChecker;
.super Ljava/lang/Object;
.source "AmazonAgeChecker.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Request(Landroid/app/Activity;)V
    .locals 5

    const/4 v0, 0x0

    sget-object v0, Landroidx/core/content/res/XR/lCKJLLlapYz;->XFTOxkskJz:Ljava/lang/String;

    const-string v1, "AgeVerificationChecker"

    :try_start_0
    new-instance v2, Lcom/games505/ageverification/AmazonUserDataClient;

    invoke-direct {v2}, Lcom/games505/ageverification/AmazonUserDataClient;-><init>()V

    invoke-virtual {v2, p0}, Lcom/games505/ageverification/AmazonUserDataClient;->getUserData(Landroid/content/Context;)Lcom/games505/ageverification/AmazonUserData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getUserStatus()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "Valid"

    if-eqz v2, :cond_4

    :try_start_1
    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getUserStatus()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getUserStatus()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    sget-object v4, Lcom/unity3d/player/a/cDXi/yopdBvCl;->pXfEmfJUvEKFBZ:Ljava/lang/String;

    if-ne v2, v4, :cond_1

    const-string p0, "Supervised_Denied"

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getUserStatus()Ljava/lang/String;

    move-result-object v2

    const-string v4, "SUPERVISED"

    if-ne v2, v4, :cond_3

    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getAgeLower()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/games505/ageverification/AmazonUserData;->getAgeLower()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v2, 0xd

    if-ge p0, v2, :cond_2

    const-string p0, "Supervised_Underaged"

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    :goto_0
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
