.class Lcom/foobnix/pdf/info/wrapper/DocumentController$3;
.super Ljava/lang/Object;
.source "DocumentController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentController;->loadOutline(Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/util/List<",
        "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$resultTop:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 617
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;->val$resultTop:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 617
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;->onResultRecive(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;)Z"
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p1, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->outline:Ljava/util/List;

    .line 622
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;->val$resultTop:Lcom/foobnix/android/utils/ResultResponse;

    if-eqz v0, :cond_0

    .line 623
    invoke-interface {v0, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
