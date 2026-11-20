.class Lcom/foobnix/pdf/info/view/Dialogs$4;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/TxtUtils$ReplaceRule;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->replaceTTSDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$linkedJsonObject:Lorg/librera/LinkedJSONObject;


# direct methods
.method constructor <init>(Lorg/librera/LinkedJSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 339
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$4;->val$linkedJsonObject:Lorg/librera/LinkedJSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public replace(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 343
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$4;->val$linkedJsonObject:Lorg/librera/LinkedJSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;
    :try_end_0
    .catch Lorg/librera/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 345
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public replaceAll(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 352
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$4;->val$linkedJsonObject:Lorg/librera/LinkedJSONObject;

    invoke-virtual {v0, p1, p2}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;
    :try_end_0
    .catch Lorg/librera/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 354
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
