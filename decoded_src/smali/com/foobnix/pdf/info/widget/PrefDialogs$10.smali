.class Lcom/foobnix/pdf/info/widget/PrefDialogs$10;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->exportDialog(Landroidx/fragment/app/FragmentActivity;)V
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

    .line 408
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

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

    .line 408
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 2

    .line 412
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 413
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1, v1}, Lcom/foobnix/model/AppState;->save(Landroid/content/Context;)V

    .line 415
    new-instance p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p1, p0, v1, v0, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$10;Landroid/content/Context;Ljava/io/File;Landroid/app/Dialog;)V

    const/4 p2, 0x0

    new-array v0, p2, [Ljava/lang/Object;

    .line 427
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->execute([Ljava/lang/Object;)V

    return p2
.end method
