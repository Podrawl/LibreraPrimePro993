.class Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "DialogsPlaylist.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlaylistsDialog(Landroid/content/Context;Ljava/lang/Runnable;Ljava/io/File;)V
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
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$items:Ljava/util/List;

.field final synthetic val$refresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0

    .line 99
    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$a:Landroid/content/Context;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$file:Ljava/io/File;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$items:Ljava/util/List;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$refresh:Ljava/lang/Runnable;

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

    .line 99
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->populateView(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public populateView(Landroid/view/View;ILjava/lang/String;)V
    .locals 1

    .line 101
    sget p2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 102
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$a:Landroid/content/Context;

    invoke-static {v0, p3}, Lcom/foobnix/pdf/info/Playlists;->formatPlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 103
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$file:Ljava/io/File;

    if-nez v0, :cond_0

    .line 104
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 107
    :cond_0
    new-instance p2, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$1;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    sget p2, Lcom/foobnix/pdf/info/R$id;->delete1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 120
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;->val$file:Ljava/io/File;

    if-eqz p2, :cond_1

    const/16 p2, 0x8

    .line 121
    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_1
    const p2, -0x777778

    .line 123
    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 124
    new-instance p2, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;

    invoke-direct {p2, p0, p3}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1$2;-><init>(Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
