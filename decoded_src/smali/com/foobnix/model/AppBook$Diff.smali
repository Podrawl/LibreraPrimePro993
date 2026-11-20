.class public Lcom/foobnix/model/AppBook$Diff;
.super Ljava/lang/Object;
.source "AppBook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/model/AppBook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Diff"
.end annotation


# static fields
.field private static final D_AnimationType:S = 0x8s

.field private static final D_CropPages:S = 0x10s

.field private static final D_Effects:S = 0x20s

.field private static final D_NightMode:S = 0x20s

.field private static final D_SplitPages:S = 0x2s


# instance fields
.field private final firstTime:Z

.field private mask:S


# direct methods
.method public constructor <init>(Lcom/foobnix/model/AppBook;Lcom/foobnix/model/AppBook;)V
    .locals 2

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 140
    :goto_0
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook$Diff;->firstTime:Z

    if-eqz v0, :cond_1

    const/4 p1, -0x1

    .line 142
    iput-short p1, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    return-void

    :cond_1
    if-eqz p2, :cond_3

    .line 144
    iget-boolean v0, p1, Lcom/foobnix/model/AppBook;->sp:Z

    iget-boolean v1, p2, Lcom/foobnix/model/AppBook;->sp:Z

    if-eq v0, v1, :cond_2

    .line 145
    iget-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    or-int/lit8 v0, v0, 0x2

    int-to-short v0, v0

    iput-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    .line 147
    :cond_2
    iget-boolean p1, p1, Lcom/foobnix/model/AppBook;->cp:Z

    iget-boolean p2, p2, Lcom/foobnix/model/AppBook;->cp:Z

    if-eq p1, p2, :cond_3

    .line 148
    iget-short p1, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    or-int/lit8 p1, p1, 0x10

    int-to-short p1, p1

    iput-short p1, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    :cond_3
    return-void
.end method


# virtual methods
.method public isAnimationTypeChanged()Z
    .locals 1

    .line 163
    iget-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isCropPagesChanged()Z
    .locals 1

    .line 167
    iget-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    and-int/lit8 v0, v0, 0x10

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isEffectsChanged()Z
    .locals 1

    .line 171
    iget-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isFirstTime()Z
    .locals 1

    .line 155
    iget-boolean v0, p0, Lcom/foobnix/model/AppBook$Diff;->firstTime:Z

    return v0
.end method

.method public isSplitPagesChanged()Z
    .locals 1

    .line 159
    iget-short v0, p0, Lcom/foobnix/model/AppBook$Diff;->mask:S

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
