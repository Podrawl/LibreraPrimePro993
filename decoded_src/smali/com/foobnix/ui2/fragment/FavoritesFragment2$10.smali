.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 212
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 215
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    sget v1, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_clear_everything_:I

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->ok:I

    .line 216
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10$1;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10$1;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;)V

    .line 215
    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
