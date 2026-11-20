.class Lat/stefl/svm/tosvg/TranslationUtil$2;
.super Ljava/lang/Object;
.source "TranslationUtil.java"

# interfaces
.implements Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lat/stefl/svm/tosvg/TranslationUtil;->getPolyLineStyle(Lat/stefl/svm/tosvg/TranslationState;)Lat/stefl/svm/tosvg/SVGStateWriter$StyleCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$state:Lat/stefl/svm/tosvg/TranslationState;


# direct methods
.method constructor <init>(Lat/stefl/svm/tosvg/TranslationState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lat/stefl/svm/tosvg/TranslationUtil$2;->val$state:Lat/stefl/svm/tosvg/TranslationState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public writeStyle(Ljava/io/Writer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lat/stefl/svm/tosvg/TranslationUtil$2;->val$state:Lat/stefl/svm/tosvg/TranslationState;

    invoke-static {v0, p1}, Lat/stefl/svm/tosvg/TranslationUtil;->writeLineStyle(Lat/stefl/svm/tosvg/TranslationState;Ljava/io/Writer;)V

    .line 97
    const-string v0, "fill:none;"

    invoke-virtual {p1, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-void
.end method
