.class Lorg/ebookdroid/core/PageTreeNode$2;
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

.field final synthetic val$bitmapBounds:Landroid/graphics/Rect;

.field final synthetic val$bitmaps:Lorg/ebookdroid/common/bitmaps/Bitmaps;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/common/bitmaps/Bitmaps;Landroid/graphics/Rect;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode$2;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    iput-object p2, p0, Lorg/ebookdroid/core/PageTreeNode$2;->val$bitmaps:Lorg/ebookdroid/common/bitmaps/Bitmaps;

    iput-object p3, p0, Lorg/ebookdroid/core/PageTreeNode$2;->val$bitmapBounds:Landroid/graphics/Rect;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 116
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$2;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode$2;->val$bitmaps:Lorg/ebookdroid/common/bitmaps/Bitmaps;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->setBitmap(Lorg/ebookdroid/common/bitmaps/Bitmaps;)V

    .line 117
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$2;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->stopDecodingThisNode(Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode$2;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    .line 120
    instance-of v1, v0, Lorg/ebookdroid/core/AbstractViewController;

    if-eqz v1, :cond_0

    .line 121
    check-cast v0, Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode$2;->this$0:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v2, p0, Lorg/ebookdroid/core/PageTreeNode$2;->val$bitmapBounds:Landroid/graphics/Rect;

    invoke-static {v0, v1, v2}, Lorg/ebookdroid/core/EventPool;->newEventChildLoaded(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/Rect;)Lorg/ebookdroid/core/EventChildLoaded;

    move-result-object v0

    .line 122
    invoke-virtual {v0}, Lorg/ebookdroid/core/EventChildLoaded;->process()Lorg/ebookdroid/core/ViewState;

    :cond_0
    return-void
.end method
