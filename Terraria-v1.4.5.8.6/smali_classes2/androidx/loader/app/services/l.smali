.class public abstract Landroidx/loader/app/services/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Landroid/os/Handler;

.field public static b:Z

.field public static c:Ljava/lang/Object;

.field private static final short:[S


# direct methods
.method public static constructor <clinit>()V
    .locals 53

    const v0, 0x1f

    invoke-static {v0}, Lnp/dcc/protect/EntryPoint;->stub(I)V

    const v0, 0x19c

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/loader/app/services/l;->short:[S

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Landroidx/loader/app/services/l;->a:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-boolean v0, Landroidx/loader/app/services/l;->b:Z

    return-void

    nop

    :array_0
    .array-data 2
        0x421s
        0x436s
        0x423s
        0x40fs
        0x40es
        0x406s
        0x409s
        0x407s
        0x44es
        0x40as
        0x413s
        0x40fs
        0x40es
        0x3cbs
        0x3d7s
        0x3d7s
        0x3d3s
        0x3d0s
        0x399s
        0x38cs
        0x38cs
        0x3c2s
        0x3d3s
        0x3c8s
        0x3d5s
        0x3cas
        0x3d0s
        0x3cas
        0x3ccs
        0x3cds
        0x38ds
        0x3ccs
        0x3d1s
        0x3c4s
        0x38cs
        0x3d4s
        0x38cs
        0x3c2s
        0x3d3s
        0x3cas
        0x3c4s
        0x3c6s
        0x3d7s
        0x38ds
        0x3d3s
        0x3cbs
        0x3d3s
        0x39cs
        0x3d3s
        0x3c2s
        0x3c0s
        0x3c8s
        0x3c2s
        0x3c4s
        0x3c6s
        0x39es
        0x33bs
        0x37cs
        0x36ds
        0x374s
        0x342s
        0x376s
        0x378s
        0x364s
        0x320s
        0x328s
        0x325s
        0x37as
        0x348s
        0x354s
        0x34as
        0x34ds
        0x373s
        0x32cs
        0x325s
        0x35fs
        0x34es
        0x36bs
        0x367s
        0x35cs
        0x36bs
        0x32ds
        0x375s
        0x349s
        0x32es
        0x35fs
        0x371s
        0x37fs
        0x376s
        0x35bs
        0x357s
        0x37fs
        0x372s
        0x375s
        0x370s
        0x35bs
        0x368s
        0x35as
        0x34as
        0x324s
        0x355s
        0x344s
        0x375s
        0x372s
        0x328s
        0x36ds
        0x378s
        0x34ds
        0x371s
        0x36bs
        0x344s
        0x36as
        0x375s
        0x62as
        0x60ds
        0x615s
        0x602s
        0x60fs
        0x60as
        0x607s
        0x643s
        0x605s
        0x60fs
        0x602s
        0x604s
        0x643s
        0xbd1s
        0xbdes
        0xbd4s
        0xbc2s
        0xbdfs
        0xbd9s
        0xbd4s
        0xb9es
        0xbd9s
        0xbdes
        0xbc4s
        0xbd5s
        0xbdes
        0xbc4s
        0xb9es
        0xbd1s
        0xbd3s
        0xbc4s
        0xbd9s
        0xbdfs
        0xbdes
        0xb9es
        0xbe6s
        0xbf9s
        0xbf5s
        0xbe7s
        0x310s
        0x301s
        0x303s
        0x30bs
        0x301s
        0x307s
        0x305s
        0x458s
        0x453s
        0x44bs
        0x452s
        0x450s
        0x453s
        0x45ds
        0x458s
        0x463s
        0x450s
        0x455s
        0x452s
        0x457s
        0x125s
        0x136s
        0x121s
        0x120s
        0x13as
        0x13cs
        0x13ds
        0x10cs
        0x13ds
        0x132s
        0x13es
        0x136s
        0x37fs
        0x352s
        0x35as
        0x357s
        0x354s
        0x35cs
        0x31bs
        0x34cs
        0x352s
        0x357s
        0x357s
        0x31bs
        0x359s
        0x35es
        0x31bs
        0x348s
        0x353s
        0x354s
        0x34cs
        0x355s
        0x86fs
        0x859s
        0x843s
        0x844s
        0x816s
        0x87bs
        0x879s
        0x872s
        0x816s
        0x840s
        0x853s
        0x844s
        0x845s
        0x85fs
        0x859s
        0x858s
        0x816s
        0x80as
        0x854s
        0x808s
        0x7ccs
        0x7dfs
        0x792s
        0x7ces
        0x7d0s
        0x799s
        0x783s
        0x7d0s
        0x79fs
        0x785s
        0x784s
        0x794s
        0x791s
        0x784s
        0x795s
        0x794s
        0x7des
        0x7ccs
        0x792s
        0x782s
        0x7ces
        0x7ccs
        0x792s
        0x782s
        0x7ces
        0x7a0s
        0x79cs
        0x795s
        0x791s
        0x783s
        0x795s
        0x7d0s
        0x785s
        0x780s
        0x794s
        0x791s
        0x784s
        0x795s
        0x7d0s
        0x784s
        0x79fs
        0x7d0s
        0x784s
        0x798s
        0x795s
        0x7d0s
        0x79cs
        0x791s
        0x784s
        0x795s
        0x783s
        0x784s
        0x7d0s
        0x786s
        0x795s
        0x782s
        0x783s
        0x799s
        0x79fs
        0x79es
        0x7d0s
        0x7ccs
        0x792s
        0x7ces
        0x94as
        0x959s
        0x914s
        0x948s
        0x956s
        0x902s
        0x919s
        0x956s
        0x915s
        0x919s
        0x918s
        0x902s
        0x91fs
        0x918s
        0x903s
        0x913s
        0x958s
        0xa72s
        0xa59s
        0xa4bs
        0xa1cs
        0xa69s
        0xa4cs
        0xa58s
        0xa5ds
        0xa48s
        0xa59s
        0xa1cs
        0xa7ds
        0xa4as
        0xa5ds
        0xa55s
        0xa50s
        0xa5ds
        0xa5es
        0xa50s
        0xa59s
        0xa1ds
        0x535s
        0x510s
        0x504s
        0x501s
        0x514s
        0x505s
        0x63as
        0x618s
        0x617s
        0x61as
        0x61cs
        0x615s
        0xacbs
        0xadas
        0xac1s
        0xadcs
        0xae3s
        0xaf9s
        0xae3s
        0xae5s
        0xae4s
        0xaaas
        0xad9s
        0xafes
        0xae5s
        0xaf8s
        0xaefs
        0xa7bs
        0xa67s
        0xa67s
        0xa63s
        0xa60s
        0xa29s
        0xa3cs
        0xa3cs
        0xa72s
        0xa63s
        0xa78s
        0xa65s
        0xa7as
        0xa60s
        0xa7as
        0xa7cs
        0xa7ds
        0xa3ds
        0xa7cs
        0xa61s
        0xa74s
        0xa3cs
        0xa72s
        0xa63s
        0xa63s
        0xa3cs
        0xa72s
        0xa63s
        0xa78s
        0xa65s
        0xa7as
        0xa60s
        0xa7as
        0xa7cs
        0xa7ds
        0xa3es
        0xa60s
        0xa67s
        0xa7cs
        0xa61s
        0xa76s
        0xa3es
        0xa22s
        0xa20s
        0xa22s
        0xa24s
        0xa2bs
        0xa24s
        0xa3cs
        0xac5s
        0xaf2s
        0xaf2s
        0xaefs
        0xaf2s
        0x407s
        0x428s
        0x42bs
        0x437s
        0x421s
    .end array-data
.end method

.method public static synthetic a(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 51

    move-object/from16 v2, p2

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1, v2}, Landroidx/loader/app/services/l;->n(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic b(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l;->m(Landroid/app/AlertDialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic c(Ljava/lang/String;Landroid/content/Context;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-static {v0, v1}, Landroidx/loader/app/services/l;->l(Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

.method public static native d(Landroid/content/res/Resources;I)I
.end method

.method public static native e(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native f(Ljava/lang/Object;)Landroid/view/View;
.end method

.method public static native g(Ljava/lang/String;)Landroid/text/Spanned;
.end method

.method public static native h(I)Landroid/widget/LinearLayout$LayoutParams;
.end method

.method public static native i(IF)Landroid/widget/LinearLayout$LayoutParams;
.end method

.method public static native j(Ljava/lang/Object;)V
.end method

.method public static native k(Ljava/lang/Object;I)V
.end method

.method public static synthetic l(Ljava/lang/String;Landroid/content/Context;)V
    .locals 53

    move-object/from16 v3, p1

    move-object/from16 v2, p0

    new-instance v0, Landroidx/loader/app/services/b;

    new-instance v1, Landroidx/loader/app/services/l$a;

    invoke-direct {v1, v3}, Landroidx/loader/app/services/l$a;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v2, v1}, Landroidx/loader/app/services/b;-><init>(Ljava/lang/String;Landroidx/loader/app/services/b$a;)V

    invoke-virtual {v0}, Landroidx/loader/app/services/b;->b()V

    return-void
.end method

.method public static synthetic m(Landroid/app/AlertDialog;Landroid/view/View;)V
    .locals 51

    move-object/from16 v1, p1

    move-object/from16 v0, p0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public static synthetic n(Landroid/content/Context;Ljava/lang/String;Landroid/view/View;)V
    .locals 52

    move-object/from16 v3, p2

    move-object/from16 v2, p1

    move-object/from16 v1, p0

    new-instance v3, Landroid/content/Intent;

    sget-object v40, Landroidx/loader/app/services/l;->short:[S

    const v43, 0xbb0

    const v41, 0x7e

    const v42, 0x1a

    invoke-static/range {v40 .. v43}, Landroidx/loader/app/services/ۣۣ۟ۡ۠;->ۤۤۡۥ([SIII)Ljava/lang/String;

    move-result-object v40

    move-object/from16 v0, v40

    invoke-direct {v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v3

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public static native o(Landroid/content/Context;Lorg/json/JSONObject;)V
.end method

.method public static native p(Landroid/content/Context;Ljava/lang/Throwable;)V
.end method
