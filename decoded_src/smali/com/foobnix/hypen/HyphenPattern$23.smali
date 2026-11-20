.class Lcom/foobnix/hypen/HyphenPattern$23;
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

    .line 248
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 250
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u0d3e1\u0d3f1\u0d401\u0d411\u0d421\u0d431\u0d461\u0d471\u0d481\u0d4a1\u0d4b1\u0d4c1\u0d5711\u0d151\u0d161\u0d171\u0d181\u0d191\u0d1a1\u0d1b1\u0d1c1\u0d1d1\u0d1e1\u0d1f1\u0d201\u0d211\u0d221\u0d231\u0d241\u0d251\u0d261\u0d271\u0d281\u0d2a1\u0d2b1\u0d2c1\u0d2d1\u0d2e1\u0d2f1\u0d301\u0d311\u0d321\u0d331\u0d341\u0d351\u0d361\u0d371\u0d381\u0d392\u0d7a2\u0d7b2\u0d7c2\u0d7d2\u0d7e2\u0d7f"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$23;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 251
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1\u0d0511\u0d0611\u0d0711\u0d0811\u0d0911\u0d0a11\u0d0b11\u0d6011\u0d0c11\u0d6111\u0d0e11\u0d0f11\u0d1011\u0d1211\u0d1311\u0d1412\u0d0312\u0d0212\u0d4d2\u0d28\u0d4d2\u0d30\u0d4d2\u0d33\u0d4d2\u0d32\u0d4d2\u0d15\u0d4d2\u0d23\u0d4d2"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$23;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 252
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "2\u0d28\u0d4d%u200D2\u0d30\u0d4d%u200D2\u0d32\u0d4d%u200D2\u0d33\u0d4d%u200D2\u0d23\u0d4d%u200D2\u0d15\u0d4d%u200D"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$23;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
