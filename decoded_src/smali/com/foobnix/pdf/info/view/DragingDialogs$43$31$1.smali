.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;

.field final synthetic val$child:Landroid/widget/LinearLayout;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$split:[Ljava/lang/String;

.field final synthetic val$t1Img:Landroid/widget/TextView;

.field final synthetic val$t2BG:Landroid/widget/TextView;

.field final synthetic val$t3Text:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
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

    .line 5856
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t1Img:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t3Text:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t2BG:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$name:Ljava/lang/String;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$split:[Ljava/lang/String;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$child:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 5858
    new-instance v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t1Img:Landroid/widget/TextView;

    .line 5859
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t3Text:Landroid/widget/TextView;

    .line 5860
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t2BG:Landroid/widget/TextView;

    .line 5861
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;->val$t2BG:Landroid/widget/TextView;

    .line 5862
    invoke-virtual {p1}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ligtherColor(I)I

    move-result v5

    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;

    invoke-direct {v8, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;)V

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V

    return-void
.end method
