.class Lcom/foobnix/ui2/fragment/BrowseFragment2$19;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->showPathHeader()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

.field final synthetic val$index:I

.field final synthetic val$prefix:Ljava/lang/String;

.field final synthetic val$split:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;I[Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1261
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iput p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$index:I

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$split:[Ljava/lang/String;

    iput-object p4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$prefix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 1264
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 1265
    :goto_0
    iget v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$index:I

    const-string v3, "/"

    if-gt v1, v2, :cond_0

    .line 1266
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1267
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$split:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1269
    :cond_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1270
    const-string v1, "//"

    invoke-static {p1, v1, v3}, Lcom/foobnix/android/utils/TxtUtils;->replaceFirst(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1271
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->val$prefix:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1272
    const-string v1, "://"

    const-string v2, ":/"

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1275
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->go_to_the_folder:I

    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/BrowseFragment2$19$1;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$19$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$19;)V

    invoke-static {v1, v2, p1, v3}, Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog2(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    return v0
.end method
