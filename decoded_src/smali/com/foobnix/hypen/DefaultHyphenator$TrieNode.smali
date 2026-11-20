.class Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;
.super Ljava/lang/Object;
.source "DefaultHyphenator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/hypen/DefaultHyphenator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TrieNode"
.end annotation


# instance fields
.field codePoint:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;",
            ">;"
        }
    .end annotation
.end field

.field points:[I


# direct methods
.method private constructor <init>(Lcom/foobnix/hypen/DefaultHyphenator;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;->codePoint:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/hypen/DefaultHyphenator;Lcom/foobnix/hypen/DefaultHyphenator-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/hypen/DefaultHyphenator$TrieNode;-><init>(Lcom/foobnix/hypen/DefaultHyphenator;)V

    return-void
.end method
