.class Lorg/ebookdroid/core/DecodeServiceBase$4;
.super Ljava/lang/Thread;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase;->searchText(Ljava/lang/String;[Lorg/ebookdroid/core/Page;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/Runnable;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final synthetic val$finish:Ljava/lang/Runnable;

.field final synthetic val$firstPage:I

.field final synthetic val$lastPage:I

.field final synthetic val$pages:[Lorg/ebookdroid/core/Page;

.field final synthetic val$response:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;[Lorg/ebookdroid/core/Page;Ljava/lang/Runnable;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iput-object p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$text:Ljava/lang/String;

    iput-object p4, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iput-object p5, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$pages:[Lorg/ebookdroid/core/Page;

    iput-object p6, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$finish:Ljava/lang/Runnable;

    iput p7, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$firstPage:I

    iput p8, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$lastPage:I

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 205
    new-instance v0, Lorg/ebookdroid/core/PageSearcher;

    invoke-direct {v0}, Lorg/ebookdroid/core/PageSearcher;-><init>()V

    .line 206
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageSearcher;->setTextForSearch(Ljava/lang/String;)V

    .line 207
    new-instance v1, Lorg/ebookdroid/core/DecodeServiceBase$4$1;

    invoke-direct {v1, p0}, Lorg/ebookdroid/core/DecodeServiceBase$4$1;-><init>(Lorg/ebookdroid/core/DecodeServiceBase$4;)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageSearcher;->setListener(Lorg/ebookdroid/core/PageSearcher$OnWordSearched;)V

    .line 220
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$pages:[Lorg/ebookdroid/core/Page;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, -0x1

    if-ge v4, v2, :cond_7

    aget-object v6, v1, v4

    .line 223
    sget-boolean v7, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    if-nez v7, :cond_0

    .line 224
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    const v1, 0x7fffffff

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 225
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$finish:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 228
    :cond_0
    iget-object v7, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v7, v7, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iget v8, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$firstPage:I

    if-ge v7, v8, :cond_1

    goto/16 :goto_1

    .line 231
    :cond_1
    iget-object v7, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v7, v7, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    iget v8, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$lastPage:I

    if-le v7, v8, :cond_2

    goto/16 :goto_1

    .line 235
    :cond_2
    iget-object v7, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v7, v7, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    const/4 v8, 0x1

    if-le v7, v8, :cond_3

    .line 236
    iget-object v7, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v8, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v8, v8, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    mul-int/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v7, v5}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 239
    :cond_3
    iget-object v5, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v5, v5, Lorg/ebookdroid/core/DecodeServiceBase;->isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 240
    sput-boolean v3, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    return-void

    .line 243
    :cond_4
    iget-object v5, v6, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    if-nez v5, :cond_5

    .line 244
    iget-object v5, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v5}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v5

    iget-object v7, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v7, v7, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-interface {v5, v7}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v5

    .line 245
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v7

    iput-object v7, v6, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 246
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v7

    if-nez v7, :cond_5

    .line 247
    iget-object v7, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v7, v7, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    new-instance v8, Lorg/ebookdroid/core/DecodeServiceBase$4$2;

    invoke-direct {v8, p0, v3, v5}, Lorg/ebookdroid/core/DecodeServiceBase$4$2;-><init>(Lorg/ebookdroid/core/DecodeServiceBase$4;ILorg/ebookdroid/core/codec/CodecPage;)V

    invoke-virtual {v7, v8}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    .line 257
    :cond_5
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iput-object v5, v6, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    .line 258
    iget-object v5, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$text:Ljava/lang/String;

    invoke-virtual {v6, v5}, Lorg/ebookdroid/core/Page;->findText(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 259
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    .line 260
    iput-object v5, v6, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    .line 261
    iget-object v5, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    iget-object v7, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v7, v7, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v5, v7}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 262
    iget-object v5, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v5, v5, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v7, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$text:Ljava/lang/String;

    filled-new-array {v5, v7}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "Find on page1"

    invoke-static {v7, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 264
    :cond_6
    invoke-virtual {v0, v6}, Lorg/ebookdroid/core/PageSearcher;->searchAtPage(Lorg/ebookdroid/core/Page;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 266
    :cond_7
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$response:Lcom/foobnix/android/utils/ResultResponse;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 267
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4;->val$finish:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 268
    sput-boolean v3, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    return-void
.end method
