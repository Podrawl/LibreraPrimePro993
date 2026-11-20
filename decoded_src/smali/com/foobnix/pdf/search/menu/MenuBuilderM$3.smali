.class Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;
.super Ljava/lang/Object;
.source "MenuBuilderM.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/menu/MenuBuilderM;->bookMenu(Landroid/view/View;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$invert:Landroid/view/MenuItem;

.field final synthetic val$onReloadDocument:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/view/MenuItem;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;->val$invert:Landroid/view/MenuItem;

    iput-object p2, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;->val$onReloadDocument:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 76
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    .line 77
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;->val$invert:Landroid/view/MenuItem;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 78
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$3;->val$onReloadDocument:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    return p1
.end method
