.class Lcom/foobnix/ui2/fragment/BrowseFragment2$9;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 603
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 606
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onBackAction()Z

    return-void
.end method
