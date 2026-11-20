.class public Lcom/foobnix/pdf/info/DictsHelper$DictItem;
.super Ljava/lang/Object;
.source "DictsHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/DictsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DictItem"
.end annotation


# instance fields
.field public hash:I

.field public image:Landroid/graphics/drawable/Drawable;

.field public name:Ljava/lang/String;

.field public pkg:Ljava/lang/String;

.field public type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    iput-object p1, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->name:Ljava/lang/String;

    .line 255
    iput-object p2, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->type:Ljava/lang/String;

    .line 256
    iput-object p4, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->image:Landroid/graphics/drawable/Drawable;

    .line 257
    iput-object p3, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->pkg:Ljava/lang/String;

    return-void
.end method

.method public static fetchDictName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 262
    const-string v0, ":"

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 263
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object p0
.end method


# virtual methods
.method public addHash(Landroid/content/pm/ActivityInfo;)V
    .locals 0

    .line 279
    invoke-static {p1}, Lcom/foobnix/pdf/info/DictsHelper;->getHash(Landroid/content/pm/ActivityInfo;)I

    move-result p1

    iput p1, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->hash:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 275
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->type:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/DictsHelper$DictItem;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
