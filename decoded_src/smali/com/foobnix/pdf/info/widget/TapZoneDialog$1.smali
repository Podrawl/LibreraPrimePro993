.class Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;
.super Lcom/foobnix/android/utils/BaseItemLayoutAdapter;
.source "TapZoneDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/TapZoneDialog;->show(Landroid/content/Context;)V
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
.field final synthetic val$items:Ljava/util/List;


# direct methods
.method constructor <init>(Landroid/content/Context;ILjava/util/List;Ljava/util/List;)V
    .locals 0

    .line 26
    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;->val$items:Ljava/util/List;

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;->getItem(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getItem(I)Ljava/lang/String;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;->val$items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public bridge synthetic populateView(Landroid/view/View;ILjava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 26
    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/widget/TapZoneDialog$1;->populateView(Landroid/view/View;ILjava/lang/String;)V

    return-void
.end method

.method public populateView(Landroid/view/View;ILjava/lang/String;)V
    .locals 1

    .line 30
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const p3, 0x1020014

    invoke-static {p1, p3, p2}, Lcom/foobnix/android/utils/Views;->text(Ljava/lang/Object;ILjava/lang/String;)Landroid/widget/TextView;

    return-void
.end method
