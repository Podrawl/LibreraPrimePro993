.class Lcom/foobnix/pdf/info/view/Dialogs$44;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$allTags:Ljava/util/List;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1181
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$44;->val$allTags:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$44;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1185
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$44;->val$allTags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1186
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$44;->val$allTags:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/Tags2;->getAllTags()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1187
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$44;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {v0}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-void
.end method
