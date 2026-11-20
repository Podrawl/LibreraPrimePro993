.class Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;
.super Ljava/lang/Object;
.source "DialogTranslateFromTo.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isAddDict:Z

.field final synthetic val$langCodes:Ljava/util/List;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$runnable:Ljava/lang/Runnable;

.field final synthetic val$show:Landroid/app/AlertDialog;

.field final synthetic val$spinnerFrom:Landroid/widget/Spinner;

.field final synthetic val$spinnerTo:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(ZLjava/util/List;Ljava/util/List;Landroid/widget/Spinner;Landroid/widget/Spinner;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 269
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$isAddDict:Z

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$list:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$langCodes:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$spinnerFrom:Landroid/widget/Spinner;

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$spinnerTo:Landroid/widget/Spinner;

    iput-object p6, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$show:Landroid/app/AlertDialog;

    iput-object p7, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 273
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$isAddDict:Z

    if-eqz p1, :cond_0

    .line 274
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$list:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/DictsHelper$DictItem;

    iget p2, p2, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->hash:I

    iput p2, p1, Lcom/foobnix/model/AppState;->rememberDictHash2:I

    goto :goto_0

    .line 276
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$list:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/DictsHelper$DictItem;

    iget p2, p2, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->hash:I

    iput p2, p1, Lcom/foobnix/model/AppState;->rememberDict1Hash:I

    .line 277
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$list:Ljava/util/List;

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/DictsHelper$DictItem;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/model/AppState;->rememberDict1:Ljava/lang/String;

    .line 281
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$langCodes:Ljava/util/List;

    iget-object p3, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$spinnerFrom:Landroid/widget/Spinner;

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/model/AppState;->fromLang:Ljava/lang/String;

    .line 282
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$langCodes:Ljava/util/List;

    iget-object p3, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$spinnerTo:Landroid/widget/Spinner;

    invoke-virtual {p3}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p3

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/model/AppState;->toLang:Ljava/lang/String;

    .line 284
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$show:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 287
    :catch_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$6;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
