.class Lcom/foobnix/ui2/fragment/PrefFragment2$79$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$79;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$79;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$79;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2391
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$79$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$79;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2394
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 2395
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 2396
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 2397
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$79$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$79;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$79;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->notifyFragment()V

    return-void
.end method
