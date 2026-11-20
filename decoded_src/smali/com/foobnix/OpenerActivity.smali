.class public Lcom/foobnix/OpenerActivity;
.super Landroid/app/Activity;
.source "OpenerActivity.java"


# static fields
.field public static TAG:Ljava/lang/String; = "OpenerActivity"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static findFileInDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 36
    const-string v0, "_data"

    .line 0
    const-string v1, "File Path: "

    const/4 v2, 0x0

    .line 36
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    .line 37
    const-string p0, "external"

    invoke-static {p0}, Landroid/provider/MediaStore$Files;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const/4 p0, 0x1

    .line 39
    new-array v5, p0, [Ljava/lang/String;

    aput-object v0, v5, v2

    .line 43
    const-string v6, "_id = ? AND _display_name = ?"

    const/4 v7, 0x2

    .line 46
    new-array v7, v7, [Ljava/lang/String;

    aput-object p2, v7, v2

    aput-object p1, v7, p0

    const/4 v8, 0x0

    .line 48
    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_2

    .line 49
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 50
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 51
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 52
    sget-object p2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v0, "FileFinder"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_0

    .line 55
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_0
    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_1

    .line 48
    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p1

    :cond_2
    if-eqz p0, :cond_3

    .line 55
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 57
    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private getDataPath()Ljava/lang/String;
    .locals 2

    .line 246
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 249
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 253
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v1

    :cond_2
    return-object v0
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 241
    invoke-static {p1}, Lcom/foobnix/ui2/MyContextWrapper;->wrap(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getCursorValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 232
    :try_start_0
    invoke-static {p0, p1}, Lcom/foobnix/android/utils/Cursors;->getValue(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 234
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 13

    .line 65
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_0

    .line 66
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsWhite:I

    invoke-virtual {p0, v0}, Lcom/foobnix/OpenerActivity;->setTheme(I)V

    goto :goto_0

    .line 68
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsBlack:I

    invoke-virtual {p0, v0}, Lcom/foobnix/OpenerActivity;->setTheme(I)V

    .line 71
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 80
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 81
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 82
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->finish()V

    return-void

    .line 85
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_2

    .line 88
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 89
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 92
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    if-nez p1, :cond_3

    .line 97
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 98
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->finish()V

    return-void

    .line 103
    :cond_3
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 104
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v2, " Uri"

    filled-new-array {v2, p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 105
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v2, " dataPath"

    invoke-direct {p0}, Lcom/foobnix/OpenerActivity;->getDataPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 106
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, " Scheme"

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 107
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, " Mime"

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 109
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/model/AppSP;->getTempDownloadBooks(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 110
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 112
    new-instance v2, Ljava/io/File;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 114
    const-string v4, "file"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 115
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v4, "Find file in file"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 116
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 119
    :cond_4
    const-string v4, "_display_name"

    invoke-virtual {p0, v4}, Lcom/foobnix/OpenerActivity;->getCursorValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 120
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v6

    .line 121
    const-string v4, "_size"

    invoke-virtual {p0, v4}, Lcom/foobnix/OpenerActivity;->getCursorValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 122
    invoke-direct {p0}, Lcom/foobnix/OpenerActivity;->getDataPath()Ljava/lang/String;

    move-result-object v4

    .line 124
    sget-object v11, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v7, "name"

    const-string v9, "size"

    const-string v5, "id"

    filled-new-array/range {v5 .. v10}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v11, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 126
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    const-string v7, "File:"

    if-nez v5, :cond_5

    .line 127
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v9, "Find file in getLastPathSegment"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v6, :cond_5

    .line 129
    invoke-static {v6}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "file://"

    invoke-virtual {v2, v5, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 130
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v9, "utfID"

    filled-new-array {v9, v2}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 131
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 132
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v2, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move-object v2, v5

    .line 137
    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_6

    .line 138
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v5, "Find file in getDataPath"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 139
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 142
    :cond_6
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    const/4 v9, 0x1

    const-string v11, "/"

    if-nez v5, :cond_8

    .line 143
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v12, "Find file in getDataPath /indexOf 1"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v5, v12}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 144
    invoke-virtual {v4, v11, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-lez v5, :cond_7

    .line 146
    new-instance v2, Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 148
    :cond_7
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    filled-new-array {v7, v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v5, v12}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 150
    :cond_8
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_a

    .line 151
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v12, "Find file in getDataPath /indexOf 2"

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v5, v12}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 152
    invoke-virtual {v4, v11, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-lez v5, :cond_9

    .line 154
    new-instance v2, Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 156
    :cond_9
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 159
    :cond_a
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_c

    .line 160
    sget-object v5, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v9, "Find file in Telegram"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 161
    const-string v5, "/media/Android/data/org.telegram.messenger/files/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    .line 162
    new-instance v2, Ljava/io/File;

    sget-object v4, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "Telegram/"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 164
    :cond_b
    sget-object v4, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 167
    :cond_c
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-nez v4, :cond_e

    if-eqz v6, :cond_e

    .line 168
    sget-object v4, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v5, "Find file in all Downloads by name and id"

    filled-new-array {v5, v8, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 169
    const-string v4, "\\D"

    invoke-virtual {v6, v4, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 170
    sget-object v4, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v5, "documentID"

    filled-new-array {v5, v3}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 171
    invoke-static {p0, v8, v3}, Lcom/foobnix/OpenerActivity;->findFileInDownloads(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    .line 173
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v4, "findFileInDownloads"

    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 174
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 176
    :cond_d
    sget-object v3, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v7, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 189
    :cond_e
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_11

    .line 190
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v3, "Find file in [Librera/Downloads]"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 191
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 192
    sget-object v2, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v3, "Find file in [Downloads]"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 193
    invoke-static {v8}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    .line 194
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->getExtByMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 195
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "extByMimeType"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 196
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 198
    :cond_f
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->fixFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 199
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-static {v10}, Lcom/foobnix/android/utils/MyMath;->longValueOfNoException(Ljava/lang/String;)J

    move-result-wide v8

    cmp-long v0, v4, v8

    if-eqz v0, :cond_10

    .line 203
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 204
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v2, "Delete old file"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 206
    :cond_10
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v7, v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move-object v2, v3

    .line 209
    :cond_11
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_12

    .line 210
    sget-object v0, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v3, "Create file in [Librera/Downloads]"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 212
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 213
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 214
    invoke-static {p1, v0}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 216
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 218
    :goto_2
    sget-object p1, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v7, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 221
    :cond_12
    invoke-virtual {v2}, Ljava/io/File;->canRead()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_13

    goto :goto_3

    .line 226
    :cond_13
    sget-object p1, Lcom/foobnix/OpenerActivity;->TAG:Ljava/lang/String;

    const-string v0, "Open file"

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 227
    new-instance p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void

    .line 222
    :cond_14
    :goto_3
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 223
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->finish()V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 270
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 271
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->finish()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 265
    invoke-static {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/Android6;->onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[I)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 276
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 277
    invoke-virtual {p0}, Lcom/foobnix/OpenerActivity;->finish()V

    return-void
.end method
