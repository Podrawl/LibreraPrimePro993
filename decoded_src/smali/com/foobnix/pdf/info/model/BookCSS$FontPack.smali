.class public Lcom/foobnix/pdf/info/model/BookCSS$FontPack;
.super Ljava/lang/Object;
.source "BookCSS.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/model/BookCSS;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FontPack"
.end annotation


# instance fields
.field public boldFont:Ljava/lang/String;

.field public boldItalicFont:Ljava/lang/String;

.field public capitalFont:Ljava/lang/String;

.field public dispalyName:Ljava/lang/String;

.field public fontFolder:Ljava/lang/String;

.field public headersFont:Ljava/lang/String;

.field public italicFont:Ljava/lang/String;

.field public normalFont:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 807
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 808
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    .line 809
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    .line 810
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->boldFont:Ljava/lang/String;

    .line 811
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->italicFont:Ljava/lang/String;

    .line 812
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->boldItalicFont:Ljava/lang/String;

    .line 813
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->headersFont:Ljava/lang/String;

    .line 814
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->capitalFont:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 796
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 797
    iput-object p2, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->fontFolder:Ljava/lang/String;

    .line 798
    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    .line 799
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->normalFont:Ljava/lang/String;

    .line 800
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->boldFont:Ljava/lang/String;

    .line 801
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->italicFont:Ljava/lang/String;

    .line 802
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->boldItalicFont:Ljava/lang/String;

    .line 803
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->headersFont:Ljava/lang/String;

    .line 804
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->capitalFont:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 819
    instance-of v0, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    check-cast p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;

    iget-object p1, p1, Lcom/foobnix/pdf/info/model/BookCSS$FontPack;->dispalyName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
