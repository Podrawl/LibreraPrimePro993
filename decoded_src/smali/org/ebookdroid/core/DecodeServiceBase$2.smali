.class Lorg/ebookdroid/core/DecodeServiceBase$2;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase;->saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;

.field final synthetic val$path:Ljava/lang/String;

.field final synthetic val$response:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;ILjava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iput-object p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->val$path:Ljava/lang/String;

    iput-object p4, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->val$response:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 116
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "saveAnnotations Begin"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 117
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->hasAnnotationChanges()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 118
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-static {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->val$path:Ljava/lang/String;

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->saveAnnotations(Ljava/lang/String;)V

    goto :goto_0

    .line 120
    :cond_0
    const-string v1, "NO Annotations for save!!!"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 122
    :goto_0
    const-string v1, "saveAnnotations DONE"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 123
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$2;->val$response:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
