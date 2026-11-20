.class public Lat/stefl/commons/lwxml/LWXMLIllegalEventException;
.super Lat/stefl/commons/lwxml/LWXMLException;
.source "LWXMLIllegalEventException.java"


# static fields
.field private static final serialVersionUID:J = -0x35f80290a1721f8cL


# direct methods
.method public constructor <init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 0

    .line 10
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V
    .locals 0

    .line 14
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p1

    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method
