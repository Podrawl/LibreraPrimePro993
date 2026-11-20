.class Lcom/foobnix/pdf/info/view/DragingDialogs$7$12;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$7;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$updateCrop:Lcom/foobnix/android/utils/IntegerResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/android/utils/IntegerResponse;)V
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

    .line 618
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$12;->val$updateCrop:Lcom/foobnix/android/utils/IntegerResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 620
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$12;->val$updateCrop:Lcom/foobnix/android/utils/IntegerResponse;

    const/16 v0, 0xf

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    return-void
.end method
