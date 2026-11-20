.class Lcom/foobnix/hypen/HyphenPattern$7;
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

    .line 74
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 76
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u0a851\u0a861\u0a871\u0a881\u0a891\u0a8a1\u0a8b1\u0a8f1\u0a901\u0a941\u0abf1\u0abe1\u0ac01\u0ac11\u0ac21\u0ac31\u0ac71\u0acb1\u0acc1\u0acd2\u0a831\u0a8211\u0a951\u0a971\u0a961\u0a981\u0a991\u0a9a1\u0a9b1\u0a9c1\u0a9d1\u0a9e1\u0a9f1\u0aa01\u0aa11\u0aa21\u0aa31\u0aa41\u0aa51\u0aa61\u0aa71\u0aa81\u0aaa1\u0aab1\u0aac1\u0aad1\u0aae1\u0aaf1\u0ab01\u0ab21\u0ab51\u0ab61\u0ab71\u0ab81\u0ab91\u0ab3"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$7;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
