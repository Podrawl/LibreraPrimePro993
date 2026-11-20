.class public Lcom/foobnix/opds/SamlibOPDS;
.super Ljava/lang/Object;
.source "SamlibOPDS.java"


# static fields
.field private static final AUTHORS:Ljava/lang/String; = "?authors"

.field private static final AUTHORS_BOOKS:Ljava/lang/String; = "?AUTHORS_BOOKS"

.field private static final AUTHORS_LIST:Ljava/lang/String; = "?AUTHORS_LIST"

.field private static final BOOK:Ljava/lang/String; = "?BOOK"

.field private static final FORM:Ljava/lang/String; = "?form"

.field private static final GENRE:Ljava/lang/String; = "?genre"

.field public static final LIBRERA_MOBI:Ljava/lang/String; = "?from=librera.mobi"

.field private static final ROOT:Ljava/lang/String; = "http://samlib.ru"

.field public static final ROOT_AWARDS:Ljava/lang/String; = "My:Awards"

.field public static final ROOT_FAVORITES:Ljava/lang/String; = "My:Favorites"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static aLink(Lorg/jsoup/nodes/Element;)Lcom/foobnix/opds/Link;
    .locals 4

    .line 473
    invoke-virtual {p0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/opds/SamlibOPDS;->filterAuthror(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 474
    const-string v1, "href"

    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\""

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 475
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 477
    new-instance v1, Lcom/foobnix/opds/Link;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "http://samlib.ru"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "application/atom+xml;subline"

    invoke-direct {v1, p0, v2, v0}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static filterAuthror(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 468
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v0, "\u00a9 Copyright"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getAuthors()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/a/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0410"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/b/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0411"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 153
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/w/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0412"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 154
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/g/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0413"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/d/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0414"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/e/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0415"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/e/index_yo.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0401"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/z/index_zh.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0416"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/z/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0417"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 160
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/i/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0418"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/j/index_ij.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0419"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/k/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041a"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/l/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041b"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/m/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041c"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 165
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/n/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041d"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/o/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041e"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 167
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/p/?AUTHORS_LIST"

    const-string/jumbo v3, "\u041f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/r/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0420"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/s/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0421"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/t/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0422"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/u/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0423"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/f/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0424"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/h/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0425"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/c/?AUTHORS_LIST"

    const-string/jumbo v3, "\u0426"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/c/index_ch.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0427"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 176
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/s/index_sh.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0428"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/s/index_sw.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u0429"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u042a"

    const-string v3, "http://samlib.ru/x/?AUTHORS_LIST"

    invoke-direct {v1, v3, v2}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/y/?AUTHORS_LIST"

    const-string/jumbo v4, "\u042b"

    invoke-direct {v1, v2, v4}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u042c"

    invoke-direct {v1, v3, v2}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 181
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/e/index_ae.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u042d"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 182
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/j/index_ju.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u042e"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 183
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/j/index_ja.shtml?AUTHORS_LIST"

    const-string/jumbo v3, "\u042f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 184
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/0/index_0.shtml+AUTHORS_LIST"

    const-string v3, "0"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/1/index_1.shtml?AUTHORS_LIST"

    const-string v3, "1"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 186
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v4, "http://samlib.ru//index_.shtml?AUTHORS_LIST"

    const-string v5, ""

    invoke-direct {v1, v4, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 187
    new-instance v1, Lcom/foobnix/opds/Entry;

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 188
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/2/index_2.shtml?AUTHORS_LIST"

    const-string v3, "2"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/3/index_3.shtml?AUTHORS_LIST"

    const-string v3, "3"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 190
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/4/index_4.shtml?AUTHORS_LIST"

    const-string v3, "4"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 191
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/5/index_5.shtml?AUTHORS_LIST"

    const-string v3, "5"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/6/index_6.shtml?AUTHORS_LIST"

    const-string v3, "6"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/7/index_7.shtml?AUTHORS_LIST"

    const-string v3, "7"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/8/index_8.shtml?AUTHORS_LIST"

    const-string v3, "8"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 195
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/9/index_9.shtml?AUTHORS_LIST"

    const-string v3, "9"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/a/index_a.shtml?AUTHORS_LIST"

    const-string v3, "A"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/b/index_b.shtml?AUTHORS_LIST"

    const-string v3, "B"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/c/index_c.shtml?AUTHORS_LIST"

    const-string v3, "C"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 199
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/d/index_d.shtml?AUTHORS_LIST"

    const-string v3, "D"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/e/index_e.shtml?AUTHORS_LIST"

    const-string v3, "E"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 201
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/f/index_f.shtml?AUTHORS_LIST"

    const-string v3, "F"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 202
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/g/index_g.shtml?AUTHORS_LIST"

    const-string v3, "G"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 203
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/h/index_h.shtml?AUTHORS_LIST"

    const-string v3, "H"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/i/index_i.shtml?AUTHORS_LIST"

    const-string v3, "I"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/j/index_j.shtml?AUTHORS_LIST"

    const-string v3, "J"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/k/index_k.shtml?AUTHORS_LIST"

    const-string v3, "K"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 207
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/l/index_l.shtml?AUTHORS_LIST"

    const-string v3, "L"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/m/index_m.shtml?AUTHORS_LIST"

    const-string v3, "M"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/n/index_n.shtml?AUTHORS_LIST"

    const-string v3, "N"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/o/index_o.shtml?AUTHORS_LIST"

    const-string v3, "O"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/p/index_p.shtml?AUTHORS_LIST"

    const-string v3, "P"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/q/index_q.shtml?AUTHORS_LIST"

    const-string v3, "Q"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 213
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/r/index_r.shtml?AUTHORS_LIST"

    const-string v3, "R"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/s/index_s.shtml?AUTHORS_LIST"

    const-string v3, "S"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/t/index_t.shtml?AUTHORS_LIST"

    const-string v3, "T"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/u/index_u.shtml?AUTHORS_LIST"

    const-string v3, "U"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/v/index_v.shtml?AUTHORS_LIST"

    const-string v3, "V"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 218
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/w/index_w.shtml?AUTHORS_LIST"

    const-string v3, "W"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/x/index_x.shtml?AUTHORS_LIST"

    const-string v3, "X"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/y/index_y.shtml?AUTHORS_LIST"

    const-string v3, "Y"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 221
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/z/index_z.shtml?AUTHORS_LIST"

    const-string v3, "Z"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static getForms()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 128
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_1-1.shtml"

    const-string/jumbo v3, "\u0420\u043e\u043c\u0430\u043d"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_2-1.shtml"

    const-string/jumbo v3, "\u041f\u043e\u0432\u0435\u0441\u0442\u044c"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_16-1.shtml"

    const-string/jumbo v3, "\u0413\u043b\u0430\u0432\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_10-1.shtml"

    const-string/jumbo v3, "\u0421\u0431\u043e\u0440\u043d\u0438\u043a \u0440\u0430\u0441\u0441\u043a\u0430\u0437\u043e\u0432"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_3-1.shtml"

    const-string/jumbo v3, "\u0420\u0430\u0441\u0441\u043a\u0430\u0437"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_11-1.shtml"

    const-string/jumbo v3, "\u041f\u043e\u044d\u043c\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_7-1.shtml"

    const-string/jumbo v3, "\u0421\u0431\u043e\u0440\u043d\u0438\u043a \u0441\u0442\u0438\u0445\u043e\u0432"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_6-1.shtml"

    const-string/jumbo v3, "\u0421\u0442\u0438\u0445\u043e\u0442\u0432\u043e\u0440\u0435\u043d\u0438\u0435"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_13-1.shtml"

    const-string/jumbo v3, "\u042d\u0441\u0441\u0435"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_4-1.shtml"

    const-string/jumbo v3, "\u041e\u0447\u0435\u0440\u043a"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 138
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_5-1.shtml"

    const-string/jumbo v3, "\u0421\u0442\u0430\u0442\u044c\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_17-1.shtml"

    const-string/jumbo v3, "\u041c\u043e\u043d\u043e\u0433\u0440\u0430\u0444\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 140
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_18-1.shtml"

    const-string/jumbo v3, "\u0421\u043f\u0440\u0430\u0432\u043e\u0447\u043d\u0438\u043a"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_12-1.shtml"

    const-string/jumbo v3, "\u041f\u0435\u0441\u043d\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_15-1.shtml"

    const-string/jumbo v3, "\u041d\u043e\u0432\u0435\u043b\u043b\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_9-1.shtml"

    const-string/jumbo v3, "\u041f\u044c\u0435\u0441\u0430; \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0439"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_8-1.shtml"

    const-string/jumbo v3, "\u041c\u0438\u043d\u0438\u0430\u0442\u044e\u0440\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/type/index_type_14-1.shtml"

    const-string/jumbo v3, "\u0418\u043d\u0442\u0435\u0440\u0432\u044c\u044e"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static getGenres()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 89
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_5-1.shtml"

    const-string/jumbo v3, "\u041f\u0440\u043e\u0437\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_4-1.shtml"

    const-string/jumbo v3, "\u041f\u043e\u044d\u0437\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 91
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_3-1.shtml"

    const-string/jumbo v3, "\u041b\u0438\u0440\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_19-1.shtml"

    const-string/jumbo v3, "\u041c\u0435\u043c\u0443\u0430\u0440\u044b"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_26-1.shtml"

    const-string/jumbo v3, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_29-1.shtml"

    const-string/jumbo v3, "\u0414\u0435\u0442\u0441\u043a\u0430\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_2-1.shtml"

    const-string/jumbo v3, "\u0414\u0435\u0442\u0435\u043a\u0442\u0438\u0432"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_25-1.shtml"

    const-string/jumbo v3, "\u041f\u0440\u0438\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_1-1.shtml"

    const-string/jumbo v3, "\u0424\u0430\u043d\u0442\u0430\u0441\u0442\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 98
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_24-1.shtml"

    const-string/jumbo v3, "\u0424\u044d\u043d\u0442\u0435\u0437\u0438"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 99
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_22-1.shtml"

    const-string/jumbo v3, "\u041a\u0438\u0431\u0435\u0440\u043f\u0430\u043d\u043a"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 100
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_35-1.shtml"

    const-string/jumbo v3, "\u0424\u0430\u043d\u0444\u0438\u043a"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_11-1.shtml"

    const-string/jumbo v3, "\u041f\u0443\u0431\u043b\u0438\u0446\u0438\u0441\u0442\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_32-1.shtml"

    const-string/jumbo v3, "\u0421\u043e\u0431\u044b\u0442\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_23-1.shtml"

    const-string/jumbo v3, "\u041b\u0438\u0442\u043e\u0431\u0437\u043e\u0440"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 104
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_9-1.shtml"

    const-string/jumbo v3, "\u041a\u0440\u0438\u0442\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_15-1.shtml"

    const-string/jumbo v3, "\u0424\u0438\u043b\u043e\u0441\u043e\u0444\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_13-1.shtml"

    const-string/jumbo v3, "\u0420\u0435\u043b\u0438\u0433\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 107
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_14-1.shtml"

    const-string/jumbo v3, "\u042d\u0437\u043e\u0442\u0435\u0440\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_18-1.shtml"

    const-string/jumbo v3, "\u041e\u043a\u043a\u0443\u043b\u044c\u0442\u0438\u0437\u043c"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_17-1.shtml"

    const-string/jumbo v3, "\u041c\u0438\u0441\u0442\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_30-1.shtml"

    const-string/jumbo v3, "\u0425\u043e\u0440\u0440\u043e\u0440"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 111
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_28-1.shtml"

    const-string/jumbo v3, "\u041f\u043e\u043b\u0438\u0442\u0438\u043a\u0430"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_12-1.shtml"

    const-string/jumbo v3, "\u041b\u044e\u0431\u043e\u0432\u043d\u044b\u0439 \u0440\u043e\u043c\u0430\u043d"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_20-1.shtml"

    const-string/jumbo v3, "\u0415\u0441\u0442\u0435\u0441\u0442\u0432\u043e\u0437\u043d\u0430\u043d\u0438\u0435"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 114
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_21-1.shtml"

    const-string/jumbo v3, "\u0418\u0437\u043e\u0431\u0440\u0435\u0442\u0430\u0442\u0435\u043b\u044c\u0441\u0442\u0432\u043e"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_8-1.shtml"

    const-string/jumbo v3, "\u042e\u043c\u043e\u0440"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 116
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_27-1.shtml"

    const-string/jumbo v3, "\u0411\u0430\u0439\u043a\u0438"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_31-1.shtml"

    const-string/jumbo v3, "\u041f\u0430\u0440\u043e\u0434\u0438\u0438"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_10-1.shtml"

    const-string/jumbo v3, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434\u044b"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_16-1.shtml"

    const-string/jumbo v3, "\u0421\u043a\u0430\u0437\u043a\u0438"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_6-1.shtml"

    const-string/jumbo v3, "\u0414\u0440\u0430\u043c\u0430\u0442\u0443\u0440\u0433\u0438\u044f"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_33-1.shtml"

    const-string/jumbo v3, "\u041f\u043e\u0441\u0442\u043c\u043e\u0434\u0435\u0440\u043d\u0438\u0437\u043c"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 122
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/janr/index_janr_34-1.shtml"

    const-string v3, "Foreign+Translat"

    invoke-direct {v1, v2, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static getHTTP(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 509
    const-string v0, ""

    :try_start_0
    invoke-static {p0, v0, v0}, Lcom/foobnix/opds/OPDS;->getHttpResponse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static getHome()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/?from=librera.mobi"

    const-string/jumbo v3, "\u041f\u0435\u0440\u0435\u0445\u043e\u0434 \u043d\u0430 \u0441\u0430\u0439\u0442"

    const-string v4, "http://samlib.ru"

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u0418\u0437\u0431\u0440\u0430\u043d\u043d\u043e\u0435"

    const-string/jumbo v3, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u044d\u043a\u0441\u043f\u0435\u0440\u0442\u043e\u0432"

    const-string v4, "http://samlib.ru/rating/expert/"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/rating/top40/"

    const-string/jumbo v3, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u0422\u043e\u043f-40"

    const-string/jumbo v4, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u043f\u043e \u043e\u0446\u0435\u043d\u043a\u0430\u043c"

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string v2, "http://samlib.ru/rating/top100/"

    const-string/jumbo v3, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u0422\u043e\u043f-100"

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u0422\u043e\u043f-30 \u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440\u0430"

    const-string/jumbo v3, "\u0421\u043f\u0438\u0441\u043e\u043a \u043b\u0443\u0447\u0448\u0438\u0445 \u0440\u0430\u0431\u043e\u0442"

    const-string v4, "http://samlib.ru/r/redaktor/rating1.shtml"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u043f\u043e\u0441\u0442\u0443\u043f\u043b\u0435\u043d\u0438\u044f"

    const-string v3, "7 \u0434\u043d\u0435\u0439"

    const-string v4, "http://samlib.ru/short.shtml"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u0416\u0430\u043d\u0440\u044b"

    const-string/jumbo v3, "\u0412\u0441\u0435 \u0436\u0430\u043d\u0440\u044b"

    const-string v4, "http://samlib.ru/?genre"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u0424\u043e\u0440\u043c\u044b"

    const-string/jumbo v3, "\u0412\u0441\u0435 \u0444\u043e\u0440\u043c\u044b"

    const-string v4, "http://samlib.ru/?form"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 61
    new-instance v1, Lcom/foobnix/opds/Entry;

    const-string/jumbo v2, "\u0410\u0432\u0442\u043e\u0440\u044b"

    const-string/jumbo v3, "\u0412\u0441\u0435 \u0430\u0432\u0442\u043e\u0440\u044b"

    const-string v4, "http://samlib.ru/?authors"

    invoke-direct {v1, v4, v2, v3, v5}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static getHomeAwards()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 41
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    const-string v1, "https://www.worldswithoutend.com/books.asp"

    const-string v2, "Book Awards"

    invoke-static {v1, v2}, Lcom/foobnix/opds/Entry;->Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    const-string v1, "https://www.worldswithoutend.com/lists.asp"

    const-string v2, "Book Lists"

    invoke-static {v1, v2}, Lcom/foobnix/opds/Entry;->Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    const-string v1, "https://www.goodreads.com/shelf/show/top-rated"

    const-string v2, "Top Rated Books"

    invoke-static {v1, v2}, Lcom/foobnix/opds/Entry;->Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 46
    const-string v1, "https://www.amazon.com/b?node=8192263011"

    const-string v2, "100 Books from Amazon"

    invoke-static {v1, v2}, Lcom/foobnix/opds/Entry;->Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    const-string v1, "https://issuu.com/"

    const-string v2, "All World Magazines "

    invoke-static {v1, v2}, Lcom/foobnix/opds/Entry;->Home(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/opds/Entry;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public static getSamlibResult(Ljava/lang/String;)Landroidx/core/util/Pair;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroidx/core/util/Pair<",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 226
    const-string v0, "http://samlib.ru"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 227
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getHome()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 229
    :cond_0
    const-string v0, "My:Awards"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getHomeAwards()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 232
    :cond_1
    const-string v0, "My:Favorites"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 233
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    const-string v1, ";"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 234
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 235
    array-length v3, p0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_4

    aget-object v5, p0, v4

    .line 236
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 239
    :cond_2
    const-string v6, "star_1.png"

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 240
    const-string v6, ","

    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 241
    new-instance v6, Lcom/foobnix/opds/Entry;

    aget-object v7, v5, v2

    const/4 v8, 0x1

    aget-object v8, v5, v8

    const/4 v9, 0x2

    aget-object v9, v5, v9

    const/4 v10, 0x3

    aget-object v10, v5, v10

    const/4 v11, 0x1

    invoke-direct/range {v6 .. v11}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 244
    :cond_4
    invoke-static {v1, v0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 248
    :cond_5
    const-string v0, "?genre"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 249
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getGenres()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 251
    :cond_6
    const-string v0, "?form"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 252
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getForms()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 254
    :cond_7
    const-string v0, "?authors"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 255
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getAuthors()Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 258
    :cond_8
    const-string v0, "http://samlib.ru/short.shtml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 259
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseShort(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 261
    :cond_9
    const-string v0, "http://samlib.ru/long.shtml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 262
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseShort(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 264
    :cond_a
    const-string v0, "http://samlib.ru/rating/top40/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 265
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseShort(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 267
    :cond_b
    const-string v0, "http://samlib.ru/rating/top100/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 268
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseShort(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 270
    :cond_c
    const-string v0, "http://samlib.ru/rating/expert/"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "http://samlib.ru/rating/expert/index-2.shtml"

    if-eqz v0, :cond_d

    .line 271
    invoke-static {p0, v2}, Lcom/foobnix/opds/SamlibOPDS;->parseRating(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    .line 272
    new-instance v2, Lcom/foobnix/opds/Entry;

    const-string/jumbo v3, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 2"

    invoke-direct {v2, v1, v3}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 275
    :cond_d
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 276
    invoke-static {p0, v2}, Lcom/foobnix/opds/SamlibOPDS;->parseRating(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 279
    :cond_e
    const-string v0, "http://samlib.ru/r/redaktor/rating1.shtml"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 280
    invoke-static {p0, v2}, Lcom/foobnix/opds/SamlibOPDS;->parseRating(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 283
    :cond_f
    const-string v0, "/janr/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "/type/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_2

    .line 287
    :cond_10
    const-string v0, "?BOOK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 288
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseBook(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 290
    :cond_11
    const-string v0, "?AUTHORS_LIST"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 291
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseAuthors(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    .line 294
    :cond_12
    const-string v0, "?AUTHORS_BOOKS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 295
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->parseAuthorBooks(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0

    :cond_14
    :goto_2
    const/4 v0, -0x1

    .line 284
    invoke-static {p0, v0}, Lcom/foobnix/opds/SamlibOPDS;->parseRating(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static getTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 66
    const-string v0, "My:Awards"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 69
    :cond_0
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getHome()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/opds/Entry;

    .line 70
    iget-object v2, v1, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 71
    iget-object p0, v1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    return-object p0

    .line 74
    :cond_2
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getForms()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/opds/Entry;

    .line 75
    iget-object v2, v1, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 76
    iget-object p0, v1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    return-object p0

    .line 79
    :cond_4
    invoke-static {}, Lcom/foobnix/opds/SamlibOPDS;->getGenres()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/opds/Entry;

    .line 80
    iget-object v2, v1, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 81
    iget-object p0, v1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    return-object p0

    .line 84
    :cond_6
    const-string p0, "Samlib.ru"

    return-object p0
.end method

.method public static isSamlibUrl(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    .line 34
    :try_start_0
    const-string v1, "http://samlib.ru"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "My:Awards"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "My:Favorites"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0

    :catch_0
    return v0
.end method

.method public static makeEntry(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Lcom/foobnix/opds/Entry;
    .locals 7

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "href"

    invoke-virtual {p1, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "?AUTHORS_BOOKS"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 483
    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 484
    const-string v2, "http"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "http://samlib.ru"

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 486
    :goto_0
    invoke-virtual {p1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object p1

    const-string v3, "\""

    const-string v5, ""

    invoke-virtual {p1, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 487
    invoke-virtual {p0}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v3, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 489
    new-instance v3, Lcom/foobnix/opds/Link;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "?BOOK"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v5}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;)V

    .line 491
    new-instance v5, Lcom/foobnix/opds/Link;

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    const-string v2, "application/atom+xml;subline"

    invoke-direct {v5, v0, v2, p1}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    new-instance v0, Lcom/foobnix/opds/Link;

    const-string v2, ".shtml"

    const-string v4, ".fb2.zip"

    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "application/fb-ebook+zip"

    const-string/jumbo v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c FB2"

    invoke-direct {v0, v2, v4, v6}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " - "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/opds/SamlibOPDS;->filterAuthror(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/opds/Link;->parentTitle:Ljava/lang/String;

    .line 496
    new-instance p1, Lcom/foobnix/opds/Link;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?from=librera.mobi"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "text/html"

    const-string v4, "WEB"

    invoke-direct {p1, v1, v2, v4}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 499
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 501
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    .line 504
    :cond_2
    new-instance v1, Lcom/foobnix/opds/Entry;

    const/4 v2, 0x4

    new-array v2, v2, [Lcom/foobnix/opds/Link;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v5, v2, v3

    const/4 v3, 0x2

    aput-object v0, v2, v3

    const/4 v0, 0x3

    aput-object p1, v2, v0

    invoke-direct {v1, p0, v2}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V

    return-object v1
.end method

.method private static parseAuthorBooks(Ljava/lang/String;)Landroidx/core/util/Pair;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroidx/core/util/Pair<",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 304
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getHTTP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 305
    const-string v2, "koi8"

    invoke-static {v1, v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 306
    const-string v2, "li"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 308
    const-string v3, "h3"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->ownText()Ljava/lang/String;

    move-result-object v1

    const-string v3, ":"

    const-string v4, ""

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 309
    new-instance v3, Lorg/jsoup/nodes/Element;

    const-string v5, "a"

    invoke-static {v5}, Lorg/jsoup/parser/Tag;->valueOf(Ljava/lang/String;)Lorg/jsoup/parser/Tag;

    move-result-object v6

    invoke-direct {v3, v6, v4}, Lorg/jsoup/nodes/Element;-><init>(Lorg/jsoup/parser/Tag;Ljava/lang/String;)V

    .line 310
    invoke-virtual {v3, v1}, Lorg/jsoup/nodes/Element;->text(Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    .line 311
    const-string v6, "href"

    invoke-virtual {v3, v6, p0}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    const/4 v7, 0x0

    move v8, v7

    .line 313
    :goto_0
    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->size()I

    move-result v9

    if-ge v8, v9, :cond_3

    .line 314
    invoke-virtual {v2, v8}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/jsoup/nodes/Element;

    .line 315
    const-string v10, "b"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v10

    invoke-virtual {v10}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v10

    if-eqz v10, :cond_2

    const-string v10, "small"

    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    invoke-virtual {v11}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v11

    if-eqz v11, :cond_2

    .line 316
    invoke-virtual {v9, v5}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v11

    invoke-virtual {v11}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v11

    .line 318
    invoke-virtual {v11, v6}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 320
    const-string v13, "?AUTHORS_BOOKS"

    invoke-virtual {p0, v13, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v13

    .line 321
    const-string v14, ".shtml"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_0

    .line 322
    const-string v14, "/"

    invoke-virtual {v13, v14}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v14

    add-int/lit8 v14, v14, 0x1

    invoke-virtual {v13, v7, v14}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    .line 324
    :cond_0
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v6, v12}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Element;

    .line 326
    const-string v12, "a + b"

    invoke-virtual {v9, v12}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v12

    invoke-virtual {v12}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v12

    invoke-virtual {v12}, Lorg/jsoup/nodes/Element;->ownText()Ljava/lang/String;

    move-result-object v12

    .line 327
    const-string v13, "dd"

    invoke-virtual {v9, v13}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v13

    if-eqz v13, :cond_1

    .line 330
    invoke-virtual {v13}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v13

    goto :goto_1

    :cond_1
    move-object v13, v4

    .line 332
    :goto_1
    invoke-virtual {v9, v10}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v9

    invoke-virtual {v9}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v9

    invoke-virtual {v9}, Lorg/jsoup/nodes/Element;->ownText()Ljava/lang/String;

    move-result-object v9

    const-string v10, "\""

    invoke-virtual {v9, v10, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v9

    .line 334
    invoke-static {v11, v3}, Lcom/foobnix/opds/SamlibOPDS;->makeEntry(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Lcom/foobnix/opds/Entry;

    move-result-object v10

    .line 335
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "<b>\u0420\u0430\u0437\u043c\u0435\u0440:</b> "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "<br/>"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iput-object v11, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 336
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v14, "<b>\u0416\u0430\u043d\u0440: </b>"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 337
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v11, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v10, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 339
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 342
    :cond_3
    invoke-static {v0, v1}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static parseAuthors(Ljava/lang/String;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 368
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 370
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getHTTP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 371
    const-string v1, "koi8"

    invoke-static {p0, v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p0

    .line 372
    const-string v1, "dl"

    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    .line 373
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/select/Elements;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 374
    invoke-virtual {p0, v2}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 375
    const-string v4, "a"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    .line 377
    new-instance v5, Lcom/foobnix/opds/Link;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "http://samlib.ru"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v7, "href"

    invoke-virtual {v4, v7}, Lorg/jsoup/select/Elements;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "?AUTHORS_BOOKS"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "application/atom+xml"

    invoke-direct {v5, v6, v7}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    new-instance v6, Lcom/foobnix/opds/Entry;

    invoke-virtual {v4}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x1

    new-array v7, v7, [Lcom/foobnix/opds/Link;

    aput-object v5, v7, v1

    invoke-direct {v6, v4, v7}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V

    .line 380
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 381
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static parseBook(Ljava/lang/String;)Landroidx/core/util/Pair;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroidx/core/util/Pair<",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 391
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getHTTP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 392
    const-string v2, "koi8"

    invoke-static {v1, v2}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object v1

    .line 393
    const-string v2, "h2"

    invoke-virtual {v1, v2}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 395
    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v2

    invoke-virtual {v2}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 397
    const-string v3, "li:contains(Copyright)"

    invoke-virtual {v1, v3}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v3

    .line 399
    new-instance v4, Lcom/foobnix/opds/Link;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "?from=librera.mobi"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "text/html"

    invoke-direct {v4, v5, v6}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    new-instance v5, Lcom/foobnix/opds/Link;

    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/opds/SamlibOPDS;->filterAuthror(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "application/atom+xml;profile"

    invoke-direct {v5, p0, v8, v7}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 402
    new-instance v7, Lcom/foobnix/opds/Entry;

    const/4 v8, 0x2

    new-array v8, v8, [Lcom/foobnix/opds/Link;

    const/4 v9, 0x0

    aput-object v4, v8, v9

    const/4 v4, 0x1

    aput-object v5, v8, v4

    invoke-direct {v7, v2, v8}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V

    .line 404
    const-string v4, "li:contains(\u0420\u0430\u0437\u043c\u0435\u0449\u0435\u043d)"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v4

    invoke-virtual {v4}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "\u00a9 Copyright"

    const-string v8, ""

    invoke-virtual {v4, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v10, "\u0421\u0442\u0430\u0442\u0438\u0441\u0442\u0438\u043a\u0430."

    invoke-virtual {v4, v10, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 406
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, "<br/>"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 408
    const-string v4, "li:contains(\u0410\u043d\u043d\u043e\u0442\u0430\u0446\u0438\u044f)"

    invoke-virtual {v1, v4}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v1

    invoke-virtual {v1}, Lorg/jsoup/select/Elements;->first()Lorg/jsoup/nodes/Element;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 410
    invoke-virtual {v1}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v10, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 411
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v7, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 414
    :cond_0
    new-instance v1, Lcom/foobnix/opds/Link;

    const-string v4, ".shtml"

    const-string v5, ".fb2.zip"

    invoke-virtual {p0, v4, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "application/fb-ebook+zip"

    const-string/jumbo v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c FB2"

    invoke-direct {v1, v4, v5, v8}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    invoke-virtual {v3}, Lorg/jsoup/nodes/Element;->text()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/opds/SamlibOPDS;->filterAuthror(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 416
    const-string v4, "("

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 417
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 420
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/foobnix/opds/Link;->parentTitle:Ljava/lang/String;

    .line 422
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 423
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 425
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    .line 428
    :cond_2
    iget-object v3, v7, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    iget-object v1, v7, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    new-instance v3, Lcom/foobnix/opds/Link;

    const-string v4, "WEB"

    invoke-direct {v3, p0, v6, v4}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 431
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 433
    invoke-static {v0, v2}, Landroidx/core/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroidx/core/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private static parseRating(Ljava/lang/String;I)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 347
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 348
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getHTTP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 349
    const-string v1, "koi8"

    invoke-static {p0, v1}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p0

    .line 350
    const-string v1, "li"

    invoke-virtual {p0, v1}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p0

    const/4 v1, 0x0

    .line 351
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/select/Elements;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 352
    invoke-virtual {p0, v1}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    const-string v3, "a"

    invoke-virtual {v2, v3}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v2

    .line 353
    invoke-virtual {v2}, Lorg/jsoup/select/Elements;->size()I

    move-result v3

    const/4 v4, 0x2

    if-ge v3, v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, p1, 0x1

    .line 357
    invoke-virtual {v2, v3}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    add-int/2addr v4, p1

    .line 358
    invoke-virtual {v2, v4}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/jsoup/nodes/Element;

    .line 359
    invoke-static {v2, v3}, Lcom/foobnix/opds/SamlibOPDS;->makeEntry(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Lcom/foobnix/opds/Entry;

    move-result-object v2

    .line 360
    invoke-virtual {p0, v1}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    const-string v4, "dd"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->text()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Entry;->content:Ljava/lang/String;

    .line 361
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static parseShort(Ljava/lang/String;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 438
    invoke-static {p0}, Lcom/foobnix/opds/SamlibOPDS;->getHTTP(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 439
    const-string v0, "koi8"

    invoke-static {p0, v0}, Lorg/jsoup/Jsoup;->parse(Ljava/lang/String;Ljava/lang/String;)Lorg/jsoup/nodes/Document;

    move-result-object p0

    .line 440
    const-string v0, "tr"

    invoke-virtual {p0, v0}, Lorg/jsoup/nodes/Document;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object p0

    .line 442
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 444
    :goto_0
    invoke-virtual {p0}, Lorg/jsoup/select/Elements;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 445
    invoke-virtual {p0, v2}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    .line 446
    const-string v4, "td > a"

    invoke-virtual {v3, v4}, Lorg/jsoup/nodes/Element;->select(Ljava/lang/String;)Lorg/jsoup/select/Elements;

    move-result-object v3

    .line 448
    invoke-virtual {v3}, Lorg/jsoup/select/Elements;->size()I

    move-result v4

    const/4 v5, 0x2

    if-ge v4, v5, :cond_0

    goto :goto_1

    .line 451
    :cond_0
    invoke-virtual {v3, v1}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/jsoup/nodes/Element;

    const/4 v5, 0x1

    .line 452
    invoke-virtual {v3, v5}, Lorg/jsoup/select/Elements;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/jsoup/nodes/Element;

    if-eqz v4, :cond_3

    if-nez v3, :cond_1

    goto :goto_1

    .line 456
    :cond_1
    const-string v5, "href"

    invoke-virtual {v4, v5}, Lorg/jsoup/nodes/Element;->attr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ".shtml"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    .line 460
    :cond_2
    invoke-static {v4, v3}, Lcom/foobnix/opds/SamlibOPDS;->makeEntry(Lorg/jsoup/nodes/Element;Lorg/jsoup/nodes/Element;)Lcom/foobnix/opds/Entry;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method
