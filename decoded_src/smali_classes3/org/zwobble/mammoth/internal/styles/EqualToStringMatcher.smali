.class public Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;
.super Ljava/lang/Object;
.source "EqualToStringMatcher.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/StringMatcher;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;)Z
    .locals 1

    .line 12
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;->value:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
