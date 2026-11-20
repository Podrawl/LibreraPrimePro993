.class Lcom/foobnix/pdf/info/view/Dialogs$43$1;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs$43;->populateView(Landroid/view/View;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Dialogs$43;I)V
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

    .line 1139
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iput p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 1144
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$checked:Ljava/util/Set;

    iget p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->val$position:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void

    .line 1146
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->this$0:Lcom/foobnix/pdf/info/view/Dialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Dialogs$43;->val$checked:Ljava/util/Set;

    iget p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$43$1;->val$position:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method
