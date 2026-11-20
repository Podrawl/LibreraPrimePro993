.class Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 555
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 558
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 559
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 560
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    .line 561
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v2

    div-int/lit8 v2, v2, 0x6e

    div-int/2addr v1, v2

    add-int/lit8 v1, v1, -0x8

    int-to-float v1, v1

    .line 562
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isXLargeScreen()Z

    move-result v2

    if-eqz v2, :cond_0

    const/high16 v2, 0x3fc00000    # 1.5f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    mul-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/foobnix/model/AppState;->coverBigSize:I

    .line 563
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/16 v1, 0x50

    iput v1, v0, Lcom/foobnix/model/AppState;->coverSmallSize:I

    .line 564
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 566
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$columsCount:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->coverBigSize:I

    div-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 567
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$columsCount:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 569
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$coverSmallSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$max:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->coverSmallSize:I

    const/16 v3, 0x28

    invoke-virtual {v0, v3, v1, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 570
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$13;

    iget v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2$13;->val$max:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->coverBigSize:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 571
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->coverBigSize:I

    .line 570
    invoke-virtual {v0, v3, v1, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    return-void
.end method
