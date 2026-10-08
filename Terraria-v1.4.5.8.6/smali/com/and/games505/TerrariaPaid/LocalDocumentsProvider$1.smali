.class Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;
.super Ljava/lang/Object;
.source "LocalDocumentsProvider.java"

# interfaces
.implements Landroid/os/ParcelFileDescriptor$OnCloseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;->openDocument(Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;

.field final synthetic val$documentId:Ljava/lang/String;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->this$0:Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;

    iput-object p2, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->val$documentId:Ljava/lang/String;

    iput-object p3, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClose(Ljava/io/IOException;)V
    .locals 1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "A file with id "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->val$documentId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " has been closed."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    sget-object v0, Landroidx/core/internal/view/yV/svzXBYwav;->efKfgJdCjtZDzW:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->this$0:Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;

    iget-object v0, p0, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;->-$$Nest$mnotifyParentChanged(Lcom/and/games505/TerrariaPaid/LocalDocumentsProvider;Ljava/io/File;)V

    return-void
.end method
