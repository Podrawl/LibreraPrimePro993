.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$3;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 219
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$3;->this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 224
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6$3;->this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExtUtils;->exportAllBookmarksToJson(Landroidx/fragment/app/FragmentActivity;Ljava/io/File;)V

    const/4 p1, 0x0

    return p1
.end method
