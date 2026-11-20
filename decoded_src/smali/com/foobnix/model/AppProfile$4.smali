.class Lcom/foobnix/model/AppProfile$4;
.super Ljava/lang/Object;
.source "AppProfile.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile;->showDialog(Landroid/app/Activity;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onclick:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$profiles:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/android/utils/ResultResponse;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 363
    iput-object p1, p0, Lcom/foobnix/model/AppProfile$4;->val$onclick:Lcom/foobnix/android/utils/ResultResponse;

    iput-object p2, p0, Lcom/foobnix/model/AppProfile$4;->val$profiles:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 365
    iget-object p1, p0, Lcom/foobnix/model/AppProfile$4;->val$onclick:Lcom/foobnix/android/utils/ResultResponse;

    iget-object p2, p0, Lcom/foobnix/model/AppProfile$4;->val$profiles:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
