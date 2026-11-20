.class Lcom/foobnix/model/AppProfile$2$1$1$1;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile$2$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/model/AppProfile$2$1$1;


# direct methods
.method constructor <init>(Lcom/foobnix/model/AppProfile$2$1$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$2$1$1$1;->this$2:Lcom/foobnix/model/AppProfile$2$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/Boolean;)Z
    .locals 1

    .line 329
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 330
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$2$1$1$1;->this$2:Lcom/foobnix/model/AppProfile$2$1$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2;->val$profiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 331
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$2$1$1$1;->this$2:Lcom/foobnix/model/AppProfile$2$1$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2;->val$profiles:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppProfile;->getAllProfiles()Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 332
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$2$1$1$1;->this$2:Lcom/foobnix/model/AppProfile$2$1$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    iget-object p1, p1, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    invoke-virtual {p1}, Lcom/foobnix/model/AppProfile$2;->notifyDataSetChanged()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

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

    .line 327
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/model/AppProfile$2$1$1$1;->onResultRecive(Ljava/lang/Boolean;)Z

    move-result p1

    return p1
.end method
