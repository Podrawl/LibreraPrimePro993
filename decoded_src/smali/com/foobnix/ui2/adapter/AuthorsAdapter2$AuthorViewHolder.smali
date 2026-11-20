.class public Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "AuthorsAdapter2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/adapter/AuthorsAdapter2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "AuthorViewHolder"
.end annotation


# instance fields
.field public letter:Landroid/widget/TextView;

.field public parent:Landroid/view/View;

.field public text:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;


# direct methods
.method public constructor <init>(Lcom/foobnix/ui2/adapter/AuthorsAdapter2;Landroid/view/View;)V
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

    .line 29
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->this$0:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    .line 30
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 31
    sget p1, Lcom/foobnix/pdf/info/R$id;->image1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    .line 32
    sget p1, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->text:Landroid/widget/TextView;

    .line 33
    iput-object p2, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->parent:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onBindViewHolder(Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;Ljava/lang/String;)V
    .locals 2

    .line 37
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->text:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->getFirstLetter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 41
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/TintUtil;->randomColor(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 44
    :cond_0
    iget-object v0, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    .line 45
    iget-object v1, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->letter:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 47
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->this$0:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    iget-object v1, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v0, v1, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 48
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isBorderAndShadow:Z

    if-nez p2, :cond_1

    .line 49
    iget-object p1, p1, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->parent:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_1
    return-void
.end method
