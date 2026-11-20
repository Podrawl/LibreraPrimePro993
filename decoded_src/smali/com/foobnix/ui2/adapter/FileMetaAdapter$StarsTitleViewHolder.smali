.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;
.super Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "StarsTitleViewHolder"
.end annotation


# instance fields
.field public clearAllBooks:Landroid/widget/TextView;

.field public clearAllFolders:Landroid/widget/TextView;

.field public onGridList:Landroid/widget/ImageView;

.field public parent:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1152
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    .line 1153
    sget p1, Lcom/foobnix/pdf/info/R$id;->clearAllFolders:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllFolders:Landroid/widget/TextView;

    .line 1154
    sget p1, Lcom/foobnix/pdf/info/R$id;->clearAllBooks:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllBooks:Landroid/widget/TextView;

    .line 1155
    sget p1, Lcom/foobnix/pdf/info/R$id;->onGridList:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->onGridList:Landroid/widget/ImageView;

    .line 1156
    sget p1, Lcom/foobnix/pdf/info/R$id;->parent:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->parent:Landroid/view/View;

    return-void
.end method
