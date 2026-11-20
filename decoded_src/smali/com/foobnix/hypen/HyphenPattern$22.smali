.class Lcom/foobnix/hypen/HyphenPattern$22;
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

    .line 243
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 245
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u0c851\u0c861\u0c871\u0c881\u0c891\u0c8a1\u0c8b1\u0c8e1\u0c8f1\u0c901\u0c921\u0c941\u0cc01\u0cc11\u0cc21\u0cc31\u0cc61\u0cc71\u0cca1\u0ccb1\u0ccc1\u0ccd2\u0c831\u0c8211\u0c951\u0c971\u0c961\u0c981\u0c991\u0c9a1\u0c9b1\u0c9c1\u0c9d1\u0c9e1\u0c9f1\u0ca01\u0ca11\u0ca21\u0ca31\u0ca41\u0ca51\u0ca61\u0ca71\u0ca81\u0caa1\u0cab1\u0cac1\u0cad1\u0cae1\u0caf1\u0cb01\u0cb21\u0cb51\u0cb61\u0cb71\u0cb81\u0cb91\u0cb31\u0cb1"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$22;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 246
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "2\u0c8312\u0c821"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$22;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
