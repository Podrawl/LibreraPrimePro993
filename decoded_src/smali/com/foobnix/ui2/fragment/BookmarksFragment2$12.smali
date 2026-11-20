.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;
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

    .line 329
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/model/AppBookmark;)Z
    .locals 2

    .line 333
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iget-boolean v0, v0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    if-eqz v0, :cond_0

    .line 334
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/BookmarksData;->remove(Lcom/foobnix/model/AppBookmark;)V

    .line 335
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    goto :goto_0

    .line 337
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->sendBookmarksTo(Landroid/app/Activity;Ljava/io/File;)V

    :goto_0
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

    .line 329
    check-cast p1, Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;->onResultRecive(Lcom/foobnix/model/AppBookmark;)Z

    move-result p1

    return p1
.end method
