.class public Lat/stefl/commons/util/InaccessibleSectionException;
.super Ljava/lang/RuntimeException;
.source "InaccessibleSectionException.java"


# static fields
.field private static final serialVersionUID:J = 0x5a6aef76ecfedd5bL


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    const-string v0, "inaccessible section"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "inaccessible section: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-void
.end method
