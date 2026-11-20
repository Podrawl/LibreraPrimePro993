.class public final synthetic Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda2;->f$1:Ljava/io/File;

    invoke-static {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->lambda$showFileInfoDialog$1(Landroid/app/Activity;Ljava/io/File;Landroid/view/View;)V

    return-void
.end method
