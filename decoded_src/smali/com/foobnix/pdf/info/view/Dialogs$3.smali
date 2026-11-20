.class Lcom/foobnix/pdf/info/view/Dialogs$3;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Lcom/foobnix/pdf/info/view/RunnableBoolean;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->replaceTTSDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 238
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$3;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()Z
    .locals 10

    .line 243
    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 246
    :goto_0
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/Dialogs$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v4}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildCount()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 247
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/Dialogs$3;->val$root:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v4, v2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 248
    instance-of v5, v4, Landroid/widget/LinearLayout;

    if-eqz v5, :cond_2

    .line 249
    check-cast v4, Landroid/widget/LinearLayout;

    .line 250
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getOrientation()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    goto :goto_3

    .line 253
    :cond_0
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 254
    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    .line 255
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 258
    const-string v8, "TTS-add"

    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 262
    :try_start_0
    const-string v8, "*"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v8, :cond_1

    .line 264
    :try_start_1
    invoke-virtual {v7, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 265
    invoke-virtual {v0, v7, v4}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    .line 267
    :catch_0
    :try_start_2
    const-string v8, "TTS-incorrect value"

    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 269
    :try_start_3
    invoke-virtual {v5}, Landroid/widget/EditText;->requestFocus()Z

    .line 270
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/Dialogs$3;->val$activity:Landroid/app/Activity;

    sget v4, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {v3, v4, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception v3

    goto :goto_1

    .line 272
    :cond_1
    :try_start_4
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 273
    invoke-virtual {v0, v7, v4}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_3

    :catch_2
    move-exception v4

    move v6, v3

    move-object v3, v4

    .line 276
    :goto_1
    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_2
    move v3, v6

    :cond_2
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    if-nez v3, :cond_4

    .line 283
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    .line 284
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->lineTTSReplacements3:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTS-save"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_4
    return v3
.end method
