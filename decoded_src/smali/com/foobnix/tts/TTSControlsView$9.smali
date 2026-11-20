.class Lcom/foobnix/tts/TTSControlsView$9;
.super Ljava/lang/Object;
.source "TTSControlsView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSControlsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSControlsView;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSControlsView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView$9;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 261
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 262
    invoke-static {}, Lcom/foobnix/tts/TTSTracks;->getAllMp3InFolder()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 263
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/tts/TTSControlsView$9$1;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/tts/TTSControlsView$9$1;-><init>(Lcom/foobnix/tts/TTSControlsView$9;Ljava/io/File;)V

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 277
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
