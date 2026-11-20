.class Lcom/foobnix/pdf/info/view/DragingDialogs$6;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextReplaces(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 471
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$6;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 473
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllTextReplaces()Ljava/util/List;

    move-result-object v0

    .line 474
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/foobnix/model/AppData;->calculateHash(Ljava/util/List;)J

    move-result-wide v0

    .line 476
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-wide v2, v2, Lcom/foobnix/model/AppState;->textReplacementHash:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_0

    .line 477
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iput-wide v0, v2, Lcom/foobnix/model/AppState;->textReplacementHash:J

    .line 478
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$6;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    :cond_0
    return-void
.end method
