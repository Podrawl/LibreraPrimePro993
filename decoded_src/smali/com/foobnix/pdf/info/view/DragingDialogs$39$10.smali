.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$10;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$imageScale:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomSeek;)V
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

    .line 4859
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$10;->val$imageScale:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 4861
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->enableImageScale:Z

    .line 4862
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$10;->val$imageScale:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setEnabled(Z)V

    return-void
.end method
