.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$1;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/content/Context;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1402
    invoke-direct {p0, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public getItemId(I)J
    .locals 2

    .line 1410
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$1;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    int-to-long v0, p1

    return-wide v0
.end method

.method public populateView(Landroid/view/View;ILjava/lang/Integer;)V
    .locals 1

    .line 1404
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 p3, 0x1

    add-int/2addr p2, p3

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(II)Ljava/lang/String;

    move-result-object p2

    const v0, 0x1020014

    invoke-static {p1, v0, p2}, Lcom/foobnix/android/utils/Views;->text(Ljava/lang/Object;ILjava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    .line 1405
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1406
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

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

    .line 1402
    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$1;->populateView(Landroid/view/View;ILjava/lang/Integer;)V

    return-void
.end method
