.class public final synthetic Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# instance fields
.field public final synthetic f$0:Lcom/foobnix/dao2/FileMeta;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/dao2/FileMeta;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onResultRecive(Ljava/lang/Object;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$0:Lcom/foobnix/dao2/FileMeta;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$$ExternalSyntheticLambda0;->f$2:Landroid/widget/TextView;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->lambda$editMeta$2(Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/widget/TextView;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
