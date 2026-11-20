.class public interface abstract Lorg/emdev/ui/actions/IActionController;
.super Ljava/lang/Object;
.source "IActionController.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<ManagedComponent:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field public static final ADAPTER_SELECTED_ITEM_PROPERTY:Ljava/lang/String; = "AdapterSelectedItem"

.field public static final COMPONENT_CONTROLLER_PROPERTY:Ljava/lang/String; = "ComponentController"

.field public static final DIALOG_ITEM_PROPERTY:Ljava/lang/String; = "DialogItem"

.field public static final DIALOG_PROPERTY:Ljava/lang/String; = "Dialog"

.field public static final DIALOG_SELECTED_ITEMS_PROPERTY:Ljava/lang/String; = "DialogSelectedItems"

.field public static final MANAGED_COMPONENT_PROPERTY:Ljava/lang/String; = "ManagedComponent"

.field public static final VIEW_PROPERTY:Ljava/lang/String; = "View"


# virtual methods
.method public varargs abstract createAction(I[Lorg/emdev/ui/actions/IActionParameter;)Lorg/emdev/ui/actions/ActionEx;
.end method

.method public abstract getAction(I)Lorg/emdev/ui/actions/ActionEx;
.end method

.method public abstract getManagedComponent()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TManagedComponent;"
        }
    .end annotation
.end method

.method public abstract getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;
.end method

.method public abstract getParent()Lorg/emdev/ui/actions/IActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract setManagedComponent(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TManagedComponent;)V"
        }
    .end annotation
.end method
