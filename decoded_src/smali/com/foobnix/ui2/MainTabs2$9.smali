.class Lcom/foobnix/ui2/MainTabs2$9;
.super Ljava/lang/Object;
.source "MainTabs2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/MainTabs2;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/MainTabs2;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/MainTabs2;Ljava/lang/String;)V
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

    .line 566
    iput-object p1, p0, Lcom/foobnix/ui2/MainTabs2$9;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iput-object p2, p0, Lcom/foobnix/ui2/MainTabs2$9;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 569
    iget-object v0, p0, Lcom/foobnix/ui2/MainTabs2$9;->this$0:Lcom/foobnix/ui2/MainTabs2;

    iget-object v0, v0, Lcom/foobnix/ui2/MainTabs2;->tabFragments:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v1, p0, Lcom/foobnix/ui2/MainTabs2$9;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderExteral(Ljava/lang/String;)V

    return-void
.end method
