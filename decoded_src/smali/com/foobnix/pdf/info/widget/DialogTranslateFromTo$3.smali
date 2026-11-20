.class Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$3;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "DialogTranslateFromTo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Lcom/foobnix/pdf/info/DictsHelper$DictItem;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0

    .line 233
    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public populateView(Landroid/view/View;ILcom/foobnix/pdf/info/DictsHelper$DictItem;)V
    .locals 1

    .line 236
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p3, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 237
    sget p2, Lcom/foobnix/pdf/info/R$id;->type1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iget-object v0, p3, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->type:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget-object p2, p3, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->image:Landroid/graphics/drawable/Drawable;

    if-nez p2, :cond_0

    .line 239
    sget p2, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    sget p2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_544_cloud:I

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    .line 241
    :cond_0
    sget p2, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iget-object p2, p3, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->image:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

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

    .line 233
    check-cast p3, Lcom/foobnix/pdf/info/DictsHelper$DictItem;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$3;->populateView(Landroid/view/View;ILcom/foobnix/pdf/info/DictsHelper$DictItem;)V

    return-void
.end method
