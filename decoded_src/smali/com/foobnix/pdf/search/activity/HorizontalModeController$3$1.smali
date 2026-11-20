.class Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;
.super Ljava/lang/Object;
.source "HorizontalModeController.java"

# interfaces
.implements Lorg/ebookdroid/core/PageSearcher$OnWordSearched;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 642
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearch(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V
    .locals 3

    .line 644
    instance-of v0, p2, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    .line 645
    :cond_0
    check-cast p2, Ljava/lang/Integer;

    .line 646
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    filled-new-array {p2, v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Find on page_"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 647
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    .line 648
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/PageImageState;->getSelectedWords(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 649
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-gtz v1, :cond_2

    .line 650
    :cond_1
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$result:Lcom/foobnix/android/utils/ResultResponse;

    invoke-interface {v1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 651
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->val$text:Ljava/lang/String;

    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Find on page"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_2
    if-eqz v0, :cond_4

    .line 653
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    .line 654
    :cond_4
    :goto_1
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    .line 655
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {v0, p2, p1}, Lcom/foobnix/pdf/search/activity/PageImageState;->addWord(ILorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    return-void
.end method
