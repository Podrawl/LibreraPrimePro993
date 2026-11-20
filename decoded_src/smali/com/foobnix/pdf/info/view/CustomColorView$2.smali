.class Lcom/foobnix/pdf/info/view/CustomColorView$2;
.super Ljava/lang/Object;
.source "CustomColorView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

.field final synthetic val$color:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomColorView;I)V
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

    .line 92
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    iput p2, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->val$color:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 96
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->val$color:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 97
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/CustomColorView;->stringResponse:Lcom/foobnix/StringResponse;

    iget v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$2;->val$color:I

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/StringResponse;->onResultRecive(Ljava/lang/String;)Z

    return-void
.end method
