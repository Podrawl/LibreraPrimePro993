.class Lcom/foobnix/ui2/fragment/BrowseFragment2$14$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 780
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 0

    .line 783
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    const/4 p1, 0x0

    return p1
.end method
