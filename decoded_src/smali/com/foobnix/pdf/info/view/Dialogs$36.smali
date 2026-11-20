.class Lcom/foobnix/pdf/info/view/Dialogs$36;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->getBCView(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$actionWrapper:Ljava/lang/Runnable;

.field final synthetic val$isEnableBC:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/widget/CheckBox;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 981
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$36;->val$isEnableBC:Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$36;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 1

    .line 985
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->brigtnessImage:I

    .line 986
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$36;->val$isEnableBC:Landroid/widget/CheckBox;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 987
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$36;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    return p1
.end method
