.class Lcom/foobnix/ui2/fragment/SearchFragment2$8;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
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

    .line 254
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 254
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2$8;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$fgetNO_SERIES(Lcom/foobnix/ui2/fragment/SearchFragment2;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 258
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v1, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 259
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 258
    invoke-static {v1}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getByPrefix(Ljava/lang/String;)Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$monMetaInfoClick(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V

    goto :goto_0

    .line 261
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$8;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    sget-object v1, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-static {v0, v1, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$monMetaInfoClick(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method
