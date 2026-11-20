.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$2;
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

    .line 111
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 115
    const-string v0, "Click"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "DEBUG"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 116
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->doChooseNextType(Landroid/view/View;)V

    return-void
.end method
