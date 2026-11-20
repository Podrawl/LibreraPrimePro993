.class Lcom/foobnix/ui2/fragment/OpdsFragment2$1$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$1;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 173
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$1;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void
.end method
