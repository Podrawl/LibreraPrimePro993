.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/model/AppBookmark;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 310
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/model/AppBookmark;)Z
    .locals 3

    .line 314
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 315
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bookmarksMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "@book "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 323
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    goto :goto_1

    .line 316
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->doifFileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 317
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 318
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPercent()F

    move-result p1

    const/4 v2, 0x0

    invoke-static {v1, v0, p1, v2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 310
    check-cast p1, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;->onResultRecive(Lcom/foobnix/model/AppBookmark;)Z

    move-result p1

    return p1
.end method
