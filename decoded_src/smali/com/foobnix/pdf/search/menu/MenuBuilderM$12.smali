.class Lcom/foobnix/pdf/search/menu/MenuBuilderM$12;
.super Ljava/lang/Object;
.source "MenuBuilderM.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ranRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 207
    iput-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$12;->val$ranRunnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 211
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/16 v0, 0x10e

    iput v0, p1, Lcom/foobnix/model/AppState;->rotate:I

    .line 212
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$12;->val$ranRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    return p1
.end method
