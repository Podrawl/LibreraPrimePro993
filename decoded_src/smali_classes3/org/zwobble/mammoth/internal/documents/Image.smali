.class public Lorg/zwobble/mammoth/internal/documents/Image;
.super Ljava/lang/Object;
.source "Image.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElement;


# instance fields
.field private final altText:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final contentType:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final open:Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;


# direct methods
.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;",
            ")V"
        }
    .end annotation

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/documents/Image;->altText:Ljava/util/Optional;

    .line 17
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/documents/Image;->contentType:Ljava/util/Optional;

    .line 18
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/documents/Image;->open:Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;

    return-void
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
            "TT;TU;>;TU;)TT;"
        }
    .end annotation

    .line 35
    invoke-interface {p1, p0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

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

    .line 22
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Image;->altText:Ljava/util/Optional;

    return-object v0
.end method

.method public getContentType()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Image;->contentType:Ljava/util/Optional;

    return-object v0
.end method

.method public open()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/documents/Image;->open:Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;

    invoke-interface {v0}, Lorg/zwobble/mammoth/internal/util/InputStreamSupplier;->open()Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method
