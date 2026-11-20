.class public Lat/stefl/commons/util/string/CharSequenceWraper;
.super Lat/stefl/commons/util/string/AbstractCharSequence;
.source "CharSequenceWraper.java"


# instance fields
.field private charSequence:Ljava/lang/CharSequence;


# direct methods
.method public constructor <init>(Ljava/lang/CharSequence;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Lat/stefl/commons/util/string/AbstractCharSequence;-><init>()V

    .line 8
    iput-object p1, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public charAt(I)C
    .locals 1

    .line 50
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    invoke-interface {v0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 21
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/util/string/CharSequenceWraper;

    if-eqz v2, :cond_4

    .line 22
    check-cast p1, Lat/stefl/commons/util/string/CharSequenceWraper;

    .line 23
    iget-object v2, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    iget-object p1, p1, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    if-eq v2, p1, :cond_3

    .line 25
    invoke-static {v2, p1}, Lat/stefl/commons/util/string/CharSequenceUtil;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v1

    .line 26
    :cond_4
    instance-of v1, p1, Ljava/lang/CharSequence;

    if-eqz v1, :cond_5

    .line 27
    check-cast p1, Ljava/lang/CharSequence;

    .line 28
    invoke-static {p0, p1}, Lat/stefl/commons/util/string/CharSequenceUtil;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    return p1

    :cond_5
    return v0
.end method

.method public getCharSequence()Ljava/lang/CharSequence;
    .locals 1

    .line 40
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 13
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    invoke-static {v0}, Lat/stefl/commons/util/string/CharSequenceUtil;->hashCode(Ljava/lang/CharSequence;)I

    move-result v0

    return v0
.end method

.method public length()I
    .locals 1

    .line 45
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
    .locals 2

    .line 55
    new-instance v0, Lat/stefl/commons/util/string/CharSequenceWraper;

    iget-object v1, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    invoke-interface {v1, p1, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/commons/util/string/CharSequenceWraper;-><init>(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lat/stefl/commons/util/string/CharSequenceWraper;->charSequence:Ljava/lang/CharSequence;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
