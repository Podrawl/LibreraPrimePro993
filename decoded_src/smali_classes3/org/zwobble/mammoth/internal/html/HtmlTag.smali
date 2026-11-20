.class public Lorg/zwobble/mammoth/internal/html/HtmlTag;
.super Ljava/lang/Object;
.source "HtmlTag.java"


# instance fields
.field private final attributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final isCollapsible:Z

.field private final separator:Ljava/lang/String;

.field private final tagNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->tagNames:Ljava/util/List;

    .line 14
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->attributes:Ljava/util/Map;

    .line 15
    iput-boolean p3, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->isCollapsible:Z

    .line 16
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->separator:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAttributes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->attributes:Ljava/util/Map;

    return-object v0
.end method

.method public getSeparator()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->separator:Ljava/lang/String;

    return-object v0
.end method

.method public getTagNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 20
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->tagNames:Ljava/util/List;

    return-object v0
.end method

.method public isCollapsible()Z
    .locals 1

    .line 28
    iget-boolean v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlTag;->isCollapsible:Z

    return v0
.end method
