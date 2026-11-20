.class Lcom/foobnix/ui2/fragment/PrefFragment2$69$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$69;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$69;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$69;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2118
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$69$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$69;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChooseColor(III)V
    .locals 1

    .line 2123
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$69$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$69;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$69;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextDayColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2124
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$69$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$69;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$69;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextDayColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2126
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 2127
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p2, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 2128
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p3, p1, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 2131
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 2132
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    return-void
.end method
