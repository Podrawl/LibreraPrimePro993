.class Lcom/foobnix/hypen/HyphenPattern$28;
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

    .line 294
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 296
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u0c051\u0c061\u0c071\u0c081\u0c091\u0c0a1\u0c0b1\u0c0e1\u0c0f1\u0c101\u0c121\u0c141\u0c3f1\u0c3e1\u0c401\u0c411\u0c421\u0c431\u0c461\u0c471\u0c4a1\u0c4b1\u0c4c1\u0c4d2\u0c031\u0c0211\u0c151\u0c171\u0c161\u0c181\u0c191\u0c1a1\u0c1b1\u0c1c1\u0c1d1\u0c1e1\u0c1f1\u0c201\u0c211\u0c221\u0c231\u0c241\u0c251\u0c261\u0c271\u0c281\u0c2a1\u0c2b1\u0c2c1\u0c2d1\u0c2e1\u0c2f1\u0c301\u0c321\u0c351\u0c361\u0c371\u0c381\u0c391\u0c331\u0c31"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$28;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
