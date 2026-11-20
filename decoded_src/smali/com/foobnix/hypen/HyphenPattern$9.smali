.class Lcom/foobnix/hypen/HyphenPattern$9;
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

    .line 95
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 97
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string/jumbo v1, "\u09851\u09861\u09871\u09881\u09891\u098a1\u098b1\u098f1\u09901\u09941\u09bf1\u09be1\u09c01\u09c11\u09c31\u09c71\u09cb1\u09cc1\u09d71\u09cd2\u09831\u098211\u09951\u09971\u09961\u09981\u09991\u099a1\u099b1\u099c1\u099d1\u099e1\u099f1\u09a01\u09a11\u09a21\u09a31\u09a41\u09a51\u09a61\u09a71\u09a81\u09aa1\u09ab1\u09ac1\u09ad1\u09ae1\u09af1\u09b01\u09b21\u09b61\u09b71\u09b81\u09b9"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$9;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 98
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "2\u098312\u09821"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$9;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
