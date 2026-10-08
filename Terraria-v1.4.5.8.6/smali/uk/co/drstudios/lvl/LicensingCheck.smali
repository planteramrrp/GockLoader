.class public Luk/co/drstudios/lvl/LicensingCheck;
.super Landroid/os/Binder;
.source "LicensingCheck.java"

# interfaces
.implements Lcom/google/android/vending/licensing/LicenseCheckerCallback;


# static fields
.field private static final SALT:[B


# instance fields
.field Reason:I

.field Result:Ljava/lang/String;

.field private mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

.field private mContext:Landroid/content/Context;

.field private mDone:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x9f

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    const/16 v0, 0x14

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Luk/co/drstudios/lvl/LicensingCheck;->SALT:[B

    return-void

    :array_0
    .array-data 1
        -0x2et
        0x41t
        0x1et
        -0x80t
        -0x67t
        -0x39t
        0x4at
        -0x40t
        0x33t
        0x58t
        -0x5ft
        -0x2dt
        0x4dt
        -0x75t
        -0x24t
        -0x71t
        -0xbt
        0x20t
        -0x40t
        0x59t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Luk/co/drstudios/lvl/LicensingCheck;->mDone:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public native SetContext(Landroid/content/Context;)V
.end method

.method public native allow(I)V
.end method

.method public native applicationError(I)V
.end method

.method public native dontAllow(I)V
.end method

.method public native followLink(Ljava/lang/String;)V
.end method

.method public native performCheck(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method
