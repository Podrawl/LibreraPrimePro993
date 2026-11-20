.class Lcom/foobnix/pdf/info/widget/ShareDialog$7;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "ShareDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog;->showAddToCloudDialog(Landroid/app/Activity;Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Landroidx/core/util/Pair<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0

    .line 587
    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public populateView(Landroid/view/View;ILandroidx/core/util/Pair;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "I",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 589
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(I)V

    .line 590
    sget p2, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 591
    iget-object p2, p3, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 593
    invoke-static {p1}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 595
    sget p2, Lcom/foobnix/pdf/info/R$string;->dropbox:I

    iget-object v0, p3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const v1, -0x333334

    if-ne p2, v0, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p2

    .line 596
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result p2

    if-nez p2, :cond_0

    .line 597
    invoke-static {p1, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 600
    :cond_0
    sget p2, Lcom/foobnix/pdf/info/R$string;->google_drive:I

    iget-object v0, p3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne p2, v0, :cond_1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p2

    .line 601
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result p2

    if-nez p2, :cond_1

    .line 602
    invoke-static {p1, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 605
    :cond_1
    sget p2, Lcom/foobnix/pdf/info/R$string;->one_drive:I

    iget-object p3, p3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    if-ne p2, p3, :cond_2

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p2

    .line 606
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result p2

    if-nez p2, :cond_2

    .line 607
    invoke-static {p1, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    :cond_2
    return-void
.end method

.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 587
    check-cast p3, Landroidx/core/util/Pair;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/ShareDialog$7;->populateView(Landroid/view/View;ILandroidx/core/util/Pair;)V

    return-void
.end method
