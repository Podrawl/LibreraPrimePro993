.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$61;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2201
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$61;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2205
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x2

    iput v0, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 2206
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$61;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->a:Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initUI(Lcom/foobnix/ui2/AdsFragmentActivity;)V

    .line 2207
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$61;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShow()V

    return-void
.end method
