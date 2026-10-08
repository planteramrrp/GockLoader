.class public Lcom/games505/ageverification/GoogleAgeChecker;
.super Ljava/lang/Object;
.source "GoogleAgeChecker.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Request(Landroid/app/Activity;)V
    .locals 3

    const/4 v0, 0x0

    sget-object v0, Landroidx/lifecycle/viewmodel/ndl/vimhSrWqHRRpRm;->MpSUY:Ljava/lang/String;

    const-string v1, "AgeVerificationChecker"

    if-nez p0, :cond_0

    const-string p0, "null activity"

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/google/android/play/agesignals/AgeSignalsManagerFactory;->create(Landroid/content/Context;)Lcom/google/android/play/agesignals/AgeSignalsManager;

    move-result-object p0

    invoke-static {}, Lcom/google/android/play/agesignals/AgeSignalsRequest;->builder()Lcom/google/android/play/agesignals/AgeSignalsRequest$Builder;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/android/play/agesignals/AgeSignalsRequest$Builder;->build()Lcom/google/android/play/agesignals/AgeSignalsRequest;

    move-result-object v2

    invoke-interface {p0, v2}, Lcom/google/android/play/agesignals/AgeSignalsManager;->checkAgeSignals(Lcom/google/android/play/agesignals/AgeSignalsRequest;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    new-instance v2, Lcom/games505/ageverification/GoogleAgeChecker$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/games505/ageverification/GoogleAgeChecker$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v2}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    move-result-object p0

    new-instance v2, Lcom/games505/ageverification/GoogleAgeChecker$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/games505/ageverification/GoogleAgeChecker$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v2}, Lcom/google/android/gms/tasks/Task;->addOnFailureListener(Lcom/google/android/gms/tasks/OnFailureListener;)Lcom/google/android/gms/tasks/Task;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$Request$0(Lcom/google/android/play/agesignals/AgeSignalsResult;)V
    .locals 5

    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->userStatus()Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v1, Landroidx/lifecycle/viewmodel/ndl/vimhSrWqHRRpRm;->nXSqUe:Ljava/lang/String;

    const/4 v2, 0x0

    sget-object v2, Landroid/support/v4/os/oNMF/nmLlRKdGLMTlG;->TQMjecpth:Ljava/lang/String;

    const-string v3, "AgeVerificationChecker"

    if-nez v0, :cond_0

    invoke-static {v3, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->userStatus()Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x0

    sget-object p0, Landroid/support/v4/graphics/drawable/biku/DiRUJQbpDlBMeP;->XQsaZWDt:Ljava/lang/String;

    invoke-static {v3, v2, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->userStatus()Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "Supervised_Pending"

    invoke-static {v3, v2, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->userStatus()Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->ageLower()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/google/android/play/agesignals/AgeSignalsResult;->ageLower()Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/16 v0, 0xd

    if-ge p0, v0, :cond_3

    const/4 p0, 0x0

    sget-object p0, Landroidx/core/database/sqlite/WhCl/lwnRwpVLidhlsb;->alLGOPhmiphQMZ:Ljava/lang/String;

    invoke-static {v3, v2, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    invoke-static {v3, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    invoke-static {v3, v2, v1}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic lambda$Request$1(Ljava/lang/Exception;)V
    .locals 2

    const/4 v0, 0x0

    sget-object v0, Lcom/google/android/gms/common/api/internal/ZB/EMgmVPFP;->ETRYwIS:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    sget-object v1, Lcom/google/android/gms/common/sqlite/AZe/sRXqOoDAnKbizi;->kaqQVQrwZKAT:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Lcom/unity3d/player/UnityPlayer;->UnitySendMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
