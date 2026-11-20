.class Lcom/foobnix/model/AppProfile$3;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile;->showDialog(Landroid/app/Activity;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$profiles:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 346
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/model/AppProfile$3;->val$profiles:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/model/AppProfile$3;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 349
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$3;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/foobnix/model/AppProfile$3$1;

    invoke-direct {v0, p0}, Lcom/foobnix/model/AppProfile$3$1;-><init>(Lcom/foobnix/model/AppProfile$3;)V

    invoke-static {p1, v0}, Lcom/foobnix/model/AppProfile;->addDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
