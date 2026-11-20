.class Lcom/foobnix/pdf/info/view/CustomColorView$1$1;
.super Ljava/lang/Object;
.source "CustomColorView.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/CustomColorView$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/CustomColorView$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomColorView$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/CustomColorView$1$1;->this$1:Lcom/foobnix/pdf/info/view/CustomColorView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$1$1;->this$1:Lcom/foobnix/pdf/info/view/CustomColorView$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/CustomColorView$1;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 61
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/CustomColorView$1$1;->this$1:Lcom/foobnix/pdf/info/view/CustomColorView$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/CustomColorView$1;->this$0:Lcom/foobnix/pdf/info/view/CustomColorView;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/CustomColorView;->stringResponse:Lcom/foobnix/StringResponse;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/foobnix/StringResponse;->onResultRecive(Ljava/lang/String;)Z

    return-void
.end method
