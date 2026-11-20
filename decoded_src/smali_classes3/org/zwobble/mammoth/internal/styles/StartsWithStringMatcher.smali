.class public Lorg/zwobble/mammoth/internal/styles/StartsWithStringMatcher;
.super Ljava/lang/Object;
.source "StartsWithStringMatcher.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/StringMatcher;


# instance fields
.field private final prefix:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StartsWithStringMatcher;->prefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public matches(Ljava/lang/String;)Z
    .locals 1

    .line 14
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StartsWithStringMatcher;->prefix:Ljava/lang/String;

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Strings;->startsWithIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
