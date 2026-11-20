.class Lcom/foobnix/pdf/SlidingTabLayout$1;
.super Lcom/foobnix/sys/DoubleClickListener;
.source "SlidingTabLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/SlidingTabLayout;->populateTabStrip()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/SlidingTabLayout;

.field final synthetic val$j:I

.field final synthetic val$tabClickListener:Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/SlidingTabLayout;Landroid/view/View$OnClickListener;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 308
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    iput-object p2, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->val$tabClickListener:Landroid/view/View$OnClickListener;

    iput p3, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->val$j:I

    invoke-direct {p0}, Lcom/foobnix/sys/DoubleClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleClick(Landroid/view/View;)V
    .locals 1

    .line 316
    iget-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    iget-object p1, p1, Lcom/foobnix/pdf/SlidingTabLayout;->onDoubleClickAction:Lcom/foobnix/android/utils/IntegerResponse;

    if-eqz p1, :cond_0

    .line 317
    iget-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    iget-object p1, p1, Lcom/foobnix/pdf/SlidingTabLayout;->onDoubleClickAction:Lcom/foobnix/android/utils/IntegerResponse;

    iget v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->val$j:I

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    :cond_0
    return-void
.end method

.method public onSingleClick(Landroid/view/View;)V
    .locals 1

    .line 311
    iget-object v0, p0, Lcom/foobnix/pdf/SlidingTabLayout$1;->val$tabClickListener:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void
.end method
