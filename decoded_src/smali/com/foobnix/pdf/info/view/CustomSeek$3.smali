.class Lcom/foobnix/pdf/info/view/CustomSeek$3;
.super Ljava/lang/Object;
.source "CustomSeek.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomSeek;->initWith(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$3;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 76
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomSeek$3;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgetseek(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/SeekBar;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek$3;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgetstep(Lcom/foobnix/pdf/info/view/CustomSeek;)I

    move-result v0

    sub-int/2addr p1, v0

    if-ltz p1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomSeek$3;->this$0:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->-$$Nest$fgetseek(Lcom/foobnix/pdf/info/view/CustomSeek;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method
