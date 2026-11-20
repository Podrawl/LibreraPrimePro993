.class public Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Model"
.end annotation


# static fields
.field static inst:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;


# instance fields
.field public volatile currentDoc:Ljava/lang/String;

.field public volatile currentPage:I

.field public volatile currentPagesCount:I

.field public volatile isSearcingRun:Z

.field public path:Ljava/lang/String;

.field public res:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field public text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    new-instance v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->inst:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 62
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    return-void
.end method

.method public static get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;
    .locals 1

    .line 71
    sget-object v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->inst:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    return-object v0
.end method
