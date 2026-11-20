.class public Lcom/foobnix/dao2/FileMeta;
.super Ljava/lang/Object;
.source "FileMeta.java"


# instance fields
.field private annotation:Ljava/lang/String;

.field private author:Ljava/lang/String;

.field private child:Ljava/lang/String;

.field private cusType:Ljava/lang/Integer;

.field private date:Ljava/lang/Long;

.field private dateTxt:Ljava/lang/String;

.field private ext:Ljava/lang/String;

.field private filesCount:Ljava/lang/Integer;

.field private genre:Ljava/lang/String;

.field private isRecent:Ljava/lang/Boolean;

.field private isRecentProgress:Ljava/lang/Float;

.field private isRecentTime:Ljava/lang/Long;

.field private isSearchBook:Ljava/lang/Boolean;

.field private isStar:Ljava/lang/Boolean;

.field private isStarTime:Ljava/lang/Long;

.field private isbn:Ljava/lang/String;

.field private keyword:Ljava/lang/String;

.field private lang:Ljava/lang/String;

.field private pages:Ljava/lang/Integer;

.field private parentPath:Ljava/lang/String;

.field private path:Ljava/lang/String;

.field private pathTxt:Ljava/lang/String;

.field private publisher:Ljava/lang/String;

.field private readCount:Ljava/lang/Integer;

.field private sIndex:Ljava/lang/Integer;

.field private sequence:Ljava/lang/String;

.field private size:Ljava/lang/Long;

.field private sizeTxt:Ljava/lang/String;

.field private state:Ljava/lang/Integer;

.field private tag:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private year:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Long;Ljava/lang/Boolean;Ljava/lang/Long;Ljava/lang/Float;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/foobnix/dao2/FileMeta;->title:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lcom/foobnix/dao2/FileMeta;->author:Ljava/lang/String;

    .line 72
    iput-object p4, p0, Lcom/foobnix/dao2/FileMeta;->sequence:Ljava/lang/String;

    .line 73
    iput-object p5, p0, Lcom/foobnix/dao2/FileMeta;->genre:Ljava/lang/String;

    .line 74
    iput-object p6, p0, Lcom/foobnix/dao2/FileMeta;->child:Ljava/lang/String;

    .line 75
    iput-object p7, p0, Lcom/foobnix/dao2/FileMeta;->annotation:Ljava/lang/String;

    .line 76
    iput-object p8, p0, Lcom/foobnix/dao2/FileMeta;->sIndex:Ljava/lang/Integer;

    .line 77
    iput-object p9, p0, Lcom/foobnix/dao2/FileMeta;->cusType:Ljava/lang/Integer;

    .line 78
    iput-object p10, p0, Lcom/foobnix/dao2/FileMeta;->ext:Ljava/lang/String;

    .line 79
    iput-object p11, p0, Lcom/foobnix/dao2/FileMeta;->size:Ljava/lang/Long;

    .line 80
    iput-object p12, p0, Lcom/foobnix/dao2/FileMeta;->date:Ljava/lang/Long;

    .line 81
    iput-object p13, p0, Lcom/foobnix/dao2/FileMeta;->dateTxt:Ljava/lang/String;

    .line 82
    iput-object p14, p0, Lcom/foobnix/dao2/FileMeta;->sizeTxt:Ljava/lang/String;

    .line 83
    iput-object p15, p0, Lcom/foobnix/dao2/FileMeta;->pathTxt:Ljava/lang/String;

    move-object/from16 p1, p16

    .line 84
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isStar:Ljava/lang/Boolean;

    move-object/from16 p1, p17

    .line 85
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isStarTime:Ljava/lang/Long;

    move-object/from16 p1, p18

    .line 86
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecent:Ljava/lang/Boolean;

    move-object/from16 p1, p19

    .line 87
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecentTime:Ljava/lang/Long;

    move-object/from16 p1, p20

    .line 88
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecentProgress:Ljava/lang/Float;

    move-object/from16 p1, p21

    .line 89
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isSearchBook:Ljava/lang/Boolean;

    move-object/from16 p1, p22

    .line 90
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->lang:Ljava/lang/String;

    move-object/from16 p1, p23

    .line 91
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->tag:Ljava/lang/String;

    move-object/from16 p1, p24

    .line 92
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->pages:Ljava/lang/Integer;

    move-object/from16 p1, p25

    .line 93
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->keyword:Ljava/lang/String;

    move-object/from16 p1, p26

    .line 94
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->year:Ljava/lang/Integer;

    move-object/from16 p1, p27

    .line 95
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->state:Ljava/lang/Integer;

    move-object/from16 p1, p28

    .line 96
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->publisher:Ljava/lang/String;

    move-object/from16 p1, p29

    .line 97
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isbn:Ljava/lang/String;

    move-object/from16 p1, p30

    .line 98
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->parentPath:Ljava/lang/String;

    move-object/from16 p1, p31

    .line 99
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->filesCount:Ljava/lang/Integer;

    move-object/from16 p1, p32

    .line 100
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->readCount:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 105
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    iget-object p1, p1, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getAnnotation()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->annotation:Ljava/lang/String;

    return-object v0
.end method

.method public getAuthor()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->author:Ljava/lang/String;

    return-object v0
.end method

.method public getChild()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->child:Ljava/lang/String;

    return-object v0
.end method

.method public getCusType()Ljava/lang/Integer;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->cusType:Ljava/lang/Integer;

    return-object v0
.end method

.method public getDate()Ljava/lang/Long;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->date:Ljava/lang/Long;

    return-object v0
.end method

.method public getDateTxt()Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->dateTxt:Ljava/lang/String;

    return-object v0
.end method

.method public getExt()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->ext:Ljava/lang/String;

    return-object v0
.end method

.method public getFilesCount()Ljava/lang/Integer;
    .locals 1

    .line 349
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->filesCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public getGenre()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->genre:Ljava/lang/String;

    return-object v0
.end method

.method public getIsRecent()Ljava/lang/Boolean;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isRecent:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getIsRecentProgress()Ljava/lang/Float;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isRecentProgress:Ljava/lang/Float;

    return-object v0
.end method

.method public getIsRecentTime()Ljava/lang/Long;
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isRecentTime:Ljava/lang/Long;

    return-object v0
.end method

.method public getIsSearchBook()Ljava/lang/Boolean;
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isSearchBook:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getIsStar()Ljava/lang/Boolean;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isStar:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getIsStarTime()Ljava/lang/Long;
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isStarTime:Ljava/lang/Long;

    return-object v0
.end method

.method public getIsbn()Ljava/lang/String;
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->isbn:Ljava/lang/String;

    return-object v0
.end method

.method public getKeyword()Ljava/lang/String;
    .locals 1

    .line 301
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->keyword:Ljava/lang/String;

    return-object v0
.end method

.method public getLang()Ljava/lang/String;
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->lang:Ljava/lang/String;

    return-object v0
.end method

.method public getPages()Ljava/lang/Integer;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->pages:Ljava/lang/Integer;

    return-object v0
.end method

.method public getParentPath()Ljava/lang/String;
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->parentPath:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getPathTxt()Ljava/lang/String;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->pathTxt:Ljava/lang/String;

    return-object v0
.end method

.method public getPublisher()Ljava/lang/String;
    .locals 1

    .line 325
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->publisher:Ljava/lang/String;

    return-object v0
.end method

.method public getReadCount()Ljava/lang/Integer;
    .locals 1

    .line 357
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->readCount:Ljava/lang/Integer;

    return-object v0
.end method

.method public getSIndex()Ljava/lang/Integer;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->sIndex:Ljava/lang/Integer;

    return-object v0
.end method

.method public getSequence()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->sequence:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()Ljava/lang/Long;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->size:Ljava/lang/Long;

    return-object v0
.end method

.method public getSizeTxt()Ljava/lang/String;
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->sizeTxt:Ljava/lang/String;

    return-object v0
.end method

.method public getState()Ljava/lang/Integer;
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->state:Ljava/lang/Integer;

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 1

    .line 285
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->tag:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getYear()Ljava/lang/Integer;
    .locals 1

    .line 309
    iget-object v0, p0, Lcom/foobnix/dao2/FileMeta;->year:Ljava/lang/Integer;

    return-object v0
.end method

.method public setAnnotation(Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->annotation:Ljava/lang/String;

    return-void
.end method

.method public setAuthor(Ljava/lang/String;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->author:Ljava/lang/String;

    return-void
.end method

.method public setChild(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->child:Ljava/lang/String;

    return-void
.end method

.method public setCusType(Ljava/lang/Integer;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->cusType:Ljava/lang/Integer;

    return-void
.end method

.method public setDate(Ljava/lang/Long;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->date:Ljava/lang/Long;

    return-void
.end method

.method public setDateTxt(Ljava/lang/String;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->dateTxt:Ljava/lang/String;

    return-void
.end method

.method public setExt(Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->ext:Ljava/lang/String;

    return-void
.end method

.method public setFilesCount(Ljava/lang/Integer;)V
    .locals 0

    .line 353
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->filesCount:Ljava/lang/Integer;

    return-void
.end method

.method public setGenre(Ljava/lang/String;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->genre:Ljava/lang/String;

    return-void
.end method

.method public setIsRecent(Ljava/lang/Boolean;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecent:Ljava/lang/Boolean;

    return-void
.end method

.method public setIsRecentProgress(Ljava/lang/Float;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecentProgress:Ljava/lang/Float;

    return-void
.end method

.method public setIsRecentTime(Ljava/lang/Long;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isRecentTime:Ljava/lang/Long;

    return-void
.end method

.method public setIsSearchBook(Ljava/lang/Boolean;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isSearchBook:Ljava/lang/Boolean;

    return-void
.end method

.method public setIsStar(Ljava/lang/Boolean;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isStar:Ljava/lang/Boolean;

    return-void
.end method

.method public setIsStarTime(Ljava/lang/Long;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isStarTime:Ljava/lang/Long;

    return-void
.end method

.method public setIsbn(Ljava/lang/String;)V
    .locals 0

    .line 337
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->isbn:Ljava/lang/String;

    return-void
.end method

.method public setKeyword(Ljava/lang/String;)V
    .locals 0

    .line 305
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->keyword:Ljava/lang/String;

    return-void
.end method

.method public setLang(Ljava/lang/String;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->lang:Ljava/lang/String;

    return-void
.end method

.method public setPages(Ljava/lang/Integer;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->pages:Ljava/lang/Integer;

    return-void
.end method

.method public setParentPath(Ljava/lang/String;)V
    .locals 0

    .line 345
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->parentPath:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->path:Ljava/lang/String;

    return-void
.end method

.method public setPathTxt(Ljava/lang/String;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->pathTxt:Ljava/lang/String;

    return-void
.end method

.method public setPublisher(Ljava/lang/String;)V
    .locals 0

    .line 329
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->publisher:Ljava/lang/String;

    return-void
.end method

.method public setReadCount(Ljava/lang/Integer;)V
    .locals 0

    .line 361
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->readCount:Ljava/lang/Integer;

    return-void
.end method

.method public setSIndex(Ljava/lang/Integer;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->sIndex:Ljava/lang/Integer;

    return-void
.end method

.method public setSequence(Ljava/lang/String;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->sequence:Ljava/lang/String;

    return-void
.end method

.method public setSize(Ljava/lang/Long;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->size:Ljava/lang/Long;

    return-void
.end method

.method public setSizeTxt(Ljava/lang/String;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->sizeTxt:Ljava/lang/String;

    return-void
.end method

.method public setState(Ljava/lang/Integer;)V
    .locals 0

    .line 321
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->state:Ljava/lang/Integer;

    return-void
.end method

.method public setTag(Ljava/lang/String;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->tag:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->title:Ljava/lang/String;

    return-void
.end method

.method public setYear(Ljava/lang/Integer;)V
    .locals 0

    .line 313
    iput-object p1, p0, Lcom/foobnix/dao2/FileMeta;->year:Ljava/lang/Integer;

    return-void
.end method
