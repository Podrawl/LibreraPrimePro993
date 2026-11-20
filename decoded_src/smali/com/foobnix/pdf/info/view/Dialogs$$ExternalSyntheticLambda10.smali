.class public final synthetic Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda10;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda10;->f$0:Landroid/app/Activity;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-static {v0, p1, p2}, Lcom/foobnix/pdf/info/view/Dialogs;->lambda$replaceTTSDialog$2(Landroid/app/Activity;Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method
