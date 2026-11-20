.class Lcom/foobnix/pdf/info/widget/PrefDialogs$6;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->importDialog(Landroidx/fragment/app/FragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse2<",
        "Ljava/lang/String;",
        "Landroid/app/Dialog;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$activity:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 181
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 2

    .line 186
    new-instance v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$6;Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;)V

    const/4 p1, 0x0

    new-array p2, p1, [Ljava/lang/Object;

    .line 219
    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->execute([Ljava/lang/Object;)V

    return p1
.end method
