.class Lcom/foobnix/ui2/fragment/SearchFragment2$22;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "SearchFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->showAutoCompleteDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

.field final synthetic val$items:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/content/Context;ILjava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 606
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iput-object p5, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->val$items:Ljava/util/List;

    invoke-direct {p0, p2, p3, p4}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 606
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/ui2/fragment/SearchFragment2$22;->populateView(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public populateView(Landroid/view/View;ILjava/lang/String;)V
    .locals 1

    .line 608
    sget p2, Lcom/foobnix/pdf/info/R$id;->browserPath:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 609
    sget v0, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 611
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 613
    new-instance p2, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/ui2/fragment/SearchFragment2$22$1;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2$22;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 624
    new-instance p2, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/ui2/fragment/SearchFragment2$22$2;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2$22;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
