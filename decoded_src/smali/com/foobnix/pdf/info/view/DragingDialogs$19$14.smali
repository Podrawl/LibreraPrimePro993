.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2205
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2207
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->annotationTextColor:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    sget-object v2, Lcom/foobnix/pdf/info/model/AnnotationType;->STRIKEOUT:Lcom/foobnix/pdf/info/model/AnnotationType;

    invoke-virtual {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V

    .line 2210
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 2211
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$14;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveAnnotationsToFile()V

    return-void
.end method
