.class Lcom/foobnix/ui2/fragment/PrefFragment2$91;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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

    .line 2592
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$91;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2595
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$91;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$91$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$91$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$91;)V

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V

    return-void
.end method
