.class Lcom/foobnix/ui2/fragment/CloudsFragment2$3;
.super Ljava/lang/Object;
.source "CloudsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/CloudsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 113
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    .line 114
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->-$$Nest$fgetisShowCloudsLine(Lcom/foobnix/ui2/fragment/CloudsFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 115
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$3;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->-$$Nest$fgetcloudsLayout(Lcom/foobnix/ui2/fragment/CloudsFragment2;)Landroid/view/View;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
