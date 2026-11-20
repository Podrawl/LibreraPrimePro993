.class Lcom/foobnix/pdf/info/widget/ColorsDialog$18;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

.field final synthetic val$colorBgDef:I

.field final synthetic val$colorFgDef:I

.field final synthetic val$colorTextDef:I

.field final synthetic val$isDayMode:Z

.field final synthetic val$soligBG:Z


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;ZIIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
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
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 484
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$isDayMode:Z

    iput p3, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorTextDef:I

    iput p4, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorBgDef:I

    iput p5, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorFgDef:I

    iput-boolean p6, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$soligBG:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 488
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$isDayMode:Z

    if-eqz p1, :cond_0

    .line 489
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/16 v0, 0xc8

    iput v0, p1, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    .line 490
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string v0, "bg/bg1.jpg"

    iput-object v0, p1, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    .line 491
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    goto :goto_0

    .line 493
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/16 v0, 0xa0

    iput v0, p1, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    .line 494
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const-string v0, "bg/bg2.jpg"

    iput-object v0, p1, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    .line 495
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 497
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorTextDef:I

    iget v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorBgDef:I

    iget v2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->val$colorFgDef:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateAll(III)V

    .line 498
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$18$1;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$18;)V

    const-wide/16 v1, 0x19

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
