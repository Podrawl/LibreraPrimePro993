.class Lcom/foobnix/ui2/adapter/DefaultListeners$1$2;
.super Ljava/lang/Object;
.source "DefaultListeners.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners$1;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/adapter/DefaultListeners$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 0

    .line 181
    invoke-static {}, Lcom/foobnix/model/Tags2;->updateTagsDB()V

    return-void
.end method
