.class Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;
.super Ljava/lang/Object;
.source "HypenPanelHelper.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$titleLang:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 71
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$titleLang:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 77
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$code:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 78
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$code:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->lastBookLang:Ljava/lang/String;

    .line 79
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;->val$hypenLang:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$titleLang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;->val$hypenLang:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 81
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 83
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->val$code:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setLang(Ljava/lang/String;)V

    .line 84
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 86
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1$1;->this$0:Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/HypenPanelHelper$1;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    const/4 p1, 0x0

    return p1
.end method
