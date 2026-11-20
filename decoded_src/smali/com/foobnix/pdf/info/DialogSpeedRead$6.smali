.class Lcom/foobnix/pdf/info/DialogSpeedRead$6;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$textWord:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$textWord:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 141
    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v0

    .line 142
    iget-object v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v0, v1, :cond_e

    .line 147
    sget-object v5, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_9

    .line 153
    :cond_0
    iget-object v5, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v5

    new-instance v6, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;

    invoke-direct {v6, p0, v0}, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;-><init>(Lcom/foobnix/pdf/info/DialogSpeedRead$6;I)V

    invoke-virtual {v5, v6}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 163
    iget-object v5, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    add-int/lit8 v6, v0, -0x1

    invoke-virtual {v5, v6}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTextForPage(I)Ljava/lang/String;

    move-result-object v5

    .line 164
    const-string v6, "textForPage"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 165
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    const/4 v6, 0x3

    if-le v4, v6, :cond_2

    .line 169
    const-string v0, "3 Empty Page"

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_9

    .line 173
    :cond_2
    const-string v7, "\\s"

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 174
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 175
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x2

    if-eqz v8, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 177
    const-string v10, "-"

    invoke-virtual {v8, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    const/16 v12, 0xa

    if-lt v11, v12, :cond_4

    .line 178
    invoke-virtual {v8, v10}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 179
    array-length v11, v8

    if-lt v11, v9, :cond_3

    .line 180
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v11, v8, v3

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    aget-object v8, v8, v2

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 184
    :cond_4
    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 188
    :cond_5
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v5

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v7, v5}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    sput-object v5, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    .line 191
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfgetcurrentWord()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "currentWord"

    invoke-static {v7, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 192
    invoke-static {}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfgetcurrentWord()I

    move-result v5

    :goto_2
    sget-object v7, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    array-length v7, v7

    if-ge v5, v7, :cond_d

    .line 193
    sget-object v7, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v7

    if-nez v7, :cond_6

    goto/16 :goto_9

    .line 197
    :cond_6
    sget-object v7, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    aget-object v7, v7, v5

    .line 199
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->fastManyWords:I

    if-eqz v8, :cond_a

    :goto_3
    add-int/lit8 v8, v5, 0x1

    .line 201
    sget-object v10, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    array-length v10, v10

    if-ge v8, v10, :cond_a

    .line 203
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->lastWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 204
    const-string v11, "."

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-le v11, v6, :cond_7

    move v11, v2

    goto :goto_4

    :cond_7
    move v11, v3

    .line 205
    :goto_4
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    filled-new-array {v7, v10, v12}, [Ljava/lang/Object;

    move-result-object v10

    const-string v12, "isLastWorld"

    invoke-static {v12, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v11, :cond_8

    goto :goto_5

    .line 210
    :cond_8
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-object v12, Lcom/foobnix/pdf/info/DialogSpeedRead;->words:[Ljava/lang/String;

    aget-object v12, v12, v8

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 212
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v12

    if-lt v12, v6, :cond_9

    const-string v12, ""

    invoke-virtual {v10, v11, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->fastManyWords:I

    if-le v11, v12, :cond_9

    goto :goto_5

    :cond_9
    move v5, v8

    move-object v7, v10

    goto :goto_3

    .line 222
    :cond_a
    :goto_5
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 223
    invoke-static {v5}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfputcurrentWord(I)V

    .line 224
    iget-object v8, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v8

    new-instance v10, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;

    invoke-direct {v10, p0, v7}, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;-><init>(Lcom/foobnix/pdf/info/DialogSpeedRead$6;Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 234
    sget-object v8, Lcom/foobnix/pdf/info/DialogSpeedRead;->punctuations:[Ljava/lang/String;

    array-length v10, v8

    move v11, v3

    :goto_6
    if-ge v11, v10, :cond_c

    aget-object v12, v8, v11

    .line 235
    invoke-virtual {v7, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_b

    .line 237
    const-string v8, "RSPV-punctuation"

    new-array v10, v3, [Ljava/lang/Object;

    invoke-static {v8, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/16 v8, 0x64

    goto :goto_7

    :cond_b
    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    :cond_c
    move v8, v3

    .line 242
    :goto_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v10

    iget v10, v10, Lcom/foobnix/model/AppState;->fastReadSpeed:I

    int-to-float v10, v10

    const/high16 v11, 0x42700000    # 60.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x447a0000    # 1000.0f

    div-float/2addr v11, v10

    float-to-int v10, v11

    add-int/2addr v10, v8

    .line 245
    :try_start_0
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    mul-int/2addr v8, v8

    .line 246
    div-int/2addr v8, v9

    add-int/2addr v10, v8

    .line 247
    const-string v8, "RSPV-Sleep"

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v7, v11}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    int-to-long v7, v10

    .line 248
    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    :catch_0
    move-exception v7

    .line 250
    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {v7, v8}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    .line 253
    :cond_d
    invoke-static {v3}, Lcom/foobnix/pdf/info/DialogSpeedRead;->-$$Nest$sfputcurrentWord(I)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_e
    :goto_9
    return-void
.end method
