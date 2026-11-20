.class Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;
.super Ljava/lang/Object;
.source "DialogTranslateFromTo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$langCodes:Ljava/util/List;

.field final synthetic val$show:Landroid/app/AlertDialog;

.field final synthetic val$spinnerFrom:Landroid/widget/Spinner;

.field final synthetic val$spinnerTo:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 291
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$langCodes:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$spinnerFrom:Landroid/widget/Spinner;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$spinnerTo:Landroid/widget/Spinner;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$show:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 295
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$langCodes:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$spinnerFrom:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->fromLang:Ljava/lang/String;

    .line 296
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$langCodes:Ljava/util/List;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$spinnerTo:Landroid/widget/Spinner;

    invoke-virtual {v1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->toLang:Ljava/lang/String;

    .line 298
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$7;->val$show:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
