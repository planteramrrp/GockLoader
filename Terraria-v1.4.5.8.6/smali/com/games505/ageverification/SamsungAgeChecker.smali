.class public Lcom/games505/ageverification/SamsungAgeChecker;
.super Ljava/lang/Object;
.source "SamsungAgeChecker.java"


# static fields
.field static final ASAA_AUTHORITY:Ljava/lang/String; = "com.sec.android.app.samsungapps.provider.ASAA"

.field static final ASAA_META:Ljava/lang/String; = "com.sec.android.app.samsungapps.AccountabilityActProvider.version"

.field static final GALAXYSTORE:Ljava/lang/String; = "com.sec.android.app.samsungapps"

.field static final KEY_RESULT_AGE_LOWER:Ljava/lang/String; = "ageLower"

.field static final KEY_RESULT_USER_STATUS:Ljava/lang/String; = "userStatus"

.field static final METHOD_GET_AGE_SIGNAL_RESULT:Ljava/lang/String; = "getAgeSignalResult"

.field static final QUERY_SETTINGS:Ljava/lang/String; = "settings"

.field static final URI_ASAA_SETTINGS:Ljava/lang/String; = "content://com.sec.android.app.samsungapps.provider.ASAA/settings"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Request(Landroid/app/Activity;)V
    .locals 6

    const/4 v0, 0x0

    sget-object v0, Lbitter/jnibridge/xW/WwtffUAG;->KYT:Ljava/lang/String;

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/internal/AwdZ/LfvLkOTZzvyMmD;->MbIaeQQNXmgTY:Ljava/lang/String;

    :try_start_0
    invoke-static {p0}, Lcom/games505/ageverification/SamsungAgeChecker;->checkProviderAvailable(Landroid/content/Context;)Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 v3, 0x0

    sget-object v3, Lcom/google/android/gms/dynamite/lS/pySZRvi;->pvASuzVhG:Ljava/lang/String;

    if-nez v2, :cond_0

    :try_start_1
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/games505/ageverification/SamsungAgeChecker;->checkState(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    const/4 v2, 0x0

    :try_start_2
    const/4 v4, 0x0

    sget-object v4, Landroidx/lifecycle/livedata/kHI/zjbnNviTrZCyB;->hcJSDlNOS:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "getAgeSignalResult"

    invoke-virtual {p0, v4, v5, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    if-eqz v2, :cond_7

    :try_start_3
    const/4 p0, 0x0

    sget-object p0, Landroidx/core/content/res/XR/lCKJLLlapYz;->zlEawQpOUyLv:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v2, p0, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    const-string v4, ""

    if-nez p0, :cond_6

    :try_start_4
    const-string p0, "userStatus"

    invoke-virtual {v2, p0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v5, 0x0

    sget-object v5, Lcom/google/android/gms/common/api/internal/ZB/EMgmVPFP;->mnKIwru:Ljava/lang/String;

    if-ne p0, v5, :cond_3

    const-string p0, "ageLower"

    invoke-virtual {v2, p0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :try_start_5
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v2, 0xd

    if-ge p0, v2, :cond_2

    const/4 p0, 0x0

    sget-object p0, Lcom/google/android/gms/common/annotation/VFo/AxzTiMm;->CkaGxo:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_0

    :catch_1
    :try_start_6
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string v2, "SUPERVISED_APPROVAL_DENIED"

    if-ne p0, v2, :cond_4

    const/4 p0, 0x0

    sget-object p0, Lcom/google/android/gms/common/util/concurrent/nzi/zMqkhWiW;->yoPz:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string v2, "SUPERVISED_APPROVAL_PENDING"

    if-ne p0, v2, :cond_5

    const/4 p0, 0x0

    sget-object p0, Landroidx/lifecycle/livedata/kHI/zjbnNviTrZCyB;->QTNvAfoSte:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    invoke-static {v1, v0, v3}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const-string p0, "result_message"

    invoke-virtual {v2, p0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_7
    const/4 p0, 0x0

    sget-object p0, Landroidx/core/accessibilityservice/VTe/ygiQrvzwg;->bnDKBmG:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2

    goto :goto_0

    :catch_2
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static checkProviderAvailable(Landroid/content/Context;)Z
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.sec.android.app.samsungapps"

    const/16 v1, 0x80

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_0

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/dynamite/lS/VDqcfA;->PadIgbQLXiyh:Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, v0, p0

    if-ltz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private static checkState(Landroid/content/Context;)Z
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v0, 0x0

    :try_start_0
    const/4 v1, 0x0

    sget-object v1, Landroid/support/v4/app/UiMQ/cVIxaNeGbIrgU;->MSMqylHVYOJcQwo:Ljava/lang/String;

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, "1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    move v0, p0

    :catch_0
    :cond_0
    return v0
.end method
