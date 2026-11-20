.class Lcom/foobnix/ui2/fragment/SearchFragment2$5;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 194
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 197
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/model/AppState;->searchQuery:Ljava/lang/String;

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 2

    .line 206
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 p3, 0x1

    if-eq p2, p3, :cond_0

    .line 207
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 p3, 0x2

    if-eq p2, p3, :cond_0

    .line 208
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 p3, 0x7

    if-eq p2, p3, :cond_0

    .line 209
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 p3, 0x3

    if-ne p2, p3, :cond_2

    .line 211
    :cond_0
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortAndSeach:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 212
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->hideKeyboard:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 213
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    .line 214
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 215
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_1

    .line 216
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortAndSeach:Ljava/lang/Runnable;

    const-wide/16 v0, 0xfa

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 217
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->hideKeyboard:Ljava/lang/Runnable;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 219
    :cond_1
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortAndSeach:Ljava/lang/Runnable;

    const-wide/16 v0, 0x3e8

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 222
    :cond_2
    :goto_0
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 223
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p3, p3, Lcom/foobnix/ui2/fragment/SearchFragment2;->saveAutoComplete:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 225
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 226
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 225
    invoke-static {p2, p1}, Lcom/foobnix/android/utils/StringDB;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 227
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 229
    :cond_3
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p2, p2, Lcom/foobnix/ui2/fragment/SearchFragment2;->saveAutoComplete:Ljava/lang/Runnable;

    const-wide/16 p3, 0x2710

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
