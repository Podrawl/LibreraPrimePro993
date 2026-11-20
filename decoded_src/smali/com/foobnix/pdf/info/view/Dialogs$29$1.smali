.class Lcom/foobnix/pdf/info/view/Dialogs$29$1;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$29;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Dialogs$29;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$29;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 887
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 891
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    .line 892
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$29;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Dialogs$29;->val$reloadUI:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
