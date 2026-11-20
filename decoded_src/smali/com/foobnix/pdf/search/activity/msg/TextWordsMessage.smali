.class public Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;
.super Ljava/lang/Object;
.source "TextWordsMessage.java"


# instance fields
.field private final messages:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

.field private final page:I


# direct methods
.method public constructor <init>([[Lorg/ebookdroid/droids/mupdf/codec/TextWord;I)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;->messages:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 12
    iput p2, p0, Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;->page:I

    return-void
.end method


# virtual methods
.method public getMessages()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;->messages:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0
.end method

.method public getPage()I
    .locals 1

    .line 20
    iget v0, p0, Lcom/foobnix/pdf/search/activity/msg/TextWordsMessage;->page:I

    return v0
.end method
