.class public Lcom/mod/modmenu$ResultFragment;
.super Landroid/app/Fragment;
.source "modmenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mod/modmenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ResultFragment"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 9

    .line 45
    const-string v0, "uwu nya"

    invoke-super {p0, p1, p2, p3}, Landroid/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 46
    const/4 v1, -0x1

    if-ne p2, v1, :cond_74

    const/4 p2, 0x1

    if-ne p1, p2, :cond_74

    if-nez p3, :cond_e

    goto :goto_74

    .line 48
    :cond_e
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 49
    nop

    .line 52
    :try_start_13
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mod/modmenu$ResultFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p3

    const-string v2, "meowzip.zip"

    invoke-direct {p2, p3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0}, Lcom/mod/modmenu$ResultFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_2e} :catch_68

    .line 54
    :try_start_2e
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_5c

    .line 55
    const/16 v2, 0x1000

    :try_start_35
    new-array v2, v2, [B

    .line 57
    :goto_37
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-eq v3, v1, :cond_42

    .line 58
    const/4 v4, 0x0

    invoke-virtual {p3, v2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_41
    .catchall {:try_start_35 .. :try_end_41} :catchall_52

    goto :goto_37

    .line 60
    :cond_42
    :try_start_42
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_5c

    if-eqz p1, :cond_4a

    :try_start_47
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 61
    :cond_4a
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mod/modmenu;->loadZip(Ljava/lang/String;)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_51} :catch_68

    .line 65
    goto :goto_6e

    .line 53
    :catchall_52
    move-exception p2

    :try_start_53
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception p3

    :try_start_58
    invoke-static {p2, p3}, Lcom/mod/modmenu$ResultFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_5b
    throw p2
    :try_end_5c
    .catchall {:try_start_58 .. :try_end_5c} :catchall_5c

    :catchall_5c
    move-exception p2

    if-eqz p1, :cond_67

    :try_start_5f
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception p1

    :try_start_64
    invoke-static {p2, p1}, Lcom/mod/modmenu$ResultFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_67
    :goto_67
    throw p2
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_68} :catch_68

    .line 63
    :catch_68
    move-exception p1

    .line 64
    const-string p1, "oopsies something explosioned when getting zip file owo"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    :goto_6e
    const-string p1, ">w< got the file nyaaa!!!~~~"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return-void

    .line 46
    :cond_74
    :goto_74
    return-void
.end method
