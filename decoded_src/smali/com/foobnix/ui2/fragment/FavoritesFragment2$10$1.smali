.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$10$1;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 219
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getStarsFilesDeprecated()Ljava/util/List;

    move-result-object v0

    .line 219
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 221
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 222
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    .line 223
    invoke-virtual {v2, v1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    goto :goto_0

    .line 225
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getStarsFoldersDeprecated()Ljava/util/List;

    move-result-object v0

    .line 225
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 227
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 228
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 229
    invoke-virtual {v3, v1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    goto :goto_1

    .line 231
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    .line 232
    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->clearFavorites()V

    .line 234
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    return-void
.end method
