.class Lcom/foobnix/pdf/info/widget/ShareDialog$3;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog;->dirLongPress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$to:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 156
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$to:Ljava/lang/String;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9

    .line 159
    const-string p1, ">>"

    const-string v0, "Copy from to"

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p2, :cond_1

    .line 161
    :try_start_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 162
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 163
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$to:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 166
    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->the_file_already_exists_:I

    invoke-static {v4, v5, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v4

    .line 167
    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    return-void

    .line 171
    :cond_0
    iget-object v5, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$to:Ljava/lang/String;

    filled-new-array {v4, p1, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 173
    new-instance v5, Ljava/io/BufferedInputStream;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v4}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v5, v7}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 174
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 176
    invoke-static {v5, v4}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 178
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget v4, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr v4, v3

    sput v4, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 180
    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {v4, v5, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v4

    .line 181
    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    .line 182
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iput-object v1, v4, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 183
    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 185
    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 186
    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {v4, v5, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v4

    .line 187
    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    :cond_1
    :goto_0
    if-ne p2, v3, :cond_3

    .line 192
    :try_start_1
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 193
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 194
    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$to:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    iget-object v7, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$to:Ljava/lang/String;

    filled-new-array {v4, p1, v7}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 197
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 198
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->the_file_already_exists_:I

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 199
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 203
    :cond_2
    new-instance p1, Ljava/io/BufferedInputStream;

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v4}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 204
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 206
    invoke-static {p1, v0}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 208
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 209
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    .line 210
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 211
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v3

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 213
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 214
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 215
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iput-object v1, p1, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 216
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 218
    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 219
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 220
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_1
    const/4 p1, 0x2

    if-ne p2, p1, :cond_4

    .line 224
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iput-object v1, p1, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 225
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_4
    :goto_2
    return-void
.end method
