.class public Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;
.super Ljava/lang/Object;
.source "ZipPaths.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/archives/ZipPaths;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SplitPath"
.end annotation


# instance fields
.field private final basename:Ljava/lang/String;

.field private final dirname:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->dirname:Ljava/lang/String;

    .line 19
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->basename:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getBasename()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->basename:Ljava/lang/String;

    return-object v0
.end method

.method public getDirname()Ljava/lang/String;
    .locals 1

    .line 23
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->dirname:Ljava/lang/String;

    return-object v0
.end method
