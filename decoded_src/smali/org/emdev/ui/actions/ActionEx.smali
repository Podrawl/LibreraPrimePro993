.class public Lorg/emdev/ui/actions/ActionEx;
.super Ljava/lang/Object;
.source "ActionEx.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;


# static fields
.field private static final SHORT_DESCRIPTION:Ljava/lang/String; = "ShortDescription"

.field private static s_ids:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static s_names:Lorg/emdev/utils/collections/SparseArrayEx;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/emdev/utils/collections/SparseArrayEx<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private enabled:Z

.field public final id:I

.field private final m_actionParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/emdev/ui/actions/IActionParameter;",
            ">;"
        }
    .end annotation
.end field

.field private final m_method:Lorg/emdev/ui/actions/ActionControllerMethod;

.field private final m_values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/emdev/ui/actions/IActionController;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;I)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_values:Ljava/util/Map;

    .line 42
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_actionParameters:Ljava/util/Map;

    const/4 v0, 0x1

    .line 44
    iput-boolean v0, p0, Lorg/emdev/ui/actions/ActionEx;->enabled:Z

    .line 57
    iput p2, p0, Lorg/emdev/ui/actions/ActionEx;->id:I

    .line 58
    invoke-static {p2}, Lorg/emdev/ui/actions/ActionEx;->getActionName(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lorg/emdev/ui/actions/ActionEx;->name:Ljava/lang/String;

    .line 59
    new-instance p2, Lorg/emdev/ui/actions/ActionControllerMethod;

    invoke-direct {p2, p1, p0}, Lorg/emdev/ui/actions/ActionControllerMethod;-><init>(Lorg/emdev/ui/actions/IActionController;Lorg/emdev/ui/actions/ActionEx;)V

    iput-object p2, p0, Lorg/emdev/ui/actions/ActionEx;->m_method:Lorg/emdev/ui/actions/ActionControllerMethod;

    return-void
.end method

.method private static fillMapping()V
    .locals 7

    .line 271
    new-instance v0, Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-direct {v0}, Lorg/emdev/utils/collections/SparseArrayEx;-><init>()V

    sput-object v0, Lorg/emdev/ui/actions/ActionEx;->s_names:Lorg/emdev/utils/collections/SparseArrayEx;

    .line 272
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/emdev/ui/actions/ActionEx;->s_ids:Ljava/util/Map;

    .line 274
    const-class v0, Lcom/foobnix/pdf/info/R$id;

    invoke-virtual {v0}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 275
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v4

    .line 276
    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isFinal(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 277
    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v4

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v4, v5, :cond_0

    const/4 v4, 0x0

    .line 279
    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v4

    .line 280
    sget-object v5, Lorg/emdev/ui/actions/ActionEx;->s_names:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/emdev/utils/collections/SparseArrayEx;->put(ILjava/lang/Object;)V

    .line 281
    sget-object v5, Lorg/emdev/ui/actions/ActionEx;->s_ids:Ljava/util/Map;

    invoke-virtual {v3}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static getActionId(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 264
    sget-object v0, Lorg/emdev/ui/actions/ActionEx;->s_ids:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 265
    invoke-static {}, Lorg/emdev/ui/actions/ActionEx;->fillMapping()V

    .line 267
    :cond_0
    sget-object v0, Lorg/emdev/ui/actions/ActionEx;->s_ids:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    return-object p0
.end method

.method public static getActionName(I)Ljava/lang/String;
    .locals 3

    .line 257
    sget-object v0, Lorg/emdev/ui/actions/ActionEx;->s_names:Lorg/emdev/utils/collections/SparseArrayEx;

    if-nez v0, :cond_0

    .line 258
    invoke-static {}, Lorg/emdev/ui/actions/ActionEx;->fillMapping()V

    .line 260
    :cond_0
    sget-object v0, Lorg/emdev/ui/actions/ActionEx;->s_names:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-virtual {v0, p0}, Lorg/emdev/utils/collections/SparseArrayEx;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "0x"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/emdev/utils/LengthUtils;->safeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private setParameters()V
    .locals 3

    .line 251
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_actionParameters:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 252
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/emdev/ui/actions/IActionParameter;

    invoke-interface {v1}, Lorg/emdev/ui/actions/IActionParameter;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v2, v1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addParameter(Lorg/emdev/ui/actions/IActionParameter;)Lorg/emdev/ui/actions/ActionEx;
    .locals 2

    .line 171
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_actionParameters:Ljava/util/Map;

    invoke-interface {p1}, Lorg/emdev/ui/actions/IActionParameter;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 69
    const-string v0, "ShortDescription"

    invoke-virtual {p0, v0}, Lorg/emdev/ui/actions/ActionEx;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getManagedComponent()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<ManagedComponent:",
            "Ljava/lang/Object;",
            ">()TManagedComponent;"
        }
    .end annotation

    .line 109
    const-string v0, "ManagedComponent"

    invoke-virtual {p0, v0}, Lorg/emdev/ui/actions/ActionEx;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getMethod()Lorg/emdev/ui/actions/ActionControllerMethod;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_method:Lorg/emdev/ui/actions/ActionControllerMethod;

    return-object v0
.end method

.method public getParameter(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_values:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getParameter(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TT;)TT;"
        }
    .end annotation

    .line 160
    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/ActionEx;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    return-object p1

    :cond_0
    return-object p2
.end method

.method public getValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 123
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_values:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public isDialogItemSelected(I)Z
    .locals 1

    .line 212
    const-string v0, "DialogSelectedItems"

    invoke-virtual {p0, v0}, Lorg/emdev/ui/actions/ActionEx;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseBooleanArray;

    if-eqz v0, :cond_0

    .line 213
    invoke-virtual {v0, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public isEnabled()Z
    .locals 1

    .line 86
    iget-boolean v0, p0, Lorg/emdev/ui/actions/ActionEx;->enabled:Z

    return v0
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 206
    const-string v0, "Dialog"

    invoke-virtual {p0, v0, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 207
    const-string p1, "DialogItem"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 208
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionEx;->run()V

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 1

    .line 218
    const-string p1, "DialogSelectedItems"

    invoke-virtual {p0, p1}, Lorg/emdev/ui/actions/ActionEx;->getParameter(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/SparseBooleanArray;

    if-nez v0, :cond_0

    .line 220
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    .line 221
    invoke-virtual {p0, p1, v0}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 223
    :cond_0
    invoke-virtual {v0, p2, p3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 193
    const-string v0, "View"

    invoke-virtual {p0, v0, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 194
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionEx;->run()V

    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 242
    const-string p2, "View"

    invoke-virtual {p0, p2, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 243
    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    invoke-interface {p1, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "AdapterSelectedItem"

    invoke-virtual {p0, p2, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 244
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionEx;->run()V

    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 199
    const-string v0, "View"

    invoke-virtual {p0, v0, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    .line 200
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionEx;->run()V

    const/4 p1, 0x1

    return p1
.end method

.method public putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_values:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public run()V
    .locals 1

    .line 178
    :try_start_0
    iget-boolean v0, p0, Lorg/emdev/ui/actions/ActionEx;->enabled:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 181
    :cond_0
    invoke-direct {p0}, Lorg/emdev/ui/actions/ActionEx;->setParameters()V

    .line 182
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionEx;->m_method:Lorg/emdev/ui/actions/ActionControllerMethod;

    invoke-virtual {v0, p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->invoke(Lorg/emdev/ui/actions/ActionEx;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 186
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 184
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 1

    .line 82
    const-string v0, "ShortDescription"

    invoke-virtual {p0, v0, p1}, Lorg/emdev/ui/actions/ActionEx;->putValue(Ljava/lang/String;Ljava/lang/Object;)Lorg/emdev/ui/actions/ActionEx;

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 90
    iput-boolean p1, p0, Lorg/emdev/ui/actions/ActionEx;->enabled:Z

    return-void
.end method
