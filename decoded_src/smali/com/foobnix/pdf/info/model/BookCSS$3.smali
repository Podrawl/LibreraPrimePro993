.class Lcom/foobnix/pdf/info/model/BookCSS$3;
.super Ljava/lang/Object;
.source "BookCSS.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/model/BookCSS;->getAllFontsFiltered(Ljava/lang/String;Z)Ljava/util/Collection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/foobnix/pdf/info/model/BookCSS$FontPack;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/model/BookCSS;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 485
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/foobnix/pdf/info/model/BookCSS$FontPack;Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)I
    .locals 1

    .line 488
    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 485
    check-cast p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    check-cast p2, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/model/BookCSS$3;->compare(Lcom/foobnix/pdf/info/model/BookCSS$FontPack;Lcom/foobnix/pdf/info/model/BookCSS$FontPack;)I

    move-result p1

    return p1
.end method
