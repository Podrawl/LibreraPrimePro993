.class Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;
.super Ljava/lang/Object;
.source "BookmarksFragment2.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/BookmarksFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 168
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 180
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->timer:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 181
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/BookmarksFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->timer:Ljava/lang/Runnable;

    const-wide/16 p3, 0x1f4

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
