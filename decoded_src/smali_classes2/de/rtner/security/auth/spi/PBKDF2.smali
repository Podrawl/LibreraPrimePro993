.class public interface abstract Lde/rtner/security/auth/spi/PBKDF2;
.super Ljava/lang/Object;
.source "PBKDF2.java"


# virtual methods
.method public abstract deriveKey(Ljava/lang/String;)[B
.end method

.method public abstract deriveKey(Ljava/lang/String;I)[B
.end method

.method public abstract getParameters()Lde/rtner/security/auth/spi/PBKDF2Parameters;
.end method

.method public abstract getPseudoRandomFunction()Lde/rtner/security/auth/spi/PRF;
.end method

.method public abstract setParameters(Lde/rtner/security/auth/spi/PBKDF2Parameters;)V
.end method

.method public abstract setPseudoRandomFunction(Lde/rtner/security/auth/spi/PRF;)V
.end method

.method public abstract verifyKey(Ljava/lang/String;)Z
.end method
