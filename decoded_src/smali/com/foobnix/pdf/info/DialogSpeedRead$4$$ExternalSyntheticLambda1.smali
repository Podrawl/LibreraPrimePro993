.class public final synthetic Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$4$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/foobnix/pdf/info/DialogSpeedRead$4;->lambda$onLongClick$1(Landroid/content/Context;Landroid/widget/TextView;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
