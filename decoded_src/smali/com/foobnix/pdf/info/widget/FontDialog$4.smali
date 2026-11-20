.class Lcom/foobnix/pdf/info/widget/FontDialog$4;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FontDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$apply:Ljava/lang/Runnable;

.field final synthetic val$boldFontSpinner:Landroid/widget/TextView;

.field final synthetic val$boldItalicFontSpinner:Landroid/widget/TextView;

.field final synthetic val$capitalFontSpinner:Landroid/widget/TextView;

.field final synthetic val$headersFontSpinner:Landroid/widget/TextView;

.field final synthetic val$italicFontSpinner:Landroid/widget/TextView;

.field final synthetic val$normalFontSpinner:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$normalFontSpinner:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$boldFontSpinner:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$italicFontSpinner:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$boldItalicFontSpinner:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$headersFontSpinner:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$capitalFontSpinner:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$apply:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 149
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$normalFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    .line 150
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$boldFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    .line 151
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$italicFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    .line 152
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$boldItalicFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    .line 153
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$headersFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    .line 154
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$capitalFontSpinner:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    .line 156
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$4;->val$apply:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
