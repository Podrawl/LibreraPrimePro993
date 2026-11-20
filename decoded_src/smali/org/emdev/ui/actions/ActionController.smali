.class public Lorg/emdev/ui/actions/ActionController;
.super Lorg/emdev/ui/actions/AbstractComponentController;
.source "ActionController.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ManagedComponent:",
        "Ljava/lang/Object;",
        ">",
        "Lorg/emdev/ui/actions/AbstractComponentController<",
        "TManagedComponent;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TManagedComponent;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 18
    invoke-direct {p0, v0, p1}, Lorg/emdev/ui/actions/ActionController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;TManagedComponent;)V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Lorg/emdev/ui/actions/AbstractComponentController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    return-void
.end method
