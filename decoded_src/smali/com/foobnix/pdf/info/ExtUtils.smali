.class public Lcom/foobnix/pdf/info/ExtUtils;
.super Ljava/lang/Object;
.source "ExtUtils.java"


# static fields
.field public static final AUDIO:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMAGE_BEGIN:Ljava/lang/String; = "<image-begin>"

.field private static final IMAGE_END:Ljava/lang/String; = "<image-end>"

.field private static final IMAGE_JPEG_BASE64:Ljava/lang/String; = "data:image/jpeg;base64,"

.field private static final IMAGE_PNG_BASE64:Ljava/lang/String; = "data:image/png;base64,"

.field public static final REFLOW_EPUB:Ljava/lang/String; = "-reflow.epub"

.field public static final REFLOW_HTML:Ljava/lang/String; = "-reflow.html"

.field public static final archiveExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final browseExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static context:Landroid/content/Context;

.field private static dateFormat:Ljava/text/DateFormat;

.field private static filter:Ljava/io/FileFilter;

.field public static final imageExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final imageMimes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final lirbeExt:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static mimeCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final otherExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static seachExts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static timeFormat:Ljava/text/DateFormat;

.field static video:Ljava/util/List;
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
    .locals 27

    .line 106
    sget-object v0, Lcom/foobnix/model/AppState;->OTHER_BOOK_EXT:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/ExtUtils;->otherExts:Ljava/util/List;

    .line 107
    sget-object v1, Lcom/foobnix/model/AppState;->LIBRE_EXT:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/foobnix/pdf/info/ExtUtils;->lirbeExt:Ljava/util/List;

    const/4 v2, 0x5

    .line 108
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string v5, ".png"

    aput-object v5, v3, v4

    const/4 v6, 0x1

    const-string v7, ".jpg"

    aput-object v7, v3, v6

    const/4 v8, 0x2

    const-string v9, ".jpeg"

    aput-object v9, v3, v8

    const-string v10, ".gif"

    const/4 v11, 0x3

    aput-object v10, v3, v11

    const-string v10, ".webp"

    const/4 v12, 0x4

    aput-object v10, v3, v12

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sput-object v3, Lcom/foobnix/pdf/info/ExtUtils;->imageExts:Ljava/util/List;

    .line 109
    new-array v10, v12, [Ljava/lang/String;

    const-string v13, "image/png"

    aput-object v13, v10, v4

    const-string v14, "image/jpg"

    aput-object v14, v10, v6

    const-string v14, "image/jpeg"

    aput-object v14, v10, v8

    const-string v15, "image/gif"

    aput-object v15, v10, v11

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    sput-object v10, Lcom/foobnix/pdf/info/ExtUtils;->imageMimes:Ljava/util/List;

    .line 110
    sget-object v10, Lcom/foobnix/model/AppState;->OTHER_ARCH_EXT:[Ljava/lang/String;

    invoke-static {v10}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    sput-object v10, Lcom/foobnix/pdf/info/ExtUtils;->archiveExts:Ljava/util/List;

    .line 111
    invoke-static {}, Lorg/ebookdroid/BookType;->getAllSupportedExtensions()Ljava/util/List;

    move-result-object v15

    sput-object v15, Lcom/foobnix/pdf/info/ExtUtils;->browseExts:Ljava/util/List;

    move/from16 v16, v2

    const/4 v2, 0x7

    move/from16 v17, v4

    .line 112
    new-array v4, v2, [Ljava/lang/String;

    move/from16 v18, v2

    const-string v2, ".mp3"

    aput-object v2, v4, v17

    move/from16 v19, v6

    const-string v6, ".mp4"

    aput-object v6, v4, v19

    move/from16 v20, v8

    const-string v8, ".wav"

    aput-object v8, v4, v20

    move/from16 v21, v11

    const-string v11, ".ogg"

    aput-object v11, v4, v21

    move/from16 v22, v12

    const-string v12, ".m4a"

    aput-object v12, v4, v22

    move-object/from16 v23, v4

    const-string v4, ".m4b"

    aput-object v4, v23, v16

    const-string v24, ".flac"

    const/16 v25, 0x6

    aput-object v24, v23, v25

    move-object/from16 v24, v4

    invoke-static/range {v23 .. v23}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    sput-object v4, Lcom/foobnix/pdf/info/ExtUtils;->AUDIO:Ljava/util/List;

    .line 117
    new-instance v23, Ljava/util/HashMap;

    invoke-direct/range {v23 .. v23}, Ljava/util/HashMap;-><init>()V

    sput-object v23, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    .line 118
    new-instance v23, Ljava/util/ArrayList;

    invoke-direct/range {v23 .. v23}, Ljava/util/ArrayList;-><init>()V

    sput-object v23, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    move-object/from16 v23, v12

    const/16 v12, 0xb

    .line 119
    new-array v12, v12, [Ljava/lang/String;

    move-object/from16 v26, v12

    const-string v12, ".webm"

    aput-object v12, v26, v17

    move-object/from16 v17, v12

    const-string v12, ".m3u8"

    aput-object v12, v26, v19

    move-object/from16 v19, v12

    const-string v12, ".ts"

    aput-object v12, v26, v20

    const-string v20, ".flv"

    aput-object v20, v26, v21

    aput-object v6, v26, v22

    const-string v20, ".3gp"

    aput-object v20, v26, v16

    const-string v16, ".mov"

    aput-object v16, v26, v25

    const-string v16, ".avi"

    aput-object v16, v26, v18

    const/16 v16, 0x8

    const-string v18, ".wmv"

    aput-object v18, v26, v16

    const/16 v16, 0x9

    aput-object v6, v26, v16

    const/16 v16, 0xa

    const-string v18, ".m4v"

    aput-object v18, v26, v16

    invoke-static/range {v26 .. v26}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    sput-object v16, Lcom/foobnix/pdf/info/ExtUtils;->video:Ljava/util/List;

    .line 133
    new-instance v16, Lcom/foobnix/pdf/info/ExtUtils$1;

    invoke-direct/range {v16 .. v16}, Lcom/foobnix/pdf/info/ExtUtils$1;-><init>()V

    sput-object v16, Lcom/foobnix/pdf/info/ExtUtils;->filter:Ljava/io/FileFilter;

    .line 145
    invoke-interface {v15, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 146
    invoke-interface {v15, v10}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 147
    invoke-interface {v15, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 148
    invoke-interface {v15, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 149
    const-string v0, ".json"

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontExts:Ljava/util/List;

    invoke-interface {v15, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 151
    invoke-interface {v15, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 152
    const-string v0, ".docx"

    invoke-interface {v15, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".tpz"

    const-string v3, "application/x-topaz-ebook"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".azw1"

    const-string v3, "application/x-topaz-ebook"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".pgn"

    const-string v3, " application/x-chess-pgn"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    invoke-interface {v0, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    invoke-interface {v0, v7, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    invoke-interface {v0, v5, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".json"

    const-string v3, "text/plain"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".chm"

    const-string v3, "application/x-chm"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".xps"

    const-string v3, "application/vnd.ms-xpsdocument"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".lit"

    const-string v3, "application/x-ms-reader"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".doc"

    const-string v3, "application/msword"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".docx"

    const-string v3, "application/vnd.openxmlformats-officedocument.wordprocessingml.document"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".ppt"

    const-string v3, "application/vnd.ms-powerpoint"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".pptx"

    const-string v3, "application/vnd.openxmlformats-officedocument.presentationml.presentation"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".odt"

    const-string v3, "application/vnd.oasis.opendocument.text"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".odp"

    const-string v3, "application/vnd.oasis.opendocument.presentation"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".gz"

    const-string v3, "application/x-gzip"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".zip"

    const-string v3, "application/x-compressed-zip"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".rar"

    const-string v3, "application/x-rar-compressed"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".cbr"

    const-string v3, "application/x-cbr"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".cbt"

    const-string v3, "application/x-cbt"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".cb7"

    const-string v3, "application/x-cb7"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/mpeg"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/mp4"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/vnd.wav"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/ogg"

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/m4a"

    move-object/from16 v2, v23

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "audio/m4b"

    move-object/from16 v2, v24

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 193
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "application/x-mpegURL"

    move-object/from16 v2, v19

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "video/MP2T"

    invoke-interface {v0, v12, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".flv"

    const-string v2, "video/x-flv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "video/mp4"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".m4v"

    const-string v2, "video/x-m4v"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 199
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".3gp"

    const-string v2, "video/3gpp"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".mov"

    const-string v2, "video/quicktime"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".avi"

    const-string v2, "video/x-msvideo"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, ".wmv"

    const-string v2, "video/x-ms-wmv"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "video/mp4"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    const-string v1, "video/webm"

    move-object/from16 v2, v17

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkPlaylisturi(Landroid/net/Uri;Landroid/content/Intent;Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .line 994
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "playlist"

    if-eqz v0, :cond_0

    .line 995
    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 998
    :cond_0
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, ".playlist"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 999
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1000
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "Open-uri1"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1001
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/Playlists;->getFirstItem(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    .line 1002
    const-string p1, "Open-uri2"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    return-object p0
.end method

.method public static countReadBooks([Ljava/io/File;)I
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 1885
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/ui2/AppDB;->getAllWithProgress()Ljava/util/List;

    move-result-object v1

    .line 1887
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v4, p0, v0

    .line 1888
    new-instance v5, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method public static createOpenFileIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 3

    .line 1041
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->extensionFromName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1042
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 1044
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getMimeType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 1046
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 1047
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    .line 1048
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v2, 0x1

    .line 1049
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v2, 0x2

    .line 1050
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1051
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->getUriProvider(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    return-object v1
.end method

.method public static deleteRecursive(Ljava/io/File;)Z
    .locals 6

    const/4 v0, 0x0

    .line 1908
    :try_start_0
    const-string v1, "deleteRecursive"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1909
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 1910
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    return v2

    .line 1914
    :cond_0
    array-length v3, v1

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_1

    aget-object v5, v1, v4

    .line 1915
    invoke-static {v5}, Lcom/foobnix/pdf/info/ExtUtils;->deleteRecursive(Ljava/io/File;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1918
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception p0

    .line 1920
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v0
.end method

.method public static determineHtmlEncoding(Ljava/io/InputStream;Ljava/io/InputStream;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    .line 1782
    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 p0, 0x3

    .line 1785
    new-array p0, p0, [Ljava/lang/String;

    const-string v2, "encoding=\""

    aput-object v2, p0, v0

    const-string v2, "charset=\""

    const/4 v3, 0x1

    aput-object v2, p0, v3

    const-string v2, "charset="

    const/4 v4, 0x2

    aput-object v2, p0, v4

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    move v2, v0

    .line 1787
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_4

    add-int/2addr v2, v3

    .line 1789
    const-string v5, "<script"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    .line 1792
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 1793
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 1794
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 1795
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 1796
    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr p0, v2

    .line 1797
    const-string v2, "\""

    invoke-virtual {v4, v2, p0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v4, p0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 1798
    const-string v2, "extract-encoding-html"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1799
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 1800
    const-string v1, "determineHtmlEncoding"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1801
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    return-object p0

    :cond_3
    const/16 v4, 0x64

    if-lt v2, v4, :cond_0

    .line 1810
    :cond_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 1812
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1815
    :goto_1
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->determineTxtEncoding(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    .line 1816
    const-string p1, "determineHtmlEncoding auto"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static determineTxtEncoding(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1825
    :try_start_0
    new-instance v2, Lorg/mozilla/universalchardet/UniversalDetector;

    invoke-direct {v2, v1}, Lorg/mozilla/universalchardet/UniversalDetector;-><init>(Lorg/mozilla/universalchardet/CharsetListener;)V

    const/16 v3, 0x1000

    .line 1828
    new-array v3, v3, [B

    .line 1829
    :goto_0
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    invoke-virtual {v2}, Lorg/mozilla/universalchardet/UniversalDetector;->isDone()Z

    move-result v5

    if-nez v5, :cond_0

    .line 1830
    invoke-virtual {v2, v3, v0, v4}, Lorg/mozilla/universalchardet/UniversalDetector;->handleData([BII)V

    goto :goto_0

    .line 1832
    :cond_0
    invoke-virtual {v2}, Lorg/mozilla/universalchardet/UniversalDetector;->dataEnd()V

    .line 1834
    invoke-virtual {v2}, Lorg/mozilla/universalchardet/UniversalDetector;->getDetectedCharset()Ljava/lang/String;

    move-result-object v1

    .line 1835
    invoke-virtual {v2}, Lorg/mozilla/universalchardet/UniversalDetector;->reset()V

    .line 1836
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 1837
    const-string p0, "File Encoding"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 1839
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_1
    if-nez v1, :cond_1

    .line 1842
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-object v1, p0, Lcom/foobnix/model/AppState;->characterEncoding:Ljava/lang/String;

    :cond_1
    return-object v1
.end method

.method public static doifFileExists(Landroid/content/Context;Ljava/io/File;)Z
    .locals 3

    .line 648
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_1

    .line 652
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    if-eqz p0, :cond_2

    .line 656
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static doifFileExists(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 662
    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 665
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->doifFileExists(Landroid/content/Context;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static escapeHTML(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1611
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x10

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 1612
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1613
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x7f

    if-gt v2, v3, :cond_1

    const/16 v3, 0x22

    if-eq v2, v3, :cond_1

    const/16 v3, 0x3c

    if-eq v2, v3, :cond_1

    const/16 v3, 0x3e

    if-eq v2, v3, :cond_1

    const/16 v3, 0x26

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 1619
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 1615
    :cond_1
    :goto_1
    const-string v3, "&#"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1616
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x3b

    .line 1617
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1622
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static exportAllBookmarksToFile(Landroidx/fragment/app/FragmentActivity;)V
    .locals 2

    .line 1242
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bookmarks-All-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".TXT.txt"

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1244
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->createFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/ExtUtils$11;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/ExtUtils$11;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method public static exportAllBookmarksToGmail(Landroid/app/Activity;)V
    .locals 3

    .line 1365
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v1, 0x10000000

    .line 1366
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1367
    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1368
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->getAllExportString(Landroid/app/Activity;Lcom/foobnix/pdf/info/BookmarksData;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1369
    sget v1, Lcom/foobnix/pdf/info/R$string;->export_bookmarks:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static exportAllBookmarksToJson(Landroidx/fragment/app/FragmentActivity;Ljava/io/File;)V
    .locals 3

    .line 1305
    invoke-static {p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->isBookSeriviceIsRunning(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1309
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bookmarks-All-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".JSON.txt"

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_1

    .line 1311
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1313
    :cond_1
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->fixFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1315
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$13;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/ExtUtils$13;-><init>(Landroidx/fragment/app/FragmentActivity;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method public static extensionFromName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    .line 1056
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 1059
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 1062
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1060
    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static finishOtherViewer(Landroid/app/Activity;Ljava/lang/Class;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)V"
        }
    .end annotation

    .line 1928
    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 1929
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object p0

    .line 1931
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$AppTask;

    .line 1932
    invoke-virtual {v0}, Landroid/app/ActivityManager$AppTask;->getTaskInfo()Landroid/app/ActivityManager$RecentTaskInfo;

    move-result-object v1

    .line 1934
    const-string v2, "finishAndRemoveTask"

    iget-object v3, v1, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    iget-object v4, v1, Landroid/app/ActivityManager$RecentTaskInfo;->topActivity:Landroid/content/ComponentName;

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1936
    iget-object v2, v1, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    if-eqz v2, :cond_1

    iget-object v2, v1, Landroid/app/ActivityManager$RecentTaskInfo;->baseActivity:Landroid/content/ComponentName;

    .line 1937
    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1940
    invoke-virtual {v0}, Landroid/app/ActivityManager$AppTask;->finishAndRemoveTask()V

    .line 1941
    const-string p0, "finishAndRemoveTask 1"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1946
    :cond_1
    iget-object v2, v1, Landroid/app/ActivityManager$RecentTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz v2, :cond_0

    iget-object v1, v1, Landroid/app/ActivityManager$RecentTaskInfo;->topActivity:Landroid/content/ComponentName;

    .line 1947
    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1949
    const-string p0, "finishAndRemoveTask 2"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1950
    invoke-virtual {v0}, Landroid/app/ActivityManager$AppTask;->finishAndRemoveTask()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 1955
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static getAllExportString(Landroid/app/Activity;Lcom/foobnix/pdf/info/BookmarksData;)Ljava/lang/String;
    .locals 6

    .line 1341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1342
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksMap()Ljava/util/Map;

    move-result-object p1

    .line 1344
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->bookmarks:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1345
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1347
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1348
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 1350
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1351
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1352
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    .line 1354
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1355
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1356
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/AppBookmark;

    .line 1357
    iget v4, v3, Lcom/foobnix/model/AppBookmark;->p:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v3}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s. %s \n"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 1359
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1361
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAllExternalStorages(Landroid/content/Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1690
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1692
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getExternalStorageDirectories(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 1693
    invoke-static {}, Lcom/foobnix/pdf/info/ExtUtils;->getSDPath()Ljava/lang/String;

    move-result-object v0

    .line 1694
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1695
    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-object p0
.end method

.method public static getChildUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    .line 382
    invoke-static {p0, p1}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 383
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0

    .line 385
    :cond_0
    invoke-static {p1}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/provider/DocumentsContract;->buildChildDocumentsUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static getDateFormat(J)Ljava/lang/String;
    .locals 1

    .line 729
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->dateFormat:Ljava/text/DateFormat;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateFormat(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    .line 721
    :try_start_0
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->dateFormat:Ljava/text/DateFormat;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 723
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 724
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDateTimeFormat(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 712
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->dateFormat:Ljava/text/DateFormat;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->timeFormat:Ljava/text/DateFormat;

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 714
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 715
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExtByMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 208
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 211
    :cond_0
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 216
    :cond_1
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 217
    sget-object v2, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 218
    const-string p0, "."

    const-string v0, ""

    invoke-virtual {v1, p0, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getExtSDDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 367
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 369
    :try_start_0
    invoke-static {p0, v0}, Landroid/provider/DocumentsContract;->isDocumentUri(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 370
    invoke-static {v0}, Landroid/provider/DocumentsContract;->getDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 372
    :cond_0
    invoke-static {v0}, Landroid/provider/DocumentsContract;->getTreeDocumentId(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 375
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object p1
.end method

.method private static getExternalStorageDirectories(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1704
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1709
    :try_start_0
    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getExternalFilesDirs(Landroid/content/Context;Ljava/lang/String;)[Ljava/io/File;

    move-result-object p0

    .line 1711
    array-length v1, p0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    if-nez v4, :cond_0

    goto :goto_1

    .line 1715
    :cond_0
    const-string v5, "getExternalFilesDirs"

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1716
    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    const-string v6, "/Android"

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v2

    .line 1721
    invoke-static {v4}, Landroid/os/Environment;->isExternalStorageRemovable(Ljava/io/File;)Z

    move-result v6

    .line 1726
    const-string v7, "getExternalFilesDirs Removable"

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v7, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v6, :cond_1

    .line 1729
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1734
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_4

    .line 1735
    const-string p0, ""
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1737
    :try_start_1
    new-instance v3, Ljava/lang/ProcessBuilder;

    new-array v4, v2, [Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    new-array v4, v1, [Ljava/lang/String;

    const-string v5, "mount | grep /dev/block/vold"

    aput-object v5, v4, v2

    invoke-virtual {v3, v4}, Ljava/lang/ProcessBuilder;->command([Ljava/lang/String;)Ljava/lang/ProcessBuilder;

    move-result-object v3

    .line 1738
    invoke-virtual {v3, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v3

    .line 1739
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 1740
    invoke-virtual {v3}, Ljava/lang/Process;->waitFor()I

    .line 1741
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const/16 v4, 0x400

    .line 1742
    new-array v4, v4, [B

    .line 1743
    :goto_2
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_3

    .line 1744
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v4}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 1746
    :cond_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v3

    .line 1748
    :try_start_2
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 1750
    :goto_3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 1751
    const-string v3, "\n"

    invoke-virtual {p0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 1752
    array-length v3, p0

    move v4, v2

    :goto_4
    if-ge v4, v3, :cond_4

    aget-object v5, p0, v4

    .line 1753
    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    aget-object v5, v5, v6

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_4
    move p0, v2

    .line 1759
    :goto_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge p0, v3, :cond_6

    .line 1760
    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".*[0-9a-f]{4}[-][0-9a-f]{4}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_5

    add-int/lit8 v3, p0, -0x1

    .line 1761
    invoke-interface {v0, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move p0, v3

    :cond_5
    add-int/2addr p0, v1

    goto :goto_5

    :catch_1
    move-exception p0

    .line 1773
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_6
    return-object v0
.end method

.method public static getExternalStorageDirectories1(Landroid/content/Context;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1627
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getExternalFilesDirs(Landroid/content/Context;Ljava/lang/String;)[Ljava/io/File;

    move-result-object p0

    .line 1628
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1629
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p0, v2

    if-eqz v3, :cond_0

    .line 1630
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const-string v5, "files"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1631
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getFileExtension(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 592
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 596
    const-string v0, "getFileExtension 1"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 597
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 600
    :cond_0
    const-string v1, "fb2.zip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 601
    const-string p0, "fb2"

    return-object p0

    .line 604
    :cond_1
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 605
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 607
    :cond_2
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    return-object v0

    .line 612
    :cond_3
    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method public static getFileFilter()Ljava/io/FileFilter;
    .locals 1

    .line 644
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->filter:Ljava/io/FileFilter;

    return-object v0
.end method

.method public static getFileName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 630
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 631
    const-string p0, ""

    return-object p0

    .line 633
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 637
    :cond_1
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-object p0
.end method

.method public static getFileNameWithoutExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 619
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object p0

    :cond_0
    const/4 v1, 0x0

    .line 622
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMimeType(Ljava/io/File;)Ljava/lang/String;
    .locals 0

    .line 1113
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 1114
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMimeType(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "."

    .line 1120
    :try_start_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1121
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1123
    sget-object v2, Lcom/foobnix/pdf/info/ExtUtils;->mimeCache:Ljava/util/Map;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1127
    :cond_0
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object v0

    .line 1128
    invoke-virtual {v0}, Lorg/ebookdroid/BookType;->getFirstMimeTime()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1131
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "application/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1133
    :goto_0
    const-string p0, "getMimeType"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getMimeTypeByUri(Landroid/net/Uri;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 451
    :try_start_0
    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "content"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->context:Landroid/content/Context;

    if-eqz v1, :cond_0

    .line 452
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 453
    invoke-virtual {v1, p0}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    .line 456
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 457
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_1
    return-object v0

    :catch_0
    move-exception p0

    const/4 v1, 0x0

    .line 460
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static getSDPath()Ljava/lang/String;
    .locals 6

    const/16 v0, 0x1f

    .line 1639
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/storage/sdcard1"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "/storage/extsdcard"

    aput-object v4, v1, v2

    const/4 v2, 0x2

    const-string v4, "/storage/extSdCard"

    aput-object v4, v1, v2

    const/4 v2, 0x3

    const-string v4, "/storage/sdcard0/external_sdcard"

    aput-object v4, v1, v2

    const/4 v2, 0x4

    const-string v4, "/storage/external_SD"

    aput-object v4, v1, v2

    const/4 v2, 0x5

    const-string v4, "/storage/ext_sd"

    aput-object v4, v1, v2

    const/4 v2, 0x6

    const-string v4, "/storage/removable/sdcard1"

    aput-object v4, v1, v2

    const/4 v2, 0x7

    const-string v4, "/data/sdext"

    aput-object v4, v1, v2

    const/16 v2, 0x8

    const-string v4, "/data/sdext2"

    aput-object v4, v1, v2

    const/16 v2, 0x9

    const-string v4, "/data/sdext3"

    aput-object v4, v1, v2

    const/16 v2, 0xa

    const-string v4, "/data/sdext4"

    aput-object v4, v1, v2

    const/16 v2, 0xb

    const-string v4, "/removable/microsd"

    aput-object v4, v1, v2

    const/16 v2, 0xc

    const-string v4, "/Removable/MicroSD"

    aput-object v4, v1, v2

    const/16 v2, 0xd

    const-string v4, "/emmc"

    aput-object v4, v1, v2

    const/16 v2, 0xe

    const-string v4, "/sdcard/sd"

    aput-object v4, v1, v2

    const/16 v2, 0xf

    const-string v4, "/mnt/extsdcard"

    aput-object v4, v1, v2

    const/16 v2, 0x10

    const-string v4, "/mnt/sdcard/external_sd"

    aput-object v4, v1, v2

    const/16 v2, 0x11

    const-string v4, "/mnt/external_sd"

    aput-object v4, v1, v2

    const/16 v2, 0x12

    const-string v4, "/mnt/emmc"

    aput-object v4, v1, v2

    const/16 v2, 0x13

    const-string v4, "/mnt/media_rw/sdcard1"

    aput-object v4, v1, v2

    const/16 v2, 0x14

    const-string v4, "/mnt/sdcard/bpemmctest"

    aput-object v4, v1, v2

    const/16 v2, 0x15

    const-string v4, "/mnt/sdcard/_ExternalSD"

    aput-object v4, v1, v2

    const/16 v2, 0x16

    const-string v4, "/mnt/sdcard-ext"

    aput-object v4, v1, v2

    const/16 v2, 0x17

    const-string v4, "/mnt/Removable/MicroSD"

    aput-object v4, v1, v2

    const/16 v2, 0x18

    const-string v4, "/mnt/external1"

    aput-object v4, v1, v2

    const/16 v2, 0x19

    const-string v4, "/mnt/extsd"

    aput-object v4, v1, v2

    const/16 v2, 0x1a

    const-string v4, "/mnt/usb_storage"

    aput-object v4, v1, v2

    const/16 v2, 0x1b

    const-string v4, "/mnt/extSdCard"

    aput-object v4, v1, v2

    const/16 v2, 0x1c

    const-string v4, "/mnt/UsbDriveA"

    aput-object v4, v1, v2

    const/16 v2, 0x1d

    const-string v4, "/mnt/UsbDriveB"

    aput-object v4, v1, v2

    const/16 v2, 0x1e

    const-string v4, "/mnt/shared"

    aput-object v4, v1, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 1676
    aget-object v2, v1, v3

    .line 1677
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1678
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->canRead()Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getUriProvider(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 2

    .line 1080
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".provider"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p0

    .line 1084
    const-string p1, "getUriProvider"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static declared-synchronized hasTitle(Ljava/lang/String;)Z
    .locals 1

    const-class v0, Lcom/foobnix/pdf/info/ExtUtils;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 685
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 687
    :cond_0
    :try_start_0
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object p0

    invoke-virtual {p0}, Lorg/ebookdroid/BookType;->hasTitle()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static importAllBookmarksFromJson(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;)V
    .locals 2

    .line 1270
    invoke-static {p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->isBookSeriviceIsRunning(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1274
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bookmarks-All-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, ".JSON.txt"

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/ExportSettingsManager;->getSampleJsonConfigName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1275
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFile(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/ExtUtils$12;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/ExtUtils$12;-><init>(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1

    .line 584
    sput-object p0, Lcom/foobnix/pdf/info/ExtUtils;->context:Landroid/content/Context;

    .line 586
    invoke-static {p0}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/ExtUtils;->dateFormat:Ljava/text/DateFormat;

    .line 587
    invoke-static {p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p0

    sput-object p0, Lcom/foobnix/pdf/info/ExtUtils;->timeFormat:Ljava/text/DateFormat;

    .line 588
    invoke-static {}, Lcom/foobnix/pdf/info/ExtUtils;->updateSearchExts()V

    return-void
.end method

.method public static isAudioContent(Ljava/lang/String;)Z
    .locals 3

    .line 409
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 412
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 414
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->AUDIO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 415
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static isContainExt(Ljava/io/File;[Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 512
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 513
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 514
    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, p1, v2

    .line 515
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static isEqualFileNames(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    .line 626
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isExteralSD(Ljava/lang/String;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 362
    :cond_0
    const-string v0, "content:/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isFileArchive(Ljava/io/File;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 562
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 563
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 564
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->archiveExts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 565
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isFileArchive(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 552
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 553
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->archiveExts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 554
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isFontFile(Ljava/lang/String;)Z
    .locals 2

    .line 574
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 575
    sget-object v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontExts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 576
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isImageFile(Ljava/io/File;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 467
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 468
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isImageMime(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 490
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 491
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->imageMimes:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 492
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isImageOrEpub(Ljava/io/File;)Z
    .locals 1

    .line 436
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isImageFile(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isFileArchive(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isImagePath(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 477
    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 478
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->imageExts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 479
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method

.method public static isLibreFile(Ljava/io/File;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 500
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 501
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 502
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->lirbeExt:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 503
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isLibreFile(Ljava/lang/String;)Z
    .locals 3

    .line 524
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 527
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 528
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->lirbeExt:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 529
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method public static isMediaContent(Ljava/lang/String;)Z
    .locals 4

    .line 390
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 393
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 395
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->AUDIO:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 396
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v3

    .line 400
    :cond_2
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->video:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 401
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v3

    :cond_4
    return v1
.end method

.method public static isMounted(Ljava/io/File;)Z
    .locals 1

    .line 1686
    const-string v0, "mounted"

    invoke-static {p0}, Landroidx/core/os/EnvironmentCompat;->getStorageState(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static declared-synchronized isNoMetaFomat(Ljava/lang/String;)Z
    .locals 3

    const-class v0, Lcom/foobnix/pdf/info/ExtUtils;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 704
    monitor-exit v0

    return v1

    .line 706
    :cond_0
    :try_start_0
    sget-object v2, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->RTF:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->HTML:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->MHT:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    .line 707
    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    .line 706
    :cond_2
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isNoTextLayerForamt(Ljava/lang/String;)Z
    .locals 1

    .line 444
    sget-object v0, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lorg/ebookdroid/BookType;->TIFF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isNotSupportedFile(Ljava/io/File;)Z
    .locals 0

    .line 432
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/ebookdroid/BookType;->isSupportedExtByPath(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isNotValidFile(Ljava/io/File;)Z
    .locals 0

    .line 745
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/io/File;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isOtherBookFormat(Ljava/io/File;)Z
    .locals 1

    .line 440
    sget-object v0, Lcom/foobnix/model/AppState;->OTHER_BOOK_EXT:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->isContainExt(Ljava/io/File;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/foobnix/model/AppState;->LIBRE_EXT:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->isContainExt(Ljava/io/File;[Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isOtherFile(Ljava/io/File;)Z
    .locals 2

    if-eqz p0, :cond_1

    .line 537
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 538
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 539
    sget-object v0, Lcom/foobnix/pdf/info/ExtUtils;->otherExts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 540
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isTextFomat(Landroid/content/Intent;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 669
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 673
    :cond_0
    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 670
    :cond_1
    :goto_0
    const-string p0, "intent or data or path is null"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "isTextFomat"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized isTextFomat(Ljava/lang/String;)Z
    .locals 1

    const-class v0, Lcom/foobnix/pdf/info/ExtUtils;

    monitor-enter v0

    if-nez p0, :cond_0

    .line 678
    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 680
    :cond_0
    :try_start_0
    invoke-static {p0}, Lorg/ebookdroid/BookType;->getByUri(Ljava/lang/String;)Lorg/ebookdroid/BookType;

    move-result-object p0

    invoke-virtual {p0}, Lorg/ebookdroid/BookType;->isTextFormat()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static isValidFile(Landroid/net/Uri;)Z
    .locals 2

    .line 763
    const-string v0, "getScheme()"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p0, :cond_1

    .line 764
    const-string v0, "content"

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidFile(Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 752
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    if-eqz p0, :cond_2

    .line 755
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public static isValidFile(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 759
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static declared-synchronized isZip(Ljava/io/File;)Z
    .locals 1

    const-class v0, Lcom/foobnix/pdf/info/ExtUtils;

    monitor-enter v0

    .line 691
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized isZip(Ljava/lang/String;)Z
    .locals 4

    const-class v0, Lcom/foobnix/pdf/info/ExtUtils;

    monitor-enter v0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    .line 696
    monitor-exit v0

    return v1

    .line 698
    :cond_0
    :try_start_0
    sget-object v2, Lorg/ebookdroid/BookType;->ZIP:Lorg/ebookdroid/BookType;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lorg/ebookdroid/BookType;->OKULAR:Lorg/ebookdroid/BookType;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 699
    :cond_1
    invoke-static {p0}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    const/4 v1, 0x1

    :cond_2
    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V
    .locals 5

    .line 316
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 318
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 319
    const-string v0, "openFile isExteralSD"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 320
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->ATTACHMENTS_CACHE_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 321
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 322
    new-instance v1, Ljava/io/File;

    sget-object v3, Lcom/foobnix/ext/CacheZipUtils;->ATTACHMENTS_CACHE_DIR:Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 323
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    .line 325
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-nez p1, :cond_0

    .line 327
    sget p1, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 330
    :cond_0
    invoke-static {p1, v1}, Lcom/foobnix/ext/CacheZipUtils;->copyFile(Ljava/io/InputStream;Ljava/io/File;)V

    .line 331
    const-string p1, "Create-file"

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 333
    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    move-object v0, v1

    .line 338
    :cond_2
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->doifFileExists(Landroid/content/Context;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 340
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 342
    const-string p1, "openFile isExteralSD zip"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 343
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/ext/CacheZipUtils;->isSingleAndSupportEntry(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object p1

    iget-object p1, p1, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 344
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    .line 346
    invoke-static {p0, v0, p1}, Lcom/foobnix/zipmanager/ZipDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    goto :goto_1

    .line 348
    :cond_4
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isNotSupportedFile(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 349
    const-string p1, "openFile isExteralSD isNotSupportedFile"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 350
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_1

    .line 352
    :cond_5
    const-string p1, "openFile isExteralSD normal"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 353
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    :cond_6
    :goto_1
    return-void
.end method

.method private static openHorizontalView(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V
    .locals 3

    .line 1009
    const-string v0, "password"

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 1010
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1013
    :cond_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Landroid/net/Uri;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1014
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1018
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1019
    invoke-static {p1, v1, p3}, Lcom/foobnix/pdf/info/ExtUtils;->checkPlaylisturi(Landroid/net/Uri;Landroid/content/Intent;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1022
    :try_start_0
    sget-object p1, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    move-object p3, p0

    check-cast p3, Landroid/app/Activity;

    .line 1023
    invoke-virtual {p3}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p3

    sget-object v2, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {p3, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1022
    invoke-virtual {v1, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1024
    move-object p1, p0

    check-cast p1, Landroid/app/Activity;

    .line 1025
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1024
    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 p3, 0x0

    .line 1027
    new-array p3, p3, [Ljava/lang/Object;

    invoke-static {p1, p3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-lez p1, :cond_2

    .line 1031
    const-string p1, "p"

    invoke-static {v1, p1, p2}, Lcom/foobnix/android/utils/Intents;->putFloat(Landroid/content/Intent;Ljava/lang/String;F)V

    .line 1033
    :cond_2
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static openPDFInTextReflow(Landroid/app/Activity;Ljava/io/File;ILcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 2

    .line 1376
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isNotValidFile(Ljava/io/File;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    .line 1377
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1381
    :cond_0
    new-instance p2, Lcom/foobnix/pdf/info/ExtUtils$14;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-direct {p2, v1, p0, p1, p3}, Lcom/foobnix/pdf/info/ExtUtils$14;-><init>(Ljava/lang/Boolean;Landroid/app/Activity;Ljava/io/File;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    new-array p0, v0, [Ljava/lang/Object;

    .line 1467
    invoke-virtual {p2, p0}, Lcom/foobnix/pdf/info/ExtUtils$14;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method public static openPDFInTextReflowAsync(Landroid/app/Activity;Ljava/io/File;Landroid/os/Handler;)Ljava/io/File;
    .locals 24

    .line 1472
    const-string v1, "data:image/png;base64,"

    const-string v2, "data:image/jpeg;base64,"

    const-string v3, "<image-end>"

    const-string v4, "<image-begin>"

    const-string v5, ""

    .line 0
    const-string v0, "temp-dir-"

    const/4 v7, 0x0

    .line 1472
    :try_start_0
    new-instance v8, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget-object v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 1473
    new-instance v8, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v9

    iget-object v9, v9, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_5

    if-nez v0, :cond_0

    .line 1475
    :try_start_1
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move v2, v7

    const/16 v16, 0x0

    goto/16 :goto_9

    .line 1477
    :cond_0
    :try_start_2
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_5

    .line 1482
    :goto_0
    :try_start_3
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v9, "password"

    invoke-virtual {v0, v9}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    if-nez v0, :cond_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 1487
    :try_start_4
    new-array v9, v7, [Ljava/lang/Object;

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_1
    move-object v0, v5

    .line 1490
    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lorg/ebookdroid/BookType;->getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object v9

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10, v0}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    .line 1492
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getOutline()Ljava/util/List;

    move-result-object v9

    .line 1494
    new-instance v10, Ljava/io/File;

    const-string v11, "temp-reflow.html"

    invoke-direct {v10, v8, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_5

    .line 1496
    :try_start_5
    new-instance v11, Ljava/io/FileWriter;

    invoke-direct {v11, v10}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 1497
    new-instance v12, Ljava/io/BufferedWriter;

    invoke-direct {v12, v11}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 1498
    const-string v13, "<html>"

    invoke-virtual {v12, v13}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1499
    const-string v13, "<head><meta charset=\"utf-8\"/></head>"

    invoke-virtual {v12, v13}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1500
    const-string v13, "<body>"

    invoke-virtual {v12, v13}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1502
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_5

    move v14, v7

    move v15, v14

    :goto_2
    if-ge v14, v13, :cond_7

    const/16 v16, 0x0

    .line 1506
    :try_start_6
    const-string v6, "Extract page"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    filled-new-array/range {v17 .. v17}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1507
    invoke-interface {v0, v14}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v6

    .line 1508
    invoke-interface {v6}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTMLWithImages()Ljava/lang/String;

    move-result-object v7

    move-object/from16 p0, v0

    .line 1510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v6

    const-string v6, "<a id=\""

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\"></a>"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1512
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->replacePDFEndLine(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1514
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    :goto_3
    if-ltz v6, :cond_5

    .line 1516
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget-boolean v7, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    if-nez v7, :cond_2

    .line 1517
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    invoke-static {v6}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 1518
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    goto/16 :goto_5

    :cond_2
    add-int/lit8 v15, v15, 0x1

    .line 1522
    const-string v7, "Extract image"

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    move-object/from16 v19, v10

    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v7, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1523
    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v7

    .line 1525
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v10

    add-int/2addr v10, v6

    invoke-virtual {v0, v10, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    .line 1527
    invoke-virtual {v10, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_3

    .line 1528
    const-string v18, ".jpg"

    .line 1529
    invoke-virtual {v10, v2, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 1530
    :cond_3
    invoke-virtual {v10, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v18

    if-eqz v18, :cond_4

    .line 1531
    const-string v18, ".png"

    .line 1532
    invoke-virtual {v10, v1, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v10

    goto :goto_4

    .line 1534
    :cond_4
    const-string v18, ".none"

    :goto_4
    move-object/from16 v20, v18

    move-object/from16 v18, v1

    move-object/from16 v1, v20

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    const/4 v2, 0x0

    .line 1542
    invoke-static {v10, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    .line 1544
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1546
    const-string v2, "Extract-mime"

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v22

    move-object/from16 v23, v5

    add-int/lit8 v5, v22, -0xa

    move/from16 v22, v7

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v10, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1548
    new-instance v2, Ljava/io/FileOutputStream;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v8, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1549
    invoke-virtual {v2, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 1550
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 1552
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "<img src=\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1553
    invoke-virtual/range {v21 .. v21}, Ljava/lang/String;->length()I

    move-result v2

    add-int v7, v22, v2

    .line 1552
    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1554
    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    .line 1555
    const-string v1, "startImage"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move-object/from16 v1, v18

    move-object/from16 v10, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move-object/from16 v5, v23

    goto/16 :goto_3

    :cond_5
    :goto_5
    move-object/from16 v18, v1

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move-object/from16 v23, v5

    move-object/from16 v19, v10

    .line 1563
    invoke-virtual {v12, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1564
    invoke-interface/range {v17 .. v17}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 1565
    const-string v0, "Extract page end1"

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    add-int/lit8 v14, v14, 0x1

    mul-int/lit8 v0, v14, 0x64

    .line 1566
    div-int/2addr v0, v13

    move-object/from16 v1, p2

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 1568
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget-boolean v0, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    if-nez v0, :cond_6

    .line 1569
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 1570
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    goto :goto_6

    :cond_6
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v10, v19

    move-object/from16 v2, v20

    move-object/from16 v3, v21

    move-object/from16 v5, v23

    const/4 v7, 0x0

    goto/16 :goto_2

    :cond_7
    move-object/from16 p0, v0

    move-object/from16 v19, v10

    const/16 v16, 0x0

    .line 1574
    :goto_6
    invoke-interface/range {p0 .. p0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 1576
    const-string v0, "</body></html>"

    invoke-virtual {v12, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1577
    invoke-virtual {v12}, Ljava/io/BufferedWriter;->flush()V

    .line 1578
    invoke-virtual {v12}, Ljava/io/BufferedWriter;->close()V

    .line 1579
    invoke-virtual {v11}, Ljava/io/FileWriter;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_4

    .line 1584
    :try_start_7
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1585
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-reflow.epub"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1586
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1587
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1590
    :cond_8
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    .line 1592
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v0, v2, v1, v9}, Lcom/foobnix/ext/Fb2Extractor;->convertFolderToEpub(Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Z

    .line 1594
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 1595
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 1597
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget-boolean v1, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    if-nez v1, :cond_9

    .line 1598
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1599
    const-string v1, "Delete temp file"

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1602
    :cond_9
    const-string v1, "openPDFInTextReflow"

    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0

    :catch_2
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    const/16 v16, 0x0

    :goto_7
    const/4 v2, 0x0

    .line 1581
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_4

    return-object v16

    :catch_4
    move-exception v0

    goto :goto_8

    :catch_5
    move-exception v0

    const/16 v16, 0x0

    :goto_8
    const/4 v2, 0x0

    .line 1605
    :goto_9
    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v16
.end method

.method public static openWith(Landroid/content/Context;Ljava/io/File;)V
    .locals 1

    .line 1068
    :try_start_0
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->createOpenFileIntent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 1070
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1071
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static readableFileSize(J)Ljava/lang/String;
    .locals 1

    .line 734
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0, p0, p1}, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p0

    const-string p1, " "

    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static removeNotFound(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 1897
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1898
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1899
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    .line 1900
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1901
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static removeReadBooks(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 1868
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    if-eqz v0, :cond_1

    .line 1869
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 1870
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1871
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/dao2/FileMeta;

    .line 1872
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getIsRecentProgress()Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isHideReadBook-progress"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1873
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getIsRecentProgress()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getIsRecentProgress()Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    .line 1874
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static sendAllBookmarksTo(Landroid/app/Activity;)V
    .locals 6

    .line 1217
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/BookmarksData;->getAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 1218
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1219
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/model/AppBookmark;

    .line 1220
    invoke-virtual {v2}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1223
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1224
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1226
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1228
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 1229
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x1

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/model/AppBookmark;

    add-int/lit8 v5, v3, 0x1

    .line 1230
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%s. %s\n"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v5

    goto :goto_1

    .line 1234
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x10000000

    .line 1235
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1236
    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1237
    const-string v2, "android.intent.extra.TEXT"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1238
    sget v0, Lcom/foobnix/pdf/info/R$string;->export_bookmarks:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static sendBookmarksTo(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 1190
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/io/File;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 1191
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1195
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 1197
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v3, 0x10000000

    .line 1198
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1199
    const-string v3, "text/plain"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz v0, :cond_2

    .line 1201
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 1202
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1204
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, "\n\n"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/model/AppBookmark;

    add-int/lit8 v4, v1, 0x1

    .line 1207
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%s. %s\n"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v1, v4

    goto :goto_0

    .line 1209
    :cond_1
    const-string p1, "android.intent.extra.TEXT"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1212
    :cond_2
    sget p1, Lcom/foobnix/pdf/info/R$string;->export_bookmarks:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static sendFileTo(Landroid/app/Activity;Ljava/io/File;)V
    .locals 6

    .line 1089
    const-string v0, ""

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/io/File;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 1090
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 1094
    :try_start_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.SEND"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1096
    const-string v4, "android.intent.extra.EMAIL"

    new-array v5, v2, [Ljava/lang/String;

    aput-object v0, v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 1097
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getMimeType(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1098
    const-string v4, "android.intent.extra.STREAM"

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->getUriProvider(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1099
    const-string p1, "android.intent.extra.SUBJECT"

    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1100
    const-string p1, "android.intent.extra.TEXT"

    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1102
    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 p1, 0x2

    .line 1103
    invoke-virtual {v3, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p1, 0x10000000

    .line 1104
    invoke-virtual {v3, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1105
    sget p1, Lcom/foobnix/pdf/info/R$string;->send_file_to:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1107
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1108
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static sharePage(Landroid/app/Activity;Ljava/io/File;ILjava/lang/String;)V
    .locals 4

    .line 1143
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->fileToDelete:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1144
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->fileToDelete:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1147
    :cond_0
    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1148
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    mul-double/2addr v0, v2

    double-to-int v0, v0

    const/4 v1, 0x1

    invoke-static {p3, p2, v0, v1}, Lcom/foobnix/pdf/info/IMG;->toUrl(Ljava/lang/String;IIZ)Ljava/lang/String;

    move-result-object p3

    .line 1152
    :cond_1
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p3

    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$10;

    invoke-direct {v0, p1, p2, p0}, Lcom/foobnix/pdf/info/ExtUtils$10;-><init>(Ljava/io/File;ILandroid/app/Activity;)V

    invoke-virtual {p3, v0}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    return-void
.end method

.method public static sharePage(Lcom/foobnix/pdf/info/wrapper/DocumentController;I)V
    .locals 2

    .line 1138
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/PageUrl;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p1, p0}, Lcom/foobnix/pdf/info/ExtUtils;->sharePage(Landroid/app/Activity;Ljava/io/File;ILjava/lang/String;)V

    return-void
.end method

.method public static showDocumentInner(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V
    .locals 5

    .line 964
    const-string v0, "password"

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Landroid/net/Uri;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 965
    sget p1, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 968
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v1, v2, p3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "showDocumentWithoutDialog2"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 970
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 971
    invoke-static {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/ExtUtils;->openHorizontalView(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    return-void

    .line 975
    :cond_1
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 977
    :try_start_0
    sget-object v2, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    move-object v3, p0

    check-cast v3, Landroid/app/Activity;

    .line 978
    invoke-virtual {v3}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    sget-object v4, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 977
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 979
    move-object v2, p0

    check-cast v2, Landroid/app/Activity;

    .line 980
    invoke-virtual {v2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 979
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_2

    .line 983
    const-string v0, "p"

    invoke-static {v1, v0, p2}, Lcom/foobnix/android/utils/Intents;->putFloat(Landroid/content/Intent;Ljava/lang/String;F)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p2

    const/4 v0, 0x0

    .line 986
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 988
    :cond_2
    :goto_0
    invoke-static {p1, v1, p3}, Lcom/foobnix/pdf/info/ExtUtils;->checkPlaylisturi(Landroid/net/Uri;Landroid/content/Intent;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 990
    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 949
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    return-void
.end method

.method public static showDocumentWithoutDialog2(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V
    .locals 1

    .line 956
    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$9;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/foobnix/pdf/info/ExtUtils$9;-><init>(Landroid/content/Context;Landroid/net/Uri;FLjava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z
    .locals 15

    move-object/from16 v9, p1

    const/4 v10, 0x0

    if-nez p0, :cond_0

    return v10

    .line 772
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isPrefFormatMode:Z

    const/4 v2, 0x2

    const/4 v11, 0x3

    const/4 v3, 0x0

    const/4 v12, 0x1

    if-eqz v0, :cond_3

    .line 774
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 776
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->prefScrollMode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 777
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput v12, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 778
    invoke-static {p0, v9, v3}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return v12

    .line 780
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->prefBookMode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 781
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput v2, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 782
    invoke-static {p0, v9, v3}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return v12

    .line 784
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->prefMusicianMode:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 785
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput v11, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 786
    invoke-static {p0, v9, v3}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return v12

    .line 790
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isRememberMode:Z

    if-eqz v0, :cond_4

    .line 791
    invoke-static {p0, v9, v3}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return v12

    .line 795
    :cond_4
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v4, Lcom/foobnix/pdf/info/R$layout;->choose_mode_dialog:I

    invoke-virtual {v0, v4, v3, v10}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v13

    .line 797
    sget v0, Lcom/foobnix/pdf/info/R$id;->vertical:I

    invoke-virtual {v13, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 798
    sget v0, Lcom/foobnix/pdf/info/R$id;->horizontal:I

    invoke-virtual {v13, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    .line 799
    sget v0, Lcom/foobnix/pdf/info/R$id;->music:I

    invoke-virtual {v13, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Landroid/widget/TextView;

    .line 801
    sget v0, Lcom/foobnix/pdf/info/R$id;->verticalEdit:I

    invoke-virtual {v13, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 802
    sget v3, Lcom/foobnix/pdf/info/R$id;->horizontalEdit:I

    invoke-virtual {v13, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 803
    sget v4, Lcom/foobnix/pdf/info/R$id;->musicEdit:I

    invoke-virtual {v13, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 805
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-object v8, v8, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {v0, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 806
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-object v8, v8, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {v3, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 807
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-object v8, v8, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 809
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v14, "\u2460 "

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v14

    iget-object v14, v14, Lcom/foobnix/model/AppState;->nameVerticalMode:Ljava/lang/String;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 810
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v14, "\u2461 "

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v14

    iget-object v14, v14, Lcom/foobnix/model/AppState;->nameHorizontalMode:Ljava/lang/String;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v14, "\u24c2 "

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v14

    iget-object v14, v14, Lcom/foobnix/model/AppState;->nameMusicianMode:Ljava/lang/String;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 813
    new-array v8, v11, [Landroid/view/View;

    aput-object v0, v8, v10

    aput-object v3, v8, v12

    aput-object v4, v8, v2

    invoke-static {v8}, Lcom/foobnix/android/utils/Views;->gone([Landroid/view/View;)V

    .line 815
    sget v2, Lcom/foobnix/pdf/info/R$id;->editNames:I

    invoke-virtual {v13, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v8, v2

    check-cast v8, Landroid/widget/TextView;

    .line 816
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-object v2, v0

    .line 818
    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$2;

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/ExtUtils$2;-><init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 838
    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$3;

    move-object v1, v6

    move-object v6, v5

    move-object v5, v8

    move-object v8, v7

    move-object v7, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, p0

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/pdf/info/ExtUtils$3;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object v2, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 894
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 895
    sget v2, Lcom/foobnix/pdf/info/R$string;->select_the_reading_mode:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 897
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v2, v11, :cond_5

    .line 898
    new-array v2, v12, [Landroid/view/View;

    aput-object v13, v2, v10

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    .line 901
    :cond_5
    invoke-virtual {v0, v13}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 902
    invoke-virtual {v0, v12}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 903
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 905
    new-instance v2, Lcom/foobnix/pdf/info/ExtUtils$4;

    invoke-direct {v2, v0, p0, v9}, Lcom/foobnix/pdf/info/ExtUtils$4;-><init>(Landroid/app/AlertDialog;Landroid/content/Context;Ljava/io/File;)V

    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 912
    new-instance v2, Lcom/foobnix/pdf/info/ExtUtils$5;

    invoke-direct {v2, v0, p0, v9}, Lcom/foobnix/pdf/info/ExtUtils$5;-><init>(Landroid/app/AlertDialog;Landroid/content/Context;Ljava/io/File;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 920
    new-instance v2, Lcom/foobnix/pdf/info/ExtUtils$6;

    invoke-direct {v2, v0, p0, v9}, Lcom/foobnix/pdf/info/ExtUtils$6;-><init>(Landroid/app/AlertDialog;Landroid/content/Context;Ljava/io/File;)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 928
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v2

    if-eqz v2, :cond_6

    .line 929
    sget v2, Lcom/foobnix/pdf/info/R$id;->music:I

    invoke-virtual {v13, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 931
    :cond_6
    sget v2, Lcom/foobnix/pdf/info/R$id;->checkBoxRemember:I

    invoke-virtual {v13, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 932
    new-instance v3, Lcom/foobnix/pdf/info/ExtUtils$7;

    invoke-direct {v3}, Lcom/foobnix/pdf/info/ExtUtils$7;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 938
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->pauseRequests(Landroid/content/Context;)V

    .line 939
    new-instance v2, Lcom/foobnix/pdf/info/ExtUtils$8;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/ExtUtils$8;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    return v12
.end method

.method public static updateSearchExts()V
    .locals 3

    .line 226
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 227
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 229
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportPDF:Z

    if-eqz v1, :cond_0

    .line 230
    const-string v1, ".pdf"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportXPS:Z

    if-eqz v1, :cond_1

    .line 233
    const-string v1, ".xps"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 236
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportEPUB:Z

    if-eqz v1, :cond_2

    .line 237
    const-string v1, ".epub"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 238
    const-string v1, ".ePub"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 241
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportDJVU:Z

    if-eqz v1, :cond_3

    .line 242
    const-string v1, ".djvu"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 244
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportDOCX:Z

    const-string v2, ".docx"

    if-eqz v1, :cond_4

    .line 245
    const-string v1, ".doc"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->isDOCXSupported:Z

    if-eqz v1, :cond_4

    .line 247
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportODT:Z

    if-eqz v1, :cond_5

    .line 252
    const-string v1, ".odt"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportRTF:Z

    if-eqz v1, :cond_6

    .line 256
    const-string v1, ".rtf"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportZIP:Z

    if-nez v1, :cond_6

    .line 259
    const-string v1, ".rtf.zip"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 263
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportFB2:Z

    if-eqz v1, :cond_7

    .line 264
    const-string v1, ".fb2"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 265
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportZIP:Z

    if-nez v1, :cond_7

    .line 266
    const-string v1, ".fb2.zip"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 269
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportTXT:Z

    if-eqz v1, :cond_8

    .line 270
    const-string v1, ".txt"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 271
    const-string v1, ".html"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 272
    const-string v1, ".xhtml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    const-string v1, ".mhtml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 274
    const-string v1, ".shtml"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 275
    const-string v1, ".md"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportZIP:Z

    if-nez v1, :cond_8

    .line 277
    const-string v1, ".txt.zip"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 281
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportMOBI:Z

    if-eqz v1, :cond_9

    .line 282
    const-string v1, ".mobi"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 283
    const-string v1, ".azw"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    const-string v1, ".azw3"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 286
    :cond_9
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportCBZ:Z

    if-eqz v1, :cond_a

    .line 287
    const-string v1, ".cbz"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    if-nez v1, :cond_a

    .line 289
    const-string v1, ".cbr"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    :cond_a
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportZIP:Z

    if-eqz v1, :cond_b

    .line 293
    const-string v1, ".zip"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 294
    const-string v1, ".okular"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 296
    :cond_b
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportArch:Z

    if-eqz v1, :cond_c

    .line 297
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->archiveExts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 299
    :cond_c
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->supportOther:Z

    if-eqz v1, :cond_d

    .line 300
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->otherExts:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 301
    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->lirbeExt:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 302
    const-string v1, ".prc"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    const-string v1, ".pdb"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->isDOCXSupported:Z

    if-nez v1, :cond_d

    .line 305
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    :cond_d
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 310
    sget-object v2, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 311
    sget-object v2, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_e
    return-void
.end method

.method public static upperCaseFirst(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 424
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    .line 425
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 426
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method
