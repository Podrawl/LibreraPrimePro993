.class Lcom/foobnix/model/AppProfile$2$1$1;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile$2$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/model/AppProfile$2$1;


# direct methods
.method constructor <init>(Lcom/foobnix/model/AppProfile$2$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 323
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 327
    iget-object v0, p0, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    iget-object v0, v0, Lcom/foobnix/model/AppProfile$2$1;->this$0:Lcom/foobnix/model/AppProfile$2;

    iget-object v0, v0, Lcom/foobnix/model/AppProfile$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/model/AppProfile$2$1$1;->this$1:Lcom/foobnix/model/AppProfile$2$1;

    iget-object v1, v1, Lcom/foobnix/model/AppProfile$2$1;->val$tagName:Ljava/lang/String;

    new-instance v2, Lcom/foobnix/model/AppProfile$2$1$1$1;

    invoke-direct {v2, p0}, Lcom/foobnix/model/AppProfile$2$1$1$1;-><init>(Lcom/foobnix/model/AppProfile$2$1$1;)V

    invoke-static {v0, v1, v2}, Lcom/foobnix/model/AppProfile;->deleteProfiles(Landroid/app/Activity;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method
