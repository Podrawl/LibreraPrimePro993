.class Lcom/foobnix/hypen/HyphenPattern$21;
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

    .line 231
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x3

    .line 233
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "u1\u00ed1ba1bi1bo1bu1ca1ce1ci1co1cu1da1de1di1do3du1fa1fe1fi1fo1fu1ga1ge1gi1go1gu1ha1he1hi1ho1hu1ja1je1ji1jo1ju1la1le1li1lo1lu1ma1me1mi1mo1mu1na1ne3ni1no1nu1pa3pe3pi3po1pu1qu1ra1re1ri1ro1ru1sa1se1si1so1su1ta1te1ti1to1tu1va1ve1vi1vo1vu1xa1xe1xi1xo1xu1za1ze1zi1zo1zu1b\u00e91b\u00ed1b\u00f31b\u00fa1b\u00e01b\u00e81b\u00f21c\u00e91c\u00ed1c\u00f31c\u00fa1c\u00e01c\u00e81c\u00f21\u00e7o1\u00e7a1\u00e7u1\u00e7\u00f31\u00e7\u00fa1\u00e7\u00e01\u00e7\u00f21d\u00e91d\u00ed1d\u00f31d\u00fa1d\u00e01d\u00e81d\u00f21f\u00e91f\u00ed1f\u00f31f\u00fa1f\u00e01f\u00e81f\u00f21g\u00e91g\u00ed1g\u00f31g\u00fa1g\u00e01g\u00e81g\u00f21g\u00fc1h\u00e91h\u00ed1h\u00f31h\u00fa1h\u00e01h\u00e81h\u00f21j\u00e91j\u00ed1j\u00f31j\u00fa1j\u00e01j\u00e81j\u00f21l\u00e91l\u00ed1l\u00f31l\u00fa1l\u00e01l\u00e81l\u00f21m\u00e91m\u00ed1m\u00f31m\u00fa1m\u00e01m\u00e81m\u00f21n\u00e91n\u00ed1n\u00f31n\u00fa1n\u00e01n\u00e81n\u00f21p\u00e91p\u00ed1p\u00f31p\u00fa1p\u00e01p\u00e81p\u00f21q\u00fc1r\u00e91r\u00ed1r\u00f31r\u00fa1r\u00e01r\u00e81r\u00f21s\u00e91s\u00ed1s\u00f31s\u00fa1s\u00e01s\u00e81s\u00f21t\u00e91t\u00ed1t\u00f31t\u00fa1t\u00e01t\u00e81t\u00f21v\u00e91v\u00ed1v\u00f31v\u00fa1v\u00e01v\u00e81v\u00f21x\u00e91x\u00ed1x\u00f31x\u00fa1x\u00e01x\u00e81x\u00f21z\u00e91z\u00ed1z\u00f31z\u00fa1z\u00e01z\u00e81z\u00f23pr\u00fc1\u00f2\u00fc1\u00e8\u00fc1\u00e0\u00fc1\u00fa\u00fc1\u00f3\u00fc1\u00ed\u00fc1\u00e9\u00fc1o\u00fc1e\u00fc1a\u00ef1i\u00ef1\u00f2\u00ef1\u00e8\u00ef1\u00e0\u00ef1\u00fa\u00ef1\u00f3\u00ef1\u00ed\u00ef1\u00e9\u00ef1o\u00ef1e\u00ef1a\u00f21\u00fc\u00f21\u00ef\u00f21o\u00f21e\u00f21a\u00e81\u00fc\u00e81\u00ef\u00e81o\u00e81e\u00e81a\u00e01\u00fc\u00e01\u00ef\u00e01o\u00e01e\u00e01a\u00fa1\u00fc\u00fa1\u00ef\u00fa1o\u00fa1e\u00fa1a\u00f31\u00fc\u00f31\u00ef\u00f31o\u00f31e\u00f31a\u00ed1\u00fc\u00ed1\u00ef\u00ed1o\u00ed1e\u00ed1a\u00e91\u00fc\u00e91\u00ef\u00e91o\u00e91e\u00e91au1\u00fcu1\u00efu1\u00f2u1\u00e8u1\u00e0u1\u00fau1\u00f31beu1\u00e9o1\u00fco1\u00efo1\u00f2o1\u00e8o1\u00e0o1\u00fao1\u00f3o1\u00edo1\u00e9i1\u00fci1\u00efi1\u00f2i1\u00e8i1\u00e0i1\u00fai1\u00f3i1\u00edi1\u00e9e1\u00fce1\u00efe1\u00f2e1\u00e8e1\u00e0e1\u00fae1\u00f3e1\u00ede1\u00e9a1\u00fca1\u00efa1\u00f2a1\u00e8a1\u00e0a1\u00faa1\u00f3a1\u00eda1\u00e9u1ou1eu1ao1oo1eo1ai1oi1ei1ae1oe1ee1aa1oa1ea1a"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 234
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "g\u00fc2\u00e9p2se_i2\u00f2_u2\u00e8_u2\u00f2gu2agu2egu2igu2oqu2aqu2equ2iqu2ogu2\u00e9gu2\u00edgu2\u00f3gu2\u00e0gu2\u00e8gu2\u00f2qu2\u00e9qu2\u00edqu2\u00f3qu2\u00e0qu2\u00e8qu2\u00f2g\u00fc2e_i2\u00e8g\u00fc2\u00edg\u00fc2\u00e8g\u00fc2iq\u00fc2eq\u00fc2\u00e9q\u00fc2\u00edq\u00fc2\u00e8q\u00fc2io3ron3siig3ne3lea3ria3ne3ser3nei3nef3exp_th2_ch2p2s\u00edg2n\u00f2g2nop2si"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x5

    .line 235
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "u1i2\u00ed1f2l\u00fa1f2l\u00f31f2l\u00ed1f2l\u00e91d2r\u00f21d2r\u00e81d2r\u00e01d2r\u00fa1d2r\u00f31d2r\u00ed1d2r\u00e91c2r\u00f21c2r\u00e81c2r\u00e01c2r\u00fa1c2r\u00f31c2r\u00ed1c2r\u00e91c2l\u00f21c2l\u00e81c2l\u00e01c2l\u00fa1c2l\u00f31c2l\u00ed1c2l\u00e91b2r\u00f21b2r\u00e81b2r\u00e01b2r\u00fa1b2r\u00f31b2r\u00ed1b2r\u00e91b2l\u00f21b2l\u00e81b2l\u00e01b2l\u00fa1b2l\u00f31b2l\u00ed1b2l\u00e91l2l\u00f21l2l\u00e81l2l\u00e01l2l\u00fa1l2l\u00f31l2l\u00ed1l2l\u00e91n2yu1n2yo1n2yi1n2ye1n2ya1t2ru1t2ro1t2ri1t2re1t2ra1p2ru1p2ro1p2ri1p2re1p2ra1p2lu1p2lo1p2li1p2le1p2la1g2ru1g2ro1g2ri1g2re1g2ra1g2lu1g2lo1g2li1g2le1g2la1f2ru1f2ro1f2ri1f2re1f2ra1f2lu1f2lo1f2li1f2le1f2la1d2ru1d2ro1d2ri1d2re1d2ra1c2ru1c2ro1c2ri1c2re1c2ra1c2lu1c2lo1c2li1c2le1c2la1b2ru1b2ro1b2ri1b2re1b2ra1b2lu1b2lo1b2li1b2le1b2la1l2lu3l2lo1l2li1l2lea1i2aa1i2ea1i2oa1i2ua1u2aa1u2ea1u2ia1u2oa1u2ue1i2ae1i2ee1i2oe1i2ue1u2ae1u2ee1u2ie1u2oe1u2ui1i2ai1i2ei1i2oi1i2ui1u2ai1u2ei1u2ii1u2oi1u2uo1i2ao1i2eo1i2oo1i2uo1u2ao1u2eo1u2oo1u2io1u2uu1i2au1i2eu1i2ou1i2uu1u2au1u2eu1u2iu1u2ou1u2ua1i2\u00e9a1i2\u00eda1i2\u00f3a1i2\u00faa1i2\u00e0a1i2\u00e8a1i2\u00f2a1u2\u00e9a1u2\u00eda1u2\u00f3a1u2\u00faa1u2\u00e0a1u2\u00e8a1u2\u00f2e1i2\u00e9e1i2\u00ede1i2\u00f3e1i2\u00fae1i2\u00e0e1i2\u00e8e1i2\u00f2e1u2\u00e9e1u2\u00ede1u2\u00f3e1u2\u00fae1u2\u00e0e1u2\u00e8e1u2\u00f2i1i2\u00e9i1i2\u00edi1i2\u00f3i1i2\u00fai1i2\u00e0i1i2\u00e8i1i2\u00f2i1u2\u00e9i1u2\u00edi1u2\u00f3i1u2\u00fai1u2\u00e0i1u2\u00e8i1u2\u00f2o1i2\u00e9o1i2\u00edo1i2\u00f3o1i2\u00fao1i2\u00e0o1i2\u00e8o1i2\u00f2o1u2\u00e9o1u2\u00edo1u2\u00f3o1u2\u00fao1u2\u00e0o1u2\u00e8o1u2\u00f2u1i2\u00e91f2l\u00f2u1i2\u00f3u1i2\u00fau1i2\u00e0u1i2\u00e8u1i2\u00f2u1u2\u00e9u1u2\u00edu1u2\u00f3u1u2\u00fau1u2\u00e0u1u2\u00e8u1u2\u00f2\u00e91i2a\u00e91i2e\u00e91i2o\u00e91i2u\u00e91u2a\u00e91u2e\u00e91u2o\u00e91u2i\u00e91u2u\u00ed1i2a\u00ed1i2e\u00ed1i2o\u00ed1i2u\u00ed1u2a\u00ed1u2e\u00ed1u2o\u00ed1u2i\u00ed1u2u\u00f31i2a\u00f31i2e\u00f31i2o\u00f31i2u\u00f31u2a\u00f31u2e\u00f31u2o\u00f31u2i\u00f31u2u\u00fa1i2a\u00fa1i2e\u00fa1i2o\u00fa1i2u\u00fa1u2a\u00fa1u2e\u00fa1u2o\u00fa1u2i\u00fa1u2u\u00e01i2a\u00e01i2e\u00e01i2o\u00e01i2u\u00e01u2a\u00e01u2e\u00e01u2o\u00e01u2i\u00e01u2u\u00e81i2a\u00e81i2e\u00e81i2o\u00e81i2u\u00e81u2a\u00e81u2e\u00e81u2o\u00e81u2i\u00e81u2u\u00f21i2a\u00f21i2e\u00f21i2o\u00f21i2u\u00f21u2a\u00f21u2e\u00f21u2o\u00f21u2i\u00f21u2u\u00ef1i2a\u00ef1i2e\u00ef1i2o\u00ef1i2\u00e9\u00ef1i2\u00ed\u00ef1i2\u00f3\u00ef1i2\u00fa\u00ef1i2\u00e0\u00ef1i2\u00e8\u00ef1i2\u00f2\u00ef1i2u\u00ef1u2a\u00ef1u2e\u00ef1u2o\u00ef1u2\u00e9\u00ef1u2\u00ed\u00ef1u2\u00f3\u00ef1u2\u00fa\u00ef1u2\u00e0\u00ef1u2\u00e8\u00ef1u2\u00f2\u00ef1u2i\u00ef1u2u\u00fc1i2a\u00fc1i2e\u00fc1i2o\u00fc1i2\u00e9\u00fc1i2\u00ed\u00fc1i2\u00f3\u00fc1i2\u00fa\u00fc1i2\u00e0\u00fc1i2\u00e8\u00fc1i2\u00f2\u00fc1i2u\u00fc1u2a\u00fc1u2e\u00fc1u2o\u00fc1u2\u00e9\u00fc1u2\u00ed\u00fc1u2\u00f3\u00fc1u2\u00fa\u00fc1u2\u00e0\u00fc1u2\u00e8\u00fc1u2\u00f2\u00fc1u2i\u00fc1u2u_hi2a_hi2e_hi2o_hi2u_hu2a_hu2e_hu2i_hu2o1f2l\u00e81f2r\u00e91f2r\u00ed1f2r\u00f3_hi2\u00e9_hi2\u00f3_hi2\u00fa_hi2\u00e0_hi2\u00e8_hi2\u00f2_hu2\u00e9_hu2\u00ed_hu2\u00f3_hu2\u00e0_hu2\u00e8_hu2\u00f21f2r\u00fa1f2r\u00e01f2r\u00e81f2r\u00f21g2l\u00e91g2l\u00ed1g2l\u00f31g2l\u00fa1g2l\u00e01g2l\u00e81g2l\u00f21g2r\u00e91g2r\u00ed1g2r\u00f31g2r\u00fa1g2r\u00e01g2r\u00e81g2r\u00f21p2l\u00e91p2l\u00ed1p2l\u00f31p2l\u00fa1p2l\u00e01p2l\u00e81p2l\u00f21p2r\u00e91p2r\u00ed1p2r\u00f31p2r\u00fa1p2r\u00e0ui3etsub3as3esps3empqui3e1p2r\u00e81p2r\u00f2in3ex1t2r\u00e9es3asa1um_e1um_i1um_o1um_u1um_es3ap_be2n_be2s_bi2s_ca2p_ce2les3afe3ris_co2n_co2r_de2s_di2s_en3ae3rio1t2r\u00ede3ismbi3se1t2r\u00f31t2r\u00fa_in3o1t2r\u00e0_ma2l3l2la_pa2n_pe2r1t2r\u00e81t2r\u00f21n2y\u00e91n2y\u00ed_re2d_su2b1n2y\u00f31n2y\u00fa1n2y\u00e0p2neu1n2y\u00e81n2y\u00f21f2l\u00e0o3gn\u00f2"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x6

    .line 236
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_in3aces3int_sub3oes3arr_cla2res3aco_co2ll_psa2l_pos2t_pe3rides3avdes3ar_in3es_in3ap_in3addes3ag"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x7

    .line 237
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "u1ista__inte2rdes3enc_supe2ra1isme__hipe2re1isme_i1isme_o1isme_u1isme__rebe2sa1ista_e1ista_o1ista_i1ista__tran2s"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x8

    .line 238
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_subde2s_antihi2"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x9

    .line 239
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_hiperm2n"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0xa

    .line 240
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_mal1t2husein1s2tein"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0xc

    .line 241
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "ru1t2herfordni2etz1sc2he"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$21;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
