.class Lcom/foobnix/ui2/fragment/PrefFragment2$91$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$91;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$91;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$91;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2595
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$91$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$91;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 2597
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$91$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$91;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$91;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    const/4 p1, 0x0

    return p1
.end method
