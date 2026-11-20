.class public Lcom/foobnix/android/utils/Intents;
.super Ljava/lang/Object;
.source "Intents.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFloatAndClear(Landroid/content/Intent;Ljava/lang/String;)F
    .locals 2

    const/4 v0, 0x0

    .line 12
    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->getFloatExtra(Ljava/lang/String;F)F

    move-result v1

    .line 13
    invoke-virtual {p0, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    return v1
.end method

.method public static putFloat(Landroid/content/Intent;Ljava/lang/String;F)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    return-void
.end method
