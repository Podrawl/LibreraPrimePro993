.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$40;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->loadUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1838
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$40;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1842
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    sget v0, Lcom/foobnix/model/AppState;->TAP_DO_NOTHING:I

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1844
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    sget v0, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    if-ne p1, v0, :cond_1

    .line 1845
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$40;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->nextPage()V

    return-void

    .line 1846
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    sget v0, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    if-ne p1, v0, :cond_2

    .line 1847
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$40;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->prevPage()V

    :cond_2
    :goto_0
    return-void
.end method
