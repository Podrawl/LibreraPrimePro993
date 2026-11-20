.class final Lorg/ebookdroid/core/models/DocumentModel$PageIterator;
.super Ljava/lang/Object;
.source "DocumentModel.java"

# interfaces
.implements Ljava/lang/Iterable;
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/models/DocumentModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PageIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lorg/ebookdroid/core/Page;",
        ">;",
        "Ljava/util/Iterator<",
        "Lorg/ebookdroid/core/Page;",
        ">;"
    }
.end annotation


# instance fields
.field private final end:I

.field private index:I

.field final synthetic this$0:Lorg/ebookdroid/core/models/DocumentModel;


# direct methods
.method private constructor <init>(Lorg/ebookdroid/core/models/DocumentModel;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->this$0:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 279
    iput p2, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->index:I

    .line 280
    iput p3, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->end:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/ebookdroid/core/models/DocumentModel;IILorg/ebookdroid/core/models/DocumentModel-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;-><init>(Lorg/ebookdroid/core/models/DocumentModel;II)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 284
    iget v0, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->index:I

    if-ltz v0, :cond_0

    iget v1, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->end:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lorg/ebookdroid/core/Page;",
            ">;"
        }
    .end annotation

    return-object p0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 273
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->next()Lorg/ebookdroid/core/Page;

    move-result-object v0

    return-object v0
.end method

.method public next()Lorg/ebookdroid/core/Page;
    .locals 3

    .line 288
    invoke-virtual {p0}, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->this$0:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-static {v0}, Lorg/ebookdroid/core/models/DocumentModel;->-$$Nest$fgetpages(Lorg/ebookdroid/core/models/DocumentModel;)[Lorg/ebookdroid/core/Page;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->index:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lorg/ebookdroid/core/models/DocumentModel$PageIterator;->index:I

    aget-object v0, v0, v1

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public remove()V
    .locals 0

    return-void
.end method
