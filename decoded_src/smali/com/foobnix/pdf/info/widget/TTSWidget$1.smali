.class Lcom/foobnix/pdf/info/widget/TTSWidget$1;
.super Ljava/lang/Object;
.source "TTSWidget.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/TTSWidget;->onUpdateAsync(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

.field final synthetic val$appWidgetIds:[I

.field final synthetic val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/TTSWidget;Landroid/content/Context;[ILandroid/appwidget/AppWidgetManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 77
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$appWidgetIds:[I

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 82
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

    iget-object v1, v0, Lcom/foobnix/pdf/info/widget/TTSWidget;->textUpdate:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/widget/TTSWidget;->textUpdate:Ljava/lang/String;

    .line 84
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/TTSWidget;->bookPath:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;-><init>(Lcom/foobnix/pdf/info/widget/TTSWidget$1;)V

    invoke-virtual {v0, v1}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    :cond_0
    return-void
.end method
