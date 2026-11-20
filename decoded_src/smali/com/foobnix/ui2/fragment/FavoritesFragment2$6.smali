.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$6;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 123
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 125
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowDiscardedBooks:Z

    .line 126
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    return-void
.end method
