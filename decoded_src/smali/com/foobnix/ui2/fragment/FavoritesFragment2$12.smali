.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;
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

    .line 250
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 253
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12$1;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;)V

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlaylistsDialog(Landroid/content/Context;Ljava/lang/Runnable;Ljava/io/File;)V

    return-void
.end method
