.class Lcom/foobnix/pdf/search/menu/MenuBuilderM$7;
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

    .line 138
    iput-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$7;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 142
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/foobnix/model/AppState;->orientation:I

    .line 143
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$7;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    return v0
.end method
