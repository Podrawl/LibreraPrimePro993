.class Lcom/foobnix/ui2/fragment/BrowseFragment2$13$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$13;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 726
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 729
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    return-void
.end method
