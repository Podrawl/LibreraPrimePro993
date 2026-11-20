.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->doChooseNextType(Landroid/view/View;)V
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

    .line 1550
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 4

    .line 1554
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    .line 1555
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1556
    sget v1, Lcom/foobnix/pdf/info/R$string;->custom_value:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1558
    new-instance v1, Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;-><init>(Landroid/content/Context;)V

    .line 1559
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->nextScreenScrollMyValue:I

    const/4 v2, 0x1

    const/16 v3, 0x64

    invoke-virtual {v1, v2, v3, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 1560
    new-instance p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$1;

    invoke-direct {p1, p0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v1, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 1569
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->nextScreenScrollMyValue:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "%"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 1571
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1573
    sget p1, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1583
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$3;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1591
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x0

    return p1
.end method
