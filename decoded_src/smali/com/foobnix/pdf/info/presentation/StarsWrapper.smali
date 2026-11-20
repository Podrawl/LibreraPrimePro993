.class public Lcom/foobnix/pdf/info/presentation/StarsWrapper;
.super Ljava/lang/Object;
.source "StarsWrapper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addStars(Landroid/widget/ImageView;Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    const/4 v0, 0x0

    .line 17
    invoke-static {p0, p1, v0}, Lcom/foobnix/pdf/info/presentation/StarsWrapper;->addStars(Landroid/widget/ImageView;Lcom/foobnix/dao2/FileMeta;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static addStars(Landroid/widget/ImageView;Lcom/foobnix/dao2/FileMeta;Ljava/lang/Runnable;)V
    .locals 2

    const/4 v0, 0x0

    .line 21
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 22
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/TintUtil;->drawStar(Landroid/widget/ImageView;Z)V

    .line 23
    invoke-virtual {p0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/16 v0, 0x14

    .line 24
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 25
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 26
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 28
    new-instance p1, Lcom/foobnix/pdf/info/presentation/StarsWrapper$1;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/info/presentation/StarsWrapper$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
