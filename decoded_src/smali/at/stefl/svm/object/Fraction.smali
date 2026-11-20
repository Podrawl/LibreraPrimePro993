.class public Lat/stefl/svm/object/Fraction;
.super Ljava/lang/Object;
.source "Fraction.java"


# instance fields
.field private denominator:I

.field private numeratior:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDenominator()I
    .locals 1

    .line 24
    iget v0, p0, Lat/stefl/svm/object/Fraction;->denominator:I

    return v0
.end method

.method public getNumeratior()I
    .locals 1

    .line 20
    iget v0, p0, Lat/stefl/svm/object/Fraction;->numeratior:I

    return v0
.end method

.method public setDenominator(I)V
    .locals 0

    .line 32
    iput p1, p0, Lat/stefl/svm/object/Fraction;->denominator:I

    return-void
.end method

.method public setNumeratior(I)V
    .locals 0

    .line 28
    iput p1, p0, Lat/stefl/svm/object/Fraction;->numeratior:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fraction [numeratior="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    iget v1, p0, Lat/stefl/svm/object/Fraction;->numeratior:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 13
    const-string v1, ", denominator="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    iget v1, p0, Lat/stefl/svm/object/Fraction;->denominator:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 15
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
