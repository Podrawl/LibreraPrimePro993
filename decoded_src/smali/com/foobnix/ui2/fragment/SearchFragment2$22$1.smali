.class Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2$22;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

.field final synthetic val$item:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2$22;Ljava/lang/String;)V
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

    .line 613
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->val$item:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onClick$0(Ljava/lang/String;)V
    .locals 1

    .line 620
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p0, v0, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 616
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->val$item:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 617
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->val$items:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->val$item:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 619
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->val$item:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0, v1}, Lcom/foobnix/android/utils/StringDB;->delete(Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/StringResult;)V

    .line 621
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->notifyDataSetChanged()V

    return-void
.end method
