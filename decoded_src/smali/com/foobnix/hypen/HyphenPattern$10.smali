.class Lcom/foobnix/hypen/HyphenPattern$10;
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

    .line 100
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 102
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u09051\u09061\u09071\u09081\u09091\u090a1\u090b1\u090e1\u090f1\u09101\u09121\u09141\u093f1\u093e1\u09401\u09411\u09421\u09431\u09461\u09471\u094a1\u094b1\u094c1\u094d2\u09031\u090211\u09151\u09171\u09161\u09181\u09191\u091a1\u091b1\u091c1\u091d1\u091e1\u091f1\u09201\u09211\u09221\u09231\u09241\u09251\u09261\u09271\u09281\u092a1\u092b1\u092c1\u092d1\u092e1\u092f1\u09301\u09321\u09351\u09361\u09371\u09381\u09391\u09331\u09341\u0931"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$10;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
