.class Lcom/foobnix/pdf/search/menu/MenuBuilderM$4;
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
.field final synthetic val$orientationMenu:Landroid/widget/PopupMenu;


# direct methods
.method constructor <init>(Landroid/widget/PopupMenu;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$4;->val$orientationMenu:Landroid/widget/PopupMenu;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 0

    .line 110
    iget-object p1, p0, Lcom/foobnix/pdf/search/menu/MenuBuilderM$4;->val$orientationMenu:Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    const/4 p1, 0x0

    return p1
.end method
