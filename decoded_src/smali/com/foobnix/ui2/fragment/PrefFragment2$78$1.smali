.class Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$78;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$78;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$78;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2367
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$78;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2370
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 2371
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$78;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTintChanged()V

    .line 2372
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$78;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->sendNotifyTintChanged()V

    .line 2373
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$78;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/MainTabs2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/MainTabs2;->updateCurrentFragment()V

    return-void
.end method
