.class public Lorg/ebookdroid/core/ViewState$Pages;
.super Ljava/lang/Object;
.source "ViewState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/ViewState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Pages"
.end annotation


# instance fields
.field public final currentIndex:I

.field public final firstCached:I

.field public final firstVisible:I

.field public final lastCached:I

.field public final lastVisible:I

.field final synthetic this$0:Lorg/ebookdroid/core/ViewState;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/ViewState;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 139
    iput-object p1, p0, Lorg/ebookdroid/core/ViewState$Pages;->this$0:Lorg/ebookdroid/core/ViewState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getFirstVisiblePage()I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    .line 141
    iget-object v1, p1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getLastVisiblePage()I

    move-result v1

    iput v1, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    .line 143
    iget-object v2, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    if-eqz v2, :cond_0

    .line 144
    iget-object v2, p1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v2, p1, v0, v1}, Lorg/ebookdroid/ui/viewer/IViewController;->calculateCurrentPage(Lorg/ebookdroid/core/ViewState;II)I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    .line 146
    iget-object v1, p1, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    iget v1, v1, Lorg/ebookdroid/common/settings/CoreSettings;->pagesInMemory:I

    int-to-double v1, v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v2, 0x0

    sub-int v3, v0, v1

    .line 147
    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    add-int/2addr v0, v1

    .line 148
    iget-object p1, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    return-void

    .line 150
    :cond_0
    iput v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    .line 151
    iput v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    .line 152
    iput v1, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/ViewState;II)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lorg/ebookdroid/core/ViewState$Pages;->this$0:Lorg/ebookdroid/core/ViewState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    iput p2, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    .line 158
    iput p3, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    .line 160
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    if-eqz v0, :cond_0

    .line 161
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v0, p1, p2, p3}, Lorg/ebookdroid/ui/viewer/IViewController;->calculateCurrentPage(Lorg/ebookdroid/core/ViewState;II)I

    move-result p2

    iput p2, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    .line 163
    iget-object p3, p1, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    iget p3, p3, Lorg/ebookdroid/common/settings/CoreSettings;->pagesInMemory:I

    int-to-double v0, p3

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p3, v0

    const/4 v0, 0x0

    sub-int v1, p2, p3

    .line 164
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    add-int/2addr p2, p3

    .line 165
    iget-object p1, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    return-void

    .line 167
    :cond_0
    iput p2, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    .line 168
    iput p2, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    .line 169
    iput p3, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    return-void
.end method


# virtual methods
.method public getCurrentPage()Lorg/ebookdroid/core/Page;
    .locals 2

    .line 178
    iget-object v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->this$0:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget v1, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    return-object v0
.end method

.method public getVisiblePages()Ljava/lang/Iterable;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lorg/ebookdroid/core/Page;",
            ">;"
        }
    .end annotation

    .line 174
    iget v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->this$0:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget v1, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    iget v2, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->this$0:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(I)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 183
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 184
    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 185
    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/ViewState$Pages;->toString(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 186
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 187
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method toString(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 4

    .line 191
    const-string v0, "visible: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    iget v0, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lorg/ebookdroid/core/ViewState$Pages;->currentIndex:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 193
    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 194
    const-string v3, " "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 195
    const-string v3, "cached: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    iget v1, p0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 197
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-object p1
.end method
