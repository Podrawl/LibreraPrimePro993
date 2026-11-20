.class public interface abstract Lat/stefl/opendocument/java/translator/image/ImageConverter;
.super Ljava/lang/Object;
.source "ImageConverter.java"


# virtual methods
.method public abstract convert(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract convertName(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getFromMimetype()Ljava/lang/String;
.end method

.method public abstract getToMimetype()Ljava/lang/String;
.end method
