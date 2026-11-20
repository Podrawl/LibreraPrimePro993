.class public abstract Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.super Lcom/foobnix/android/utils/BaseItemAdapter;
.source "BaseItemLayoutAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/foobnix/android/utils/BaseItemAdapter<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private context:Landroid/content/Context;

.field private layoutResId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/foobnix/android/utils/BaseItemAdapter;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->context:Landroid/content/Context;

    .line 23
    iput p2, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->layoutResId:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Lcom/foobnix/android/utils/BaseItemAdapter;-><init>()V

    .line 16
    iput-object p1, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->context:Landroid/content/Context;

    .line 17
    iput p2, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->layoutResId:I

    .line 18
    invoke-virtual {p0, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->setItems(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;Ljava/lang/Object;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            "TT;)",
            "Landroid/view/View;"
        }
    .end annotation

    if-nez p2, :cond_0

    .line 29
    iget-object p2, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->context:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    iget v0, p0, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->layoutResId:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 31
    :cond_0
    invoke-virtual {p0, p2, p1, p4}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->populateView(Landroid/view/View;ILjava/lang/Object;)V

    return-object p2
.end method

.method public abstract populateView(Landroid/view/View;ILjava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "ITT;)V"
        }
    .end annotation
.end method
