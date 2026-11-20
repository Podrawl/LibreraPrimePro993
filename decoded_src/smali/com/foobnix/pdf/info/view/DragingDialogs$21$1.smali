.class Lcom/foobnix/pdf/info/view/DragingDialogs$21$1;
.super Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$21;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$currentBook:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/content/Context;IILjava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 2307
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$1;->val$currentBook:Ljava/io/File;

    invoke-direct {p0, p2, p3, p4}, Lcom/foobnix/pdf/info/presentation/PageThumbnailAdapter;-><init>(Landroid/content/Context;II)V

    return-void
.end method


# virtual methods
.method public getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;
    .locals 1

    .line 2309
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21$1;->val$currentBook:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/PageUrl;->buildSmall(Ljava/lang/String;I)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    return-object p1
.end method
