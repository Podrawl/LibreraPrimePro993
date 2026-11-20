.class public Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;
.super Ljava/lang/Object;
.source "FileCredentialStore.java"

# interfaces
.implements Lcom/google/api/client/auth/oauth2/CredentialStore;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final IS_WINDOWS:Z

.field private static final LOGGER:Ljava/util/logging/Logger;


# instance fields
.field private credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

.field private final file:Ljava/io/File;

.field private final jsonFactory:Lcom/google/api/client/json/JsonFactory;

.field private final lock:Ljava/util/concurrent/locks/Lock;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 49
    const-class v0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->LOGGER:Ljava/util/logging/Logger;

    .line 63
    sget-char v0, Ljava/io/File;->separatorChar:C

    const/16 v1, 0x5c

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sput-boolean v0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->IS_WINDOWS:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/google/api/client/json/JsonFactory;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    .line 58
    new-instance v0, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-direct {v0}, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;-><init>()V

    iput-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    .line 71
    invoke-static {p1}, Lcom/google/api/client/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iput-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->file:Ljava/io/File;

    .line 72
    invoke-static {p2}, Lcom/google/api/client/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/api/client/json/JsonFactory;

    iput-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    .line 74
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 75
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 76
    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to create parent directory: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->isSymbolicLink(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 83
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    move-result p2

    if-nez p2, :cond_2

    .line 85
    invoke-direct {p0, p1}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->loadCredentials(Ljava/io/File;)V

    return-void

    :cond_2
    const/4 p2, 0x0

    .line 88
    invoke-virtual {p1, p2, p2}, Ljava/io/File;->setReadable(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 89
    invoke-virtual {p1, p2, p2}, Ljava/io/File;->setWritable(ZZ)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 90
    invoke-virtual {p1, p2, p2}, Ljava/io/File;->setExecutable(ZZ)Z

    move-result p2

    if-nez p2, :cond_4

    .line 91
    :cond_3
    sget-object p2, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->LOGGER:Ljava/util/logging/Logger;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to change file permissions for everybody: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    :cond_4
    const/4 p2, 0x1

    .line 94
    invoke-virtual {p1, p2}, Ljava/io/File;->setReadable(Z)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1, p2}, Ljava/io/File;->setWritable(Z)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 98
    invoke-direct {p0}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->save()V

    return-void

    .line 95
    :cond_5
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to set file permissions: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 80
    :cond_6
    new-instance p2, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unable to use a symbolic link: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private loadCredentials(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 155
    :try_start_0
    iget-object p1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    const-class v1, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {p1, v0, v1}, Lcom/google/api/client/json/JsonFactory;->fromInputStream(Ljava/io/InputStream;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    iput-object p1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 157
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 158
    throw p1
.end method

.method private save()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->file:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 164
    :try_start_0
    iget-object v1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->jsonFactory:Lcom/google/api/client/json/JsonFactory;

    sget-object v2, Lcom/google/api/client/util/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v0, v2}, Lcom/google/api/client/json/JsonFactory;->createJsonGenerator(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)Lcom/google/api/client/json/JsonGenerator;

    move-result-object v1

    .line 165
    iget-object v2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {v1, v2}, Lcom/google/api/client/json/JsonGenerator;->serialize(Ljava/lang/Object;)V

    .line 166
    invoke-virtual {v1}, Lcom/google/api/client/json/JsonGenerator;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 168
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 169
    throw v1
.end method


# virtual methods
.method public delete(Ljava/lang/String;Lcom/google/api/client/auth/oauth2/Credential;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 133
    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 135
    :try_start_0
    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {p2, p1}, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;->delete(Ljava/lang/String;)V

    .line 136
    invoke-direct {p0}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->save()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    iget-object p1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 139
    throw p1
.end method

.method protected isSymbolicLink(Ljava/io/File;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    sget-boolean v0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->IS_WINDOWS:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 114
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 115
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v0

    .line 117
    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public load(Ljava/lang/String;Lcom/google/api/client/auth/oauth2/Credential;)Z
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 146
    :try_start_0
    iget-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {v0, p1, p2}, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;->load(Ljava/lang/String;Lcom/google/api/client/auth/oauth2/Credential;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 149
    throw p1
.end method

.method public final migrateTo(Lcom/google/api/client/util/store/DataStore;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/api/client/util/store/DataStore<",
            "Lcom/google/api/client/auth/oauth2/StoredCredential;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {v0, p1}, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;->migrateTo(Lcom/google/api/client/util/store/DataStore;)V

    return-void
.end method

.method public final migrateTo(Lcom/google/api/client/util/store/FileDataStoreFactory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-static {p1}, Lcom/google/api/client/auth/oauth2/StoredCredential;->getDefaultDataStore(Lcom/google/api/client/util/store/DataStoreFactory;)Lcom/google/api/client/util/store/DataStore;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->migrateTo(Lcom/google/api/client/util/store/DataStore;)V

    return-void
.end method

.method public store(Ljava/lang/String;Lcom/google/api/client/auth/oauth2/Credential;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->credentials:Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;

    invoke-virtual {v0, p1, p2}, Lcom/google/api/client/extensions/java6/auth/oauth2/FilePersistedCredentials;->store(Ljava/lang/String;Lcom/google/api/client/auth/oauth2/Credential;)V

    .line 125
    invoke-direct {p0}, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->save()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    iget-object p1, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lcom/google/api/client/extensions/java6/auth/oauth2/FileCredentialStore;->lock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 128
    throw p1
.end method
