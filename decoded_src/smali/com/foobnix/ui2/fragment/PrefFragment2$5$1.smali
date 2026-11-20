.class Lcom/foobnix/ui2/fragment/PrefFragment2$5$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$5;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 349
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 352
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$5$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$5;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetinflate(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/view/View;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$id;->tabsApply:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    return-void
.end method
