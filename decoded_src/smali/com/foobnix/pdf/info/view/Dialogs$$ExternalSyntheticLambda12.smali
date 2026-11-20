.class public final synthetic Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/view/RunnableBoolean;

.field public final synthetic f$1:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/view/RunnableBoolean;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;->f$0:Lcom/foobnix/pdf/info/view/RunnableBoolean;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;->f$1:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;->f$0:Lcom/foobnix/pdf/info/view/RunnableBoolean;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda12;->f$1:Landroid/app/Activity;

    invoke-static {v0, v1, p1}, Lcom/foobnix/pdf/info/view/Dialogs;->lambda$replaceTTSDialog$3(Lcom/foobnix/pdf/info/view/RunnableBoolean;Landroid/app/Activity;Landroid/view/View;)V

    return-void
.end method
