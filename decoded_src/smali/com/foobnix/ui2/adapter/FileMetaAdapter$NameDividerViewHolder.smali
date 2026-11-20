.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;
.super Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
.source "FileMetaAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "NameDividerViewHolder"
.end annotation


# instance fields
.field public image:Landroid/widget/ImageView;

.field public parent:Landroid/view/View;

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

    .line 1122
    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    .line 1123
    sget p1, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;->title:Landroid/widget/TextView;

    .line 1124
    sget p1, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;->image:Landroid/widget/ImageView;

    .line 1125
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;->parent:Landroid/view/View;

    return-void
.end method
