.class Lcom/foobnix/ui2/fragment/SearchFragment2$2;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 134
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Ljava/lang/String;)V
    .locals 1

    .line 144
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p0, v0, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 137
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 138
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "@@"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/StringDB;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 142
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    .line 143
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 144
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    new-instance v2, Lcom/foobnix/ui2/fragment/SearchFragment2$2$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/foobnix/ui2/fragment/SearchFragment2$2$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1, v0, v2}, Lcom/foobnix/android/utils/StringDB;->add(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    .line 145
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 146
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->updateFilterListAdapter()V

    .line 147
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method
