.class Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;
.super Ljava/lang/Object;
.source "SlidingTabLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/SlidingTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/SlidingTabLayout;


# direct methods
.method private constructor <init>(Lcom/foobnix/pdf/SlidingTabLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 461
    iput-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/SlidingTabLayout;Lcom/foobnix/pdf/SlidingTabLayout-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;-><init>(Lcom/foobnix/pdf/SlidingTabLayout;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 464
    :goto_0
    iget-object v2, p0, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 465
    iget-object v2, p0, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-virtual {v2}, Lcom/foobnix/pdf/SlidingTabLayout;->getmTabStrip()Lcom/foobnix/pdf/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-ne p1, v2, :cond_1

    .line 466
    iget-object p1, p0, Lcom/foobnix/pdf/SlidingTabLayout$TabClickListener;->this$0:Lcom/foobnix/pdf/SlidingTabLayout;

    invoke-static {p1}, Lcom/foobnix/pdf/SlidingTabLayout;->-$$Nest$fgetmViewPager(Lcom/foobnix/pdf/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    invoke-virtual {p1, v1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(IZ)V

    return-void

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method
