.class Lcom/foobnix/work/SearchAllBooksWorker$1;
.super Ljava/lang/Object;
.source "SearchAllBooksWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/work/SearchAllBooksWorker;->doWorkInner()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/work/SearchAllBooksWorker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 84
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    return-void
.end method
