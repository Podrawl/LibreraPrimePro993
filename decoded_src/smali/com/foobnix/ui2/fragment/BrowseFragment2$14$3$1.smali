.class Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 821
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 821
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 1

    .line 823
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3$1;->this$2:Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14$3;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
