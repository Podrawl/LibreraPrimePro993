.class Lcom/foobnix/ui2/fragment/PrefFragment2$70$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$70;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$70;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$70;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2148
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$70$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$70;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChooseColor(III)V
    .locals 1

    .line 2153
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$70$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$70;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$70;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextNigthColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2154
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$70$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$70;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$70;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextNigthColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2156
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 2157
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p2, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 2158
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p3, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    return-void
.end method
