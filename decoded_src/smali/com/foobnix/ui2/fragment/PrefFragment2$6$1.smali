.class Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

.field final synthetic val$tab:Lcom/foobnix/pdf/info/wrapper/UITab;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$6;Lcom/foobnix/pdf/info/wrapper/UITab;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->val$tab:Lcom/foobnix/pdf/info/wrapper/UITab;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3

    .line 389
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$ask2:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 390
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$handler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$ask2:Ljava/lang/Runnable;

    const-wide/16 v1, 0x5dc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 392
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->val$tab:Lcom/foobnix/pdf/info/wrapper/UITab;

    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->PrefFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    if-ne p1, v0, :cond_0

    .line 393
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$6$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$6;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$6;->val$isshowPrefAsMenu:Landroid/widget/CheckBox;

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_0
    return-void
.end method
