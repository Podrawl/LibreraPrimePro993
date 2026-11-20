.class public Lorg/emdev/ui/actions/DialogController;
.super Lorg/emdev/ui/actions/AbstractComponentController;
.source "DialogController.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ManagedComponent:",
        "Landroid/app/Dialog;",
        ">",
        "Lorg/emdev/ui/actions/AbstractComponentController<",
        "TManagedComponent;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/app/Dialog;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TManagedComponent;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, v0, p1}, Lorg/emdev/ui/actions/DialogController;-><init>(Lorg/emdev/ui/actions/IActionController;Landroid/app/Dialog;)V

    return-void
.end method

.method public constructor <init>(Lorg/emdev/ui/actions/IActionController;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;TManagedComponent;)V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Lorg/emdev/ui/actions/AbstractComponentController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public connectEditorToAction(Landroid/widget/TextView;I)Lorg/emdev/ui/actions/ActionEx;
    .locals 0

    .line 59
    invoke-virtual {p0, p2}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p2

    .line 60
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-object p2
.end method

.method public connectViewToAction(I)Lorg/emdev/ui/actions/ActionEx;
    .locals 2

    .line 38
    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0

    .line 39
    invoke-virtual {p0}, Lorg/emdev/ui/actions/DialogController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Dialog;

    invoke-virtual {v1, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 41
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-object v0
.end method

.method public connectViewToAction(Landroid/view/View;)Lorg/emdev/ui/actions/ActionEx;
    .locals 1

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    invoke-virtual {p0, v0}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object v0

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method public connectViewToAction(Landroid/view/View;I)Lorg/emdev/ui/actions/ActionEx;
    .locals 0

    .line 53
    invoke-virtual {p0, p2}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p2

    .line 54
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method

.method public connectViewToActions(III)V
    .locals 1

    .line 65
    invoke-virtual {p0, p2}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p2

    .line 66
    invoke-virtual {p0, p3}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p3

    .line 67
    invoke-virtual {p0}, Lorg/emdev/ui/actions/DialogController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 69
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    invoke-virtual {p1, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_0
    return-void
.end method

.method public connectViewToActions(Landroid/view/View;II)V
    .locals 0

    .line 75
    invoke-virtual {p0, p2}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p2

    .line 76
    invoke-virtual {p0, p3}, Lorg/emdev/ui/actions/DialogController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p3

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    invoke-virtual {p1, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method
