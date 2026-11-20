.class Lorg/ebookdroid/core/DecodeServiceBase$4$1;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Lorg/ebookdroid/core/PageSearcher$OnWordSearched;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lorg/ebookdroid/core/DecodeServiceBase$4;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$4$1;->this$1:Lorg/ebookdroid/core/DecodeServiceBase$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSearch(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V
    .locals 2

    .line 210
    instance-of v0, p2, Lorg/ebookdroid/core/Page;

    if-nez v0, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    check-cast p2, Lorg/ebookdroid/core/Page;

    .line 212
    iget-object v0, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    if-eqz v0, :cond_1

    iget-object v0, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_2

    .line 213
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4$1;->this$1:Lorg/ebookdroid/core/DecodeServiceBase$4;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v1, p2, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 214
    iget-object v0, p2, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$4$1;->this$1:Lorg/ebookdroid/core/DecodeServiceBase$4;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$text:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Find on page"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 216
    :cond_2
    iget-object v0, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    if-nez v0, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    .line 217
    :cond_3
    iget-object v0, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object p2, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_0
    return-void
.end method
