.class Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil$1;
.super Ljava/lang/Object;
.source "OpenDocumentCryptoUtil.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lat/stefl/opendocument/java/odf/EncryptionParameter;Lat/stefl/opendocument/java/odf/EncryptionParameter;)I
    .locals 0

    .line 37
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getPlainSize()I

    move-result p1

    invoke-virtual {p2}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->getPlainSize()I

    move-result p2

    sub-int/2addr p1, p2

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

    .line 34
    check-cast p1, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    check-cast p2, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    invoke-virtual {p0, p1, p2}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil$1;->compare(Lat/stefl/opendocument/java/odf/EncryptionParameter;Lat/stefl/opendocument/java/odf/EncryptionParameter;)I

    move-result p1

    return p1
.end method
