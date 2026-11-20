.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;
.super Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DirectoryViewHolder"
.end annotation


# instance fields
.field public count:Landroid/widget/TextView;

.field public image:Landroid/widget/ImageView;

.field public imageCloud:Landroid/widget/ImageView;

.field public parent:Landroid/view/View;

.field public path:Landroid/widget/TextView;

.field public play:Landroid/widget/TextView;

.field public starIcon:Landroid/widget/ImageView;

.field public title:Landroid/widget/TextView;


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

    .line 1091
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    .line 1092
    sget p1, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->title:Landroid/widget/TextView;

    .line 1093
    sget p1, Lcom/foobnix/pdf/info/R$id;->count:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    .line 1094
    sget p1, Lcom/foobnix/pdf/info/R$id;->play:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    .line 1095
    sget p1, Lcom/foobnix/pdf/info/R$id;->text2:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    .line 1096
    sget p1, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    .line 1097
    sget p1, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    .line 1098
    sget p1, Lcom/foobnix/pdf/info/R$id;->imageCloud:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->imageCloud:Landroid/widget/ImageView;

    .line 1099
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->parent:Landroid/view/View;

    return-void
.end method
