.class Lcom/foobnix/hypen/HyphenPattern$30;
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

    .line 312
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x2

    .line 314
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "1k1\u021b1b1c1d1z\u00ee21ja11l1m1x1v1s2\u0219"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x3

    .line 315
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "2lv\u01033v_n22b_2bc2bdb2lbo1z4m2bs2bt2b\u021bbu3_p44c_2ccc4l2cm2cs2ct2c\u021b2cv_s44d_2dc2dj2dm3du2ec2zbe3ee1he1\u00ee2ele2m2ene1r2e\u02192z_2e\u021be3ue2x2ez1f42f_3fa3fo2ft1g22g_g4l2h_2i14i__\u02194i2\u00ee3xui2n3xo3xii2s_z2\u00ee3d\u00ee3e\u00ee3t\u00ee3\u021b\u00ee3zu2s2j_2jd2jlj4ua3ea2m4l_3xe2lb2lc2ld2lf2lg2lm2lp2ls2lt2l\u021b3lu_g4a2n2m_3ma3m\u01032mb3x\u01033me2mf3mi3m\u00ee3mo3xa2mp2mt2m\u021b3mu2mv4n_3na3n\u01032nc2nd3ne2ng3ni3n\u00een3jn1n3non1r2nt2n\u021b5nu2nz2odo3e2x_2au3vr2ono1oo3u1p22p_3pap4l4r_2rb2rc2rdr2e2v_2rf2rg2\u010312rk2rl2rm2rp2rt2r\u021b2rv2rz\u01033i4s_5sa5s\u01032sc3se3si3s\u00ee4sms1n3so2sp2st5su\u01033\u02194\u0219_3\u0219a3\u0219e1\u0219i3\u0219\u00ee3\u0219o\u02192p3\u0219u1t24t_u3\u0219t4l\u01033u2\u021b_3\u021ba3\u021b\u0103\u021bu32u16u_u\u01033u3eu2l"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 316
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "li3eiz3v2ci_3ziici2o\u00ee3lo\u00eena3\u00een5\u0219\u00ee3ri\u00ee3r\u00ee\u00eer5\u0219\u00ee\u02193tcis2\u00ee4tiao2g\u00ee4\u021bi2atr2c5nco2\u021b2a\u021ba2ji_ji2\u021b2a\u021b\u0103_ni2ju3t3culcu2\u021ba3uaa3uda3ugda4mda2\u021ble2aa3ul2zi_4li_li3a_a2zli3oa3un2l5na3ur2d1n2l3\u0219a3use1ace1aje1ale1a\u0219e1atea2\u021be1ava3uz2z2gzu2\u021bme2z3zonee2a4mi_mi2\u021b1efa2m1n\u0103i2ee3iie3ile3ime3inza2\u021bmu2\u021be3it\u01032m2\u0103nu3mon4_i2ae5nee1o14nefe3on_u4i4ni_2era2er\u01032erc2e2sno4\u0219\u01032zins3fn4s\u00een3\u02192n4\u0219ie3\u0219in5ti_i2e_i3\u021bnu3anu3\u0103nu5mba2\u021bo1ago2al2ocaeu5\u02192ac\u0103o3i2_i3vez\u01035bi2eom4n3biiafo32v1no1rao1r\u0103or2co1reo1rio1r\u00eeo1rovi2\u021bo1ruo3\u0219i2vi_o5ti3f\u0103\u02192fi_fi3e2z1n2p3cve2zpe2\u021b2pi_pi2epi3opi2\u021bpi2zb4lupo4\u0219po2\u021b2p3s2p3\u02192p3t2p3\u021bve2\u021bpu4\u0219f5tua3ila3iug\u01033\u021b2gi_2alt2g3m2g3n2r1h4ri_ri3ago5nu3umri3v3gu32g3v_\u00ee4m2r1nu3ui2hi_2r1r2rs2r3spr3st2r3\u0219hi2ahi3chi4u2h1n2z2v3zili2aii2a\u0219s\u01034ms\u01034\u0219ia2\u021b4sc_i3c\u0103se2ases2se4\u02194s2f5sf\u00eei2edsi3pi3ia3s4li3iei3iii3ilu2toi3ini3irsto3i3itsu2\u021b2an_an4s4ila\u0219a2\u021b3\u0219\u01032i3lei3lo4\u0219i_5\u0219ii5\u0219il3\u0219in2anu4\u02195n\u0219nu5c\u01032can2z\u02192tice2a3invi3od2t3c2t3dte2au4\u0219tio2\u021b2t3f4ti_ti3ati3e3til3tinti2\u021b2t\u00ee_ip\u010352t3m3tol3tor2t3ttu3atu4\u02194t3zce2\u021bis3f4ispi\u02193t\u021be2\u021b2\u021bi_3\u021bia3\u021bie3\u021bii3\u021bil\u021bi2\u021b3\u021biui5ti\u021bu5ixe2zi3uau2a_u2adu3aui3ulu\u0103s2i3um4uguu3inu3iru3isu3itu3izi3usu3lau3l\u0103u3leu3l\u00eeu3lour2zi3utu4st"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x5

    .line 317
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "e3i2e3s2coi\u021bi2aa5t4use4e_2ghi_se3spachi5cu3imi3undi3unuopi3eopla2_u5nie3i2o\u0103rgi5_a3ice3i4u\u01034\u02193to2ric\u01032ti_\u0103ti4eemon5a3i2aos5tia5n2ede4sc2m3s2ot3odzi2an3i2acia3g4di2anp\u0103r3\u021bca3ut\u00ee5\u021biiani2e4n1adna3inpi3e_4\u0219ti_4\u02193trpi3ezc\u0103tu53z2olta3utn2cisn2cizes3cote5nies5tine1abne1anne1apdo4ilp4\u021bi_3tii_pu3b44n1egne3s24nevi4n1exa3i2eng3\u0103t_cre1to2to3tru_3trul3truo4t3s2re2bive5nitu3im4t3un2chi_re4\u0219ini3ezb\u0103nu5ai3s21evita3utel\u01032tiri3e\u021b\u021bi3a_ri3ezri5mil\u0103tu52n3s2bi2a_ci3spns3poezi3arna2\u021be2z1oebu5iin2g\u0103n5t4uciza2u2biau2b3lu2b1oub3s2eci2abi2atu3i2au3i2ei3oni3utora3u2\u021bru3ilu3i2\u021bru3spnu3s2_i4u3zi2arati4au3liio2bi_alie6umi5rocu5ie3i2aus2prodi2az3v\u0103"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x6

    .line 318
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "te3s2pso3ric_de2aj_de2z12ri3unri4ali_pre3\u0219ani3\u02194puri2epec\u021bi2ota\u021bi4or2te_3b4limbo3ricci3aleoi3s2pdez3india2t\u0103mbl\u00een3e3i3s2etan4\u021bin\u021bi4ii4n1edi3\u021bi2o"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x7

    .line 319
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "rtua2leedi4uluecla2re_a4n3isoiecti2lara\u021bi2b\u021bi4ne_oplagi2recizi2re3s2criitu2r\u0103"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x8

    .line 320
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "copia2t\u0103teri6al\u0103imateri6rografi6vorbito2omedi2e_"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$30;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
