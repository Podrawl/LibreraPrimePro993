.class public Lat/stefl/commons/lwxml/LWXMLIllegalFollowerException;
.super Lat/stefl/commons/lwxml/LWXMLException;
.source "LWXMLIllegalFollowerException.java"


# static fields
.field private static final serialVersionUID:J = -0xca6620dec3975ceL


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/LWXMLEvent;Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 1

    .line 9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lat/stefl/commons/lwxml/LWXMLEvent;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " cannot follow "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLException;-><init>(Ljava/lang/String;)V

    return-void
.end method
