.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$38;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4560
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 1

    .line 4562
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->get()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    iput p1, v0, Lorg/ebookdroid/common/settings/CoreSettings;->decodingThreadPriority:I

    .line 4563
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p1, Lcom/foobnix/model/AppState;->helpHash:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/foobnix/model/AppState;->helpHash:I

    const/4 p1, 0x0

    return p1
.end method
