.class public final synthetic Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Runnable;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Runnable;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$0:Ljava/lang/Runnable;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;->f$2:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v0, v1, v2, p1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->lambda$dispalyPlaylist$3(Ljava/lang/Runnable;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/View;)V

    return-void
.end method
