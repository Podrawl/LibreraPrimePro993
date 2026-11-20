.class public Lnet/arnx/wmf2svg/Main;
.super Ljava/lang/Object;
.source "Main.java"


# static fields
.field private static log:Ljava/util/logging/Logger;


# direct methods
.method static bridge synthetic -$$Nest$sfgetlog()Ljava/util/logging/Logger;
    .locals 1

    sget-object v0, Lnet/arnx/wmf2svg/Main;->log:Ljava/util/logging/Logger;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lnet/arnx/wmf2svg/Main;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lnet/arnx/wmf2svg/Main;->log:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v3, v0

    move-object v4, v3

    move v2, v1

    move v5, v2

    move v6, v5

    move v7, v6

    .line 47
    :goto_0
    array-length v8, p0

    const/4 v9, 0x1

    if-ge v2, v8, :cond_6

    .line 48
    aget-object v8, p0, v2

    const-string v10, "-"

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 49
    aget-object v8, p0, v2

    const-string v10, "-debug"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move v7, v9

    goto :goto_1

    .line 51
    :cond_0
    aget-object v8, p0, v2

    const-string v10, "-compatible"

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    move v5, v9

    goto :goto_1

    .line 53
    :cond_1
    aget-object v6, p0, v2

    const-string v8, "-replace-symbol-font"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v9

    goto :goto_1

    .line 56
    :cond_2
    invoke-static {}, Lnet/arnx/wmf2svg/Main;->usage()V

    return-void

    .line 59
    :cond_3
    array-length v8, p0

    add-int/lit8 v8, v8, -0x2

    if-ne v2, v8, :cond_4

    .line 60
    aget-object v3, p0, v2

    goto :goto_1

    .line 61
    :cond_4
    array-length v8, p0

    sub-int/2addr v8, v9

    if-ne v2, v8, :cond_5

    .line 62
    aget-object v4, p0, v2

    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    if-eqz v3, :cond_b

    if-nez v4, :cond_7

    goto :goto_5

    .line 72
    :cond_7
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 73
    new-instance v3, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;

    invoke-direct {v3}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;-><init>()V

    .line 74
    new-instance v8, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;

    invoke-direct {v8, v5}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;-><init>(Z)V

    .line 75
    invoke-virtual {v8, v6}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->setReplaceSymbolFont(Z)V

    if-eqz v7, :cond_8

    .line 77
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 78
    new-array v6, v9, [Ljava/lang/Class;

    const-class v7, Lnet/arnx/wmf2svg/gdi/Gdi;

    aput-object v7, v6, v1

    .line 79
    new-instance v1, Lnet/arnx/wmf2svg/Main$1;

    invoke-direct {v1, v8}, Lnet/arnx/wmf2svg/Main$1;-><init>(Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;)V

    invoke-static {v5, v6, v1}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/arnx/wmf2svg/gdi/Gdi;

    invoke-virtual {v3, v2, v1}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;->parse(Ljava/io/InputStream;Lnet/arnx/wmf2svg/gdi/Gdi;)V

    goto :goto_2

    .line 144
    :cond_8
    invoke-virtual {v3, v2, v8}, Lnet/arnx/wmf2svg/gdi/wmf/WmfParser;->parse(Ljava/io/InputStream;Lnet/arnx/wmf2svg/gdi/Gdi;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 149
    :goto_2
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 150
    :try_start_2
    aget-object p0, p0, v9

    const-string v0, ".svgz"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    .line 151
    new-instance p0, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {p0, v1}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, p0

    goto :goto_3

    :cond_9
    move-object v0, v1

    .line 154
    :goto_3
    :try_start_3
    invoke-virtual {v8, v0}, Lnet/arnx/wmf2svg/gdi/svg/SvgGdi;->write(Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 156
    :try_start_4
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_4

    :catchall_1
    move-exception p0

    :goto_4
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 157
    :cond_a
    throw p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 159
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    .line 67
    :cond_b
    :goto_5
    invoke-static {}, Lnet/arnx/wmf2svg/Main;->usage()V

    return-void
.end method

.method private static usage()V
    .locals 2

    .line 164
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "java -jar wmf2svg.jar [wmf filename] [svg filename(svg, xml, or .svgz)]"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v0, -0x1

    .line 165
    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    return-void
.end method
