.class synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;
.super Ljava/lang/Object;
.source "DocumentToHtml.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$zwobble$mammoth$internal$documents$NoteType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 363
    invoke-static {}, Lorg/zwobble/mammoth/internal/documents/NoteType;->values()[Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;->$SwitchMap$org$zwobble$mammoth$internal$documents$NoteType:[I

    :try_start_0
    sget-object v1, Lorg/zwobble/mammoth/internal/documents/NoteType;->FOOTNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/documents/NoteType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;->$SwitchMap$org$zwobble$mammoth$internal$documents$NoteType:[I

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/NoteType;->ENDNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/documents/NoteType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
