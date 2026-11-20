.class Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;
.super Ljava/lang/Object;
.source "GoogleDriveFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 115
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 116
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->currentId:Ljava/lang/String;

    .line 117
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->populate()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 113
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$1;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
