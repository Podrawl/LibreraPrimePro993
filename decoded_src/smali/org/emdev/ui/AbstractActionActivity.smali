.class public abstract Lorg/emdev/ui/AbstractActionActivity;
.super Lcom/foobnix/ui2/AdsFragmentActivity;
.source "AbstractActionActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<A:",
        "Lcom/foobnix/ui2/AdsFragmentActivity;",
        "C:",
        "Lorg/emdev/ui/actions/ActionController<",
        "TA;>;>",
        "Lcom/foobnix/ui2/AdsFragmentActivity;"
    }
.end annotation


# static fields
.field public static final ACTIVITY_RESULT_ACTION_ID:Ljava/lang/String; = "activityResultActionId"

.field public static final ACTIVITY_RESULT_CODE:Ljava/lang/String; = "activityResultCode"

.field public static final ACTIVITY_RESULT_DATA:Ljava/lang/String; = "activityResultData"

.field public static final MENU_ITEM_SOURCE:Ljava/lang/String; = "source"


# instance fields
.field private controller:Lorg/emdev/ui/actions/ActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TC;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/foobnix/ui2/AdsFragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract createController()Lorg/emdev/ui/actions/ActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation
.end method

.method public final getController()Lorg/emdev/ui/actions/ActionController;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lorg/emdev/ui/AbstractActionActivity;->controller:Lorg/emdev/ui/actions/ActionController;

    if-nez v0, :cond_0

    .line 25
    invoke-virtual {p0}, Lorg/emdev/ui/AbstractActionActivity;->createController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    iput-object v0, p0, Lorg/emdev/ui/AbstractActionActivity;->controller:Lorg/emdev/ui/actions/ActionController;

    .line 27
    :cond_0
    iget-object v0, p0, Lorg/emdev/ui/AbstractActionActivity;->controller:Lorg/emdev/ui/actions/ActionController;

    return-object v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 40
    const-string p1, "activityResultActionId"

    const/4 v0, 0x0

    invoke-virtual {p3, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_1

    .line 42
    invoke-virtual {p0}, Lorg/emdev/ui/AbstractActionActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/emdev/ui/actions/ActionController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p1

    .line 43
    const-string v0, "activityResultCode"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 44
    const-string p2, "activityResultData"

    invoke-virtual {p1, p2, p3}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 45
    invoke-virtual {p1}, Lorg/emdev/ui/actions/ActionEx;->run()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setActionForView(I)V
    .locals 2

    .line 51
    invoke-virtual {p0, p1}, Lorg/emdev/ui/AbstractActionActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 52
    invoke-virtual {p0}, Lorg/emdev/ui/AbstractActionActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/emdev/ui/actions/ActionController;->getOrCreateAction(I)Lorg/emdev/ui/actions/ActionEx;

    move-result-object p1

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 54
    invoke-virtual {v0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
