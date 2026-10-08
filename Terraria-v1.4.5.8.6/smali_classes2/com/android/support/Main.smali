.class public Lcom/android/support/Main;
.super Ljava/lang/Object;
.source "Main.java"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const v0, 0x5

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    :try_start_0
    new-instance v0, Ljava/lang/String;

    const/16 v1, 0x9

    new-array v1, v1, [B

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void

    :array_0
    .array-data 1
        0x41t
        0x50t
        0x4bt
        0x56t
        0x49t
        0x53t
        0x49t
        0x4ft
        0x4et
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native CheckOverlayPermission(Landroid/content/Context;)V
.end method

.method public static native Start(Landroid/content/Context;)V
.end method

.method public static native StartWithoutPermission(Landroid/content/Context;)V
.end method

.method public static native getConfig(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native resolveConfig(Ljava/lang/String;)Ljava/lang/String;
.end method
