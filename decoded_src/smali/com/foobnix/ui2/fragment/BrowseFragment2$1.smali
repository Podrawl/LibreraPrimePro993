.class Lcom/foobnix/ui2/fragment/BrowseFragment2$1;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 129
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result p1

    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FOLDER:I

    if-ne p1, v0, :cond_2

    .line 131
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 135
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 132
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetonPositiveAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 137
    :cond_2
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result p1

    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE:I

    const-string v1, "/"

    if-ne p1, v0, :cond_3

    .line 138
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetonPositiveAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 139
    :cond_3
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result p1

    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    if-ne p1, v0, :cond_4

    .line 140
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetonPositiveAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 142
    :cond_4
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result p1

    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_CREATE_FILE:I

    if-ne p1, v0, :cond_5

    .line 143
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetonPositiveAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method
