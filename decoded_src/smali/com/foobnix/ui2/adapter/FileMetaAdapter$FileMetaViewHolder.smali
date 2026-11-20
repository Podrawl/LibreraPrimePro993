.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;
.super Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FileMetaViewHolder"
.end annotation


# instance fields
.field public author:Landroid/widget/TextView;

.field public authorParent:Landroid/view/View;

.field public browserExt:Landroid/widget/TextView;

.field public cloudImage:Landroid/widget/ImageView;

.field public date:Landroid/widget/TextView;

.field public idPercentText:Landroid/widget/TextView;

.field public idProgressBg:Landroid/view/View;

.field public idProgressColor:Landroid/view/View;

.field public image:Landroid/widget/ImageView;

.field public imageParent:Landroid/view/View;

.field public infoLayout:Landroid/view/View;

.field public layoutBootom:Landroid/view/View;

.field public menu:Landroid/widget/ImageView;

.field public parent:Landroid/view/View;

.field public path:Landroid/widget/TextView;

.field public progresLayout:Landroid/view/View;

.field public remove:Landroid/view/View;

.field public series:Landroid/widget/TextView;

.field public signIcon:Landroid/widget/ImageView;

.field public size:Landroid/widget/TextView;

.field public star:Landroid/widget/ImageView;

.field public tags:Landroid/widget/LinearLayout;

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

    .line 1052
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    .line 1053
    sget p1, Lcom/foobnix/pdf/info/R$id;->title1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    .line 1054
    sget p1, Lcom/foobnix/pdf/info/R$id;->title2:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    .line 1055
    sget p1, Lcom/foobnix/pdf/info/R$id;->title2Parent:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->authorParent:Landroid/view/View;

    .line 1056
    sget p1, Lcom/foobnix/pdf/info/R$id;->browserPath:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    .line 1057
    sget p1, Lcom/foobnix/pdf/info/R$id;->browserTags:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    .line 1058
    sget p1, Lcom/foobnix/pdf/info/R$id;->browserSize:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    .line 1059
    sget p1, Lcom/foobnix/pdf/info/R$id;->browserExt:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    .line 1060
    sget p1, Lcom/foobnix/pdf/info/R$id;->browseDate:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    .line 1061
    sget p1, Lcom/foobnix/pdf/info/R$id;->series:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    .line 1062
    sget p1, Lcom/foobnix/pdf/info/R$id;->idPercentText:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    .line 1064
    sget p1, Lcom/foobnix/pdf/info/R$id;->browserItemIcon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    .line 1065
    sget p1, Lcom/foobnix/pdf/info/R$id;->cloudImage:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->cloudImage:Landroid/widget/ImageView;

    .line 1066
    sget p1, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    .line 1068
    sget p1, Lcom/foobnix/pdf/info/R$id;->idProgressColor:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    .line 1069
    sget p1, Lcom/foobnix/pdf/info/R$id;->idProgressBg:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressBg:Landroid/view/View;

    .line 1070
    sget p1, Lcom/foobnix/pdf/info/R$id;->infoLayout:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->infoLayout:Landroid/view/View;

    .line 1071
    sget p1, Lcom/foobnix/pdf/info/R$id;->imageParent:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->imageParent:Landroid/view/View;

    .line 1073
    sget p1, Lcom/foobnix/pdf/info/R$id;->progresLayout:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->progresLayout:Landroid/view/View;

    .line 1074
    sget p1, Lcom/foobnix/pdf/info/R$id;->layoutBootom:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->layoutBootom:Landroid/view/View;

    .line 1076
    sget p1, Lcom/foobnix/pdf/info/R$id;->itemMenu:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->menu:Landroid/widget/ImageView;

    .line 1077
    sget p1, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->remove:Landroid/view/View;

    .line 1079
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    return-void
.end method
