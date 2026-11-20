.class Lcom/foobnix/hypen/HyphenPattern$18;
.super Ljava/util/HashMap;
.source "HyphenPattern.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/hypen/HyphenPattern;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/HashMap<",
        "Ljava/lang/Integer;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 2

    .line 200
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 202
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1-"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$18;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 203
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1ba1be1bi1bo1bu1b\u00e11b\u00e21b\u00e31b\u00e91b\u00ed1b\u00f31b\u00fa1b\u00ea1b\u00f51ca1ce1ci1co1cu1c\u00e11c\u00e21c\u00e31c\u00e91c\u00ed1c\u00f31c\u00fa1c\u00ea1c\u00f51\u00e7a1\u00e7e1\u00e7i1\u00e7o1\u00e7u1\u00e7\u00e11\u00e7\u00e21\u00e7\u00e31\u00e7\u00e91\u00e7\u00ed1\u00e7\u00f31\u00e7\u00fa1\u00e7\u00ea1\u00e7\u00f51da1de1di1do1du1d\u00e11d\u00e21d\u00e31d\u00e91d\u00ed1d\u00f31d\u00fa1d\u00ea1d\u00f51fa1fe1fi1fo1fu1f\u00e11f\u00e21f\u00e31f\u00e91f\u00ed1f\u00f31f\u00fa1f\u00ea1f\u00f51ga1ge1gi1go1gu1g\u00e11g\u00e21g\u00e31g\u00e91g\u00ed1g\u00f31g\u00fa1g\u00ea1g\u00f51ja1je1ji1jo1ju1j\u00e11j\u00e21j\u00e31j\u00e91j\u00ed1j\u00f31j\u00fa1j\u00ea1j\u00f51ka1ke1ki1ko1ku1k\u00e11k\u00e21k\u00e31k\u00e91k\u00ed1k\u00f31k\u00fa1k\u00ea1k\u00f51la1le1li1lo1lu1l\u00e11l\u00e21l\u00e31l\u00e91l\u00ed1l\u00f31l\u00fa1l\u00ea1l\u00f51ma1me1mi1mo1mu1m\u00e11m\u00e21m\u00e31m\u00e91m\u00ed1m\u00f31m\u00fa1m\u00ea1m\u00f51na1ne1ni1no1nu1n\u00e11n\u00e21n\u00e31n\u00e91n\u00ed1n\u00f31n\u00fa1n\u00ea1n\u00f51pa1pe1pi1po1pu1p\u00e11p\u00e21p\u00e31p\u00e91p\u00ed1p\u00f31p\u00fa1p\u00ea1p\u00f51ra1re1ri1ro1ru1r\u00e11r\u00e21r\u00e31r\u00e91r\u00ed1r\u00f31r\u00fa1r\u00ea1r\u00f51sa1se1si1so1su1s\u00e11s\u00e21s\u00e31s\u00e91s\u00ed1s\u00f31s\u00fa1s\u00ea1s\u00f51ta1te1ti1to1tu1t\u00e11t\u00e21t\u00e31t\u00e91t\u00ed1t\u00f31t\u00fa1t\u00ea1t\u00f51va1ve1vi1vo1vu1v\u00e11v\u00e21v\u00e31v\u00e91v\u00ed1v\u00f31v\u00fa1v\u00ea1v\u00f51xa1xe1xi1xo1xu1x\u00e11x\u00e21x\u00e31x\u00e91x\u00ed1x\u00f31x\u00fa1x\u00ea1x\u00f51za1ze1zi1zo1zu1z\u00e11z\u00e21z\u00e31z\u00e91z\u00ed1z\u00f31z\u00fa1z\u00ea1z\u00f5a3aa3ea3oc3ce3ae3ee3oi3ai3ei3ii3oi3\u00e2i3\u00eai3\u00f4o3ao3eo3or3rs3su3au3eu3ou3u"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$18;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 204
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1b2l1b2r1c2h1c2l1c2r1d2l1d2r1f2l1f2r1g2l1g2r1k2l1k2r1l2h1n2h1p2l1p2r1t2l1t2r1v2l1v2r1w2l1w2r"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$18;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x5

    .line 205
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1gu4a1gu4e1gu4i1gu4o1qu4a1qu4e1qu4i1qu4o"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$18;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
