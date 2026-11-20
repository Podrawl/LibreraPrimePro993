.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Landroid/widget/ImageView;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Landroid/widget/ImageView;)Z
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-static {v0, p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->-$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/FavoritesFragment2;Landroid/widget/ImageView;)V

    const/4 p1, 0x0

    return p1
.end method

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

    .line 280
    check-cast p1, Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;->onResultRecive(Landroid/widget/ImageView;)Z

    move-result p1

    return p1
.end method
