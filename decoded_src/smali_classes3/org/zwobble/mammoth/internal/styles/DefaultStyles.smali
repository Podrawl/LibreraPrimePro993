.class public Lorg/zwobble/mammoth/internal/styles/DefaultStyles;
.super Ljava/lang/Object;
.source "DefaultStyles.java"


# static fields
.field public static final DEFAULT_STYLE_MAP:Lorg/zwobble/mammoth/internal/styles/StyleMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x29

    .line 8
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "p.Heading1 => h1:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "p.Heading2 => h2:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "p.Heading3 => h3:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "p.Heading4 => h4:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "p.Heading5 => h5:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "p.Heading6 => h6:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "p[style-name=\'Heading 1\'] => h1:fresh"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "p[style-name=\'Heading 2\'] => h2:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "p[style-name=\'Heading 3\'] => h3:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "p[style-name=\'Heading 4\'] => h4:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "p[style-name=\'Heading 5\'] => h5:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "p[style-name=\'Heading 6\'] => h6:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "p[style-name=\'heading 1\'] => h1:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "p[style-name=\'heading 2\'] => h2:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "p[style-name=\'heading 3\'] => h3:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "p[style-name=\'heading 4\'] => h4:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "p[style-name=\'heading 5\'] => h5:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "p[style-name=\'heading 6\'] => h6:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "r[style-name=\'Strong\'] => strong"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "p[style-name=\'footnote text\'] => p:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "r[style-name=\'footnote reference\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "p[style-name=\'endnote text\'] => p:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "r[style-name=\'endnote reference\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "p[style-name=\'annotation text\'] => p:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "r[style-name=\'annotation reference\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "p[style-name=\'Footnote\'] => p:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "r[style-name=\'Footnote anchor\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "p[style-name=\'Endnote\'] => p:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "r[style-name=\'Endnote anchor\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "p:unordered-list(1) => ul > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "p:unordered-list(2) => ul|ol > li > ul > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "p:unordered-list(3) => ul|ol > li > ul|ol > li > ul > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "p:unordered-list(4) => ul|ol > li > ul|ol > li > ul|ol > li > ul > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "p:unordered-list(5) => ul|ol > li > ul|ol > li > ul|ol > li > ul|ol > li > ul > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "p:ordered-list(1) => ol > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "p:ordered-list(2) => ul|ol > li > ol > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const-string v2, "p:ordered-list(3) => ul|ol > li > ul|ol > li > ol > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "p:ordered-list(4) => ul|ol > li > ul|ol > li > ul|ol > li > ol > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "p:ordered-list(5) => ul|ol > li > ul|ol > li > ul|ol > li > ul|ol > li > ol > li:fresh"

    aput-object v2, v0, v1

    const/16 v1, 0x27

    const-string v2, "r[style-name=\'Hyperlink\'] =>"

    aput-object v2, v0, v1

    const/16 v1, 0x28

    const-string v2, "p[style-name=\'Normal\'] => p:fresh"

    aput-object v2, v0, v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Lists;->list([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->parseStyleMappings(Ljava/util/List;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/DefaultStyles;->DEFAULT_STYLE_MAP:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
