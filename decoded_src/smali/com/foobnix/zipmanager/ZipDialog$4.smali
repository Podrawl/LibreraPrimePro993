.class Lcom/foobnix/zipmanager/ZipDialog$4;
.super Ljava/lang/Object;
.source "ZipDialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/zipmanager/ZipDialog;->getDialogContent(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$onDismiss:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$items:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$file:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$onDismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 130
    iget-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$items:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 131
    iget-object p2, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$a:Landroid/app/Activity;

    iget-object p3, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$file:Ljava/io/File;

    iget-object p4, p0, Lcom/foobnix/zipmanager/ZipDialog$4;->val$onDismiss:Ljava/lang/Runnable;

    const/4 p5, 0x0

    invoke-static {p2, p1, p3, p4, p5}, Lcom/foobnix/zipmanager/ZipDialog;->extractAsyncProccess(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Ljava/lang/Runnable;Z)V

    return-void
.end method
