.class Lcom/foobnix/pdf/info/view/Dialogs$37;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

    .line 995
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$37;->val$isEnableBC:Landroid/widget/CheckBox;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$37;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 999
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->bolderTextOnImage:Z

    if-eqz p2, :cond_0

    .line 1001
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$37;->val$isEnableBC:Landroid/widget/CheckBox;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1003
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$37;->val$actionWrapper:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
