.class Lcom/foobnix/ui2/fragment/PrefFragment2$95;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onFolderConfigDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2790
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$95;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2793
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$95;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetsearchPaths(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/JsonDB;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2794
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$95;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$msaveChanges(Lcom/foobnix/ui2/fragment/PrefFragment2;)V

    const/4 v0, 0x2

    .line 2795
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Save Changes"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
