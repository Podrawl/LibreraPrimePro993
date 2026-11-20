.class public final synthetic Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$2:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/Dialogs$$ExternalSyntheticLambda7;->f$2:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-static {v0, v1, v2, p1}, Lcom/foobnix/pdf/info/view/Dialogs;->lambda$showTagsDialog$16(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;Landroid/view/View;)V

    return-void
.end method
