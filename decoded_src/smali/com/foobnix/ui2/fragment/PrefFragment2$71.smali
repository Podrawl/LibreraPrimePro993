.class Lcom/foobnix/ui2/fragment/PrefFragment2$71;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2169
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$71;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2172
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 2173
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 2175
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$71;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextDayColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2176
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$71;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextDayColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 2178
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 2179
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 2181
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$71;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextNigthColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2182
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$71;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgettextNigthColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    return-void
.end method
