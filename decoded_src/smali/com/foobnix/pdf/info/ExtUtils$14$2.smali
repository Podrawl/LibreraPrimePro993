.class Lcom/foobnix/pdf/info/ExtUtils$14$2;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils$14;->getContext()Landroid/content/Context;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/ExtUtils$14;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/ExtUtils$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1402
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$14$2;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const/4 p1, 0x0

    .line 1404
    new-array v0, p1, [Ljava/lang/Object;

    const-string v1, "loadingBook Cancel"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1405
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sput-boolean p1, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    .line 1406
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$14$2;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object p1, p1, Lcom/foobnix/pdf/info/ExtUtils$14;->dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
