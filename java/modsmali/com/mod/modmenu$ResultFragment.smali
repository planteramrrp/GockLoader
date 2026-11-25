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

    .line 45
    invoke-direct {p0}, Landroid/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 12

    .line 48
    const-string v0, "uwu nya"

    invoke-super {p0, p1, p2, p3}, Landroid/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 49
    const/4 v1, -0x1

    if-ne p2, v1, :cond_f5

    const/4 p2, 0x1

    if-ne p1, p2, :cond_f5

    if-nez p3, :cond_f

    goto/16 :goto_f5

    .line 51
    :cond_f
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 52
    if-nez p1, :cond_16

    return-void

    .line 55
    :cond_16
    new-instance p2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mod/modmenu$ResultFragment;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p3

    const-string v1, "mrrpmraow"

    invoke-direct {p2, p3, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 56
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-nez p3, :cond_2e

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 59
    :cond_2e
    :try_start_2e
    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p3

    .line 60
    invoke-virtual {p0}, Lcom/mod/modmenu$ResultFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_3e} :catch_e9

    .line 61
    :try_start_3e
    new-instance v1, Ljava/util/zip/ZipInputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_43
    .catchall {:try_start_3e .. :try_end_43} :catchall_dd

    .line 64
    const/16 v2, 0x1000

    :try_start_45
    new-array v2, v2, [B

    .line 66
    :goto_47
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_c3

    .line 67
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    .line 70
    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_bb

    .line 74
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_8e

    .line 75
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_b0

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_86

    goto :goto_b0

    .line 76
    :cond_86
    new-instance p2, Ljava/io/IOException;

    const-string p3, "dieeeeee"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 79
    :cond_8e
    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 80
    if-eqz v3, :cond_9d

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_9d

    .line 81
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 83
    :cond_9d
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_a2
    .catchall {:try_start_45 .. :try_end_a2} :catchall_d3

    .line 85
    :goto_a2
    :try_start_a2
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_ad

    .line 86
    const/4 v5, 0x0

    invoke-virtual {v3, v2, v5, v4}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_ac
    .catchall {:try_start_a2 .. :try_end_ac} :catchall_b1

    goto :goto_a2

    .line 88
    :cond_ad
    :try_start_ad
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_b0
    .catchall {:try_start_ad .. :try_end_b0} :catchall_d3

    .line 90
    :cond_b0
    :goto_b0
    goto :goto_47

    .line 83
    :catchall_b1
    move-exception p2

    :try_start_b2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_b5
    .catchall {:try_start_b2 .. :try_end_b5} :catchall_b6

    goto :goto_ba

    :catchall_b6
    move-exception p3

    :try_start_b7
    invoke-static {p2, p3}, Lcom/mod/modmenu$ResultFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_ba
    throw p2

    .line 71
    :cond_bb
    new-instance p2, Ljava/io/IOException;

    const-string p3, "die"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_c3
    .catchall {:try_start_b7 .. :try_end_c3} :catchall_d3

    .line 91
    :cond_c3
    :try_start_c3
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_c6
    .catchall {:try_start_c3 .. :try_end_c6} :catchall_dd

    if-eqz p1, :cond_cb

    :try_start_c8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 93
    :cond_cb
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mod/modmenu;->loadZip(Ljava/lang/String;)V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_c8 .. :try_end_d2} :catch_e9

    .line 97
    goto :goto_ef

    .line 60
    :catchall_d3
    move-exception p2

    :try_start_d4
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_d7
    .catchall {:try_start_d4 .. :try_end_d7} :catchall_d8

    goto :goto_dc

    :catchall_d8
    move-exception p3

    :try_start_d9
    invoke-static {p2, p3}, Lcom/mod/modmenu$ResultFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_dc
    throw p2
    :try_end_dd
    .catchall {:try_start_d9 .. :try_end_dd} :catchall_dd

    :catchall_dd
    move-exception p2

    if-eqz p1, :cond_e8

    :try_start_e0
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_e3
    .catchall {:try_start_e0 .. :try_end_e3} :catchall_e4

    goto :goto_e8

    :catchall_e4
    move-exception p1

    :try_start_e5
    invoke-static {p2, p1}, Lcom/mod/modmenu$ResultFragment$0;->m(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_e8
    :goto_e8
    throw p2
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_e5 .. :try_end_e9} :catch_e9

    .line 95
    :catch_e9
    move-exception p1

    .line 96
    const-string p1, "oopsies something explosioned when getting zip file owo"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 99
    :goto_ef
    const-string p1, ">w< got the file nyaaa!!!~~~"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    return-void

    .line 49
    :cond_f5
    :goto_f5
    return-void
.end method
