.class public final synthetic Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Landroid/os/Handler;

.field public final synthetic f$1:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda36;->f$0:Landroid/os/Handler;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda36;->f$1:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda36;->f$0:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$$ExternalSyntheticLambda36;->f$1:Ljava/lang/Runnable;

    invoke-static {v0, v1, p1, p2}, Lcom/foobnix/ui2/fragment/PrefFragment2;->lambda$onCreateView$17(Landroid/os/Handler;Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
