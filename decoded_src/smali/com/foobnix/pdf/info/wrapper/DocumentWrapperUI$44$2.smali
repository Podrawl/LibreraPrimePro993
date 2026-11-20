.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1573
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1577
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->nextScreenScrollMyValue:I

    iput p2, p1, Lcom/foobnix/model/AppState;->nextScreenScrollBy:I

    .line 1578
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initNextType()V

    .line 1579
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
