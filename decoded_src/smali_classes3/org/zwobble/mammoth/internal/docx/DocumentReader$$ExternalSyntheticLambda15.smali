.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/archives/Archive;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/archives/Archive;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda15;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda15;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    check-cast p1, Ljava/lang/String;

    invoke-interface {v0, p1}, Lorg/zwobble/mammoth/internal/archives/Archive;->exists(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
