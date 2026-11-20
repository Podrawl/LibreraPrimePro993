.class public Lorg/emdev/ui/actions/ActionControllerMethod;
.super Ljava/lang/Object;
.source "ActionControllerMethod.java"


# static fields
.field private static s_methods:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/emdev/utils/collections/SparseArrayEx<",
            "Ljava/lang/reflect/Method;",
            ">;>;"
        }
    .end annotation
.end field


# instance fields
.field private final m_action:Lorg/emdev/ui/actions/ActionEx;

.field private final m_controller:Lorg/emdev/ui/actions/IActionController;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;"
        }
    .end annotation
.end field

.field private m_errorInfo:Ljava/lang/Throwable;

.field private m_method:Ljava/lang/reflect/Method;

.field private m_target:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/emdev/ui/actions/ActionControllerMethod;->s_methods:Ljava/util/HashMap;

    return-void
.end method

.method constructor <init>(Lorg/emdev/ui/actions/IActionController;Lorg/emdev/ui/actions/ActionEx;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/emdev/ui/actions/IActionController<",
            "*>;",
            "Lorg/emdev/ui/actions/ActionEx;",
            ")V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_controller:Lorg/emdev/ui/actions/IActionController;

    .line 39
    iput-object p2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_action:Lorg/emdev/ui/actions/ActionEx;

    return-void
.end method

.method private static getActionMethods(Ljava/lang/Class;)Lorg/emdev/utils/collections/SparseArrayEx;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/emdev/utils/collections/SparseArrayEx<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation

    .line 136
    new-instance v0, Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-direct {v0}, Lorg/emdev/utils/collections/SparseArrayEx;-><init>()V

    .line 138
    sget v1, Lorg/emdev/common/android/AndroidVersion;->VERSION:I

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    .line 139
    invoke-static {p0, v0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getActionsMethodsFromClassAnnotation(Ljava/lang/Class;Lorg/emdev/utils/collections/SparseArrayEx;)V

    return-object v0

    .line 141
    :cond_0
    invoke-static {p0, v0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getActionMethodsFromMethodAnnotations(Ljava/lang/Class;Lorg/emdev/utils/collections/SparseArrayEx;)V

    return-object v0
.end method

.method private static getActionMethodsFromMethodAnnotations(Ljava/lang/Class;Lorg/emdev/utils/collections/SparseArrayEx;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/emdev/utils/collections/SparseArrayEx<",
            "Ljava/lang/reflect/Method;",
            ">;)V"
        }
    .end annotation

    .line 161
    invoke-virtual {p0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object p0

    .line 162
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    .line 163
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getModifiers()I

    move-result v4

    .line 164
    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isPublic(I)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-static {v4}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v4

    if-nez v4, :cond_0

    .line 165
    invoke-virtual {v3}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v4

    .line 166
    invoke-static {v4}, Lorg/emdev/utils/LengthUtils;->length([Ljava/lang/Object;)I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_0

    const-class v5, Lorg/emdev/ui/actions/ActionEx;

    aget-object v4, v4, v1

    invoke-virtual {v5, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 167
    const-class v4, Lorg/emdev/ui/actions/ActionMethod;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 168
    const-class v4, Lorg/emdev/ui/actions/ActionMethod;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    check-cast v4, Lorg/emdev/ui/actions/ActionMethod;

    if-eqz v4, :cond_0

    .line 170
    invoke-interface {v4}, Lorg/emdev/ui/actions/ActionMethod;->ids()[I

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_0

    aget v7, v4, v6

    .line 171
    invoke-virtual {p1, v7, v3}, Lorg/emdev/utils/collections/SparseArrayEx;->put(ILjava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static getActionsMethodsFromClassAnnotation(Ljava/lang/Class;Lorg/emdev/utils/collections/SparseArrayEx;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Lorg/emdev/utils/collections/SparseArrayEx<",
            "Ljava/lang/reflect/Method;",
            ">;)V"
        }
    .end annotation

    .line 147
    const-class v0, Lorg/emdev/ui/actions/ActionTarget;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->isAnnotationPresent(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 148
    const-class v0, Lorg/emdev/ui/actions/ActionTarget;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/emdev/ui/actions/ActionTarget;

    .line 149
    invoke-interface {v0}, Lorg/emdev/ui/actions/ActionTarget;->actions()[Lorg/emdev/ui/actions/ActionMethodDef;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 151
    :try_start_0
    invoke-interface {v4}, Lorg/emdev/ui/actions/ActionMethodDef;->method()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Class;

    const-class v7, Lorg/emdev/ui/actions/ActionEx;

    aput-object v7, v6, v2

    invoke-virtual {p0, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    .line 152
    invoke-interface {v4}, Lorg/emdev/ui/actions/ActionMethodDef;->id()I

    move-result v4

    invoke-virtual {p1, v4, v5}, Lorg/emdev/utils/collections/SparseArrayEx;->put(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 154
    invoke-virtual {v4}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static declared-synchronized getMethod(Ljava/lang/Object;I)Ljava/lang/reflect/Method;
    .locals 3

    const-class v0, Lorg/emdev/ui/actions/ActionControllerMethod;

    monitor-enter v0

    .line 117
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    .line 119
    sget-object v1, Lorg/emdev/ui/actions/ActionControllerMethod;->s_methods:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/emdev/utils/collections/SparseArrayEx;

    if-nez v1, :cond_0

    .line 121
    invoke-static {p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getActionMethods(Ljava/lang/Class;)Lorg/emdev/utils/collections/SparseArrayEx;

    move-result-object v1

    .line 122
    sget-object v2, Lorg/emdev/ui/actions/ActionControllerMethod;->s_methods:Ljava/util/HashMap;

    invoke-virtual {v2, p0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_0
    invoke-virtual {v1, p1}, Lorg/emdev/utils/collections/SparseArrayEx;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method


# virtual methods
.method public getErrorInfo()Ljava/lang/Throwable;
    .locals 1

    .line 73
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod()Ljava/lang/reflect/Method;

    .line 74
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_errorInfo:Ljava/lang/Throwable;

    return-object v0
.end method

.method getMethod()Ljava/lang/reflect/Method;
    .locals 4

    .line 81
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    if-nez v0, :cond_4

    iget-object v0, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_errorInfo:Ljava/lang/Throwable;

    if-nez v0, :cond_4

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    iget-object v1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_controller:Lorg/emdev/ui/actions/IActionController;

    :goto_0
    iget-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    if-nez v2, :cond_3

    if-eqz v1, :cond_3

    .line 85
    invoke-interface {v1}, Lorg/emdev/ui/actions/IActionController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    invoke-interface {v1}, Lorg/emdev/ui/actions/IActionController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_action:Lorg/emdev/ui/actions/ActionEx;

    iget v3, v3, Lorg/emdev/ui/actions/ActionEx;->id:I

    invoke-static {v2, v3}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod(Ljava/lang/Object;I)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 89
    invoke-interface {v1}, Lorg/emdev/ui/actions/IActionController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v3

    :goto_1
    iput-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_target:Ljava/lang/Object;

    .line 90
    iget-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    if-nez v2, :cond_2

    .line 91
    iget-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_action:Lorg/emdev/ui/actions/ActionEx;

    iget v2, v2, Lorg/emdev/ui/actions/ActionEx;->id:I

    invoke-static {v1, v2}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod(Ljava/lang/Object;I)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    if-eqz v2, :cond_1

    move-object v3, v1

    .line 92
    :cond_1
    iput-object v3, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_target:Ljava/lang/Object;

    .line 84
    :cond_2
    invoke-interface {v1}, Lorg/emdev/ui/actions/IActionController;->getParent()Lorg/emdev/ui/actions/IActionController;

    move-result-object v1

    goto :goto_0

    :cond_3
    if-nez v2, :cond_4

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No appropriate method found for action "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_action:Lorg/emdev/ui/actions/ActionEx;

    iget-object v2, v2, Lorg/emdev/ui/actions/ActionEx;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " in the following classes: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 99
    new-instance v1, Ljava/lang/NoSuchMethodException;

    invoke-direct {v1, v0}, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_errorInfo:Ljava/lang/Throwable;

    .line 103
    :cond_4
    iget-object v0, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_method:Ljava/lang/reflect/Method;

    return-object v0
.end method

.method public invoke(Lorg/emdev/ui/actions/ActionEx;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 52
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 54
    iget-object v1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_target:Ljava/lang/Object;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 56
    :cond_0
    iget-object p1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_errorInfo:Ljava/lang/Throwable;

    throw p1
.end method

.method public isValid()Z
    .locals 1

    .line 64
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 182
    invoke-virtual {p0}, Lorg/emdev/ui/actions/ActionControllerMethod;->getMethod()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 183
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "no method: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/emdev/ui/actions/ActionControllerMethod;->m_errorInfo:Ljava/lang/Throwable;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_0
.end method
