.class Lcom/foobnix/zipmanager/ZipDialog$2;
.super Ljava/lang/Object;
.source "ZipDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/zipmanager/ZipDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onDismiss:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$2;->val$onDismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$2;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 65
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 67
    :cond_0
    sget-object v0, Lcom/foobnix/zipmanager/ZipDialog;->create:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    .line 68
    sget-object v0, Lcom/foobnix/zipmanager/ZipDialog;->create:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    :cond_1
    const/4 v0, 0x0

    .line 70
    sput-object v0, Lcom/foobnix/zipmanager/ZipDialog;->create:Landroid/app/AlertDialog;

    return-void
.end method
