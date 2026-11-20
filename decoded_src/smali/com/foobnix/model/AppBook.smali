.class public Lcom/foobnix/model/AppBook;
.super Ljava/lang/Object;
.source "AppBook.java"

# interfaces
.implements Lorg/ebookdroid/core/events/CurrentPageListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/model/AppBook$Diff;
    }
.end annotation


# static fields
.field public static LOCK_NONE:I = 0x0

.field public static LOCK_NOT:I = 0x2

.field public static LOCK_YES:I = 0x1


# instance fields
.field public cp:Z

.field public d:I

.field public dc:Z

.field public dp:Z

.field public lk:I

.field public ln:Ljava/lang/String;

.field public p:F

.field public transient path:Ljava/lang/String;
    .annotation runtime Lcom/foobnix/android/utils/Objects$IgnoreCalculateHashCode;
    .end annotation
.end field

.field public rtl:Z

.field public s:I

.field public sp:Z

.field public t:J

.field public x:F

.field public y:F

.field public z:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 21
    iput v0, p0, Lcom/foobnix/model/AppBook;->z:I

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->sp:Z

    .line 23
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->cp:Z

    .line 24
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dp:Z

    .line 25
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dc:Z

    .line 26
    sget v1, Lcom/foobnix/model/AppBook;->LOCK_NONE:I

    iput v1, p0, Lcom/foobnix/model/AppBook;->lk:I

    .line 29
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    iput v1, p0, Lcom/foobnix/model/AppBook;->s:I

    .line 30
    iput v0, p0, Lcom/foobnix/model/AppBook;->d:I

    .line 36
    invoke-static {}, Lcom/foobnix/pdf/info/Urls;->isRtl()Z

    move-result v0

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->rtl:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 21
    iput v0, p0, Lcom/foobnix/model/AppBook;->z:I

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->sp:Z

    .line 23
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->cp:Z

    .line 24
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dp:Z

    .line 25
    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dc:Z

    .line 26
    sget v1, Lcom/foobnix/model/AppBook;->LOCK_NONE:I

    iput v1, p0, Lcom/foobnix/model/AppBook;->lk:I

    .line 29
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    iput v1, p0, Lcom/foobnix/model/AppBook;->s:I

    .line 30
    iput v0, p0, Lcom/foobnix/model/AppBook;->d:I

    .line 36
    invoke-static {}, Lcom/foobnix/pdf/info/Urls;->isRtl()Z

    move-result v0

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->rtl:Z

    .line 49
    iput-object p1, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    .line 50
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isRTLByDefault:Z

    iput-boolean p1, p0, Lcom/foobnix/model/AppBook;->rtl:Z

    return-void
.end method


# virtual methods
.method public currentPageChanged(II)V
    .locals 3

    if-lez p1, :cond_2

    if-gtz p2, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    invoke-static {p1, p2}, Lcom/foobnix/android/utils/MyMath;->percent(II)F

    move-result v0

    iput v0, p0, Lcom/foobnix/model/AppBook;->p:F

    .line 89
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "currentPageChanged"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 90
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/model/AppBook;->t:J

    if-ne p1, p2, :cond_1

    .line 92
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget v0, p0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {p1, p2, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "currentPageChanged listHash"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 93
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    :cond_1
    return-void

    .line 85
    :cond_2
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "currentPageChanged ERROR!!!"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;
    .locals 3

    if-gtz p1, :cond_0

    .line 102
    new-instance p1, Lorg/ebookdroid/core/PageIndex;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    return-object p1

    .line 104
    :cond_0
    iget v0, p0, Lcom/foobnix/model/AppBook;->p:F

    const/high16 v1, 0x40000000    # 2.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 105
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "AppBook-getCurrentPage old"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    int-to-float v0, p1

    .line 109
    iget v1, p0, Lcom/foobnix/model/AppBook;->p:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-lez v0, :cond_2

    add-int/lit8 v0, v0, -0x1

    .line 113
    :cond_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/foobnix/model/AppBook;->p:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, v2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "AppBook-getCurrentPage"

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 115
    new-instance p1, Lorg/ebookdroid/core/PageIndex;

    invoke-direct {p1, v0, v0}, Lorg/ebookdroid/core/PageIndex;-><init>(II)V

    return-object p1
.end method

.method public getLock(ZZ)Z
    .locals 4

    .line 73
    iget v0, p0, Lcom/foobnix/model/AppBook;->lk:I

    sget v1, Lcom/foobnix/model/AppBook;->LOCK_NONE:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_2

    if-nez p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    return v3

    :cond_1
    :goto_0
    return v2

    .line 76
    :cond_2
    sget p1, Lcom/foobnix/model/AppBook;->LOCK_YES:I

    if-ne v0, p1, :cond_3

    return v2

    :cond_3
    return v3
.end method

.method public getZoom()F
    .locals 2

    .line 119
    iget v0, p0, Lcom/foobnix/model/AppBook;->z:I

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->z:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/model/AppBook;->sp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/model/AppBook;->cp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/model/AppBook;->dp:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/model/AppBook;->dc:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->lk:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->x:F

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->y:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->s:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/model/AppBook;->p:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/model/AppBook;->ln:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/model/AppBook;->rtl:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    const-string v1, "hashCode-appbook"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 42
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public setLock(Ljava/lang/Boolean;)V
    .locals 0

    if-nez p1, :cond_0

    .line 66
    sget p1, Lcom/foobnix/model/AppBook;->LOCK_NONE:I

    iput p1, p0, Lcom/foobnix/model/AppBook;->lk:I

    return-void

    .line 68
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    sget p1, Lcom/foobnix/model/AppBook;->LOCK_YES:I

    goto :goto_0

    :cond_1
    sget p1, Lcom/foobnix/model/AppBook;->LOCK_NOT:I

    :goto_0
    iput p1, p0, Lcom/foobnix/model/AppBook;->lk:I

    return-void
.end method

.method public setZoom(F)V
    .locals 1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    .line 123
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/foobnix/model/AppBook;->z:I

    return-void
.end method

.method public updateFromAppState()V
    .locals 1

    .line 54
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->cp:Z

    .line 55
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dp:Z

    .line 56
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->sp:Z

    .line 57
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->dc:Z

    .line 58
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    iput v0, p0, Lcom/foobnix/model/AppBook;->d:I

    .line 59
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    iput v0, p0, Lcom/foobnix/model/AppBook;->s:I

    .line 60
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isRTL:Z

    iput-boolean v0, p0, Lcom/foobnix/model/AppBook;->rtl:Z

    .line 61
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/foobnix/model/AppBook;->setLock(Ljava/lang/Boolean;)V

    return-void
.end method
