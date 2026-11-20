.class public Lat/stefl/opendocument/java/translator/image/SVM2SVGConverter;
.super Ljava/lang/Object;
.source "SVM2SVGConverter.java"

# interfaces
.implements Lat/stefl/opendocument/java/translator/image/ImageConverter;


# static fields
.field public static final FROM_MIMETYPE:Ljava/lang/String; = "application/x-openoffice-gdimetafile;windows_formatname=\"GDIMetaFile\""

.field public static final TO_MIMETYPE:Ljava/lang/String; = "image/svg+xml"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public convert(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    sget-object v0, Lat/stefl/svm/tosvg/SVGTranslator;->TRANSLATOR:Lat/stefl/svm/tosvg/SVGTranslator;

    invoke-virtual {v0, p1, p2}, Lat/stefl/svm/tosvg/SVGTranslator;->translate(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method public convertName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 33
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 34
    const-string v0, ".svm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 35
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 36
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".svg"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getFromMimetype()Ljava/lang/String;
    .locals 1

    .line 18
    const-string v0, "application/x-openoffice-gdimetafile;windows_formatname=\"GDIMetaFile\""

    return-object v0
.end method

.method public getToMimetype()Ljava/lang/String;
    .locals 1

    .line 23
    const-string v0, "image/svg+xml"

    return-object v0
.end method
