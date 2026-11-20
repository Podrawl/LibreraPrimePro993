.class Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;
.super Ljava/lang/Object;
.source "GoogleDriveFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->updateSyncInfo(Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 141
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 143
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->init(Landroid/app/Activity;)V

    .line 144
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fragment/GoogleDriveFragment2;->updateSyncInfo(Lcom/foobnix/pdf/search/activity/msg/GDriveSycnEvent;)V

    return-void
.end method
