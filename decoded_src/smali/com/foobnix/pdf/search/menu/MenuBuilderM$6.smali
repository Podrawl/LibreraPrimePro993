.class Lcom/foobnix/pdf/search/menu/MenuBuilderM$6;
.super Ljava/lang/Object;
.source "MenuBuilderM.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addOrientationMenu(Landroid/view/View;Landroid/app/Activity;Landroid/widget/PopupMenu;)Landroid/widget/PopupMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$6;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 131
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput v0, p1, Lcom/foobnix/model/AppState;->orientation:I

    .line 132
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$6;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    const/4 p1, 0x0

    return p1
.end method
