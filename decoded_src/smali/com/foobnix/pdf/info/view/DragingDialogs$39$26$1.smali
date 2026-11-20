.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5069
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 5071
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 5072
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->resetToDefault(Landroid/content/Context;)V

    .line 5074
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontsFolder:Landroid/widget/TextView;

    .line 5075
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    .line 5074
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->lastTwoPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5076
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$textAlign:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$alignConst:Ljava/util/Map;

    .line 5077
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 5076
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5079
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontWeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->fontWeight:I

    div-int/lit8 v1, v1, 0x64

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5080
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontWeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 5081
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->fontWeight:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 5080
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 5083
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$lineHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5084
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$paragraphHeight:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->paragraphHeight:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5086
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$fontParagraph:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->textIndent:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5088
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->marginTop:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5089
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->marginBottom:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5090
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->marginLeft:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5091
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->marginRight:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5093
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$emptyLine:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->emptyLine:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 5095
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorDay:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDay:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 5096
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNight:Ljava/lang/String;

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 5097
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorDay:Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 5098
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDays:Ljava/lang/String;

    .line 5097
    invoke-static {v1}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 5099
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$26;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 5100
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    .line 5099
    invoke-static {v1}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    return-void
.end method
