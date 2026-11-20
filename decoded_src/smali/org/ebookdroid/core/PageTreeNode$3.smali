.class Lorg/ebookdroid/core/PageTreeNode$3;
.super Ljava/lang/Object;
.source "PageTreeNode.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/core/PageTreeNode;->decodeComplete(Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/PageTreeNode;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 133
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode$3;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 137
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$3;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->stopDecodingThisNode(Ljava/lang/String;)V

    return-void
.end method
