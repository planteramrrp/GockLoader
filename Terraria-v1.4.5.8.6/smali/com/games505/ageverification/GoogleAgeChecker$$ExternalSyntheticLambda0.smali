.class public final synthetic Lcom/games505/ageverification/GoogleAgeChecker$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Lcom/google/android/play/agesignals/AgeSignalsResult;

    invoke-static {p1}, Lcom/games505/ageverification/GoogleAgeChecker;->lambda$Request$0(Lcom/google/android/play/agesignals/AgeSignalsResult;)V

    return-void
.end method
