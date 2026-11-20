.class Lcom/foobnix/hypen/HyphenPattern$19;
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

    .line 207
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/4 v0, 0x3

    .line 209
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "a1ba1ca1da1ea1fa1ha1ja1ka1la1ma1na2oa1pa1ra1sa1ta4ua1va1wa1ya1za1\u0105a1\u0119a1\u012fa1\u0161a1\u0173a1\u017eb1jcu4d4zd4\u017ee1ce1ee1fe1ge1he1je1ke1le1me2oe3pe1re1se1te1ve1we1ye1ze1\u0105e1\u010de1\u0119e1\u0117e1\u0161e1\u0173e1\u016be1\u017e3gui2ai1ci1di2ei1fi1ji1ki1li1mi2oi1pi1ri2ui1vi1wi1yi1zi2\u0105i1\u010di1\u0119i1\u012fi1\u0161i2\u0173i2\u016bi3\u017e1ju1j\u016b3kek4i3ko3ku5k\u01053l\u01053l\u0173m2am2one15noo1ao1bo1co1do1eo1fo1go1ho1io1jo1ko1lo1mo1no1po1ro1so1vo1wo1yo1zo1\u0105o1\u010do1\u0119o1\u0117o1\u012fo1\u0161o1\u0173o1\u016bo1\u017epa3p2ep2i3pop2yp2\u0117r2ar2ir2or2u3r\u01055r\u0173s2esu1s\u010535s\u0117t2at2it2o3t\u0119u1bu1cu1du1fu1gu1hu1ju1ku1lu1mu1nu2ou3pu1ru1su1uu1vu1wu1yu1zu1\u0105u1\u010du1\u0119u1\u012fu1\u0161u1\u0173u1\u017ev2e3v\u01053v\u0117y1ay1by1cy1dy1ey1fy1gy1hy1iy1jy1ky1ly1my1ny1oy1py3ry1sy1ty1uy1vy1wy1yy1zy1\u0105y1\u010dy1\u0119y1\u0117y1\u012fy1\u0161y1\u0173y1\u016by1\u017e\u01051a\u01051b\u01051c\u01051d\u01051e\u01051f\u01051g\u01051h\u01051i\u01051j\u01051k\u01051l\u01051m\u01051n\u01051o\u01051p\u01051r\u01051s\u01051t\u01051u\u01051v\u01051w\u01051y\u01051z\u01051\u0105\u01051\u010d\u01051\u0119\u01051\u0117\u01051\u012f\u01051\u0161\u01051\u0173\u01051\u016b\u01051\u017e\u01191a\u01191b\u01191c\u01191d\u01191e\u01191f\u01191g\u01191h\u01191i\u01191j\u01191k\u01191l\u01191m\u01191n\u01191o\u01191p\u01191r\u01191s\u01191t\u01191u\u01191v\u01191w\u01191y\u01191z\u01191\u0105\u01191\u010d\u01191\u0119\u01191\u0117\u01191\u012f\u01191\u0161\u01191\u0173\u01191\u016b\u01191\u017e\u01171a\u01171b\u01171c\u01171d\u01171e\u01171f\u01171g\u01171h\u01171i\u01171j\u01171k\u01171m\u01171n\u01171o\u01171p\u01171r\u01171u\u01171v\u01171w\u01171y\u01171z\u01171\u0105\u01171\u010d\u01171\u0119\u01171\u0117\u01171\u012f\u01171\u0161\u01171\u0173\u01171\u016b\u01171\u017e\u012f1a\u012f1b\u012f1c\u012f2e\u012f1f\u012f4g\u012f1h\u012f1i\u012f1j\u012f2l\u012f2m\u012f1n\u012f1o\u012f4p\u012f2r\u012f1s\u012f1u\u012f2v\u012f1w\u012f1y\u012f1z\u012f1\u0105\u012f1\u010d\u012f1\u0119\u012f1\u012f\u012f1\u0161\u012f1\u0173\u012f1\u016b\u012f1\u017e\u01731a\u01731b\u01731c\u01731d\u01731e\u01731f\u01731g\u01731h\u01731i\u01731j\u01731k\u01731l\u01731m\u01731n\u01731o\u01731p\u01731r\u01731s\u01731t\u01731u\u01731v\u01731w\u01731y\u01731z\u01731\u0105\u01731\u010d\u01731\u0119\u01731\u0117\u01731\u012f\u01731\u0161\u01731\u0173\u01731\u016b\u01731\u017e\u016b1a\u016b1b\u016b1c\u016b1d\u016b1e\u016b1f\u016b1g\u016b1h\u016b1i\u016b1j\u016b1k\u016b1l\u016b1m\u016b1n\u016b1o\u016b1p\u016b1r\u016b1s\u016b1t\u016b1u\u016b1v\u016b1w\u016b1y\u016b1z\u016b1\u0105\u016b1\u010d\u016b1\u0119\u016b1\u0117\u016b1\u012f\u016b1\u0161\u016b1\u0173\u016b1\u016b\u016b1\u017e\u017e1j\u017e2u"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x4

    .line 210
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_ap1_at1_nu1_sk4_st4_uk3_u\u017e1_\u012fs4a1a2a2chae2l2a1ga4grak2la3lia3lya3l\u0117a3l\u016bap3la3pra4rgasi1a4ska3slato1atp42a1\u010da1\u01172a3\u0161na\u01612va1\u016b2a\u017e2lba3c2b1b2b1c4b3dbep42b1f2b1g2b1h2b1k2b1lb2lab2lu2b1m2b1n2b1p2b2rb3ri2b1s2b3tbu4k2b1v2b1w2b1z2b1\u010d2b1\u01612b1\u017ecar42c1b2c1c2c1d2c1f2c1g3chi2c1k2c1l2c1m2c1n2c1p2c1r2c1s2c1tcuk52c1v2c1w2c1z2c1\u010d2c1\u01612c1\u017e2d1b2d1c2d1dde4k2d1f2d1g2d1hdi4pdi4s2d1j2d3k4d3l2d1m2d1n2d1p2d1rdro1d2r\u01174dr\u01732d1s2d1tdu2adu4k2d1vd3va2d1w2d1\u010d2d1\u0161e1a2eat1e1b2ebe1e3bleb3re2che3d2e1ie1eine3kr2e1neno1ens4enu1e3orep4rero1er\u01172es4ke1u4eu\u017e3e3vie1\u012f4e\u012fp3e3\u0161ne\u01612ve\u0161\u011732f1b2f1c2f1d2f1f2f1g2f1h2f1k2f1l2f1m2f1n2f1p2f1rfri12f1s2f1t2f1v2f1w2f1z2f1\u010d2f1\u01612f1\u017ega\u016132g1b2g1c2g1d2g1f2g1g2g1h2g1k2g1lg2leg2lo2g1m2g1n3g2rg3rig4r\u01055gr\u012f4gr\u01732g1s4g1t2g1v2g1w2g1z2g1\u010d2g1\u01612g1\u017e2h1b2h1c2h1d2h1f2h1g2h1hhi4b2h1k2h2l2h1mh2me2h1n2h1p2h1r2h1s2h1t2h1v2h1w2h1z2h1\u010d2h1\u01612h1\u017eia3kiap4i3ari3b2ice1id2rie3gi3ei2i1g2i1hi1i2ik3rilo11imd4i1n5inviok2i3ori3ri4i1si5sai5siis4ki3sli1\u01172i3\u0161ni\u01615ti4\u0161vi\u0161\u011721i\u0161\u01613ja_2j1b2j1c2j1d2j1f2j1g2j1h2j1j2j1k2j1l2j1m2j1njot32j1p2j1r2j1s2j1t2j1v2j1w2j1z2j1\u010d2j1\u01612j1\u017e3ka_kak33kar3kas5kav2k1b2k1c2k1d2k1f2k1g2k1h5ki_5kia3kib3kil5kit2k1k2k1lk2ly4kl\u01054kl\u01732k1m2k1n2k1p2k2rk3rok4ryk5r\u01052k1sk4skks3l4k1tk3ta4kubku4k2k1vk2vak3vok2v\u01172k1w3kyt2k1z2k1\u010d2k1\u0161k\u0161\u011732k1\u017e3la_2l1blb3r2l1c2l1d3le_le3c4le\u010d2l1f2l1g2l1h3li_li4a3li\u01732l1j2l1klko12l1l2l1m2l1n3lo_log44lop4l1p2l1r4l1sl4sk4l3t3lu_2lup4l1v2l1w3ly\u010d2l1z2l1\u010d3l\u0119s3l\u0117m3l\u0117s2l\u0117\u010d3l\u012f44l1\u01612l1\u017e3mas2m1bmb3r2m1c2m1dme3c2m1f2m1g2m1h2m1k2m1l2m1m2m1n2mod2m1pm4plm3pr2m1r4m1s2m1tm3ta3muo2m1v2m1w2m1z2m1\u010d2m1\u01612m1\u017e2n1b2n1c2n1dneg42n1f4n1gng3lng4r2n1hni4s2n1j2n1knk3r2n1l2n1m2n1n2n1p2n1r4n1sns3l4n1tn3tanua4nu3gnu1inuk22n1v2n1w2n1z4n1\u010d2n1\u01612n1\u017eo3dro2eto3krono1o1o2o2r\u0119o3slo3t2oto1o\u01612vpad23panpap4p2arpas22p1b4p1cper12p1f2p1g2p1h3p2lp3lep3lip3lop4lup4ly2p1m4p1npo4g2p1p2p2rp3rip3ry4pr\u0105p3r\u0117p3r\u016b4p1spsi13p4u2p1v2p1w2p1z2p1\u010d4p3\u017e3ra_ra3b3rac3ral3ram3rav2r1brbo12r1c4r1d2reb3rel5res3ret2r1f2r1g2r1h3ri_ri3d3rij2ril3riori3p3ri\u01053ri\u01732ri\u016b4r1k4r1l2r1m4r1n3roj3rok3ron3rop5ros2r1p2r1r4r1srs4p4r1t2ruk3rul4run2rup3rus4r1v2r1w2r1z4r\u0105s4r1\u010d4r1\u01612r1\u017e2s3b2s1c2s3d2s1f2s1g2s1hsi3d4sk_4ske5ski5sky4sk\u01055sk\u01192s2l3sles3lis3lo2s1m4sm\u01194s3n3s2ps3pe4spn4spu4s1rs3ri2s1s2s1tst2v4st\u01194st\u0173s2t\u016bsu\u017e42s1vs2ve2s1w2s1z4s3\u010d2s1\u01612s1\u017e2tabta5s2tat2ta\u010d2t1b2t1c2t1d2teb3temte4o2t1f4t3g2t1h3tin2tip4t3j4t3kt4kl4t3l4t3m2t1n2tow2t3pt4pjtp4r2t1r4tro4tr\u01054tr\u0173tsi14t1ttua43tur2t1vt2vo2t1w3tyd2t1z2t1\u010dt2\u0117m2t3\u017eu1a2u3aiu2bju1e2ug4ru5inui2ru3klu3kru3kvu5k\u0173u3orup4lurk2u3slu3t2uto12utru1\u01172u\u01612vu1\u016b2u3\u017elu\u017e3v3va_vap4va3t2v1b2v1c2v1d2vep3ves2v1f2v1g2v1h2v1j2v1k2v1l2v1m2v1n2v1p2v1r2v4s2v1t2v1v2v1w2v1z2v1\u010d4v\u0117p2v1\u01612v1\u017e2w1b2w1c2w1d2w1f2w1g2w1h2w1k2w1l2w1m2w1n2w1p2w1r2w1s2w1t2w1v2w1w2w1z2w1\u010d2w1\u01612w1\u017ey4sk2z1b2z1c2z1d2z1f2z1g2z1h2z1k2z1l2z1m2z1n2z1p2z1r2z1s2z1t2z1v2z1w2z1z2z1\u010d2z1\u01612z1\u017e2\u010d1b2\u010d1c2\u010d1d2\u010d1f2\u010d1g2\u010d1h\u010din12\u010d1k2\u010d1l2\u010d1m2\u010d1n2\u010d1p2\u010d1r2\u010d1s2\u010d1t2\u010d1v2\u010d1w2\u010d1z2\u010d1\u010d2\u010d1\u01612\u010d1\u017e2\u01173l\u01173me2\u01171s\u0117s3l2\u01173t\u01174tr\u012f1d2\u012f2k4\u012fsi1\u012fs3l\u012fs2m\u012fs2r\u012fst2\u012f2t2\u012f1\u011722\u01611c\u01611ei\u0161e2v2\u01611f2\u01611h2\u01611l\u01612lu3\u0161ly2\u01611m2\u01611n\u01612ne\u0161no1\u0161o2r2\u01611r\u0161si1\u0161u4\u01613\u01611v\u01612vi2\u01611w2\u01611z4\u01613\u010d\u0161\u01172j2\u01611\u01612\u01611\u017e\u016bs3l\u016bs3t2\u017e1c\u017een12\u017e3g2\u017e1h\u017eio32\u017e1l\u017e2lu4\u017e1m2\u017e1n2\u017e3p2\u017e1r2\u017e1s\u017esi1\u017e4sk\u017es3t3\u017e2v\u017e4vi\u017e3vo2\u017e1w2\u017e1z2\u017e1\u010d\u017e\u012fs32\u017e1\u01612\u017e1\u017e"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x5

    .line 211
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_api1_ap3r_as3p_ata1_at3r_a\u01613v_ek3r_i2\u01613_i\u0161i2_sam1_u2\u01613a4draag3raa5groa5infai4skai4trak2via2k\u0117ta5lo1an4skan4trap3eiap3s2ari4sasi5sas3klas2mias2mua5s4na4stua4truat1\u01172at\u016b2\u017eau4klau4skau4sla\u01614trba4slbe3s2besi1be3t2b2liz3b2loda3b4dema1de4prde4spdis5kdo3ridro2bdu5kadu4sldvi3ad\u017eio1e2a3leapi1ed3rie4droed3r\u0117eg3raei4skei4slei2\u016114entae3o2\u0161ep4liepra1epri1eri4sesi5seska1e5skoe3s2ve\u012fs3ke\u012ft3rfi4s5ge4o13g2n\u01732g1p2grai2g3ran5g3reg4reig3ro_gyva1ia5g4i3ai\u0161id3r\u0117i2d\u0117mie3kli3entie4ski3g2lig3rui3k2nin4klio4pli2p1jip3ruis4lii5s4ni4steisto12i3t2jo4tv5ka3dka4klka4pr3katika3z2ke4b33k2lak4lan4kle_k2lel4klo_4klu_k4raukris2k4rov4k3ru5krunk4s3pku4prk\u01612lyle4gr5li4olpna1l4s3pmeis1mi4glmi4grmin4smi4trna3s2na3t2ncen1n3dr\u0117nei2mne4o3neor2ner\u01173nesi1ne3slne3t2nk3lan3kryns4kun4s3pnst3rnt4pln3trunu3b2nu4o3nuos2nu5s4olen1om4pro2rieori4sor4tros3leos4loo3s2vpai2lpai2mpai2rpa5srp2at24p3d2pe2reper3spe2r\u0117p3ie\u01612p3k24pliop4liup4lojpoli1p3raip3ra\u0161pris2p5ro_p3romp5s4kp3s2v4p3t2pu4skpu4slpu4tr4p3\u01612ra1imra3krras4lra3smr3b4r4rein4reitre4p5res3lri3krrisi1ri3strk3lyr3k4r3rod2ro4grr3p4rr3t2rr3t2v3ruosru4sk4rutor3\u01612lr3\u01612msala1san5tse4krsi3k4si3p4si3s23s2k2s5ka_5sk4r5skubsk3vask3vi4s3lu4s3l\u016b4sme_so4drs2tals2ten4stins2tods2toj4s3t\u0117su3blsu3d2su3g2suk2lsu3s2susi13s2vyta3krte3t2ti4gr3toje2tol\u012fto3s2tp3l\u016b4triot2ri\u01614t3s44tv\u0117jt3\u0117mut3\u0117m\u0119t3\u0117m\u01172t3\u01612u1i2muk2leuo4slup3rour3klu5ro1ur3s2us3laus3leusva1us3veu3\u01612lu3\u01612nu\u017ei2mu\u017e1\u01172ygia1y4k3l\u010deko1\u01174k3l2\u01611b22\u01613d22\u01611g4\u0161iuk12\u01611k2\u01612lij2\u01611p42\u01613s44\u01613t2\u01614vyd\u016b4k3l\u016b4s3k\u017eant42\u017e3b22\u017e3d22\u017e3f4\u017ei3mu2\u017e3k2\u017e4s5l4\u017e3t2\u017eu3s2"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x6

    .line 212
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_arbi1_arti1_dina1_nusi1_pie2\u010d_sida1_su5kr_te3s2_\u0161ven1a5grioan3k2lap1a4kap3i2mar1eitat3augat3i2mau4t3rbalta1ei4k3l2eis3tema5s4en3k2lenk4laere3a44g4rioi3ant\u0119i3ant\u0117ie4d3rie4p5rio4g3rira3s2jauna1kavar1keren1kri5stlg3s2t2m3aidmas3kine3s2tne\u012fs3tnt2ruoparsi1p4s3tyrai4t\u012fri2ma_2r3imtrivin12r3orgrs4ko_rti5k4rti3s22s1am\u017esarka1senat4si3auksi3a2vsi3a2\u0161si5\u01612v5s4ken5s4kle3s2tovst2raitaura1ti4k3ltskri1ug5riou2s1alvi4s5kvi4t3r2vydau2\u01615ist\u017eants5"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x7

    .line 213
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "_kirti1ate5isteist2rapa4r1\u01172pe2r3imprau2sipusiau1rau4ka_viesia1\u0161sikap1"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x8

    .line 214
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "lap4s3to"

    invoke-virtual {p0, v0, v1}, Lcom/foobnix/hypen/HyphenPattern$19;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
