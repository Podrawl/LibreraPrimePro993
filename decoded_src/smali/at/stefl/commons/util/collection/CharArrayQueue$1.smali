.class Lat/stefl/commons/util/collection/CharArrayQueue$1;
.super Ljava/lang/Object;
.source "CharArrayQueue.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lat/stefl/commons/util/collection/CharArrayQueue;->iterator()Ljava/util/Iterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/lang/Character;",
        ">;"
    }
.end annotation


# instance fields
.field private i:I

.field final synthetic this$0:Lat/stefl/commons/util/collection/CharArrayQueue;


# direct methods
.method constructor <init>(Lat/stefl/commons/util/collection/CharArrayQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->this$0:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 161
    iget v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->i:I

    iget-object v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->this$0:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-static {v1}, Lat/stefl/commons/util/collection/CharArrayQueue;->-$$Nest$fgetsize(Lat/stefl/commons/util/collection/CharArrayQueue;)I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Character;
    .locals 4

    .line 166
    iget-object v0, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->this$0:Lat/stefl/commons/util/collection/CharArrayQueue;

    invoke-static {v0}, Lat/stefl/commons/util/collection/CharArrayQueue;->-$$Nest$fgetbuffer(Lat/stefl/commons/util/collection/CharArrayQueue;)[C

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->this$0:Lat/stefl/commons/util/collection/CharArrayQueue;

    iget v2, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->i:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lat/stefl/commons/util/collection/CharArrayQueue$1;->i:I

    invoke-static {v1, v2}, Lat/stefl/commons/util/collection/CharArrayQueue;->-$$Nest$mindex(Lat/stefl/commons/util/collection/CharArrayQueue;I)I

    move-result v1

    aget-char v0, v0, v1

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 155
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/CharArrayQueue$1;->next()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 2

    .line 171
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "remove not supported"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
