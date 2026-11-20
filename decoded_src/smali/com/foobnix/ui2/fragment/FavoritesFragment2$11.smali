.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$11;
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

    .line 242
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 245
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    iget-object v0, p1, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onListGrid:Landroid/widget/ImageView;

    invoke-static {p1, v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->-$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/FavoritesFragment2;Landroid/widget/ImageView;)V

    return-void
.end method
