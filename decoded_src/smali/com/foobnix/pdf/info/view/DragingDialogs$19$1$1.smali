.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

.field final synthetic val$colorInt:I

.field final synthetic val$line:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;Ljava/lang/String;I)V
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

    .line 1684
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$line:Ljava/lang/String;

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$colorInt:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 1686
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$line:Ljava/lang/String;

    const-string v0, "H"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/high16 v0, 0x40000000    # 2.0f

    if-eqz p1, :cond_0

    .line 1687
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$colorInt:I

    sget-object v2, Lcom/foobnix/pdf/info/model/AnnotationType;->HIGHLIGHT:Lcom/foobnix/pdf/info/model/AnnotationType;

    invoke-virtual {p1, v1, v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V

    goto :goto_0

    .line 1688
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$line:Ljava/lang/String;

    const-string v1, "U"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1689
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$colorInt:I

    sget-object v2, Lcom/foobnix/pdf/info/model/AnnotationType;->UNDERLINE:Lcom/foobnix/pdf/info/model/AnnotationType;

    invoke-virtual {p1, v1, v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V

    goto :goto_0

    .line 1690
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$line:Ljava/lang/String;

    const-string v1, "S"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1691
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->val$colorInt:I

    sget-object v2, Lcom/foobnix/pdf/info/model/AnnotationType;->STRIKEOUT:Lcom/foobnix/pdf/info/model/AnnotationType;

    invoke-virtual {p1, v1, v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V

    .line 1694
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 1695
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveAnnotationsToFile()V

    return-void
.end method
