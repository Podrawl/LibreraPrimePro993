.class public abstract Lcom/foobnix/pdf/search/activity/HorizontalModeController;
.super Lcom/foobnix/pdf/info/wrapper/DocumentController;
.source "HorizontalModeController.java"


# instance fields
.field bookPath:Ljava/lang/String;

.field codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

.field currentPage:I

.field imageHeight:I

.field imageWidth:I

.field private volatile isClosed:Z

.field private isTextFormat:Z

.field private matrixSP:Landroid/content/SharedPreferences;

.field private pagesCount:I

.field private searchTask:Lcom/foobnix/pdf/CopyAsyncTask;


# direct methods
.method public static synthetic $r8$lambda$rVsmFYg-TysaQXjW8JA0NF69wXs(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->lambda$getOutline$0(Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetisClosed(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isClosed:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmatrixSP(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->matrixSP:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputisClosed(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isClosed:Z

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 5

    .line 74
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;-><init>(Landroid/app/Activity;)V

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    .line 67
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isClosed:Z

    .line 76
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Landroid/content/Intent;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    .line 77
    invoke-virtual {p0, v1, p2, p3}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->udpateImageSize(ZII)V

    .line 79
    const-string p2, "matrix"

    invoke-virtual {p1, p2, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->matrixSP:Landroid/content/SharedPreferences;

    .line 81
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    .line 82
    invoke-virtual {p2}, Lcom/foobnix/pdf/search/activity/PageImageState;->cleanSelectedWords()V

    .line 83
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/search/activity/PageImageState;->pagesText:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/util/SparseArray;->clear()V

    .line 85
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput-boolean v0, p2, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 87
    iget-boolean p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    const/4 p3, 0x1

    if-eqz p2, :cond_0

    .line 88
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput-boolean v0, p2, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 89
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput-boolean v0, p2, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput-boolean p3, p2, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 93
    :cond_0
    invoke-static {p1}, Lcom/foobnix/android/utils/Apps;->getBookPathFromActivity(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 94
    new-instance p2, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-direct {p2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->setCurrentBook(Ljava/io/File;)V

    .line 96
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-static {p2}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 99
    iget-boolean v1, p2, Lcom/foobnix/model/AppBook;->rtl:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "AppBook.rtl"

    filled-new-array {v2, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isRTL"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 100
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p2, Lcom/foobnix/model/AppBook;->rtl:Z

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isRTL:Z

    .line 101
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p2, Lcom/foobnix/model/AppBook;->sp:Z

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 102
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p2, Lcom/foobnix/model/AppBook;->cp:Z

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 103
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p2, Lcom/foobnix/model/AppBook;->dp:Z

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 104
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p2, Lcom/foobnix/model/AppBook;->dc:Z

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    .line 105
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->lockBooksByDefault:Z

    invoke-virtual {p2, v2, v3}, Lcom/foobnix/model/AppBook;->getLock(ZZ)Z

    move-result v2

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 106
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iget v2, p2, Lcom/foobnix/model/AppBook;->d:I

    iput v2, v1, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    .line 108
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCropPDF:Z

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    if-nez v1, :cond_1

    .line 109
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iput-boolean p3, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 113
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->alwaysTwoPages:Z

    if-eqz v1, :cond_2

    .line 114
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iput-boolean p3, v1, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 115
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iput-boolean v0, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 116
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iput-boolean v0, v1, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iput-boolean v0, v1, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 120
    :cond_2
    invoke-static {p1}, Lcom/foobnix/ui2/FileMetaCore;->checkOrCreateMetaInfo(Landroid/app/Activity;)V

    .line 121
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 122
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/model/BookCSS;->detectLang(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "password"

    .line 125
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 126
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 128
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat:Z

    if-eqz v2, :cond_3

    .line 129
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    .line 132
    :cond_3
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    iget v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    iget v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageHeight:I

    invoke-static {v2, v1, v3, v4}, Lcom/foobnix/sys/ImageExtractor;->getNewCodecContext(Ljava/lang/String;Ljava/lang/String;II)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v1, :cond_4

    .line 134
    iget v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    iget v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageHeight:I

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-interface {v1, v2, v3, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount(III)I

    move-result v1

    iput v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    goto :goto_0

    .line 136
    :cond_4
    iput v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    .line 139
    :goto_0
    iget v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    if-lez v1, :cond_c

    .line 145
    :try_start_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 146
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 148
    iget v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/dao2/FileMeta;->setPages(Ljava/lang/Integer;)V

    .line 149
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    .line 150
    invoke-virtual {v2, v1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 151
    const-string v1, "update openDocument.getPageCount()"

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    iget v3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 155
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 158
    :cond_5
    :goto_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 159
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/AppDB;->addRecent(Ljava/lang/String;)V

    .line 161
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "p"

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/Intents;->getFloatAndClear(Landroid/content/Intent;Ljava/lang/String;)F

    move-result p1

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-lez v1, :cond_6

    .line 164
    iget p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    int-to-float p2, p2

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    goto :goto_2

    .line 165
    :cond_6
    iget p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    if-lez p1, :cond_7

    .line 166
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageCount()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    move-result-object p1

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    iput p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    .line 168
    :cond_7
    :goto_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isAlwaysOpenOnPage1:Z

    if-eqz p1, :cond_8

    .line 169
    iput v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    .line 175
    :cond_8
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    .line 176
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->matrixSP:Landroid/content/SharedPreferences;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, ""

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 177
    const-string p2, "READ STR"

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p2

    const-string v2, "MATRIX"

    invoke-static {v2, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 178
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_a

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez p2, :cond_a

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz p2, :cond_9

    goto :goto_3

    .line 181
    :cond_9
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    iput-boolean v0, p2, Lcom/foobnix/pdf/search/activity/PageImageState;->needAutoFit:Z

    goto :goto_4

    .line 179
    :cond_a
    :goto_3
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    iput-boolean p3, p2, Lcom/foobnix/pdf/search/activity/PageImageState;->needAutoFit:Z

    .line 183
    :goto_4
    invoke-static {p1}, Lcom/foobnix/pdf/search/activity/PageImageState;->fromString(Ljava/lang/String;)Landroid/graphics/Matrix;

    move-result-object p1

    .line 184
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    .line 185
    invoke-virtual {p2}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    .line 186
    invoke-virtual {p2, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 188
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p2

    .line 189
    invoke-virtual {p2}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrixAsString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "READ"

    filled-new-array {p3, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 188
    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_b
    return-void

    .line 140
    :cond_c
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils;->emptyAllCacheDirs()V

    .line 141
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Pages count: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/app/Activity;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/app/Activity;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Ljava/util/List;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    return-object p0
.end method

.method public static getTempTitle(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    .line 198
    :try_start_0
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getBookPathFromActivity(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 200
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 201
    const-string p0, ""

    return-object p0
.end method

.method public static getTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 206
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->hasTitle(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 207
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 208
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p0

    .line 209
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 211
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getOutline$0(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 8

    .line 557
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getOutline()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/codec/OutlineLink;

    .line 558
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_1

    .line 562
    :cond_1
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto/16 :goto_1

    .line 566
    :cond_2
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v2}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v2

    if-eqz v2, :cond_3

    goto/16 :goto_1

    .line 569
    :cond_3
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 570
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "#"

    if-eqz v2, :cond_4

    :try_start_1
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2

    .line 571
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v2

    const-string v4, "#0"

    .line 572
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 573
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    new-instance v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 574
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v6

    iget-object v1, v1, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v6, v1}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 573
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 576
    :cond_4
    iget-wide v4, v1, Lorg/ebookdroid/core/codec/OutlineLink;->docHandle:J

    iget-object v2, v1, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getLinkPageWrapper(JLjava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    .line 577
    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    new-instance v5, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 578
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v3

    iget-object v1, v1, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v5, v6, v2, v3, v1}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 577
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 583
    :cond_5
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/ext/CacheZipUtils;->savaJavaCache(Ljava/lang/Object;Ljava/io/File;)V

    if-eqz p1, :cond_6

    .line 587
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$2;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Lcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_6
    :goto_1
    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 596
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public alignDocument()V
    .locals 3

    .line 781
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 782
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;

    .line 783
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public centerHorizontal()V
    .locals 3

    .line 787
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 788
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;

    .line 789
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v2

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessageCenterHorizontally;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public cleanImageMatrix()V
    .locals 3

    const-string v0, ""

    .line 252
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v1

    .line 253
    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    .line 254
    invoke-virtual {v1}, Landroid/graphics/Matrix;->reset()V

    .line 255
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->matrixSP:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 256
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 257
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 259
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public clearSelectedText()V
    .locals 3

    .line 509
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    .line 510
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 511
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 512
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    .line 513
    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/PageImageState;->cleanSelectedWords()V

    .line 514
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;-><init>()V

    .line 515
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public deleteAnnotation(JII)V
    .locals 0

    .line 524
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not Implemented"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    .line 621
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->searchTask:Lcom/foobnix/pdf/CopyAsyncTask;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/foobnix/pdf/CopyAsyncTask;->getStatus()Lcom/foobnix/pdf/CopyAsyncTask$Status;

    move-result-object v0

    sget-object v1, Lcom/foobnix/pdf/CopyAsyncTask$Status;->FINISHED:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    if-eq v0, v1, :cond_0

    return-void

    .line 625
    :cond_0
    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    .line 764
    invoke-virtual {v2, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$3;->execute([Ljava/lang/Object;)Lcom/foobnix/pdf/CopyAsyncTask;

    move-result-object p1

    iput-object p1, v3, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->searchTask:Lcom/foobnix/pdf/CopyAsyncTask;

    return-void
.end method

.method public getBookHeight()I
    .locals 1

    .line 232
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageHeight:I

    return v0
.end method

.method public getBookPath()Ljava/lang/String;
    .locals 1

    .line 769
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    return-object v0
.end method

.method public getBookWidth()I
    .locals 1

    .line 236
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    return v0
.end method

.method public getCurentPage()I
    .locals 2

    .line 490
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "getCurentPage"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "_PAGE"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 491
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    return v0
.end method

.method public getCurentPageFirst1()I
    .locals 1

    .line 275
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public getCurrentBook()Ljava/io/File;
    .locals 2

    .line 773
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getBookPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public getCurrentPage()I
    .locals 1

    .line 267
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    return v0
.end method

.method public getFootNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 407
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getFootNotes()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/foobnix/android/utils/TxtUtils;->getFooterNote(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 409
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 410
    const-string p1, ""

    return-object p1
.end method

.method public getLinksForPage(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 355
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    .line 356
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getPageLinks()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 358
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 359
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getMediaAttachments()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 416
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getMediaAttachments()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 418
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 419
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getOffsetY()F
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPageFirst1()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public getOpenPageNumber()I
    .locals 1

    .line 279
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    return v0
.end method

.method public getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;>;Z)V"
        }
    .end annotation

    .line 537
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->activity:Landroid/app/Activity;

    invoke-static {p2}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 541
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-nez p2, :cond_1

    .line 542
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 546
    :cond_1
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    if-nez p2, :cond_3

    .line 547
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/ext/CacheZipUtils;->loadJavaCache(Ljava/io/File;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    .line 548
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    if-eqz p2, :cond_2

    .line 549
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 553
    :cond_2
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    .line 554
    sget-object p2, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Lcom/foobnix/android/utils/ResultResponse;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 602
    :cond_3
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->outline:Ljava/util/List;

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method

.method public getPageCount()I
    .locals 1

    .line 495
    iget v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->pagesCount:I

    invoke-static {v0}, Lcom/foobnix/pdf/info/PageUrl;->realToFake(I)I

    move-result v0

    return v0
.end method

.method public getPageHtml()Ljava/lang/String;
    .locals 3

    .line 338
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPageFirst1()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v0

    .line 339
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v1

    if-nez v1, :cond_0

    .line 340
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object v0

    .line 341
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 342
    const-string v1, "ttsPAUSE"

    const-string v2, "[-]\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 348
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 350
    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method public getPageText(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 2

    .line 305
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Get page text for page"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 307
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    .line 308
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 309
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 313
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;
    .locals 3

    .line 283
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getBookPath()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    iget v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageHeight:I

    invoke-static {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/PageUrl;->build(Ljava/lang/String;III)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    const/4 v0, 0x1

    .line 284
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/PageUrl;->setDoText(Z)V

    return-object p1
.end method

.method public declared-synchronized getTextForPage(I)Ljava/lang/String;
    .locals 2

    monitor-enter p0

    .line 320
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    .line 321
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 322
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object v0

    .line 323
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 324
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 325
    const-string v0, "ttsPAUSE"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 326
    const-string/jumbo v0, "\u00a0"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 331
    :try_start_1
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 333
    :cond_0
    const-string p1, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 777
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getBookPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hasPDFAnnotations()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isCropCurrentBook()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract notifyAdapterDataChanged()V
.end method

.method public onAutoScroll()V
    .locals 2

    .line 504
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not Implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onCloseActivityAdnShowInterstial()V
    .locals 0

    .line 472
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->showInterstialAndClose()V

    return-void
.end method

.method public onCloseActivityFinal(Ljava/lang/Runnable;)V
    .locals 1

    .line 430
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->stopTimer()V

    .line 431
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 432
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 433
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 435
    new-instance v0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Ljava/lang/Runnable;)V

    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCrop()V
    .locals 2

    .line 480
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not Implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onFullScreen()V
    .locals 2

    .line 485
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not Implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onGoToPage(I)V
    .locals 1

    .line 295
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageCount()I

    move-result v0

    if-gt p1, v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 296
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onGoToPageImpl(I)V

    :cond_0
    return-void
.end method

.method public abstract onGoToPageImpl(I)V
.end method

.method public onLinkHistory()V
    .locals 1

    .line 240
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 241
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 242
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onGoToPage(I)V

    :cond_0
    return-void
.end method

.method public onNextPage(Z)V
    .locals 1

    .line 369
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not Implemented"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onNextScreen(Z)V
    .locals 0

    return-void
.end method

.method public onNightMode()V
    .locals 0

    return-void
.end method

.method public onPrevPage(Z)V
    .locals 1

    .line 374
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not Implemented"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onPrevScreen(Z)V
    .locals 1

    .line 387
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not Implemented"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onScrollDown()V
    .locals 0

    return-void
.end method

.method public onScrollUp()V
    .locals 0

    return-void
.end method

.method public onScrollY(I)V
    .locals 1

    .line 499
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Not Implemented"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public onScrollYPercent(F)V
    .locals 1

    .line 219
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageCount()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 220
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onGoToPage(I)V

    return-void
.end method

.method public onSrollLeft()V
    .locals 2

    .line 301
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not Implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onSrollRight()V
    .locals 2

    .line 364
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Not Implemented"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onZoomDec()V
    .locals 4

    .line 397
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_MINUS:I

    .line 398
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;-><init>(II)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onZoomInOut(II)V
    .locals 0

    return-void
.end method

.method public onZoomInc()V
    .locals 4

    .line 392
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_PLUS:I

    .line 393
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;-><init>(II)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public recyclePage(I)V
    .locals 1

    .line 608
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-nez v0, :cond_0

    return-void

    .line 612
    :cond_0
    :try_start_0
    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    .line 613
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 615
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public saveAnnotationsToFile()V
    .locals 0

    return-void
.end method

.method public saveChanges(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;I)V"
        }
    .end annotation

    .line 519
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Not Implemented"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setCurrentPage(I)V
    .locals 0

    .line 271
    iput p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->currentPage:I

    return-void
.end method

.method public abstract showInterstialAndClose()V
.end method

.method public udpateImageSize(ZII)V
    .locals 3

    .line 224
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "udpateImageSize"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    goto :goto_0

    .line 226
    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p2

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-float p2, p2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->pageQuality:F

    mul-float/2addr p2, v0

    float-to-int p2, p2

    :goto_0
    iput p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageWidth:I

    if-eqz p1, :cond_1

    goto :goto_1

    .line 228
    :cond_1
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->pageQuality:F

    mul-float/2addr p1, p2

    float-to-int p3, p1

    :goto_1
    iput p3, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->imageHeight:I

    return-void
.end method

.method public underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V
    .locals 0

    return-void
.end method

.method public updateRendering()V
    .locals 0

    return-void
.end method
