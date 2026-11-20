.class public Lcom/foobnix/pdf/info/OutlineHelper;
.super Ljava/lang/Object;
.source "OutlineHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/info/OutlineHelper$Info;
    }
.end annotation


# static fields
.field public static final CHAPTER_FORMATS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final CHAPTER_STRINGS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x4

    .line 22
    new-array v1, v0, [Ljava/lang/Integer;

    const/4 v2, 0x0

    .line 23
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 24
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v1, v4

    .line 25
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v1, v5

    .line 26
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v6, 0x3

    aput-object v3, v1, v6

    .line 22
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_FORMATS:Ljava/util/List;

    .line 30
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "50% 50 / 100 (20)"

    aput-object v1, v0, v2

    const-string v1, "50% 50 / 100"

    aput-object v1, v0, v4

    const-string v1, "50 / 100"

    aput-object v1, v0, v5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Chapter II "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lcom/foobnix/android/utils/TxtUtils;->LONG_DASH1:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " 3 / 20"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_STRINGS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCurrentChapter(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;
    .locals 3

    .line 188
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 190
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getRootItemByPageNumber(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result p0

    .line 194
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p0, :cond_1

    .line 195
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    return-object p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getCurrentChapterAsString(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/String;
    .locals 3

    .line 154
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 156
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 159
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getRootItemByPageNumber(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result p0

    .line 160
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p0, :cond_1

    .line 161
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 162
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->getTitleAsString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getCurrentChapterFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/String;
    .locals 3

    .line 169
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 171
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getRootItemByPageNumber(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result p0

    .line 177
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p0, :cond_1

    .line 178
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 179
    iget-object p0, p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->linkUri:Ljava/lang/String;

    .line 180
    const-string v0, "currentChapterFile-linkUri"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getForamtingInfo(Lcom/foobnix/pdf/info/wrapper/DocumentController;Z)Lcom/foobnix/pdf/info/OutlineHelper$Info;
    .locals 12

    .line 62
    new-instance v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/OutlineHelper$Info;-><init>()V

    .line 66
    const-string v1, " "

    if-eqz p1, :cond_0

    .line 68
    const-string v2, "/"

    move-object v3, v1

    goto :goto_0

    .line 66
    :cond_0
    const-string v2, " \u2215 "

    const-string v3, "    "

    .line 71
    :goto_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v4

    .line 72
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v5

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(II)Ljava/lang/String;

    move-result-object v5

    .line 73
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->deltaPageMax(I)Ljava/lang/String;

    move-result-object v6

    .line 75
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppSP;->isRTL:Z

    if-eqz v7, :cond_1

    .line 76
    iput-object v5, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->textPage:Ljava/lang/String;

    .line 77
    iput-object v6, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->textMax:Ljava/lang/String;

    goto :goto_1

    .line 79
    :cond_1
    iput-object v6, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->textPage:Ljava/lang/String;

    .line 80
    iput-object v5, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->textMax:Ljava/lang/String;

    .line 83
    :goto_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->chapterFormat:I

    const-string v8, "  "

    const/16 v9, 0xa

    const-string v10, ""

    if-nez v7, :cond_3

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v5

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/TxtUtils;->getProgressPercent(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v4

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 86
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getLeftPages(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result p0

    .line 87
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_2

    if-ge p0, v9, :cond_2

    goto :goto_2

    :cond_2
    move-object v8, v10

    :goto_2
    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 89
    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    goto/16 :goto_5

    .line 90
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->chapterFormat:I

    const/4 v11, 0x4

    if-ne v7, v11, :cond_4

    .line 91
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v1

    invoke-static {v1, v4}, Lcom/foobnix/android/utils/TxtUtils;->getProgressPercent(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p0

    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->deltaPage(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 93
    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    goto/16 :goto_5

    .line 94
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->chapterFormat:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_5

    .line 95
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    goto/16 :goto_5

    .line 96
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->chapterFormat:I

    const/4 v7, 0x2

    if-ne v3, v7, :cond_a

    .line 97
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getCurrentChapter(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object v3

    .line 98
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getNextChapter(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object v7

    if-nez v3, :cond_6

    .line 101
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    goto/16 :goto_5

    .line 104
    :cond_6
    iget v3, v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-nez v7, :cond_7

    .line 105
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v5

    add-int/2addr v5, v4

    goto :goto_3

    :cond_7
    iget v5, v7, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    .line 107
    :goto_3
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v6

    if-le v3, v6, :cond_8

    move v5, v3

    move v3, v4

    .line 112
    :cond_8
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v6

    add-int/2addr v6, v4

    sub-int/2addr v6, v3

    sub-int/2addr v5, v3

    .line 114
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 116
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getCurrentChapterAsString(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/String;

    move-result-object p0

    .line 117
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v4

    div-int/lit8 v4, v4, 0x14

    const/16 v5, 0x1e

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 118
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "screenWidthDP"

    invoke-static {v7, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 119
    invoke-static {p0, v4}, Lcom/foobnix/android/utils/TxtUtils;->substringSmart(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    .line 121
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v4, Lcom/foobnix/android/utils/TxtUtils;->LONG_DASH1:Ljava/lang/String;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    .line 122
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_9

    if-ge v6, v9, :cond_9

    goto :goto_4

    :cond_9
    move-object v8, v10

    :goto_4
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    .line 126
    :cond_a
    :goto_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-boolean p0, p0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    if-eqz p0, :cond_b

    .line 127
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget-object p1, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    const-string/jumbo p1, "{%s} %s"

    invoke-static {p1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/foobnix/pdf/info/OutlineHelper$Info;->chText:Ljava/lang/String;

    :cond_b
    return-object v0
.end method

.method public static getLeftPages(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I
    .locals 8

    .line 135
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    .line 136
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v1

    .line 137
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v2

    .line 138
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    .line 142
    invoke-interface {v2, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    iget v3, v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    move v4, p0

    .line 143
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 144
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 145
    iget v6, v5, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-le v6, v1, :cond_2

    .line 146
    iget v5, v5, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->level:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isShowSubChaptersOnProgress:Z

    if-eqz v7, :cond_1

    const/4 v7, 0x2

    goto :goto_1

    :cond_1
    move v7, p0

    :goto_1
    add-int/2addr v7, v3

    if-gt v5, v7, :cond_2

    sub-int/2addr v6, v1

    return v6

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    sub-int/2addr v0, v1

    return v0
.end method

.method public static getNextChapter(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;
    .locals 3

    .line 202
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 204
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 207
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getRootItemByPageNumber(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    .line 208
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p0, :cond_1

    .line 209
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    return-object p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public static getRootItemByPageNumber(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I
    .locals 5

    const/4 v0, 0x0

    .line 217
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v1

    .line 218
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p0

    .line 219
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/sys/TempHolder;->textFromPage:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    add-int/lit8 p0, p0, 0x1

    :cond_0
    move v2, v0

    .line 223
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 224
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 226
    iget v4, v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-ne v4, p0, :cond_1

    return v2

    .line 228
    :cond_1
    iget v3, v3, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->targetPage:I

    if-le v3, p0, :cond_2

    add-int/lit8 v2, v2, -0x1

    .line 229
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 234
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p0, p0, -0x1

    return p0

    :catch_0
    return v0
.end method

.method public static showChapterFormatPopup(Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 3

    .line 44
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 p0, 0x0

    .line 45
    :goto_0
    sget-object v1, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_STRINGS:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-ge p0, v2, :cond_0

    .line 47
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    invoke-interface {v1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/OutlineHelper$1;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/info/OutlineHelper$1;-><init>(ILjava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 58
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
