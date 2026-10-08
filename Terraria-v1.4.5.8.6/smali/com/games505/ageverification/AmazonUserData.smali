.class public Lcom/games505/ageverification/AmazonUserData;
.super Ljava/lang/Object;
.source "AmazonUserData.java"


# instance fields
.field private final ageLower:Ljava/lang/Integer;

.field private final ageUpper:Ljava/lang/Integer;

.field private final mostRecentApprovalDate:Ljava/lang/String;

.field private final responseStatus:Ljava/lang/String;

.field private final userId:Ljava/lang/String;

.field private final userStatus:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/games505/ageverification/AmazonUserData;->responseStatus:Ljava/lang/String;

    iput-object p2, p0, Lcom/games505/ageverification/AmazonUserData;->userStatus:Ljava/lang/String;

    iput-object p3, p0, Lcom/games505/ageverification/AmazonUserData;->ageLower:Ljava/lang/Integer;

    iput-object p4, p0, Lcom/games505/ageverification/AmazonUserData;->ageUpper:Ljava/lang/Integer;

    iput-object p5, p0, Lcom/games505/ageverification/AmazonUserData;->userId:Ljava/lang/String;

    iput-object p6, p0, Lcom/games505/ageverification/AmazonUserData;->mostRecentApprovalDate:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAgeLower()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->ageLower:Ljava/lang/Integer;

    return-object v0
.end method

.method public getAgeUpper()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->ageUpper:Ljava/lang/Integer;

    return-object v0
.end method

.method public getMostRecentApprovalDate()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->mostRecentApprovalDate:Ljava/lang/String;

    return-object v0
.end method

.method public getResponseStatus()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->responseStatus:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->userId:Ljava/lang/String;

    return-object v0
.end method

.method public getUserStatus()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/games505/ageverification/AmazonUserData;->userStatus:Ljava/lang/String;

    return-object v0
.end method
