.class public abstract Lcom/unity3d/player/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Lcom/unity3d/player/UnityPlayer;

.field public c:Landroid/widget/EditText;

.field public d:Z

.field public e:Z

.field public f:Lcom/unity3d/player/N;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const v0, 0x3a

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/unity3d/player/UnityPlayer;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/unity3d/player/M;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/unity3d/player/M;->b:Lcom/unity3d/player/UnityPlayer;

    invoke-virtual {p0, p0}, Lcom/unity3d/player/M;->createEditText(Lcom/unity3d/player/M;)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lcom/unity3d/player/M;->c:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final native a()Ljava/lang/String;
.end method

.method public native a(Ljava/lang/String;IZZZZLjava/lang/String;IZZ)V
.end method

.method public final native a(Ljava/lang/String;Z)V
.end method

.method public abstract a(Z)V
.end method

.method public final native afterTextChanged(Landroid/text/Editable;)V
.end method

.method public final native b()Ljava/lang/String;
.end method

.method public final native beforeTextChanged(Ljava/lang/CharSequence;III)V
.end method

.method public abstract c()V
.end method

.method protected abstract createEditText(Lcom/unity3d/player/M;)Landroid/widget/EditText;
.end method

.method public native d()Z
.end method

.method public abstract e()V
.end method

.method public final native f()V
.end method

.method public final native onTextChanged(Ljava/lang/CharSequence;III)V
.end method

.method protected native setupTextInput(Ljava/lang/String;IZZZZLjava/lang/String;I)V
.end method
