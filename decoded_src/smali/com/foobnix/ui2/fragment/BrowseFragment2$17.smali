.class Lcom/foobnix/ui2/fragment/BrowseFragment2$17;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->showPathHeader()V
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

    .line 1180
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$17;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1183
    new-instance p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;

    invoke-direct {p1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$17;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 1204
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$17$1;->execute([Ljava/lang/Object;)V

    return-void
.end method
