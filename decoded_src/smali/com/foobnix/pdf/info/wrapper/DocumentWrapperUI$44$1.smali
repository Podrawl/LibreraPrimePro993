.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$1;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44;Lcom/foobnix/pdf/info/view/CustomSeek;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1560
    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$1;->val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 2

    .line 1564
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->nextScreenScrollMyValue:I

    .line 1565
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$44$1;->val$myValue:Lcom/foobnix/pdf/info/view/CustomSeek;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->nextScreenScrollMyValue:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
