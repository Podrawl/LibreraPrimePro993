.class Lnet/arnx/wmf2svg/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/arnx/wmf2svg/Main;->main([Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field sb:Ljava/lang/StringBuffer;

.field final synthetic val$gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;


# direct methods
.method constructor <init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->val$gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 80
    new-instance p1, Ljava/lang/StringBuffer;

    const/16 v0, 0x3e8

    invoke-direct {p1, v0}, Ljava/lang/StringBuffer;-><init>(I)V

    iput-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 83
    iget-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 84
    iget-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v1, "("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    if-eqz p3, :cond_e

    move p1, v0

    .line 86
    :goto_0
    array-length v1, p3

    if-ge p1, v1, :cond_e

    .line 87
    const-string v1, ", "

    if-lez p1, :cond_0

    iget-object v2, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 88
    :cond_0
    aget-object v2, p3, p1

    instance-of v3, v2, [I

    const-string v4, "]"

    const-string v5, "["

    if-eqz v3, :cond_3

    .line 89
    check-cast v2, [I

    .line 90
    iget-object v3, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v0

    .line 91
    :goto_1
    array-length v5, v2

    if-ge v3, v5, :cond_2

    if-lez v3, :cond_1

    .line 92
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 93
    :cond_1
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    aget v6, v2, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 95
    :cond_2
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_5

    .line 96
    :cond_3
    instance-of v3, v2, [B

    if-eqz v3, :cond_7

    .line 97
    check-cast v2, [B

    .line 98
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "extTextOut"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x4

    if-ne p1, v1, :cond_4

    .line 99
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    const/16 v3, 0x22

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 100
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    new-instance v4, Ljava/lang/String;

    const-string v5, "file.encoding"

    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 101
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto/16 :goto_5

    .line 103
    :cond_4
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v1, v0

    .line 104
    :goto_2
    array-length v3, v2

    if-ge v1, v3, :cond_6

    .line 105
    aget-byte v3, v2, v1

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    .line 106
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_5

    .line 107
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    const-string v6, "0"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 109
    :cond_5
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 111
    :cond_6
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5

    .line 113
    :cond_7
    instance-of v3, v2, [D

    if-eqz v3, :cond_a

    .line 114
    check-cast v2, [D

    .line 115
    iget-object v3, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v0

    .line 116
    :goto_3
    array-length v5, v2

    if-ge v3, v5, :cond_9

    if-lez v3, :cond_8

    .line 117
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 118
    :cond_8
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    aget-wide v6, v2, v3

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 120
    :cond_9
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5

    .line 121
    :cond_a
    instance-of v3, v2, [Ljava/lang/Object;

    if-eqz v3, :cond_d

    .line 122
    check-cast v2, [Ljava/lang/Object;

    .line 123
    iget-object v3, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move v3, v0

    .line 124
    :goto_4
    array-length v5, v2

    if-ge v3, v5, :cond_c

    if-lez v3, :cond_b

    .line 125
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 126
    :cond_b
    iget-object v5, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    aget-object v6, v2, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 128
    :cond_c
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5

    .line 130
    :cond_d
    iget-object v1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    :goto_5
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    .line 134
    :cond_e
    iget-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 135
    invoke-static {}, Lnet/arnx/wmf2svg/Main;->-$$Nest$sfgetlog()Ljava/util/logging/Logger;

    move-result-object p1

    iget-object v0, p0, Lnet/arnx/wmf2svg/Main$1;->sb:Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/logging/Logger;->fine(Ljava/lang/String;)V

    .line 137
    :try_start_0
    iget-object p1, p0, Lnet/arnx/wmf2svg/Main$1;->val$gdi:Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-virtual {p2, p1, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 139
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    throw p1
.end method
