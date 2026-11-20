.class Lcom/foobnix/model/AppProfile$2;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "AppProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile;->showDialog(Landroid/app/Activity;Lcom/foobnix/android/utils/ResultResponse;)V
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
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$profiles:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;Landroid/app/Activity;Ljava/util/List;)V
    .locals 0

    .line 306
    iput-object p4, p0, Lcom/foobnix/model/AppProfile$2;->val$a:Landroid/app/Activity;

    iput-object p5, p0, Lcom/foobnix/model/AppProfile$2;->val$profiles:Ljava/util/List;

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 306
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/model/AppProfile$2;->populateView(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public populateView(Landroid/view/View;ILjava/lang/String;)V
    .locals 0

    .line 308
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 309
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    sget p2, Lcom/foobnix/pdf/info/R$id;->delete1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const p2, -0x777778

    .line 312
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 313
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    .line 314
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 316
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 319
    :goto_0
    new-instance p2, Lcom/foobnix/model/AppProfile$2$1;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/model/AppProfile$2$1;-><init>(Lcom/foobnix/model/AppProfile$2;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
