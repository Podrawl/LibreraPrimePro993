.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;->this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 254
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;->this$1:Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1$1;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2$8$1;)V

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExtUtils;->importAllBookmarksFromJson(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method
