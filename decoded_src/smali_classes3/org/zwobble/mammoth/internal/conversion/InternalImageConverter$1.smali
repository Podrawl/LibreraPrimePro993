.class Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;
.super Ljava/lang/Object;
.source "InternalImageConverter.java"

# interfaces
.implements Lorg/zwobble/mammoth/images/Image;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->convert(Lorg/zwobble/mammoth/internal/documents/Image;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

.field final synthetic val$contentType:Ljava/lang/String;

.field final synthetic val$internalImage:Lorg/zwobble/mammoth/internal/documents/Image;


# direct methods
.method constructor <init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->this$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->val$internalImage:Lorg/zwobble/mammoth/internal/documents/Image;

    iput-object p3, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->val$contentType:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAltText()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->val$internalImage:Lorg/zwobble/mammoth/internal/documents/Image;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/documents/Image;->getAltText()Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->val$contentType:Ljava/lang/String;

    return-object v0
.end method

.method public getInputStream()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$1;->val$internalImage:Lorg/zwobble/mammoth/internal/documents/Image;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/documents/Image;->open()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
