.class public final synthetic Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/foobnix/dao2/FileMeta;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/content/Intent;

.field public final synthetic f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$2:Lcom/foobnix/dao2/FileMeta;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$4:Landroid/content/Intent;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-void
.end method


# virtual methods
.method public final onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$2:Lcom/foobnix/dao2/FileMeta;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$4:Landroid/content/Intent;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;->f$5:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move-object v6, p1

    invoke-static/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->$r8$lambda$SJ0fXPneieG0ZtuDtAsymHGluW0(Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method
