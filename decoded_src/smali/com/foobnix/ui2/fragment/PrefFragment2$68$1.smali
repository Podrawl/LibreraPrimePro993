.class Lcom/foobnix/ui2/fragment/PrefFragment2$68$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$68;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$68;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$68;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2099
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$68$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$68;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2102
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$68$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$68;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$68;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetselectedDictionaly(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v0

    .line 2103
    invoke-static {}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getSelectedDictionaryUnderline()Landroid/text/Spanned;

    move-result-object v1

    .line 2102
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
