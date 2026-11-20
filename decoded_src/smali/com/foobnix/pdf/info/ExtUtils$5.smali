.class Lcom/foobnix/pdf/info/ExtUtils$5;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/content/Context;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 912
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$dialog:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 914
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 915
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x2

    iput v0, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 916
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$c:Landroid/content/Context;

    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$5;->val$file:Ljava/io/File;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method
