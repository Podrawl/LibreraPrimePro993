.class Lorg/emdev/ui/tasks/BaseAsyncTask$1;
.super Ljava/lang/Object;
.source "BaseAsyncTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/emdev/ui/tasks/BaseAsyncTask;->onPreExecute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/emdev/ui/tasks/BaseAsyncTask;


# direct methods
.method constructor <init>(Lorg/emdev/ui/tasks/BaseAsyncTask;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lorg/emdev/ui/tasks/BaseAsyncTask$1;->this$0:Lorg/emdev/ui/tasks/BaseAsyncTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 34
    iget-object v0, p0, Lorg/emdev/ui/tasks/BaseAsyncTask$1;->this$0:Lorg/emdev/ui/tasks/BaseAsyncTask;

    invoke-virtual {v0}, Lorg/emdev/ui/tasks/BaseAsyncTask;->onBookCancel()V

    return-void
.end method
