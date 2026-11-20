.class Lcom/foobnix/pdf/info/view/Dialogs$46;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allTags:Ljava/util/List;

.field final synthetic val$checked:Ljava/util/Set;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/Set;Ljava/util/List;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1206
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$checked:Ljava/util/Set;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$allTags:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$file:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$refresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1209
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1210
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$checked:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1211
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$allTags:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1214
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$file:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/foobnix/model/Tags2;->setTags(Ljava/io/File;Ljava/util/List;)V

    .line 1216
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$46;->val$refresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 1217
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
