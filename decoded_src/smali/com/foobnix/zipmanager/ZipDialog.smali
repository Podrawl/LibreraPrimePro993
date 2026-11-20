.class public Lcom/foobnix/zipmanager/ZipDialog;
.super Ljava/lang/Object;
.source "ZipDialog.java"


# static fields
.field static create:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static extractAsyncProccess(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Ljava/lang/Runnable;Z)V
    .locals 6

    .line 141
    new-instance v0, Lcom/foobnix/zipmanager/ZipDialog$5;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v5, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/zipmanager/ZipDialog$5;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;ZLjava/lang/Runnable;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    .line 171
    invoke-virtual {v0, p0}, Lcom/foobnix/zipmanager/ZipDialog$5;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method public static extractFile(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Z)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    .line 177
    :try_start_0
    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_RECENT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 179
    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_RECENT:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 180
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-object v0

    .line 184
    :cond_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 185
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/foobnix/ext/CacheZipUtils;->CACHE_RECENT:Ljava/io/File;

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    return-object v1

    .line 192
    :cond_1
    new-instance p0, Lcom/foobnix/sys/ZipArchiveInputStream;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/foobnix/sys/ZipArchiveInputStream;-><init>(Ljava/lang/String;)V

    .line 196
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 197
    invoke-virtual {p2}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object p2

    .line 198
    const-string v2, "extractFile"

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 199
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz p3, :cond_3

    goto :goto_1

    .line 204
    :cond_3
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 205
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 206
    const-string v3, "Copy-image"

    const-string v4, ">>"

    filled-new-array {p2, v4, v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 207
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {p0, p2}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 208
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    goto :goto_0

    .line 201
    :cond_4
    :goto_1
    const-string p2, "File extract"

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 202
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {p0, p2}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 203
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    goto :goto_0

    .line 214
    :cond_5
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V

    .line 215
    invoke-virtual {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 218
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getDialogContent(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 8

    .line 89
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 91
    new-instance v1, Lcom/foobnix/zipmanager/ZipDialog$3;

    sget v2, Lcom/foobnix/pdf/info/R$layout;->zip_item:I

    invoke-direct {v1, p0, v2, v0}, Lcom/foobnix/zipmanager/ZipDialog$3;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 102
    new-instance v2, Landroid/widget/ListView;

    invoke-direct {v2, p0}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 106
    :try_start_0
    new-instance v4, Lcom/foobnix/sys/ZipArchiveInputStream;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/foobnix/sys/ZipArchiveInputStream;-><init>(Ljava/lang/String;)V

    .line 110
    :cond_0
    :goto_0
    invoke-virtual {v4}, Lcom/foobnix/sys/ZipArchiveInputStream;->getNextEntry()Lcom/foobnix/sys/ArchiveEntry;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 111
    invoke-virtual {v5}, Lcom/foobnix/sys/ArchiveEntry;->getName()Ljava/lang/String;

    move-result-object v6

    .line 112
    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 113
    invoke-virtual {v5}, Lcom/foobnix/sys/ArchiveEntry;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_0

    .line 114
    invoke-static {v6}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 115
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 119
    :cond_1
    invoke-virtual {v4}, Lcom/foobnix/sys/ZipArchiveInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 122
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 124
    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 126
    new-instance v3, Lcom/foobnix/zipmanager/ZipDialog$4;

    invoke-direct {v3, v0, p0, p1, p2}, Lcom/foobnix/zipmanager/ZipDialog$4;-><init>(Ljava/util/List;Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 135
    invoke-virtual {v1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    return-object v2
.end method

.method public static show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V
    .locals 3

    .line 38
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 42
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->isSingleAndSupportEntry(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object v0

    .line 43
    iget-object v1, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 44
    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, p2, v1}, Lcom/foobnix/zipmanager/ZipDialog;->extractAsyncProccess(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Ljava/lang/Runnable;Z)V

    return-void

    .line 48
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 49
    sget v1, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v2, Lcom/foobnix/zipmanager/ZipDialog$1;

    invoke-direct {v2, p2}, Lcom/foobnix/zipmanager/ZipDialog$1;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 60
    :try_start_0
    new-instance v1, Lcom/foobnix/zipmanager/ZipDialog$2;

    invoke-direct {v1, p2}, Lcom/foobnix/zipmanager/ZipDialog$2;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p0, p1, v1}, Lcom/foobnix/zipmanager/ZipDialog;->getDialogContent(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 74
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 77
    :goto_0
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_2

    :goto_1
    return-void

    .line 81
    :cond_2
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    sput-object p0, Lcom/foobnix/zipmanager/ZipDialog;->create:Landroid/app/AlertDialog;

    .line 82
    sget p1, Lcom/foobnix/pdf/info/R$string;->archive_files:I

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 84
    sget-object p0, Lcom/foobnix/zipmanager/ZipDialog;->create:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
