.class public Lcom/foobnix/pdf/info/model/BookCSS;
.super Ljava/lang/Object;
.source "BookCSS.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/model/BookCSS$FontPack;
    }
.end annotation


# static fields
.field public static final ARIAL:Ljava/lang/String; = "Arial"

.field public static final CHARIS_SIL:Ljava/lang/String; = "Charis SIL"

.field public static final COURIER:Ljava/lang/String; = "Courier"

.field public static final DEFAULT_FONT:Ljava/lang/String; = "Charis SIL"

.field public static final LIBRERA_CLOUD_DROPBOX:Ljava/lang/String; = "Librera.Cloud-Dropbox"

.field public static final LIBRERA_CLOUD_GOOGLEDRIVE:Ljava/lang/String; = "Librera.Cloud-GoogleDrive"

.field public static final LIBRERA_CLOUD_ONEDRIVE:Ljava/lang/String; = "Librera.Cloud-OneDrive"

.field public static final LINKCOLOR_DAYS:Ljava/lang/String; = "#001BA5, #9F0600,#0066cc"

.field public static final LINKCOLOR_NIGHTS:Ljava/lang/String; = "#7494B2, #B99D83,#0066cc"

.field public static final LINK_COLOR_UNIVERSAL:Ljava/lang/String; = "#0066cc"

.field public static STYLES_DOC_AND_USER:I = 0x0

.field public static STYLES_ONLY_DOC:I = 0x1

.field public static STYLES_ONLY_USER:I = 0x2

.field private static final TAG:Ljava/lang/Object;

.field public static final TEXT_ALIGN_CENTER:I = 0x3

.field public static final TEXT_ALIGN_JUSTIFY:I = 0x0

.field public static final TEXT_ALIGN_LEFT:I = 0x1

.field public static final TEXT_ALIGN_RIGHT:I = 0x2

.field public static final TIMES_NEW_ROMAN:Ljava/lang/String; = "Times New Roman"

.field public static fontExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static instance:Lcom/foobnix/pdf/info/model/BookCSS;


# instance fields
.field public appFontScale:F

.field public backupPath:Ljava/lang/String;

.field public boldFont:Ljava/lang/String;

.field public boldItalicFont:Ljava/lang/String;

.field public cachePath:Ljava/lang/String;

.field public capitalFont:Ljava/lang/String;

.field public capitalLetterColor:Ljava/lang/String;

.field public capitalLetterSize:I

.field public customCSS2:Ljava/lang/String;

.field public dictPath:Ljava/lang/String;

.field public dirLastPath:Ljava/lang/String;

.field public displayFontName:Ljava/lang/String;

.field public documentStyle:I

.field public downlodsPath:Ljava/lang/String;

.field public emptyLine:I

.field public fontFolder:Ljava/lang/String;

.field public volatile fontSizeSp:I

.field public fontWeight:I

.field public hashCode:I
    .annotation runtime Lcom/foobnix/android/utils/Objects$IgnoreHashCode;
    .end annotation
.end field

.field public headersFont:Ljava/lang/String;

.field public imageScale:F

.field public isAutoHypens:Z

.field public isCapitalLetter:Z

.field public isSyncAnimation:Z

.field public isSyncPullToRefresh:Z

.field public isSyncWifiOnly:Z

.field public italicFont:Ljava/lang/String;

.field private lastBookPathCache:Ljava/lang/String;

.field public lineHeight12:I

.field public linkColorDay:Ljava/lang/String;

.field public linkColorDays:Ljava/lang/String;
    .annotation runtime Lcom/foobnix/android/utils/Objects$IgnoreHashCode;
    .end annotation
.end field

.field public linkColorNight:Ljava/lang/String;

.field public linkColorNigths:Ljava/lang/String;
    .annotation runtime Lcom/foobnix/android/utils/Objects$IgnoreHashCode;
    .end annotation
.end field

.field public marginBottom:I

.field public marginLeft:I

.field public marginRight:I

.field public marginTop:I

.field public mp3BookPathJson:Ljava/lang/String;

.field public normalFont:Ljava/lang/String;

.field public paragraphHeight:I

.field public pathSAF:Ljava/lang/String;

.field public searchPathsJson:Ljava/lang/String;

.field public syncDropboxPath:Ljava/lang/String;

.field public syncGdrivePath:Ljava/lang/String;

.field public syncOneDrivePath:Ljava/lang/String;

.field public textAlign:I

.field public textIndent:I

.field private trackPathCache:Ljava/lang/String;

.field public ttsSpeakPath:Ljava/lang/String;

.field public userStyleCss:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 61
    const-string v0, "BookCSS"

    sput-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->TAG:Ljava/lang/Object;

    const/4 v0, 0x2

    .line 65
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, ".ttf"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, ".otf"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontExts:Ljava/util/List;

    .line 66
    new-instance v0, Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/model/BookCSS;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Cache"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->cachePath:Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/TTS"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    .line 74
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Backup"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->backupPath:Ljava/lang/String;

    .line 76
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Librera.Cloud-Dropbox"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    .line 77
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Librera.Cloud-GoogleDrive"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->syncGdrivePath:Ljava/lang/String;

    .line 78
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera/Librera.Cloud-OneDrive"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->syncOneDrivePath:Ljava/lang/String;

    .line 81
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isXLargeScreen()Z

    move-result v0

    const/16 v1, 0x14

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    iput v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 82
    iput v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->appFontScale:F

    .line 85
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->pathSAF:Ljava/lang/String;

    const/4 v2, 0x1

    .line 87
    iput-boolean v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncPullToRefresh:Z

    .line 88
    iput-boolean v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isSyncAnimation:Z

    .line 89
    sget v2, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_DOC_AND_USER:I

    iput v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    const/4 v2, 0x0

    .line 111
    iput-boolean v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isCapitalLetter:Z

    .line 112
    iput v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterSize:I

    .line 113
    const-string v1, "#ff0000"

    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterColor:Ljava/lang/String;

    const/high16 v1, 0x40000000    # 2.0f

    .line 114
    iput v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->imageScale:F

    .line 116
    iput v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->hashCode:I

    .line 119
    const-string v1, "#001BA5, #9F0600,#0066cc"

    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDays:Ljava/lang/String;

    .line 121
    const-string v1, "#7494B2, #B99D83,#0066cc"

    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    .line 123
    sget-object v1, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_1_11:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "app-Librera.css"

    goto :goto_1

    :cond_1
    const-string v1, "app-Librera-Tables.css"

    :goto_1
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->userStyleCss:Ljava/lang/String;

    .line 124
    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lastBookPathCache:Ljava/lang/String;

    return-void
.end method

.method public static filterFontName(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 128
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 131
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 132
    const-string v2, "-"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :cond_1
    const-string v2, "_"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 135
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :cond_2
    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 137
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3
    :goto_0
    return-object p0
.end method

.method public static filtered(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 246
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 250
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 251
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 252
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 253
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0

    .line 247
    :cond_3
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static get()Lcom/foobnix/pdf/info/model/BookCSS;
    .locals 1

    .line 144
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    return-object v0
.end method

.method private getAllFontsFiltered(Ljava/lang/String;)Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Lcom/foobnix/pdf/info/model/BookCSS$FontPack;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 422
    invoke-direct {p0, p1, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;Z)Ljava/util/Collection;

    move-result-object p1

    return-object p1
.end method

.method private getAllFontsFiltered(Ljava/lang/String;Z)Ljava/util/Collection;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/Collection<",
            "Lcom/foobnix/pdf/info/model/BookCSS$FontPack;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 426
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 427
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 428
    new-instance v3, Lcom/foobnix/pdf/info/model/BookCSS$2;

    move/from16 v4, p2

    invoke-direct {v3, v0, v4}, Lcom/foobnix/pdf/info/model/BookCSS$2;-><init>(Lcom/foobnix/pdf/info/model/BookCSS;Z)V

    invoke-virtual {v2, v3}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 455
    array-length v3, v2

    const/4 v4, 0x1

    if-lt v3, v4, :cond_5

    .line 456
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 458
    array-length v4, v2

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_4

    aget-object v7, v2, v6

    .line 460
    invoke-static {v7}, Lcom/foobnix/pdf/info/model/BookCSS;->filterFontName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 462
    new-instance v9, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    invoke-direct {v9, v8, v1}, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    invoke-interface {v3, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_3

    .line 465
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v9, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    .line 466
    array-length v7, v2

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v7, :cond_2

    aget-object v12, v2, v10

    .line 469
    const-string v13, ".ttf"

    const-string v14, ""

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    const-string v5, ".otf"

    invoke-virtual {v15, v5, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v2

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v15, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 470
    invoke-virtual {v8, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 472
    invoke-virtual {v2, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 473
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "regular"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "normal"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "light"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "medium"

    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string v5, "me"

    invoke-virtual {v2, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 474
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v9, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    goto :goto_2

    :cond_1
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v2, v16

    goto/16 :goto_1

    :cond_2
    move-object/from16 v16, v2

    .line 481
    :goto_2
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    move-object/from16 v16, v2

    :goto_3
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v2, v16

    goto/16 :goto_0

    .line 485
    :cond_4
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$3;

    invoke-direct {v1, v0}, Lcom/foobnix/pdf/info/model/BookCSS$3;-><init>(Lcom/foobnix/pdf/info/model/BookCSS;)V

    invoke-static {v3, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v3

    .line 495
    :cond_5
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v1
.end method

.method private getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 500
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 501
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 502
    new-instance v2, Lcom/foobnix/pdf/info/model/BookCSS$4;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/model/BookCSS$4;-><init>(Lcom/foobnix/pdf/info/model/BookCSS;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 515
    array-length v2, v1

    const/4 v3, 0x1

    if-lt v2, v3, :cond_1

    .line 516
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 518
    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v1, v4

    .line 519
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 522
    :cond_0
    new-instance p1, Lcom/foobnix/pdf/info/model/BookCSS$5;

    invoke-direct {p1, p0}, Lcom/foobnix/pdf/info/model/BookCSS$5;-><init>(Lcom/foobnix/pdf/info/model/BookCSS;)V

    invoke-static {v2, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p1

    .line 533
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 535
    :cond_1
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p1
.end method

.method public static getTypeFaceForFont(Ljava/lang/String;)Landroid/graphics/Typeface;
    .locals 1

    .line 148
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0

    .line 153
    :cond_0
    :try_start_0
    const-string v0, "Arial"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 154
    sget-object p0, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    return-object p0

    .line 155
    :cond_1
    const-string v0, "Courier"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 156
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    return-object p0

    .line 157
    :cond_2
    const-string v0, "Times New Roman"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 158
    sget-object p0, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    return-object p0

    .line 160
    :cond_3
    invoke-static {p0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 164
    :catch_0
    sget-object p0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p0
.end method


# virtual methods
.method public allFonts(Ljava/lang/String;)V
    .locals 0

    .line 315
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    return-void
.end method

.method public detectLang(Ljava/lang/String;)V
    .locals 2

    .line 764
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDefaultHyphenLanguage:Z

    if-eqz v0, :cond_0

    .line 765
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->defaultHyphenLanguageCode:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 766
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "set defaultHyphenLanguageCode"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 770
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 772
    invoke-static {p1, v0}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    .line 774
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getLang()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 775
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "detectLang"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 777
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 778
    invoke-static {p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 780
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object p1, p1, Lcom/foobnix/model/AppBook;->ln:Ljava/lang/String;

    iput-object p1, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public em(I)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 553
    const-string p1, "0px"

    return-object p1

    :cond_0
    int-to-float p1, p1

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p1, v0

    .line 556
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "em"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getAllFonts()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 378
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 379
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 380
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 382
    :cond_0
    const-string v1, "Times New Roman"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    const-string v1, "Arial"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 384
    const-string v1, "Courier"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    const-string v1, "Charis SIL"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 387
    iget-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 388
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 389
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "Fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 390
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/fonts"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getAllFontsPacks()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/BookCSS$FontPack;",
            ">;"
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 398
    iget-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 399
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 400
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const-string v3, "Fonts"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 401
    new-instance v1, Ljava/io/File;

    const-string v2, "/system/fonts"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;Z)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 403
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/model/BookCSS$1;-><init>(Lcom/foobnix/pdf/info/model/BookCSS;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 410
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    const-string v2, "Courier"

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 411
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    const-string v3, "Arial"

    invoke-direct {v1, v3}, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 412
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    const-string v3, "Times New Roman"

    invoke-direct {v1, v3}, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 413
    new-instance v1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    const-string v3, "Charis SIL"

    invoke-direct {v1, v3}, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 414
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 415
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/List;->addAll(ILjava/util/Collection;)Z

    :cond_0
    return-object v0
.end method

.method public getHeaderFontFamily(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 759
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "myHeader"

    :cond_0
    return-object p1
.end method

.method public getTextAlignConst(I)Ljava/lang/String;
    .locals 1

    if-nez p1, :cond_0

    .line 561
    const-string p1, "justify"

    return-object p1

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 564
    const-string p1, "left"

    return-object p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 567
    const-string p1, "right"

    return-object p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    .line 570
    const-string p1, "center"

    return-object p1

    .line 572
    :cond_3
    const-string p1, "initial"

    return-object p1
.end method

.method public important(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 580
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    sget v1, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_ONLY_USER:I

    if-ne v0, v1, :cond_0

    .line 581
    const-string v0, ";"

    const-string v1, " !important;"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public isTextFormat()Z
    .locals 1

    .line 194
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public isUrlFont(Ljava/lang/String;)Z
    .locals 3

    .line 539
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 542
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 543
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontExts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 544
    invoke-virtual {p1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method public load1(Landroid/content/Context;)V
    .locals 4

    .line 261
    const-string v0, "searchPaths-all"

    if-nez p1, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/model/BookCSS;->resetToDefault(Landroid/content/Context;)V

    .line 266
    sget-object v1, Lcom/foobnix/model/AppProfile;->syncCSS:Ljava/io/File;

    sget-object v2, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/IO;->readObj(Ljava/io/File;Ljava/lang/Object;)V

    .line 269
    :try_start_0
    sget-object v1, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/model/BookCSS;->filtered(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    .line 270
    sget-object v2, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-static {v1}, Lcom/foobnix/android/utils/JsonDB;->set(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    const/4 v2, 0x1

    .line 272
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    iget-object v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    filled-new-array {v2, v3, v1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 274
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 275
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getAllExternalStorages(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 277
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 278
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_1
    sget-object v1, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-static {p1}, Lcom/foobnix/android/utils/JsonDB;->set(Ljava/util/List;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    const/4 p1, 0x2

    .line 282
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v1, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    filled-new-array {p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 285
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/model/BookCSS$$ExternalSyntheticBackport0;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/JsonDB;->set(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    const/4 v0, 0x0

    .line 286
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public mp3BookPath(Ljava/lang/String;)V
    .locals 3

    .line 169
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathJson:Ljava/lang/String;

    if-nez v0, :cond_0

    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    goto :goto_0

    :cond_0
    new-instance v0, Lorg/librera/LinkedJSONObject;

    iget-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathJson:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 170
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 172
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "mp3BookPath-set"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 173
    invoke-virtual {v0}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathJson:Ljava/lang/String;

    .line 175
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->trackPathCache:Ljava/lang/String;

    .line 176
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lastBookPathCache:Ljava/lang/String;

    return-void
.end method

.method public mp3BookPathGet()Ljava/lang/String;
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lastBookPathCache:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->trackPathCache:Ljava/lang/String;

    return-object v0

    .line 183
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathJson:Ljava/lang/String;

    if-nez v0, :cond_1

    new-instance v0, Lorg/librera/LinkedJSONObject;

    invoke-direct {v0}, Lorg/librera/LinkedJSONObject;-><init>()V

    goto :goto_0

    :cond_1
    new-instance v0, Lorg/librera/LinkedJSONObject;

    iget-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathJson:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/librera/LinkedJSONObject;-><init>(Ljava/lang/String;)V

    .line 184
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/librera/LinkedJSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 185
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "mp3BookPath-get"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 186
    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->trackPathCache:Ljava/lang/String;

    .line 187
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lastBookPathCache:Ljava/lang/String;

    return-object v0
.end method

.method public position(Ljava/lang/String;)I
    .locals 1

    .line 306
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFonts()Ljava/util/List;

    move-result-object v0

    .line 307
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public resetAll(Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)V
    .locals 7

    .line 319
    iget-object v0, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    iget-object v1, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->fontFolder:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "resetAll"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 321
    iget-object v0, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    .line 323
    const-string v1, "Charis SIL"

    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    .line 324
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    .line 325
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    .line 326
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    .line 327
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    .line 328
    iput-object v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 330
    const-string v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 331
    iget-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    .line 332
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    .line 333
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    .line 334
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    .line 335
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    .line 336
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    return-void

    .line 340
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 342
    const-string v2, "Times New Roman"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 343
    const-string v2, "Arial"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 344
    const-string v2, "Courier"

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 347
    iget-object v1, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->fontFolder:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFromFolder(Ljava/lang/String;)Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 349
    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    const-string v1, ".ttf"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v3, ".otf"

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 351
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 352
    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v3, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 354
    invoke-virtual {v5, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 356
    :cond_2
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "regular"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "normal"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "light"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "medium"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_a

    const-string v6, "me"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto/16 :goto_4

    .line 360
    :cond_3
    const-string v6, "bolditalic"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "boldoblique"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "boldit"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "boit"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "bold it"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    const-string v6, "bold italic"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_3

    .line 363
    :cond_4
    const-string v6, "bold"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "bo"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "bd"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    const-string v6, "bolt"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_2

    .line 366
    :cond_5
    const-string v6, "italic"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "it"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7

    const-string v6, "oblique"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_1

    .line 369
    :cond_6
    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    goto/16 :goto_0

    .line 367
    :cond_7
    :goto_1
    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    goto/16 :goto_0

    .line 364
    :cond_8
    :goto_2
    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    goto/16 :goto_0

    .line 361
    :cond_9
    :goto_3
    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    goto/16 :goto_0

    .line 357
    :cond_a
    :goto_4
    const-string v6, "regularitalic"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 358
    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    iput-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    goto/16 :goto_0

    .line 373
    :cond_b
    iget-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "resetAll 2"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public resetToDefault(Landroid/content/Context;)V
    .locals 3

    const/4 p1, 0x0

    .line 201
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    const/16 p1, 0x9

    .line 203
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginTop:I

    const/4 p1, 0x6

    .line 204
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginBottom:I

    const/16 p1, 0xa

    .line 206
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginRight:I

    .line 207
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginLeft:I

    const/4 v0, 0x1

    .line 209
    iput v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->emptyLine:I

    const/16 v1, 0xe

    .line 211
    iput v1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    .line 212
    iput v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->paragraphHeight:I

    .line 213
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->textIndent:I

    const/16 p1, 0x190

    .line 214
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontWeight:I

    .line 216
    sget-object p1, Lcom/foobnix/model/AppProfile;->syncFontFolder:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    .line 217
    new-instance p1, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    const-string v2, "Librera"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    .line 218
    const-string p1, "Charis SIL"

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    .line 219
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    .line 220
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    .line 221
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    .line 222
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    .line 223
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    .line 224
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    .line 226
    sget p1, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_DOC_AND_USER:I

    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    .line 227
    iput-boolean v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    .line 228
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 230
    const-string p1, "#0066cc"

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDay:Ljava/lang/String;

    .line 231
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNight:Ljava/lang/String;

    .line 233
    const-string p1, "#001BA5, #9F0600,#0066cc"

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDays:Ljava/lang/String;

    .line 234
    const-string p1, "#7494B2, #B99D83,#0066cc"

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    .line 236
    const-string p1, "code,pre,pre>* {white-space:pre-wrap; font-size:0.8em;}\n"

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->customCSS2:Ljava/lang/String;

    .line 241
    const-string p1, "resetToDefault"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "BookCSS"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public save(Landroid/content/Context;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 296
    :cond_0
    sget-object p1, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/Objects;->hashCode(Ljava/lang/Object;Z)I

    move-result p1

    .line 297
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    iget v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->hashCode:I

    if-eq p1, v0, :cond_1

    .line 298
    const-string v0, "SAVE BookCSS"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Objects-save"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 299
    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->hashCode:I

    .line 300
    sget-object p1, Lcom/foobnix/model/AppProfile;->syncCSS:Ljava/io/File;

    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->instance:Lcom/foobnix/pdf/info/model/BookCSS;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/IO;->writeObj(Ljava/io/File;Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public toCssString()Ljava/lang/String;
    .locals 1

    .line 576
    const-string v0, ""

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->toCssString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toCssString(Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    const/16 p1, 0xa

    .line 589
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    .line 591
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 593
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->userStyleCss:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 594
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 596
    :try_start_0
    const-string v0, "app-Librera.css"

    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readStringFromAsset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 597
    const-string v1, "BookCSS-from asset"

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 598
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 600
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 603
    :cond_0
    invoke-static {v0}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 604
    const-string v3, "BookCSS-from file"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 605
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 608
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    .line 609
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextColor()I

    move-result v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v1

    .line 611
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "documentStyle"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "{}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 612
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "isAutoHypens1"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v5, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    const-string v3, "@page {"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 616
    iget v3, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginTop:I

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "margin-top:%s !important;"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 617
    iget v3, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginRight:I

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "margin-right:%s !important;"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 618
    iget v3, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginBottom:I

    add-int/lit8 v3, v3, -0x1

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "margin-bottom:%s !important;"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 619
    iget v3, p0, Lcom/foobnix/pdf/info/model/BookCSS;->marginLeft:I

    mul-int/lit8 v3, v3, 0x2

    invoke-virtual {p0, v3}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "margin-left:%s !important;"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 620
    const-string/jumbo v3, "}"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    iget v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->emptyLine:I

    invoke-virtual {p0, v4}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "empty-line {padding:%s;}"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 625
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "t {color:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDay:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v5, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNight:Ljava/lang/String;

    :goto_1
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " !important;}"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 627
    const-string v4, "svg {margin:0 !important;padding:0 !important;}"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 632
    iget v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    sget v6, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_DOC_AND_USER:I

    const-string v7, "#000000"

    const-string v8, "#FFFFFF"

    const-string v9, "color:%s;"

    if-eq v4, v6, :cond_2

    sget v6, Lcom/foobnix/pdf/info/model/BookCSS;->STYLES_ONLY_USER:I

    if-ne v4, v6, :cond_f

    .line 634
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "a {color:"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorDay:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object v6, p0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNight:Ljava/lang/String;

    :goto_2
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    iget v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->paragraphHeight:I

    if-lez v4, :cond_4

    .line 638
    const-string v4, "div, p {"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 639
    iget v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->paragraphHeight:I

    mul-int/lit8 v4, v4, 0x2

    invoke-virtual {p0, v4}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "margin:%s 0;"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 640
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 644
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    const-string v5, "color:%s !important;"

    const-string v6, "background-color:%s !important;"

    if-nez v4, :cond_5

    .line 645
    const-string v4, "h1, h2, h3, h4, h5, h6, hr{"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 646
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v6, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 648
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 652
    :cond_5
    const-string v4, "body, div, p, span{"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    const-string v4, "font-size:medium !important;"

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v4, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 655
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v2, :cond_7

    .line 656
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 657
    const-string v2, "background-color:%s;"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 659
    :cond_6
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 660
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 665
    :cond_7
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v6, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 666
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    :cond_8
    :goto_3
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "line-height:%s !important;"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 670
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->textIndent:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "text-indent:%s !important;"

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 671
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->textAlign:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->getTextAlignConst(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v4, "text-align:%s;"

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 673
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 674
    const-string v0, "font-family:\'my\';"

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 676
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "font-family:\'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\';"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 679
    :goto_4
    const-string/jumbo v0, "}sub, sup{"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->lineHeight12:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 683
    const-string/jumbo v0, "}div {margin-right:0 !important;margin-left:0 !important;padding-left:0 !important;padding-right:0 !important;}"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "@font-face {font-family:\'my\'; src:url(\'"

    if-eqz v0, :cond_a

    .line 695
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->normalFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\'); font-weight:normal; font-style:normal;}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    :cond_a
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\'); font-weight:bold; font-style:normal;}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 700
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "b {font-family:\'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\';font-weight:bold;}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 703
    :goto_5
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 704
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\'); font-weight:normal; font-style:italic;}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    .line 706
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "i {font-family:\'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->italicFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "\'; font-style:italic;}"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 709
    :goto_6
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 710
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->boldItalicFont:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'); font-weight:bold; font-style:italic;}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 713
    :cond_d
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 714
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "@font-face {font-family:\'myHeader\'; src:url(\'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\');}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 715
    const-string v0, "h1,h2,h3,h4,h5,h6 {font-weight:normal; font-family:\'myHeader\';}"

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 716
    const-string v0, "title,title>p,title>p>strong {font-weight:normal; font-family:\'myHeader\';}"

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 717
    const-string v0, "subtitle {font-weight:normal; font-family:\'myHeader\';}"

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 720
    :cond_e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "h1,h2,h3,h4,h5,h6 {font-weight:bold; font-family:\'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\';}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 721
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "title,title>p,title>p>strong {font-weight:bold; font-family:\'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 722
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "subtitle, subtitle>p {font-weight:bold; font-family:\'"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/foobnix/pdf/info/model/BookCSS;->headersFont:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->important(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 725
    :goto_7
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->customCSS2:Ljava/lang/String;

    const-string v2, "\n"

    const-string v4, ""

    invoke-virtual {v0, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 729
    :cond_f
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->isCapitalLetter:Z

    if-eqz v0, :cond_14

    .line 730
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 731
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "@font-face {font-family:myCapital; src:url(\'"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\') ; font-weight:normal; font-style:normal;}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 733
    :cond_10
    const-string v0, "letter{"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 734
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->isUrlFont(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 735
    const-string v0, "font-family:myCapital !important;"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_8

    .line 737
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "font-family:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalFont:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " !important;"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 740
    :goto_8
    iget v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterSize:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->em(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "font-size:%s;"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 742
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterColor:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v0, :cond_12

    .line 743
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 744
    :cond_12
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterColor:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_13

    .line 745
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 747
    :cond_13
    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS;->capitalLetterColor:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 750
    :goto_9
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 753
    :cond_14
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 754
    const-string v0, "BookCSS"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p1
.end method
