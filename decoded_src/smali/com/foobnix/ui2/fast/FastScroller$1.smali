.class Lcom/foobnix/ui2/fast/FastScroller$1;
.super Ljava/lang/Object;
.source "FastScroller.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fast/FastScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fast/FastScroller;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fast/FastScroller;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$1;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/foobnix/ui2/fast/FastScroller$1;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {v0}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$mhideScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)V

    return-void
.end method
