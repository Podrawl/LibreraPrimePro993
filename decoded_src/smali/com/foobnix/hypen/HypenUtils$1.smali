.class Lcom/foobnix/hypen/HypenUtils$1;
.super Ljava/lang/Object;
.source "HypenUtils.java"

# interfaces
.implements Lcom/foobnix/hypen/HypenUtils$TokensListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/hypen/HypenUtils;->applyHypnesNewMy(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$replacements:Ljava/util/List;

.field final synthetic val$res:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Ljava/lang/StringBuilder;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 74
    iput-object p1, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    iput-object p2, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$replacements:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public findOther(C)V
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method public findText(Ljava/lang/String;)V
    .locals 4

    .line 83
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$replacements:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 84
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/model/SimpleMeta;

    .line 85
    iget-object v2, v1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 86
    iget-object v2, v1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    const-string v3, "*"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 87
    iget-object v2, v1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 88
    iget-object v1, v1, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-static {p1, v2, v1}, Lcom/foobnix/android/utils/TxtUtils;->replaceAll(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 90
    :cond_1
    iget-object v2, v1, Lcom/foobnix/model/SimpleMeta;->name:Ljava/lang/String;

    iget-object v1, v1, Lcom/foobnix/model/SimpleMeta;->path:Ljava/lang/String;

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 96
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBionicMode:Z

    if-eqz v0, :cond_3

    .line 97
    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->toBionicWord(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 100
    :cond_3
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-nez v0, :cond_4

    .line 101
    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 105
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_5

    .line 106
    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 108
    :cond_5
    sget-object v0, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 110
    iget-object p1, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void

    .line 113
    :cond_6
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 114
    invoke-static {}, Lcom/foobnix/hypen/HypenUtils;->-$$Nest$sfgetinstance()Lcom/foobnix/hypen/DefaultHyphenator;

    move-result-object v1

    const-string v2, "&shy;"

    invoke-virtual {v1, p1, v0, v2}, Lcom/foobnix/hypen/DefaultHyphenator;->hyphenate(Ljava/lang/String;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    iget-object v1, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    sget-object v1, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 119
    :catch_0
    iget-object v0, p0, Lcom/foobnix/hypen/HypenUtils$1;->val$res:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    sget-object v0, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    invoke-interface {v0, p1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
