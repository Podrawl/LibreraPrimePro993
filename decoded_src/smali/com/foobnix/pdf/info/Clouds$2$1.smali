.class Lcom/foobnix/pdf/info/Clouds$2$1;
.super Ljava/lang/Object;
.source "Clouds.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/Clouds$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/Clouds$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/Clouds$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 529
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds$2$1;->this$1:Lcom/foobnix/pdf/info/Clouds$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$2$1;->this$1:Lcom/foobnix/pdf/info/Clouds$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds$2;->val$success:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 534
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$2$1;->this$1:Lcom/foobnix/pdf/info/Clouds$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds$2;->val$success:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
