.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Lcom/foobnix/pdf/info/view/MyProgressBar;)V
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

    .line 1291
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$3;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    .line 1293
    sput-boolean p1, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    .line 1294
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$3;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    return-void
.end method
