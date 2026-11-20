.class Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$31;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

.field final synthetic val$nameFull:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2996
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->val$nameFull:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2999
    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;

    invoke-direct {p1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 3043
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->execute([Ljava/lang/Object;)V

    return-void
.end method
