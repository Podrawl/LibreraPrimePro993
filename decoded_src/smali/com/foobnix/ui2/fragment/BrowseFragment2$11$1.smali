.class Lcom/foobnix/ui2/fragment/BrowseFragment2$11$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$11;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$11;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 650
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 653
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$11;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    return-void
.end method
