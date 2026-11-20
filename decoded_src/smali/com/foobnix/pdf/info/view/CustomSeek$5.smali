.class Lcom/foobnix/pdf/info/view/CustomSeek$5;
.super Ljava/lang/Object;
.source "CustomSeek.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$min:I

.field final synthetic val$sufix:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;ILjava/lang/String;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 209
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->val$min:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->val$sufix:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 223
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->val$min:I

    add-int/2addr p3, p2

    iput p3, p1, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    .line 225
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-boolean p1, p1, Lcom/foobnix/pdf/info/view/CustomSeek;->isFloatResult:Z

    const-string p2, ""

    if-eqz p1, :cond_0

    .line 226
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgettextCurerntValue(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget p2, p2, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    int-to-float p2, p2

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p2, v0

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->val$sufix:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 228
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgettextCurerntValue(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget p2, p2, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->val$sufix:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 232
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/CustomSeek;->integerResponse:Lcom/foobnix/android/utils/IntegerResponse;

    if-eqz p1, :cond_1

    .line 233
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/CustomSeek;->integerResponse:Lcom/foobnix/android/utils/IntegerResponse;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/CustomSeek$5;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget p2, p2, Lcom/foobnix/pdf/info/view/CustomSeek;->valueResponse:I

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    :cond_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
