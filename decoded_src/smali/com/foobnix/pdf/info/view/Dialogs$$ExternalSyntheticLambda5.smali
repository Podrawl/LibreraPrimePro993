.class public final synthetic Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda5;->f$1:Landroid/widget/LinearLayout;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-static {v0, v1, p1, p2}, Lcom/foobnix/pdf/info/view/Dialogs;->lambda$replaceTTSDialog$9(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method
