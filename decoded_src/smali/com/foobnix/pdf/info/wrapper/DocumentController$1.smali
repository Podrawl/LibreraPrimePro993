.class Lcom/foobnix/pdf/info/wrapper/DocumentController$1;
.super Ljava/lang/Object;
.source "DocumentController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$1;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$1;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveCurrentPageAsync()V

    return-void
.end method
