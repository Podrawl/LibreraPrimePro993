.class public Lorg/ebookdroid/core/PageSearcher;
.super Ljava/lang/Object;
.source "PageSearcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/PageSearcher$OnWordSearched;,
        Lorg/ebookdroid/core/PageSearcher$WordData;
    }
.end annotation


# instance fields
.field private listener:Lorg/ebookdroid/core/PageSearcher$OnWordSearched;

.field private textForSearch:Ljava/lang/String;

.field private words:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lorg/ebookdroid/core/PageSearcher$WordData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    return-void
.end method

.method private getTextRow()Ljava/lang/String;
    .locals 4

    .line 28
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 29
    iget-object v1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/PageSearcher$WordData;

    .line 30
    iget-object v3, v2, Lorg/ebookdroid/core/PageSearcher$WordData;->wordText:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    iget-object v2, v2, Lorg/ebookdroid/core/PageSearcher$WordData;->wordText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 34
    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 36
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public addWord(Lorg/ebookdroid/core/PageSearcher$WordData;)V
    .locals 3

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 52
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_3

    .line 54
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 55
    invoke-direct {p0}, Lorg/ebookdroid/core/PageSearcher;->getTextRow()Ljava/lang/String;

    move-result-object p1

    .line 56
    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    .line 58
    :goto_0
    iget-object v1, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 59
    iget-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lorg/ebookdroid/core/PageSearcher$WordData;

    .line 60
    invoke-direct {p0}, Lorg/ebookdroid/core/PageSearcher;->getTextRow()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 62
    :cond_2
    iget-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 63
    iget-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/PageSearcher$WordData;

    .line 64
    iget-object v1, p0, Lorg/ebookdroid/core/PageSearcher;->listener:Lorg/ebookdroid/core/PageSearcher$OnWordSearched;

    if-eqz v1, :cond_3

    iget-object v2, v0, Lorg/ebookdroid/core/PageSearcher$WordData;->word:Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    iget-object v0, v0, Lorg/ebookdroid/core/PageSearcher$WordData;->data:Ljava/lang/Object;

    invoke-interface {v1, v2, v0}, Lorg/ebookdroid/core/PageSearcher$OnWordSearched;->onSearch(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V

    goto :goto_1

    .line 66
    :cond_4
    iget-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    .line 68
    :cond_5
    invoke-direct {p0}, Lorg/ebookdroid/core/PageSearcher;->getTextRow()Ljava/lang/String;

    move-result-object p1

    .line 69
    :goto_2
    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 70
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    iget-object v1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/PageSearcher$WordData;

    iget-object v1, v1, Lorg/ebookdroid/core/PageSearcher$WordData;->wordText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-le v0, v1, :cond_6

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/PageSearcher$WordData;

    iget-object v0, v0, Lorg/ebookdroid/core/PageSearcher$WordData;->wordText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p1, v0

    iget-object v0, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le p1, v0, :cond_6

    .line 73
    iget-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->words:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 74
    invoke-direct {p0}, Lorg/ebookdroid/core/PageSearcher;->getTextRow()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    :goto_3
    return-void
.end method

.method public searchAtPage(Lorg/ebookdroid/core/Page;)V
    .locals 9

    if-nez p1, :cond_0

    goto :goto_3

    .line 41
    :cond_0
    iget-object v0, p1, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    if-nez v0, :cond_1

    goto :goto_3

    .line 42
    :cond_1
    iget-object v0, p1, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, v0, v3

    .line 43
    array-length v5, v4

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, v4, v6

    if-nez v7, :cond_2

    goto :goto_2

    .line 45
    :cond_2
    new-instance v8, Lorg/ebookdroid/core/PageSearcher$WordData;

    invoke-direct {v8, v7, p1}, Lorg/ebookdroid/core/PageSearcher$WordData;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextWord;Ljava/lang/Object;)V

    invoke-virtual {p0, v8}, Lorg/ebookdroid/core/PageSearcher;->addWord(Lorg/ebookdroid/core/PageSearcher$WordData;)V

    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method public setListener(Lorg/ebookdroid/core/PageSearcher$OnWordSearched;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->listener:Lorg/ebookdroid/core/PageSearcher$OnWordSearched;

    return-void
.end method

.method public setTextForSearch(Ljava/lang/String;)V
    .locals 1

    .line 24
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageSearcher;->textForSearch:Ljava/lang/String;

    return-void
.end method
