.class public final synthetic Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Landroid/os/Handler;

.field public final synthetic f$4:Landroid/widget/TextView;

.field public final synthetic f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field public final synthetic f$6:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Landroid/os/Handler;Landroid/widget/TextView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$3:Landroid/os/Handler;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$4:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$6:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$3:Landroid/os/Handler;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$4:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v6, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;->f$6:Landroidx/recyclerview/widget/RecyclerView;

    invoke-static/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->lambda$dispalyPlaylist$2(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Landroid/os/Handler;Landroid/widget/TextView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method
