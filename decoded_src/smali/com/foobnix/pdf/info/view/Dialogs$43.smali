.class Lcom/foobnix/pdf/info/view/Dialogs$43;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "Dialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/android/utils/BaseItemLayoutAdapter<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$allTags:Ljava/util/List;

.field final synthetic val$checked:Ljava/util/Set;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$fileTags:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;Ljava/io/File;Ljava/util/Set;Ljava/util/List;Landroid/app/Activity;Ljava/util/List;)V
    .locals 0

    .line 1130
    iput-object p4, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$file:Ljava/io/File;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$checked:Ljava/util/Set;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$fileTags:Ljava/util/List;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$a:Landroid/app/Activity;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$allTags:Ljava/util/List;

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 1130
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/view/Dialogs$43;->populateView(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public populateView(Landroid/view/View;ILjava/lang/String;)V
    .locals 2

    .line 1133
    sget v0, Lcom/foobnix/pdf/info/R$id;->tagName:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 1134
    invoke-virtual {v0, p3}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 1135
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$file:Ljava/io/File;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 1136
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1139
    :cond_0
    new-instance v1, Lcom/foobnix/pdf/info/view/Dialogs$43$1;

    invoke-direct {v1, p0, p2}, Lcom/foobnix/pdf/info/view/Dialogs$43$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$43;I)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1151
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$fileTags:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1153
    sget p2, Lcom/foobnix/pdf/info/R$id;->deleteTag:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    const p2, -0x777778

    .line 1154
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 1155
    new-instance p2, Lcom/foobnix/pdf/info/view/Dialogs$43$2;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/pdf/info/view/Dialogs$43$2;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$43;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
