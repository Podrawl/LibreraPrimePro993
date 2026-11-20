.class Lcom/foobnix/hypen/HyphenPattern$26;
.super Ljava/util/HashMap;
.source "HyphenPattern.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/hypen/HyphenPattern;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 272
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 274
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u0bbe1\u0bbf1\u0bc01\u0bc11\u0bc21\u0bc61\u0bc71\u0bc81\u0bca1\u0bcb1\u0bcc11\u0b951\u0b991\u0b9a1\u0b9c1\u0b9e1\u0b9f1\u0ba31\u0ba41\u0ba81\u0baa1\u0bae1\u0baf1\u0bb01\u0bb11\u0bb21\u0bb31\u0bb41\u0bb51\u0bb71\u0bb81\u0bb9"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$26;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 275
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1\u0b8511\u0b8611\u0b8711\u0b8811\u0b8911\u0b8a11\u0b8e11\u0b8f11\u0b9011\u0b9211\u0b9311\u0b9412\u0b8212\u0b8312\u0bd712\u0bcd1"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$26;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 276
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "2\u0b95\u0bcd12\u0b99\u0bcd12\u0b9a\u0bcd12\u0b9e\u0bcd12\u0b9f\u0bcd12\u0ba3\u0bcd12\u0ba4\u0bcd12\u0ba9\u0bcd12\u0ba8\u0bcd12\u0baa\u0bcd12\u0bae\u0bcd12\u0baf\u0bcd12\u0bb0\u0bcd12\u0bb1\u0bcd12\u0bb2\u0bcd12\u0bb3\u0bcd12\u0bb4\u0bcd12\u0bb5\u0bcd12\u0bb7\u0bcd12\u0bb8\u0bcd12\u0bb9\u0bcd1"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$26;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
