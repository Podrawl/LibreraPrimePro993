.class public Lat/stefl/commons/xml/Attribute;
.super Ljava/lang/Object;
.source "Attribute.java"


# instance fields
.field private final qname:Ljavax/xml/namespace/QName;

.field private final value:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljavax/xml/namespace/QName;Ljava/lang/String;)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lat/stefl/commons/xml/Attribute;->qname:Ljavax/xml/namespace/QName;

    .line 12
    iput-object p2, p0, Lat/stefl/commons/xml/Attribute;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getQName()Ljavax/xml/namespace/QName;
    .locals 1

    .line 16
    iget-object v0, p0, Lat/stefl/commons/xml/Attribute;->qname:Ljavax/xml/namespace/QName;

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/commons/xml/Attribute;->value:Ljava/lang/String;

    return-object v0
.end method
