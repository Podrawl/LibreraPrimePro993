.class public interface abstract Lat/stefl/opendocument/java/translator/File2URITranslator;
.super Ljava/lang/Object;
.source "File2URITranslator.java"


# static fields
.field public static final DEFAULT:Lat/stefl/opendocument/java/translator/File2URITranslator;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Lat/stefl/opendocument/java/translator/File2URITranslator$1;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/File2URITranslator$1;-><init>()V

    sput-object v0, Lat/stefl/opendocument/java/translator/File2URITranslator;->DEFAULT:Lat/stefl/opendocument/java/translator/File2URITranslator;

    return-void
.end method


# virtual methods
.method public abstract translate(Ljava/io/File;)Ljava/net/URI;
.end method
