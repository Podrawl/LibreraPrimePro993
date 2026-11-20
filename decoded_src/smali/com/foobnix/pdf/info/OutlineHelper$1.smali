.class Lcom/foobnix/pdf/info/OutlineHelper$1;
.super Ljava/lang/Object;
.source "OutlineHelper.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/OutlineHelper;->showChapterFormatPopup(Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$j:I

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 47
    iput p1, p0, Lcom/foobnix/pdf/info/OutlineHelper$1;->val$j:I

    iput-object p2, p0, Lcom/foobnix/pdf/info/OutlineHelper$1;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 50
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_FORMATS:Ljava/util/List;

    iget v1, p0, Lcom/foobnix/pdf/info/OutlineHelper$1;->val$j:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p1, Lcom/foobnix/model/AppState;->chapterFormat:I

    .line 51
    iget-object p1, p0, Lcom/foobnix/pdf/info/OutlineHelper$1;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 52
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
