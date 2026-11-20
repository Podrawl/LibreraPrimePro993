.class public Lcom/foobnix/model/AppProfile;
.super Ljava/lang/Object;
.source "AppProfile.java"


# static fields
.field public static final APP_BOOKMARKS_JSON:Ljava/lang/String; = "app-Bookmarks.json"

.field public static final APP_CSS_JSON:Ljava/lang/String; = "app-CSS.json"

.field public static final APP_EXCLUDE_JSON:Ljava/lang/String; = "app-Exclude.json"

.field public static final APP_FAVORITE_JSON:Ljava/lang/String; = "app-Favorite.json"

.field public static final APP_PROFILE_SP:Ljava/lang/String; = "AppProfile"

.field public static final APP_PROGRESS_JSON:Ljava/lang/String; = "app-Progress.json"

.field public static final APP_RECENT_JSON:Ljava/lang/String; = "app-Recent.json"

.field public static final APP_STATE_JSON:Ljava/lang/String; = "app-State.json"

.field public static final APP_TAGS_JSON:Ljava/lang/String; = "app-Tags.json"

.field public static final APP_TAGS_JSON2:Ljava/lang/String; = "app-Tags2.json"

.field public static final APP_TEXT_REPLACEMENT:Ljava/lang/String; = "app-TextReplacement.json"

.field public static final APP_WEB_DICT:Ljava/lang/String; = "app-WebDict.json"

.field public static final APP_WEB_SEARCH:Ljava/lang/String; = "app-WebSearch.json"

.field public static final DEVICE_MODEL:Ljava/lang/String;

.field public static final DEVICE_PREFIX:Ljava/lang/String; = "device."

.field public static DOWNLOADS_DIR:Ljava/io/File; = null

.field public static FONT_LOCAL_ZIP:Ljava/io/File; = null

.field public static final PROFILE_PREFIX:Ljava/lang/String; = "profile."

.field public static SYNC_FOLDER_BOOKS:Ljava/io/File; = null

.field public static SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File; = null

.field public static SYNC_FOLDER_DICT:Ljava/io/File; = null

.field public static SYNC_FOLDER_PROFILE:Ljava/io/File; = null

.field public static SYNC_FOLDER_ROOT:Ljava/io/File; = null

.field public static final SYNC_FOLDER_ROOT_KEY:Ljava/lang/String; = "syncFolderRoot"

.field public static bookCount:J

.field public static profile:Ljava/lang/String;

.field public static syncBookmarks:Ljava/io/File;

.field public static syncCSS:Ljava/io/File;

.field public static syncExclude:Ljava/io/File;

.field public static syncFavorite:Ljava/io/File;

.field public static syncFontFolder:Ljava/io/File;

.field public static syncPlaylist:Ljava/io/File;

.field public static syncProgress:Ljava/io/File;

.field public static syncRecent:Ljava/io/File;

.field public static syncState:Ljava/io/File;

.field public static syncTags:Ljava/io/File;

.field public static syncTags2:Ljava/io/File;

.field public static syncTestFolder:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 48
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 49
    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    sput-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "device."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, " "

    const-string v3, "_"

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/model/AppProfile;->DEVICE_MODEL:Ljava/lang/String;

    .line 90
    const-string v0, ""

    sput-object v0, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 4

    .line 392
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 393
    sget v1, Lcom/foobnix/pdf/info/R$string;->profile:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 395
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 396
    sget v2, Lcom/foobnix/pdf/info/R$string;->name:I

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setHint(I)V

    .line 398
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 400
    sget v2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v3, Lcom/foobnix/model/AppProfile$7;

    invoke-direct {v3, v1}, Lcom/foobnix/model/AppProfile$7;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 407
    sget v2, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v3, Lcom/foobnix/model/AppProfile$8;

    invoke-direct {v3, v1}, Lcom/foobnix/model/AppProfile$8;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 414
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 415
    new-instance v2, Lcom/foobnix/model/AppProfile$9;

    invoke-direct {v2}, Lcom/foobnix/model/AppProfile$9;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 420
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const/4 v2, -0x1

    .line 422
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/foobnix/model/AppProfile$10;

    invoke-direct {v3, v1, p0, v0, p1}, Lcom/foobnix/model/AppProfile$10;-><init>(Landroid/widget/EditText;Landroid/app/Activity;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V

    .line 423
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static ceateProfiles(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    .line 254
    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 255
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "profile."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v2, Lcom/foobnix/model/AppProfile;->DEVICE_MODEL:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 256
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 258
    new-instance p1, Ljava/io/File;

    const-string v1, "app-State.json"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 259
    new-instance v1, Ljava/io/File;

    const-string v2, "app-CSS.json"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 261
    new-instance v0, Lcom/foobnix/model/AppState;

    invoke-direct {v0}, Lcom/foobnix/model/AppState;-><init>()V

    .line 262
    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppState;->defaults(Landroid/content/Context;)V

    .line 263
    invoke-static {p1, v0}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    .line 264
    new-instance p1, Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/model/BookCSS;-><init>()V

    .line 265
    invoke-virtual {p1, p0}, Lcom/foobnix/pdf/info/model/BookCSS;->resetToDefault(Landroid/content/Context;)V

    .line 266
    invoke-static {v1, p1}, Lcom/foobnix/android/utils/IO;->writeObjAsync(Ljava/io/File;Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 267
    new-array p0, p0, [Ljava/lang/Object;

    const-string p1, "Profile Created"

    invoke-static {p1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static clear()V
    .locals 2

    .line 458
    const-string v0, ""

    sput-object v0, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    .line 459
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isLoaded:Z

    return-void
.end method

.method public static deleteProfiles(Landroid/app/Activity;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 272
    new-instance v0, Lcom/foobnix/model/AppProfile$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/foobnix/model/AppProfile$1;-><init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/String;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    .line 287
    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppProfile$1;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method public static getAllFiles(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 168
    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_PROFILE:Ljava/io/File;

    if-nez v1, :cond_0

    goto :goto_1

    .line 172
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 176
    :cond_1
    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    .line 177
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "device."

    .line 178
    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 179
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 181
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    const-string v4, "getAllFiles"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method public static getAllProfiles()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 237
    sget-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 239
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 241
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 242
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 243
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 244
    const-string v6, "profile."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 245
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    .line 246
    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 245
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 249
    :cond_2
    sget-object v0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method public static getCurrent()Ljava/lang/String;
    .locals 1

    .line 227
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    return-object v0
.end method

.method public static getProfileColorDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 202
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bg_circular:I

    .line 203
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 204
    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object p0
.end method

.method public static getProfileColorDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 5

    .line 191
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->bg_circular:I

    .line 192
    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    check-cast p0, Landroid/graphics/drawable/GradientDrawable;

    .line 193
    new-instance v0, Lcom/foobnix/model/AppState;

    invoke-direct {v0}, Lcom/foobnix/model/AppState;-><init>()V

    .line 194
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "profile."

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Lcom/foobnix/model/AppProfile;->DEVICE_MODEL:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "/app-State.json"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 196
    invoke-static {v1, v0}, Lcom/foobnix/android/utils/IO;->readObj(Ljava/io/File;Ljava/lang/Object;)V

    .line 197
    iget p1, v0, Lcom/foobnix/model/AppState;->tintColor:I

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object p0
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 7

    const-string v0, "profile."

    const-string v1, "db-"

    const-class v2, Lcom/foobnix/model/AppProfile;

    monitor-enter v2

    if-nez p0, :cond_0

    .line 97
    :try_start_0
    const-string p0, "AppProfile init null"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    monitor-exit v2

    return-void

    .line 106
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    .line 107
    invoke-virtual {v3, p0}, Lcom/foobnix/model/AppSP;->init(Landroid/content/Context;)V

    .line 109
    sget-object v3, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 110
    const-string p0, "AppProfile skip"

    sget-object v0, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 111
    monitor-exit v2

    return-void

    .line 113
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    .line 114
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/foobnix/model/AppSP;->getRootPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "-"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v3, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 115
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 116
    invoke-virtual {v3, p0, v1}, Lcom/foobnix/ui2/AppDB;->open(Landroid/content/Context;Ljava/lang/String;)V

    .line 118
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 119
    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB;->getCount()J

    move-result-wide v3

    sput-wide v3, Lcom/foobnix/model/AppProfile;->bookCount:J

    .line 120
    const-string v5, "AppProfile init bookCount"

    sget-object v6, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v6, v3, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 122
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    invoke-virtual {v3, p0}, Lcom/foobnix/model/AppSP;->getRootPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    .line 123
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    const-string v4, "Books"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    .line 124
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    const-string v4, "dict"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DICT:Ljava/io/File;

    .line 125
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    const-string v4, "fonts.zip.pack"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    .line 126
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    const-string v4, "Fonts"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->syncFontFolder:Ljava/io/File;

    .line 127
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    const-string v4, "Test"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->syncTestFolder:Ljava/io/File;

    .line 129
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_PROFILE:Ljava/io/File;

    .line 130
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_PROFILE:Ljava/io/File;

    sget-object v3, Lcom/foobnix/model/AppProfile;->DEVICE_MODEL:Ljava/lang/String;

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    .line 131
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 133
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Favorite.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncFavorite:Ljava/io/File;

    .line 134
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Exclude.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncExclude:Ljava/io/File;

    .line 135
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Tags.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncTags:Ljava/io/File;

    .line 136
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Tags2.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncTags2:Ljava/io/File;

    .line 138
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "playlists"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncPlaylist:Ljava/io/File;

    .line 139
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Bookmarks.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncBookmarks:Ljava/io/File;

    .line 140
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Progress.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncProgress:Ljava/io/File;

    .line 141
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-Recent.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncRecent:Ljava/io/File;

    .line 143
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-State.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncState:Ljava/io/File;

    .line 144
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    const-string v3, "app-CSS.json"

    invoke-direct {v0, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/foobnix/model/AppProfile;->syncCSS:Ljava/io/File;

    .line 146
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    .line 147
    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppState;->loadInit(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 149
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    .line 150
    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppState;->load(Landroid/content/Context;)V

    .line 153
    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->init()V

    .line 154
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    .line 155
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/model/BookCSS;->load1(Landroid/content/Context;)V

    .line 157
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    .line 158
    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->load(Landroid/content/Context;)V

    .line 159
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->loadCache(Landroid/content/Context;)V

    .line 160
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->init(Landroid/content/Context;)V

    .line 161
    invoke-static {p0}, Lcom/foobnix/pdf/info/FontExtractor;->extractFonts(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 163
    monitor-exit v2

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static declared-synchronized save(Landroid/content/Context;)V
    .locals 2

    const-class v0, Lcom/foobnix/model/AppProfile;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 210
    monitor-exit v0

    return-void

    .line 213
    :cond_0
    :try_start_0
    sget-object v1, Lcom/foobnix/model/AppProfile;->profile:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 214
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->saveCache(Landroid/content/Context;)V

    .line 215
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    .line 216
    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->save(Landroid/content/Context;)V

    .line 217
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    .line 218
    invoke-virtual {v1, p0}, Lcom/foobnix/model/AppState;->save(Landroid/content/Context;)V

    .line 219
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    .line 220
    invoke-virtual {v1, p0}, Lcom/foobnix/pdf/info/model/BookCSS;->save(Landroid/content/Context;)V

    .line 221
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p0

    .line 222
    invoke-virtual {p0}, Lcom/foobnix/model/AppSP;->save()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static saveCurrent(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 231
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    .line 232
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method

.method public static showDialog(Landroid/app/Activity;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 293
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_tags:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 297
    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 299
    sget v2, Lcom/foobnix/pdf/info/R$id;->listView1:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 300
    sget v3, Lcom/foobnix/pdf/info/R$id;->addTag:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 301
    sget v4, Lcom/foobnix/pdf/info/R$string;->new_profile:I

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 303
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getAllProfiles()Ljava/util/List;

    move-result-object v8

    .line 305
    new-instance v5, Lcom/foobnix/model/AppProfile$2;

    sget v7, Lcom/foobnix/pdf/info/R$layout;->tag_item_text:I

    move-object v9, p0

    move-object v10, v8

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/foobnix/model/AppProfile$2;-><init>(Landroid/content/Context;ILjava/util/List;Landroid/app/Activity;Ljava/util/List;)V

    .line 346
    new-instance p0, Lcom/foobnix/model/AppProfile$3;

    invoke-direct {p0, v6, v8, v5}, Lcom/foobnix/model/AppProfile$3;-><init>(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    invoke-virtual {v2, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 363
    new-instance p0, Lcom/foobnix/model/AppProfile$4;

    invoke-direct {p0, p1, v8}, Lcom/foobnix/model/AppProfile$4;-><init>(Lcom/foobnix/android/utils/ResultResponse;Ljava/util/List;)V

    invoke-virtual {v2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 369
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 371
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance p1, Lcom/foobnix/model/AppProfile$5;

    invoke-direct {p1}, Lcom/foobnix/model/AppProfile$5;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 378
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 379
    new-instance p1, Lcom/foobnix/model/AppProfile$6;

    invoke-direct {p1, v6}, Lcom/foobnix/model/AppProfile$6;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 387
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
