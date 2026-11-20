.class Lorg/ebookdroid/core/DecodeServiceBase$4$2;
.super Lorg/ebookdroid/core/DecodeServiceBase$Task;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/DecodeServiceBase$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$page2:Lorg/ebookdroid/core/codec/CodecPage;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase$4;ILorg/ebookdroid/core/codec/CodecPage;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 247
    iput-object p3, p0, Lorg/ebookdroid/core/DecodeServiceBase$4$2;->val$page2:Lorg/ebookdroid/core/codec/CodecPage;

    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$4;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$Task;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;I)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 251
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$4$2;->val$page2:Lorg/ebookdroid/core/codec/CodecPage;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    return-void
.end method
