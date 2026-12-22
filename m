Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.66104.1797911836018869625
 for <docs@lists.yoctoproject.org>;
 Mon, 21 Dec 2026 19:57:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@intel.com header.s=Intel header.b=Uiaf+YIx;
 spf=pass (domain: intel.com, ip: 192.198.163.6, mailfrom: chee.yang.lee@intel.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797911836; x=1829447836;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=vtFVRGOxLFnSR1aHwOpsdSatTyN5jxmNZimO2TtKVrY=;
  b=Uiaf+YIxdSer3Sf8taF6U8qTEqVzMbKv6xJhN0F+msZ/DaiUl3mG9hFV
   zYUNPSXlo6+GSLZMTYYlkSK8LmlZD7iZHACDcNYWGxvqiPrY/UDdQOozJ
   x3rUlXKSHuKoJKMxaVqkOdvynZC1K1CRqEGWa3LTYh0nb87DztFXnBrsm
   qNCJ/aMsYqrRSImLHhPubguZ0BLLUD77EY3stlYVxhSiT0zjyuJIsl8WM
   WOFRNW/MvYeUOnkDO8s66K9LVN0qc7W/gMJZgtDa2SxUBYDLECBFjXbzz
   jonFHsdcSjNGOumYO+B7x4v3lwTqPHyRmRBhecU83n4D4/ciicYX5SETK
   w==;
X-CSE-ConnectionGUID: /M5mRV/RTHKsx086ciw4kA==
X-CSE-MsgGUID: Dzlp16AQReGCmnC9c31vGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="224689"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="224689"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 19:57:16 -0800
X-CSE-ConnectionGUID: gT5WsH2sROSVlNi2Kl9T7A==
X-CSE-MsgGUID: LOyjeUY8Tl2LcjvtEy+Vnw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="20887618"
Received: from cheeyang-desk4.png.intel.com ([10.107.249.123])
  by fmviesa013.fm.intel.com with ESMTP; 21 Dec 2026 19:57:14 -0800
From: chee.yang.lee@intel.com
To: docs@lists.yoctoproject.org
Subject: [PATCH] migration-guide: add release notes for 5.0.22
Date: Tue, 22 Dec 2026 11:56:02 +0800
Message-ID: <20261222035602.158384-1-chee.yang.lee@intel.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 03:57:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10985
Content-Type: text/plain; charset="utf-8"

From: Lee Chee Yang <chee.yang.lee@intel.com>

Signed-off-by: Lee Chee Yang <chee.yang.lee@intel.com>
---
 .../migration-guides/release-5.0.rst          |    1 +
 .../migration-guides/release-notes-5.0.22.rst | 1257 +++++++++++++++++
 2 files changed, 1258 insertions(+)
 create mode 100644 documentation/migration-guides/release-notes-5.0.22.rst

diff --git a/documentation/migration-guides/release-5.0.rst b/documentation/migration-guides/release-5.0.rst
index b5ad279471..5c4b2087f1 100644
--- a/documentation/migration-guides/release-5.0.rst
+++ b/documentation/migration-guides/release-5.0.rst
@@ -28,3 +28,4 @@ Release 5.0 (scarthgap)
    release-notes-5.0.19
    release-notes-5.0.20
    release-notes-5.0.21
+   release-notes-5.0.22
diff --git a/documentation/migration-guides/release-notes-5.0.22.rst b/documentation/migration-guides/release-notes-5.0.22.rst
new file mode 100644
index 0000000000..23bec97d31
--- /dev/null
+++ b/documentation/migration-guides/release-notes-5.0.22.rst
@@ -0,0 +1,1257 @@
+Release notes for Yocto-5.0.22 (Scarthgap)
+------------------------------------------
+
+dropbear added follow-up patches for :cve_nist:`2019-6111` now change `scp -r host:dir <existing
+dir>` to errors instead of doing something that could be exploited.
+
+python3-urllib3 patches for :cve_nist:`2026-97687` may throw a new warning in a configuration
+that will be unsupported in futur release. User code will keep working but change might be
+needed to avoid the warning.
+
+Security Fixes in Yocto-5.0.22
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+-  alsa-lib: Fix :cve_nist:`2026-90781`
+-  apr-util: Fix :cve_nist:`2025-49506`, :cve_nist:`2026-32327`, :cve_nist:`2026-34501` and
+   :cve_nist:`2026-34502`
+-  apr-util: Ignore :cve_nist:`2026-34191`
+-  aspell: Fix :cve_nist:`2026-75818`, :cve_nist:`2026-75819`, :cve_nist:`2026-75820` and
+   :cve_nist:`2026-103658`
+-  bind: Fix :cve_nist:`2026-19667`
+-  bison: Fix :cve_nist:`2026-56390`
+-  boost: Fix :cve_nist:`2023-34399`
+-  curl: Fix :cve_nist:`2026-7168`, :cve_nist:`2026-8286`, :cve_nist:`2026-18924`,
+   :cve_nist:`2026-80230`, :cve_nist:`2026-86409`, :cve_nist:`2026-87864`, :cve_nist:`2026-92388`
+   and :cve_nist:`2026-92389`
+-  curl: ignore :cve_nist:`2026-8924`, :cve_nist:`2026-9547`, :cve_nist:`2026-19931` and
+   :cve_nist:`2026-12064`
+-  dhcpcd: Fix :cve_nist:`2025-70102`
+-  dhcpcd: Ignore :cve_nist:`2026-56116`
+-  dropbear: Fix :cve_nist:`2026-35385`
+-  dropbear: Fix :cve_nist:`2019-6111` (follow-up fixes)
+-  expat: Fix :cve_nist:`2026-66046`, :cve_nist:`2026-76641`, :cve_nist:`2026-76956`,
+   :cve_nist:`2026-76957`, :cve_nist:`2026-77214`,
+   :cve_nist:`2026-93990` and :cve_nist:`2026-102633`
+-  ffmpeg: Fix :cve_nist:`2026-40962`
+-  gcc: Fix :cve_nist:`2026-102010`
+-  glib-2.0: Fix :cve_nist:`2026-15588` and :cve_nist:`2026-16118`
+-  glibc: Fix :cve_nist:`2026-5450`, :cve_nist:`2026-5928`, :cve_nist:`2026-6368`,
+   :cve_nist:`2026-6791`, :cve_nist:`2026-8674`, :cve_nist:`2026-18374`, :cve_nist:`2026-19499`,
+   :cve_nist:`2026-19542`, :cve_nist:`2026-77117`, :cve_nist:`2026-80489`, :cve_nist:`2026-84243`,
+   :cve_nist:`2026-86805`, :cve_nist:`2026-89092`, :cve_nist:`2026-95818` and :cve_nist:`2026-97399`
+-  gnupg: Fix :cve_nist:`2026-57062` and :cve_nist:`2026-105712`
+-  gnutls: Fix :cve_nist:`2026-5260`, :cve_nist:`2026-42012`, :cve_nist:`2026-42013`,
+   :cve_nist:`2026-42014` and :cve_nist:`2026-42015`
+-  go: Fix :cve_nist:`2026-33814` and :cve_nist:`2026-56862`
+-  gstreamer1.0-plugins-bad: Fix :cve_nist:`2026-3082`
+-  libarchive: Fix :cve_nist:`2026-15028`
+-  libpcap: Fix :cve_nist:`2026-0799`, :cve_nist:`2026-6244`, :cve_nist:`2026-6554`,
+   :cve_nist:`2026-18238`, :cve_nist:`2026-18313`, :cve_nist:`2026-31911` and :cve_nist:`2026-31912`
+-  libpng: Fix :cve_nist:`2026-46675`
+-  libsndfile1: Fix :cve_nist:`2024-50613`, :cve_nist:`2025-52194` and :cve_nist:`2026-109828`
+-  libsolv: Fix :cve_nist:`2026-48863`
+-  libxml2: Fix :cve_nist:`2026-74860`, :cve_nist:`2026-86137`, :cve_nist:`2026-86138`,
+   :cve_nist:`2026-86140`, :cve_nist:`2026-86141`, :cve_nist:`2026-86142`, :cve_nist:`2026-86143`
+   and :cve_nist:`2026-86144`
+-  libxml2: Ignore :cve_nist:`2026-86139`
+-  linux-yocto/6.6: Fix :cve_nist:`2023-52586`, :cve_nist:`2023-52590`, :cve_nist:`2024-14040`,
+   :cve_nist:`2024-26948`, :cve_nist:`2024-27010`, :cve_nist:`2024-38608`, :cve_nist:`2024-39478`,
+   :cve_nist:`2024-40979`, :cve_nist:`2024-40999`, :cve_nist:`2024-41008`, :cve_nist:`2024-41023`,
+   :cve_nist:`2024-41045`, :cve_nist:`2024-41082`, :cve_nist:`2024-41085`, :cve_nist:`2024-41932`,
+   :cve_nist:`2024-42067`, :cve_nist:`2024-42068`, :cve_nist:`2024-42107`, :cve_nist:`2024-42123`,
+   :cve_nist:`2024-42139`, :cve_nist:`2024-42155`, :cve_nist:`2024-42162`, :cve_nist:`2024-42317`,
+   :cve_nist:`2024-43819`, :cve_nist:`2024-43824`, :cve_nist:`2024-44951`, :cve_nist:`2024-46681`,
+   :cve_nist:`2024-46730`, :cve_nist:`2024-46754`, :cve_nist:`2024-46775`, :cve_nist:`2024-46808`,
+   :cve_nist:`2024-46834`, :cve_nist:`2024-46842`, :cve_nist:`2024-47661`, :cve_nist:`2024-47702`,
+   :cve_nist:`2024-47794`, :cve_nist:`2024-49885`, :cve_nist:`2024-49888`, :cve_nist:`2024-49918`,
+   :cve_nist:`2024-49920`, :cve_nist:`2024-49921`, :cve_nist:`2024-49922`, :cve_nist:`2024-49940`,
+   :cve_nist:`2024-49945`, :cve_nist:`2024-49970`, :cve_nist:`2024-50289`, :cve_nist:`2024-52560`,
+   :cve_nist:`2024-53051`, :cve_nist:`2024-53056`, :cve_nist:`2024-53090`, :cve_nist:`2024-53114`,
+   :cve_nist:`2024-53147`, :cve_nist:`2024-53187`, :cve_nist:`2024-53201`, :cve_nist:`2024-53219`,
+   :cve_nist:`2024-56544`, :cve_nist:`2024-56702`, :cve_nist:`2024-56712`, :cve_nist:`2024-56742`,
+   :cve_nist:`2024-57804`, :cve_nist:`2024-57809`, :cve_nist:`2024-57857`, :cve_nist:`2024-57974`,
+   :cve_nist:`2024-57975`, :cve_nist:`2024-57976`, :cve_nist:`2024-57999`, :cve_nist:`2024-58006`,
+   :cve_nist:`2024-58012`, :cve_nist:`2024-58094`, :cve_nist:`2024-58095`, :cve_nist:`2025-21635`,
+   :cve_nist:`2025-21649`, :cve_nist:`2025-21650`, :cve_nist:`2025-21651`, :cve_nist:`2025-21696`,
+   :cve_nist:`2025-21714`, :cve_nist:`2025-21722`, :cve_nist:`2025-21723`, :cve_nist:`2025-21729`,
+   :cve_nist:`2025-21768`, :cve_nist:`2025-21801`, :cve_nist:`2025-21825`, :cve_nist:`2025-21870`,
+   :cve_nist:`2025-21885`, :cve_nist:`2025-21888`, :cve_nist:`2025-21892`, :cve_nist:`2025-21927`,
+   :cve_nist:`2025-21961`, :cve_nist:`2025-21972`, :cve_nist:`2025-21976`, :cve_nist:`2025-22039`,
+   :cve_nist:`2025-22070`, :cve_nist:`2025-22101`, :cve_nist:`2025-22104`, :cve_nist:`2025-22109`,
+   :cve_nist:`2025-22113`, :cve_nist:`2025-22115`, :cve_nist:`2025-22124`, :cve_nist:`2025-22127`,
+   :cve_nist:`2025-23129`, :cve_nist:`2025-23133`, :cve_nist:`2025-23135`, :cve_nist:`2025-37743`,
+   :cve_nist:`2025-37747`, :cve_nist:`2025-37759`, :cve_nist:`2025-37802`, :cve_nist:`2025-37806`,
+   :cve_nist:`2025-37807`, :cve_nist:`2025-37833`, :cve_nist:`2025-37856`, :cve_nist:`2025-37860`,
+   :cve_nist:`2025-37861`, :cve_nist:`2025-37870`, :cve_nist:`2025-37977`, :cve_nist:`2025-38029`,
+   :cve_nist:`2025-38041`, :cve_nist:`2025-38042`, :cve_nist:`2025-38060`, :cve_nist:`2025-38064`,
+   :cve_nist:`2025-38069`, :cve_nist:`2025-38096`, :cve_nist:`2025-38132`, :cve_nist:`2025-38203`,
+   :cve_nist:`2025-38204`, :cve_nist:`2025-38206`, :cve_nist:`2025-38237`, :cve_nist:`2025-38261`,
+   :cve_nist:`2025-38264`, :cve_nist:`2025-38272`, :cve_nist:`2025-38279`, :cve_nist:`2025-38292`,
+   :cve_nist:`2025-38303`, :cve_nist:`2025-38359`, :cve_nist:`2025-38414`, :cve_nist:`2025-38507`,
+   :cve_nist:`2025-38582`, :cve_nist:`2025-38591`, :cve_nist:`2025-38595`, :cve_nist:`2025-38597`,
+   :cve_nist:`2025-38605`, :cve_nist:`2025-38636`, :cve_nist:`2025-38656`, :cve_nist:`2025-38660`,
+   :cve_nist:`2025-38705`, :cve_nist:`2025-38722`, :cve_nist:`2025-39677`, :cve_nist:`2025-39705`,
+   :cve_nist:`2025-39732`, :cve_nist:`2025-39754`, :cve_nist:`2025-39789`, :cve_nist:`2025-39810`,
+   :cve_nist:`2025-39829`, :cve_nist:`2025-39833`, :cve_nist:`2025-39850`, :cve_nist:`2025-39851`,
+   :cve_nist:`2025-39859`, :cve_nist:`2025-39862`, :cve_nist:`2025-39910`, :cve_nist:`2025-39925`,
+   :cve_nist:`2025-39927`, :cve_nist:`2025-39933`, :cve_nist:`2025-39940`, :cve_nist:`2025-39948`,
+   :cve_nist:`2025-39958`, :cve_nist:`2025-39990`, :cve_nist:`2025-40003`, :cve_nist:`2025-40054`,
+   :cve_nist:`2025-40057`, :cve_nist:`2025-40064`, :cve_nist:`2025-40065`, :cve_nist:`2025-40074`,
+   :cve_nist:`2025-40075`, :cve_nist:`2025-40097`, :cve_nist:`2025-40102`, :cve_nist:`2025-40136`,
+   :cve_nist:`2025-40139`, :cve_nist:`2025-40158`, :cve_nist:`2025-40168`, :cve_nist:`2025-40170`,
+   :cve_nist:`2025-40180`, :cve_nist:`2025-40213`, :cve_nist:`2025-40289`, :cve_nist:`2025-40325`,
+   :cve_nist:`2025-40338`, :cve_nist:`2025-68175`, :cve_nist:`2025-68188`, :cve_nist:`2025-68190`,
+   :cve_nist:`2025-68201`, :cve_nist:`2025-68209`, :cve_nist:`2025-68230`, :cve_nist:`2025-68236`,
+   :cve_nist:`2025-68251`, :cve_nist:`2025-68311`, :cve_nist:`2025-68324`, :cve_nist:`2025-68356`,
+   :cve_nist:`2025-68374`, :cve_nist:`2025-68376`, :cve_nist:`2025-68378`, :cve_nist:`2025-68729`,
+   :cve_nist:`2025-68745`, :cve_nist:`2025-68822`, :cve_nist:`2025-71072`, :cve_nist:`2025-71073`,
+   :cve_nist:`2025-71074`, :cve_nist:`2025-71109`, :cve_nist:`2025-71225`, :cve_nist:`2025-71227`,
+   :cve_nist:`2025-71272`, :cve_nist:`2025-71273`, :cve_nist:`2025-71285`, :cve_nist:`2025-71313`,
+   :cve_nist:`2026-22996`, :cve_nist:`2026-23035`, :cve_nist:`2026-23137`, :cve_nist:`2026-23191`,
+   :cve_nist:`2026-23207`, :cve_nist:`2026-23208`, :cve_nist:`2026-23213`, :cve_nist:`2026-23214`,
+   :cve_nist:`2026-23226`, :cve_nist:`2026-23247`, :cve_nist:`2026-23276`, :cve_nist:`2026-23327`,
+   :cve_nist:`2026-23361`, :cve_nist:`2026-23371`, :cve_nist:`2026-23377`, :cve_nist:`2026-23383`,
+   :cve_nist:`2026-23459`, :cve_nist:`2026-23472`, :cve_nist:`2026-31410`, :cve_nist:`2026-31420`,
+   :cve_nist:`2026-31462`, :cve_nist:`2026-31487`, :cve_nist:`2026-31493`, :cve_nist:`2026-31505`,
+   :cve_nist:`2026-31506`, :cve_nist:`2026-31530`, :cve_nist:`2026-31531`, :cve_nist:`2026-31557`,
+   :cve_nist:`2026-31560`, :cve_nist:`2026-31568`, :cve_nist:`2026-31592`, :cve_nist:`2026-31606`,
+   :cve_nist:`2026-31630`, :cve_nist:`2026-31645`, :cve_nist:`2026-31663`, :cve_nist:`2026-31677`,
+   :cve_nist:`2026-31706`, :cve_nist:`2026-31722`, :cve_nist:`2026-31723`, :cve_nist:`2026-31724`,
+   :cve_nist:`2026-31725`, :cve_nist:`2026-31767`, :cve_nist:`2026-31771`, :cve_nist:`2026-43009`,
+   :cve_nist:`2026-43022`, :cve_nist:`2026-43036`, :cve_nist:`2026-43042`, :cve_nist:`2026-43048`,
+   :cve_nist:`2026-43049`, :cve_nist:`2026-43059`, :cve_nist:`2026-43073`, :cve_nist:`2026-43083`,
+   :cve_nist:`2026-43101`, :cve_nist:`2026-43107`, :cve_nist:`2026-43118`, :cve_nist:`2026-43125`,
+   :cve_nist:`2026-43126`, :cve_nist:`2026-43127`, :cve_nist:`2026-43153`, :cve_nist:`2026-43172`,
+   :cve_nist:`2026-43185`, :cve_nist:`2026-43197`, :cve_nist:`2026-43198`, :cve_nist:`2026-43199`,
+   :cve_nist:`2026-43204`, :cve_nist:`2026-43213`, :cve_nist:`2026-43234`, :cve_nist:`2026-43244`,
+   :cve_nist:`2026-43248`, :cve_nist:`2026-43249`, :cve_nist:`2026-43250`, :cve_nist:`2026-43258`,
+   :cve_nist:`2026-43294`, :cve_nist:`2026-43298`, :cve_nist:`2026-43299`, :cve_nist:`2026-43308`,
+   :cve_nist:`2026-43310`, :cve_nist:`2026-43317`, :cve_nist:`2026-43338`, :cve_nist:`2026-43344`,
+   :cve_nist:`2026-43352`, :cve_nist:`2026-43353`, :cve_nist:`2026-43414`, :cve_nist:`2026-43443`,
+   :cve_nist:`2026-43464`, :cve_nist:`2026-43465`, :cve_nist:`2026-45859`, :cve_nist:`2026-45861`,
+   :cve_nist:`2026-45877`, :cve_nist:`2026-45893`, :cve_nist:`2026-45894`, :cve_nist:`2026-45897`,
+   :cve_nist:`2026-45901`, :cve_nist:`2026-45917`, :cve_nist:`2026-45932`, :cve_nist:`2026-45934`,
+   :cve_nist:`2026-45940`, :cve_nist:`2026-45943`, :cve_nist:`2026-45944`, :cve_nist:`2026-45949`,
+   :cve_nist:`2026-45961`, :cve_nist:`2026-45963`, :cve_nist:`2026-45973`, :cve_nist:`2026-46014`,
+   :cve_nist:`2026-46032`, :cve_nist:`2026-46059`, :cve_nist:`2026-46066`, :cve_nist:`2026-46071`,
+   :cve_nist:`2026-46076`, :cve_nist:`2026-46090`, :cve_nist:`2026-46130`, :cve_nist:`2026-46148`,
+   :cve_nist:`2026-46157`, :cve_nist:`2026-46171`, :cve_nist:`2026-46175`, :cve_nist:`2026-46181`,
+   :cve_nist:`2026-46200`, :cve_nist:`2026-46241`, :cve_nist:`2026-46245`, :cve_nist:`2026-46254`,
+   :cve_nist:`2026-46272`, :cve_nist:`2026-46282`, :cve_nist:`2026-46302`, :cve_nist:`2026-46324`,
+   :cve_nist:`2026-46325`, :cve_nist:`2026-46330`, :cve_nist:`2026-52937`, :cve_nist:`2026-52956`,
+   :cve_nist:`2026-52961`, :cve_nist:`2026-52988`, :cve_nist:`2026-52990`, :cve_nist:`2026-52991`,
+   :cve_nist:`2026-53000`, :cve_nist:`2026-53005`, :cve_nist:`2026-53009`, :cve_nist:`2026-53010`,
+   :cve_nist:`2026-53015`, :cve_nist:`2026-53017`, :cve_nist:`2026-53018`, :cve_nist:`2026-53024`,
+   :cve_nist:`2026-53025`, :cve_nist:`2026-53053`, :cve_nist:`2026-53070`, :cve_nist:`2026-53078`,
+   :cve_nist:`2026-53089`, :cve_nist:`2026-53091`, :cve_nist:`2026-53097`, :cve_nist:`2026-53102`,
+   :cve_nist:`2026-53108`, :cve_nist:`2026-53109`, :cve_nist:`2026-53113`, :cve_nist:`2026-53115`,
+   :cve_nist:`2026-53118`, :cve_nist:`2026-53120`, :cve_nist:`2026-53122`, :cve_nist:`2026-53129`,
+   :cve_nist:`2026-53156`, :cve_nist:`2026-53178`, :cve_nist:`2026-53179`, :cve_nist:`2026-53220`,
+   :cve_nist:`2026-53224`, :cve_nist:`2026-53226`, :cve_nist:`2026-53229`, :cve_nist:`2026-53258`,
+   :cve_nist:`2026-53262`, :cve_nist:`2026-53272`, :cve_nist:`2026-53284`, :cve_nist:`2026-53292`,
+   :cve_nist:`2026-53297`, :cve_nist:`2026-53313`, :cve_nist:`2026-53317`, :cve_nist:`2026-53330`,
+   :cve_nist:`2026-53377`, :cve_nist:`2026-53401`, :cve_nist:`2026-63811`, :cve_nist:`2026-63825`,
+   :cve_nist:`2026-63853`, :cve_nist:`2026-63879`, :cve_nist:`2026-63940`, :cve_nist:`2026-63962`,
+   :cve_nist:`2026-63963`, :cve_nist:`2026-63974`, :cve_nist:`2026-63978`, :cve_nist:`2026-63979`,
+   :cve_nist:`2026-63999`, :cve_nist:`2026-64001`, :cve_nist:`2026-64017`, :cve_nist:`2026-64036`,
+   :cve_nist:`2026-64038`, :cve_nist:`2026-64070`, :cve_nist:`2026-64076`, :cve_nist:`2026-64077`,
+   :cve_nist:`2026-64079`, :cve_nist:`2026-64082`, :cve_nist:`2026-64117`, :cve_nist:`2026-64138`,
+   :cve_nist:`2026-64146`, :cve_nist:`2026-64154`, :cve_nist:`2026-64190`, :cve_nist:`2026-64210`,
+   :cve_nist:`2026-64213`, :cve_nist:`2026-64241`, :cve_nist:`2026-64305`, :cve_nist:`2026-64320`,
+   :cve_nist:`2026-64341`, :cve_nist:`2026-64377`, :cve_nist:`2026-64388`, :cve_nist:`2026-64389`,
+   :cve_nist:`2026-64391`, :cve_nist:`2026-64400`, :cve_nist:`2026-64481`, :cve_nist:`2026-64523`,
+   :cve_nist:`2026-64539`, :cve_nist:`2026-64581`, :cve_nist:`2026-68081`, :cve_nist:`2026-68082`,
+   :cve_nist:`2026-68083`, :cve_nist:`2026-68118`, :cve_nist:`2026-68132`, :cve_nist:`2026-68136`,
+   :cve_nist:`2026-68138`, :cve_nist:`2026-68145`, :cve_nist:`2026-68159`, :cve_nist:`2026-68166`,
+   :cve_nist:`2026-68185`, :cve_nist:`2026-68203`, :cve_nist:`2026-68233`, :cve_nist:`2026-68238`,
+   :cve_nist:`2026-68241`, :cve_nist:`2026-68242`, :cve_nist:`2026-68247`, :cve_nist:`2026-68258`,
+   :cve_nist:`2026-68273`, :cve_nist:`2026-68286`, :cve_nist:`2026-68287`, :cve_nist:`2026-68288`,
+   :cve_nist:`2026-68289`, :cve_nist:`2026-68293`, :cve_nist:`2026-68303`, :cve_nist:`2026-68312`,
+   :cve_nist:`2026-68318`, :cve_nist:`2026-68323`, :cve_nist:`2026-68396`, :cve_nist:`2026-68399`,
+   :cve_nist:`2026-68401`, :cve_nist:`2026-68404`, :cve_nist:`2026-68408`, :cve_nist:`2026-68409`,
+   :cve_nist:`2026-68418`, :cve_nist:`2026-68426`, :cve_nist:`2026-68431`, :cve_nist:`2026-68435`,
+   :cve_nist:`2026-68441`, :cve_nist:`2026-68448`, :cve_nist:`2026-68453`, :cve_nist:`2026-68471`,
+   :cve_nist:`2026-72073`, :cve_nist:`2026-72098`, :cve_nist:`2026-72130`, :cve_nist:`2026-72131`,
+   :cve_nist:`2026-72162`, :cve_nist:`2026-72168`, :cve_nist:`2026-72198`, :cve_nist:`2026-72200`,
+   :cve_nist:`2026-72203`, :cve_nist:`2026-72213`, :cve_nist:`2026-72288`, :cve_nist:`2026-72320`,
+   :cve_nist:`2026-72321`, :cve_nist:`2026-72324`, :cve_nist:`2026-72325`, :cve_nist:`2026-72329`,
+   :cve_nist:`2026-72334`, :cve_nist:`2026-72337`, :cve_nist:`2026-72341`, :cve_nist:`2026-72352`,
+   :cve_nist:`2026-72375`, :cve_nist:`2026-72380`, :cve_nist:`2026-72383`, :cve_nist:`2026-72397`,
+   :cve_nist:`2026-72398`, :cve_nist:`2026-72402`, :cve_nist:`2026-72404`, :cve_nist:`2026-72405`,
+   :cve_nist:`2026-72413`, :cve_nist:`2026-72420`, :cve_nist:`2026-72423`, :cve_nist:`2026-72438`,
+   :cve_nist:`2026-72439`, :cve_nist:`2026-72440`, :cve_nist:`2026-72469`, :cve_nist:`2026-72485`,
+   :cve_nist:`2026-72488`, :cve_nist:`2026-72494`, :cve_nist:`2026-72495`, :cve_nist:`2026-72496`,
+   :cve_nist:`2026-72501`, :cve_nist:`2026-74257`, :cve_nist:`2026-74258`, :cve_nist:`2026-74261`,
+   :cve_nist:`2026-74264`, :cve_nist:`2026-74268`, :cve_nist:`2026-74269`, :cve_nist:`2026-74272`,
+   :cve_nist:`2026-74273`, :cve_nist:`2026-74278`, :cve_nist:`2026-74289`, :cve_nist:`2026-74291`,
+   :cve_nist:`2026-74294`, :cve_nist:`2026-74302`, :cve_nist:`2026-74307`, :cve_nist:`2026-74317`,
+   :cve_nist:`2026-74318`, :cve_nist:`2026-74334`, :cve_nist:`2026-74338`, :cve_nist:`2026-74344`,
+   :cve_nist:`2026-74345`, :cve_nist:`2026-74347`, :cve_nist:`2026-74350`, :cve_nist:`2026-74356`,
+   :cve_nist:`2026-74368`, :cve_nist:`2026-74373`, :cve_nist:`2026-74374`, :cve_nist:`2026-74375`,
+   :cve_nist:`2026-74386`, :cve_nist:`2026-74388`, :cve_nist:`2026-74389`, :cve_nist:`2026-74405`,
+   :cve_nist:`2026-74407`, :cve_nist:`2026-74450`, :cve_nist:`2026-74466`, :cve_nist:`2026-74474`,
+   :cve_nist:`2026-74476`, :cve_nist:`2026-74479`, :cve_nist:`2026-74487`, :cve_nist:`2026-74494`,
+   :cve_nist:`2026-74496`, :cve_nist:`2026-74509`, :cve_nist:`2026-74514`, :cve_nist:`2026-74521`,
+   :cve_nist:`2026-74527`, :cve_nist:`2026-74537`, :cve_nist:`2026-74543`, :cve_nist:`2026-74544`,
+   :cve_nist:`2026-74560`, :cve_nist:`2026-74565`, :cve_nist:`2026-74571`, :cve_nist:`2026-74580`,
+   :cve_nist:`2026-74582`, :cve_nist:`2026-74583`, :cve_nist:`2026-74585`, :cve_nist:`2026-74586`,
+   :cve_nist:`2026-74587`, :cve_nist:`2026-74588`, :cve_nist:`2026-74589`, :cve_nist:`2026-74594`,
+   :cve_nist:`2026-74595`, :cve_nist:`2026-74597`, :cve_nist:`2026-74598`, :cve_nist:`2026-74599`,
+   :cve_nist:`2026-74600`, :cve_nist:`2026-74601`, :cve_nist:`2026-74603`, :cve_nist:`2026-74604`,
+   :cve_nist:`2026-74605`, :cve_nist:`2026-74606`, :cve_nist:`2026-74607`, :cve_nist:`2026-74608`,
+   :cve_nist:`2026-74609`, :cve_nist:`2026-74610`, :cve_nist:`2026-74611`, :cve_nist:`2026-74612`,
+   :cve_nist:`2026-74613`, :cve_nist:`2026-74614`, :cve_nist:`2026-74615`, :cve_nist:`2026-74616`,
+   :cve_nist:`2026-74619`, :cve_nist:`2026-74620`, :cve_nist:`2026-74621`, :cve_nist:`2026-74622`,
+   :cve_nist:`2026-74623`, :cve_nist:`2026-74624`, :cve_nist:`2026-74625`, :cve_nist:`2026-74626`,
+   :cve_nist:`2026-74628`, :cve_nist:`2026-74630`, :cve_nist:`2026-74631`, :cve_nist:`2026-74632`,
+   :cve_nist:`2026-74635`, :cve_nist:`2026-74636`, :cve_nist:`2026-74637`, :cve_nist:`2026-74641`,
+   :cve_nist:`2026-74642`, :cve_nist:`2026-74646`, :cve_nist:`2026-74647`, :cve_nist:`2026-74648`,
+   :cve_nist:`2026-74649`, :cve_nist:`2026-74650`, :cve_nist:`2026-74651`, :cve_nist:`2026-74653`,
+   :cve_nist:`2026-74654`, :cve_nist:`2026-74655`, :cve_nist:`2026-74656`, :cve_nist:`2026-74657`,
+   :cve_nist:`2026-74658`, :cve_nist:`2026-74659`, :cve_nist:`2026-74660`, :cve_nist:`2026-74661`,
+   :cve_nist:`2026-74662`, :cve_nist:`2026-74663`, :cve_nist:`2026-74664`, :cve_nist:`2026-74666`,
+   :cve_nist:`2026-74667`, :cve_nist:`2026-74668`, :cve_nist:`2026-74669`, :cve_nist:`2026-74670`,
+   :cve_nist:`2026-74671`, :cve_nist:`2026-74672`, :cve_nist:`2026-74673`, :cve_nist:`2026-74675`,
+   :cve_nist:`2026-74676`, :cve_nist:`2026-74678`, :cve_nist:`2026-74679`, :cve_nist:`2026-74680`,
+   :cve_nist:`2026-74682`, :cve_nist:`2026-74683`, :cve_nist:`2026-74684`, :cve_nist:`2026-74687`,
+   :cve_nist:`2026-74688`, :cve_nist:`2026-74689`, :cve_nist:`2026-74690`, :cve_nist:`2026-74691`,
+   :cve_nist:`2026-74692`, :cve_nist:`2026-74693`, :cve_nist:`2026-74694`, :cve_nist:`2026-74695`,
+   :cve_nist:`2026-74696`, :cve_nist:`2026-74697`, :cve_nist:`2026-74700`, :cve_nist:`2026-74701`,
+   :cve_nist:`2026-74704`, :cve_nist:`2026-74705`, :cve_nist:`2026-74711`, :cve_nist:`2026-74713`,
+   :cve_nist:`2026-74714`, :cve_nist:`2026-74715`, :cve_nist:`2026-74717`, :cve_nist:`2026-74718`,
+   :cve_nist:`2026-74719`, :cve_nist:`2026-74720`, :cve_nist:`2026-74722`, :cve_nist:`2026-74723`,
+   :cve_nist:`2026-74724`, :cve_nist:`2026-74726`, :cve_nist:`2026-74729`, :cve_nist:`2026-74730`,
+   :cve_nist:`2026-74733`, :cve_nist:`2026-74734`, :cve_nist:`2026-74735`, :cve_nist:`2026-74736`,
+   :cve_nist:`2026-74737`, :cve_nist:`2026-74739`, :cve_nist:`2026-74740`, :cve_nist:`2026-74743`,
+   :cve_nist:`2026-74744`, :cve_nist:`2026-74746`, :cve_nist:`2026-74747`, :cve_nist:`2026-74748`,
+   :cve_nist:`2026-74752`, :cve_nist:`2026-74753`, :cve_nist:`2026-74754`, :cve_nist:`2026-80521`,
+   :cve_nist:`2026-80526`, :cve_nist:`2026-80527`, :cve_nist:`2026-80528`, :cve_nist:`2026-80529`,
+   :cve_nist:`2026-80534`, :cve_nist:`2026-80536`, :cve_nist:`2026-80539`, :cve_nist:`2026-80540`,
+   :cve_nist:`2026-80541`, :cve_nist:`2026-80547`, :cve_nist:`2026-80548`, :cve_nist:`2026-80549`,
+   :cve_nist:`2026-80550`, :cve_nist:`2026-80551`, :cve_nist:`2026-80552`, :cve_nist:`2026-80553`,
+   :cve_nist:`2026-80554`, :cve_nist:`2026-80555`, :cve_nist:`2026-80557`, :cve_nist:`2026-80558`,
+   :cve_nist:`2026-80559`, :cve_nist:`2026-80560`, :cve_nist:`2026-80561`, :cve_nist:`2026-80562`,
+   :cve_nist:`2026-80565`, :cve_nist:`2026-80566`, :cve_nist:`2026-80567`, :cve_nist:`2026-80568`,
+   :cve_nist:`2026-80569`, :cve_nist:`2026-80570`, :cve_nist:`2026-80572`, :cve_nist:`2026-80573`,
+   :cve_nist:`2026-80574`, :cve_nist:`2026-80576`, :cve_nist:`2026-80578`, :cve_nist:`2026-80581`,
+   :cve_nist:`2026-80583`, :cve_nist:`2026-80584`, :cve_nist:`2026-80585`, :cve_nist:`2026-80586`,
+   :cve_nist:`2026-80587`, :cve_nist:`2026-80589`, :cve_nist:`2026-80590`, :cve_nist:`2026-80607`,
+   :cve_nist:`2026-80611`, :cve_nist:`2026-80616`, :cve_nist:`2026-80623`, :cve_nist:`2026-80628`,
+   :cve_nist:`2026-80629`, :cve_nist:`2026-80631`, :cve_nist:`2026-80634`, :cve_nist:`2026-80637`,
+   :cve_nist:`2026-80643`, :cve_nist:`2026-80650`, :cve_nist:`2026-80653`, :cve_nist:`2026-80654`,
+   :cve_nist:`2026-80662`, :cve_nist:`2026-80668`, :cve_nist:`2026-80671`, :cve_nist:`2026-80676`,
+   :cve_nist:`2026-80686`, :cve_nist:`2026-80689`, :cve_nist:`2026-80692`, :cve_nist:`2026-80694`,
+   :cve_nist:`2026-80695`, :cve_nist:`2026-80698`, :cve_nist:`2026-80704`, :cve_nist:`2026-80708`,
+   :cve_nist:`2026-80715`, :cve_nist:`2026-80725`, :cve_nist:`2026-80728`, :cve_nist:`2026-80730`,
+   :cve_nist:`2026-80731`, :cve_nist:`2026-80732`, :cve_nist:`2026-80733`, :cve_nist:`2026-80737`,
+   :cve_nist:`2026-80738`, :cve_nist:`2026-80739`, :cve_nist:`2026-80742`, :cve_nist:`2026-80743`,
+   :cve_nist:`2026-80744`, :cve_nist:`2026-80747`, :cve_nist:`2026-80752`, :cve_nist:`2026-80754`,
+   :cve_nist:`2026-80755`, :cve_nist:`2026-80756`, :cve_nist:`2026-80757`, :cve_nist:`2026-80761`,
+   :cve_nist:`2026-80762`, :cve_nist:`2026-80763`, :cve_nist:`2026-80764`, :cve_nist:`2026-80765`,
+   :cve_nist:`2026-80766`, :cve_nist:`2026-80767`, :cve_nist:`2026-80768`, :cve_nist:`2026-80770`,
+   :cve_nist:`2026-80772`, :cve_nist:`2026-80780`, :cve_nist:`2026-80781`, :cve_nist:`2026-80782`,
+   :cve_nist:`2026-80783`, :cve_nist:`2026-80784`, :cve_nist:`2026-80786`, :cve_nist:`2026-80788`,
+   :cve_nist:`2026-80789`, :cve_nist:`2026-80790`, :cve_nist:`2026-80791`, :cve_nist:`2026-80792`,
+   :cve_nist:`2026-80793`, :cve_nist:`2026-80794`, :cve_nist:`2026-80795`, :cve_nist:`2026-80796`,
+   :cve_nist:`2026-80797`, :cve_nist:`2026-80798`, :cve_nist:`2026-80799`, :cve_nist:`2026-80800`,
+   :cve_nist:`2026-80801`, :cve_nist:`2026-80802`, :cve_nist:`2026-80803`, :cve_nist:`2026-80805`,
+   :cve_nist:`2026-80806`, :cve_nist:`2026-80807`, :cve_nist:`2026-80808`, :cve_nist:`2026-80809`,
+   :cve_nist:`2026-80812`, :cve_nist:`2026-80814`, :cve_nist:`2026-80819`, :cve_nist:`2026-80823`,
+   :cve_nist:`2026-80824`, :cve_nist:`2026-80826`, :cve_nist:`2026-80827`, :cve_nist:`2026-80828`,
+   :cve_nist:`2026-80829`, :cve_nist:`2026-80830`, :cve_nist:`2026-80831`, :cve_nist:`2026-80832`,
+   :cve_nist:`2026-80833`, :cve_nist:`2026-80834`, :cve_nist:`2026-80836`, :cve_nist:`2026-80837`,
+   :cve_nist:`2026-80840`, :cve_nist:`2026-80841`, :cve_nist:`2026-80842`, :cve_nist:`2026-80843`,
+   :cve_nist:`2026-80844`, :cve_nist:`2026-80846`, :cve_nist:`2026-80847`, :cve_nist:`2026-80848`,
+   :cve_nist:`2026-80851`, :cve_nist:`2026-80852`, :cve_nist:`2026-80854`, :cve_nist:`2026-80855`,
+   :cve_nist:`2026-80856`, :cve_nist:`2026-80861`, :cve_nist:`2026-80863`, :cve_nist:`2026-80864`,
+   :cve_nist:`2026-80866`, :cve_nist:`2026-80884`, :cve_nist:`2026-80904`, :cve_nist:`2026-80905`,
+   :cve_nist:`2026-80906`, :cve_nist:`2026-80907`, :cve_nist:`2026-80908`, :cve_nist:`2026-80909`,
+   :cve_nist:`2026-80910`, :cve_nist:`2026-80911`, :cve_nist:`2026-80912`, :cve_nist:`2026-80913`,
+   :cve_nist:`2026-80914`, :cve_nist:`2026-80916`, :cve_nist:`2026-80917`, :cve_nist:`2026-80918`,
+   :cve_nist:`2026-80921`, :cve_nist:`2026-80923`, :cve_nist:`2026-80925`, :cve_nist:`2026-80926`,
+   :cve_nist:`2026-80928`, :cve_nist:`2026-80930`, :cve_nist:`2026-80931`, :cve_nist:`2026-80932`,
+   :cve_nist:`2026-80933`, :cve_nist:`2026-80935`, :cve_nist:`2026-80937`, :cve_nist:`2026-80938`,
+   :cve_nist:`2026-80941`, :cve_nist:`2026-80944`, :cve_nist:`2026-80947`, :cve_nist:`2026-80948`,
+   :cve_nist:`2026-80949`, :cve_nist:`2026-80951`, :cve_nist:`2026-80952`, :cve_nist:`2026-80963`,
+   :cve_nist:`2026-80964`, :cve_nist:`2026-80965`, :cve_nist:`2026-80966`, :cve_nist:`2026-80967`,
+   :cve_nist:`2026-80968`, :cve_nist:`2026-80969`, :cve_nist:`2026-80971`, :cve_nist:`2026-80972`,
+   :cve_nist:`2026-80973`, :cve_nist:`2026-80974`, :cve_nist:`2026-80976`, :cve_nist:`2026-80977`,
+   :cve_nist:`2026-80978`, :cve_nist:`2026-80979`, :cve_nist:`2026-80980`, :cve_nist:`2026-80982`,
+   :cve_nist:`2026-80983`, :cve_nist:`2026-80984`, :cve_nist:`2026-80987`, :cve_nist:`2026-80988`,
+   :cve_nist:`2026-80989`, :cve_nist:`2026-80990`, :cve_nist:`2026-80991`, :cve_nist:`2026-80992`,
+   :cve_nist:`2026-80994`, :cve_nist:`2026-80996`, :cve_nist:`2026-81000`, :cve_nist:`2026-81001`,
+   :cve_nist:`2026-81002`, :cve_nist:`2026-81003`, :cve_nist:`2026-81005`, :cve_nist:`2026-81007`,
+   :cve_nist:`2026-81008`, :cve_nist:`2026-81011`, :cve_nist:`2026-81012`, :cve_nist:`2026-81013`,
+   :cve_nist:`2026-81014`, :cve_nist:`2026-81016`, :cve_nist:`2026-81017`, :cve_nist:`2026-89437`,
+   :cve_nist:`2026-89438`, :cve_nist:`2026-89439`, :cve_nist:`2026-89440`, :cve_nist:`2026-89441`,
+   :cve_nist:`2026-89442`, :cve_nist:`2026-89443`, :cve_nist:`2026-89444`, :cve_nist:`2026-89448`,
+   :cve_nist:`2026-89451`, :cve_nist:`2026-89452`, :cve_nist:`2026-89456`, :cve_nist:`2026-89457`,
+   :cve_nist:`2026-89458`, :cve_nist:`2026-89460`, :cve_nist:`2026-89461`, :cve_nist:`2026-89462`,
+   :cve_nist:`2026-89463`, :cve_nist:`2026-89464`, :cve_nist:`2026-89465`, :cve_nist:`2026-89466`,
+   :cve_nist:`2026-89467`, :cve_nist:`2026-89468`, :cve_nist:`2026-89469`, :cve_nist:`2026-89470`,
+   :cve_nist:`2026-89471`, :cve_nist:`2026-89472`, :cve_nist:`2026-89473`, :cve_nist:`2026-89474`,
+   :cve_nist:`2026-89475`, :cve_nist:`2026-89476`, :cve_nist:`2026-89477`, :cve_nist:`2026-89478`,
+   :cve_nist:`2026-89479`, :cve_nist:`2026-89480`, :cve_nist:`2026-89481`, :cve_nist:`2026-89482`,
+   :cve_nist:`2026-89483`, :cve_nist:`2026-89484`, :cve_nist:`2026-89485`, :cve_nist:`2026-89487`,
+   :cve_nist:`2026-89488`, :cve_nist:`2026-89489`, :cve_nist:`2026-89490`, :cve_nist:`2026-89491`,
+   :cve_nist:`2026-89492`, :cve_nist:`2026-89493`, :cve_nist:`2026-89494`, :cve_nist:`2026-89495`,
+   :cve_nist:`2026-89496`, :cve_nist:`2026-89497`, :cve_nist:`2026-89498`, :cve_nist:`2026-89504`,
+   :cve_nist:`2026-89508`, :cve_nist:`2026-89510`, :cve_nist:`2026-89511`, :cve_nist:`2026-89512`,
+   :cve_nist:`2026-89515`, :cve_nist:`2026-89520`, :cve_nist:`2026-89524`, :cve_nist:`2026-89525`,
+   :cve_nist:`2026-89526`, :cve_nist:`2026-89527`, :cve_nist:`2026-89528`, :cve_nist:`2026-89530`,
+   :cve_nist:`2026-89531`, :cve_nist:`2026-89532`, :cve_nist:`2026-89533`, :cve_nist:`2026-89536`,
+   :cve_nist:`2026-89537`, :cve_nist:`2026-89538`, :cve_nist:`2026-89539`, :cve_nist:`2026-89540`,
+   :cve_nist:`2026-89541`, :cve_nist:`2026-89542`, :cve_nist:`2026-89543`, :cve_nist:`2026-89544`,
+   :cve_nist:`2026-89547`, :cve_nist:`2026-89548`, :cve_nist:`2026-89549`, :cve_nist:`2026-89550`,
+   :cve_nist:`2026-89551`, :cve_nist:`2026-89552`, :cve_nist:`2026-89553`, :cve_nist:`2026-89554`,
+   :cve_nist:`2026-89555`, :cve_nist:`2026-89557`, :cve_nist:`2026-89559`, :cve_nist:`2026-89560`,
+   :cve_nist:`2026-89561`, :cve_nist:`2026-89562`, :cve_nist:`2026-89563`, :cve_nist:`2026-89564`,
+   :cve_nist:`2026-89565`, :cve_nist:`2026-89566`, :cve_nist:`2026-89567`, :cve_nist:`2026-89569`,
+   :cve_nist:`2026-89572`, :cve_nist:`2026-89573`, :cve_nist:`2026-89574`, :cve_nist:`2026-89575`,
+   :cve_nist:`2026-89576`, :cve_nist:`2026-89579`, :cve_nist:`2026-89580`, :cve_nist:`2026-89582`,
+   :cve_nist:`2026-89583`, :cve_nist:`2026-89585`, :cve_nist:`2026-89586`, :cve_nist:`2026-89587`,
+   :cve_nist:`2026-89594`, :cve_nist:`2026-89595`, :cve_nist:`2026-89596`, :cve_nist:`2026-89597`,
+   :cve_nist:`2026-89598`, :cve_nist:`2026-89599`, :cve_nist:`2026-89601`, :cve_nist:`2026-89604`,
+   :cve_nist:`2026-89605`, :cve_nist:`2026-89606`, :cve_nist:`2026-89607`, :cve_nist:`2026-89608`,
+   :cve_nist:`2026-89609`, :cve_nist:`2026-89615`, :cve_nist:`2026-89616`, :cve_nist:`2026-89617`,
+   :cve_nist:`2026-89618`, :cve_nist:`2026-89621`, :cve_nist:`2026-89622`, :cve_nist:`2026-89623`,
+   :cve_nist:`2026-89624`, :cve_nist:`2026-89625`, :cve_nist:`2026-89626`, :cve_nist:`2026-89627`,
+   :cve_nist:`2026-89628`, :cve_nist:`2026-89631`, :cve_nist:`2026-89632`, :cve_nist:`2026-89633`,
+   :cve_nist:`2026-89634`, :cve_nist:`2026-89636`, :cve_nist:`2026-89638`, :cve_nist:`2026-89640`,
+   :cve_nist:`2026-89642`, :cve_nist:`2026-89643`, :cve_nist:`2026-89644`, :cve_nist:`2026-89645`,
+   :cve_nist:`2026-89647`, :cve_nist:`2026-89648`, :cve_nist:`2026-89649`, :cve_nist:`2026-89650`,
+   :cve_nist:`2026-89652`, :cve_nist:`2026-89653`, :cve_nist:`2026-89654`, :cve_nist:`2026-89655`,
+   :cve_nist:`2026-89656`, :cve_nist:`2026-89657`, :cve_nist:`2026-89659`, :cve_nist:`2026-89662`,
+   :cve_nist:`2026-89663`, :cve_nist:`2026-89665`, :cve_nist:`2026-89666`, :cve_nist:`2026-89669`,
+   :cve_nist:`2026-89671`, :cve_nist:`2026-89672`, :cve_nist:`2026-89673`, :cve_nist:`2026-89674`,
+   :cve_nist:`2026-89676`, :cve_nist:`2026-89680`, :cve_nist:`2026-89682`, :cve_nist:`2026-89684`,
+   :cve_nist:`2026-89685`, :cve_nist:`2026-89686`, :cve_nist:`2026-89693`, :cve_nist:`2026-89694`,
+   :cve_nist:`2026-89696`, :cve_nist:`2026-89697`, :cve_nist:`2026-89699`, :cve_nist:`2026-89702`,
+   :cve_nist:`2026-89704`, :cve_nist:`2026-89706`, :cve_nist:`2026-89707`, :cve_nist:`2026-89709`,
+   :cve_nist:`2026-89710`, :cve_nist:`2026-89711`, :cve_nist:`2026-89712`, :cve_nist:`2026-89713`,
+   :cve_nist:`2026-89717`, :cve_nist:`2026-89718`, :cve_nist:`2026-89719`, :cve_nist:`2026-89720`,
+   :cve_nist:`2026-89723`, :cve_nist:`2026-89724`, :cve_nist:`2026-89725`, :cve_nist:`2026-89726`,
+   :cve_nist:`2026-89729`, :cve_nist:`2026-89730`, :cve_nist:`2026-89732`, :cve_nist:`2026-89733`,
+   :cve_nist:`2026-89735`, :cve_nist:`2026-89736`, :cve_nist:`2026-89738`, :cve_nist:`2026-89740`,
+   :cve_nist:`2026-89741`, :cve_nist:`2026-89742`, :cve_nist:`2026-89744`, :cve_nist:`2026-89746`,
+   :cve_nist:`2026-89749`, :cve_nist:`2026-89750`, :cve_nist:`2026-89751`, :cve_nist:`2026-89752`,
+   :cve_nist:`2026-89753`, :cve_nist:`2026-89755`, :cve_nist:`2026-89756`, :cve_nist:`2026-89757`,
+   :cve_nist:`2026-89759`, :cve_nist:`2026-89761`, :cve_nist:`2026-89762`, :cve_nist:`2026-89763`,
+   :cve_nist:`2026-89765`, :cve_nist:`2026-89776`, :cve_nist:`2026-89777`, :cve_nist:`2026-89778`,
+   :cve_nist:`2026-89779`, :cve_nist:`2026-89780`, :cve_nist:`2026-89781`, :cve_nist:`2026-89782`,
+   :cve_nist:`2026-89783`, :cve_nist:`2026-89784`, :cve_nist:`2026-89785`, :cve_nist:`2026-89786`,
+   :cve_nist:`2026-89787`, :cve_nist:`2026-89788`, :cve_nist:`2026-89789`, :cve_nist:`2026-89792`,
+   :cve_nist:`2026-89793`, :cve_nist:`2026-89794`, :cve_nist:`2026-89795`, :cve_nist:`2026-89796`,
+   :cve_nist:`2026-89799`, :cve_nist:`2026-89800`, :cve_nist:`2026-89801`, :cve_nist:`2026-89802`,
+   :cve_nist:`2026-89803`, :cve_nist:`2026-89806`, :cve_nist:`2026-89808`, :cve_nist:`2026-89810`,
+   :cve_nist:`2026-89811`, :cve_nist:`2026-89813`, :cve_nist:`2026-89816`, :cve_nist:`2026-89817`,
+   :cve_nist:`2026-89818`, :cve_nist:`2026-89821`, :cve_nist:`2026-89822`, :cve_nist:`2026-89823`,
+   :cve_nist:`2026-89824`, :cve_nist:`2026-89827`, :cve_nist:`2026-89832`, :cve_nist:`2026-89833`,
+   :cve_nist:`2026-89834`, :cve_nist:`2026-89835`, :cve_nist:`2026-89837`, :cve_nist:`2026-89838`,
+   :cve_nist:`2026-89839`, :cve_nist:`2026-89840`, :cve_nist:`2026-89842`, :cve_nist:`2026-89843`,
+   :cve_nist:`2026-89844`, :cve_nist:`2026-89845`, :cve_nist:`2026-89846`, :cve_nist:`2026-89847`,
+   :cve_nist:`2026-89848`, :cve_nist:`2026-89849`, :cve_nist:`2026-89850`, :cve_nist:`2026-89851`,
+   :cve_nist:`2026-89852`, :cve_nist:`2026-89853`, :cve_nist:`2026-89854`, :cve_nist:`2026-89855`,
+   :cve_nist:`2026-89856`, :cve_nist:`2026-89857`, :cve_nist:`2026-89858`, :cve_nist:`2026-89859`,
+   :cve_nist:`2026-89860`, :cve_nist:`2026-89861`, :cve_nist:`2026-89863`, :cve_nist:`2026-89864`,
+   :cve_nist:`2026-89865`, :cve_nist:`2026-89870`, :cve_nist:`2026-89871`, :cve_nist:`2026-89872`,
+   :cve_nist:`2026-89874`, :cve_nist:`2026-89876`, :cve_nist:`2026-89877`, :cve_nist:`2026-89878`,
+   :cve_nist:`2026-89879`, :cve_nist:`2026-89880`, :cve_nist:`2026-89881`, :cve_nist:`2026-89883`,
+   :cve_nist:`2026-89884`, :cve_nist:`2026-89887`, :cve_nist:`2026-89888`, :cve_nist:`2026-89890`,
+   :cve_nist:`2026-89891`, :cve_nist:`2026-89892`, :cve_nist:`2026-89893`, :cve_nist:`2026-89894`,
+   :cve_nist:`2026-89895`, :cve_nist:`2026-89896`, :cve_nist:`2026-89897`, :cve_nist:`2026-89900`,
+   :cve_nist:`2026-89901`, :cve_nist:`2026-89902`, :cve_nist:`2026-89903`, :cve_nist:`2026-89906`,
+   :cve_nist:`2026-89912`, :cve_nist:`2026-89920`, :cve_nist:`2026-89921`, :cve_nist:`2026-89922`,
+   :cve_nist:`2026-89923`, :cve_nist:`2026-89924`, :cve_nist:`2026-89925`, :cve_nist:`2026-89926`,
+   :cve_nist:`2026-89927`, :cve_nist:`2026-89929`, :cve_nist:`2026-89930`, :cve_nist:`2026-89932`,
+   :cve_nist:`2026-89933`, :cve_nist:`2026-89934`, :cve_nist:`2026-89936`, :cve_nist:`2026-89937`,
+   :cve_nist:`2026-89938`, :cve_nist:`2026-89939`, :cve_nist:`2026-89944`, :cve_nist:`2026-89945`,
+   :cve_nist:`2026-89946`, :cve_nist:`2026-89947`, :cve_nist:`2026-89948`, :cve_nist:`2026-89949`,
+   :cve_nist:`2026-89951`, :cve_nist:`2026-89952`, :cve_nist:`2026-89953`, :cve_nist:`2026-89954`,
+   :cve_nist:`2026-89955`, :cve_nist:`2026-89956`, :cve_nist:`2026-89957`, :cve_nist:`2026-89958`,
+   :cve_nist:`2026-89959`, :cve_nist:`2026-89960`, :cve_nist:`2026-89961`, :cve_nist:`2026-89962`,
+   :cve_nist:`2026-89964`, :cve_nist:`2026-89965`, :cve_nist:`2026-89968`, :cve_nist:`2026-89969`,
+   :cve_nist:`2026-89970`, :cve_nist:`2026-89972`, :cve_nist:`2026-89973`, :cve_nist:`2026-89975`,
+   :cve_nist:`2026-89979`, :cve_nist:`2026-89980`, :cve_nist:`2026-89982`, :cve_nist:`2026-89983`,
+   :cve_nist:`2026-89984`, :cve_nist:`2026-89987`, :cve_nist:`2026-89988`, :cve_nist:`2026-89989`,
+   :cve_nist:`2026-89992`, :cve_nist:`2026-89993`, :cve_nist:`2026-89995`, :cve_nist:`2026-89996`,
+   :cve_nist:`2026-89997`, :cve_nist:`2026-89998`, :cve_nist:`2026-89999`, :cve_nist:`2026-90000`,
+   :cve_nist:`2026-90002`, :cve_nist:`2026-90003`, :cve_nist:`2026-90007`, :cve_nist:`2026-90011`,
+   :cve_nist:`2026-90013`, :cve_nist:`2026-90015`, :cve_nist:`2026-90016`, :cve_nist:`2026-90017`,
+   :cve_nist:`2026-90018`, :cve_nist:`2026-90019`, :cve_nist:`2026-90020`, :cve_nist:`2026-90021`,
+   :cve_nist:`2026-90022`, :cve_nist:`2026-90023`, :cve_nist:`2026-90024`, :cve_nist:`2026-90025`,
+   :cve_nist:`2026-90026`, :cve_nist:`2026-90029`, :cve_nist:`2026-90030`, :cve_nist:`2026-90031`,
+   :cve_nist:`2026-90032`, :cve_nist:`2026-90033`, :cve_nist:`2026-90034`, :cve_nist:`2026-90035`,
+   :cve_nist:`2026-90036`, :cve_nist:`2026-90037`, :cve_nist:`2026-90041`, :cve_nist:`2026-90042`,
+   :cve_nist:`2026-90044`, :cve_nist:`2026-90045`, :cve_nist:`2026-90048`, :cve_nist:`2026-90049`,
+   :cve_nist:`2026-90053`, :cve_nist:`2026-90054`, :cve_nist:`2026-90055`, :cve_nist:`2026-90056`,
+   :cve_nist:`2026-90057`, :cve_nist:`2026-90058`, :cve_nist:`2026-90060`, :cve_nist:`2026-90061`,
+   :cve_nist:`2026-90062`, :cve_nist:`2026-90063`, :cve_nist:`2026-90066`, :cve_nist:`2026-90067`,
+   :cve_nist:`2026-90068`, :cve_nist:`2026-90070`, :cve_nist:`2026-90071`, :cve_nist:`2026-90072`,
+   :cve_nist:`2026-90073`, :cve_nist:`2026-90074`, :cve_nist:`2026-90075`, :cve_nist:`2026-90076`,
+   :cve_nist:`2026-90078`, :cve_nist:`2026-90081`, :cve_nist:`2026-90083`, :cve_nist:`2026-90084`,
+   :cve_nist:`2026-90087`, :cve_nist:`2026-90088`, :cve_nist:`2026-90090`, :cve_nist:`2026-90091`,
+   :cve_nist:`2026-90092`, :cve_nist:`2026-90093`, :cve_nist:`2026-90097`, :cve_nist:`2026-90099`,
+   :cve_nist:`2026-90102`, :cve_nist:`2026-90103`, :cve_nist:`2026-90104`, :cve_nist:`2026-90105`,
+   :cve_nist:`2026-90106`, :cve_nist:`2026-90107`, :cve_nist:`2026-90108`, :cve_nist:`2026-90109`,
+   :cve_nist:`2026-90110`, :cve_nist:`2026-90111`, :cve_nist:`2026-90112`, :cve_nist:`2026-90114`,
+   :cve_nist:`2026-90115`, :cve_nist:`2026-90116`, :cve_nist:`2026-90119`, :cve_nist:`2026-90122`,
+   :cve_nist:`2026-90124`, :cve_nist:`2026-90125`, :cve_nist:`2026-90126`, :cve_nist:`2026-90128`,
+   :cve_nist:`2026-90130`, :cve_nist:`2026-90135`, :cve_nist:`2026-90137`, :cve_nist:`2026-90138`,
+   :cve_nist:`2026-90139`, :cve_nist:`2026-90140`, :cve_nist:`2026-90141`, :cve_nist:`2026-90143`,
+   :cve_nist:`2026-90146`, :cve_nist:`2026-90148`, :cve_nist:`2026-90149`, :cve_nist:`2026-90150`,
+   :cve_nist:`2026-90151`, :cve_nist:`2026-90152`, :cve_nist:`2026-90153`, :cve_nist:`2026-90154`,
+   :cve_nist:`2026-90155`, :cve_nist:`2026-90156`, :cve_nist:`2026-90157`, :cve_nist:`2026-90158`,
+   :cve_nist:`2026-90160`, :cve_nist:`2026-90161`, :cve_nist:`2026-90162`, :cve_nist:`2026-90165`,
+   :cve_nist:`2026-90166`, :cve_nist:`2026-90167`, :cve_nist:`2026-90169`, :cve_nist:`2026-90170`,
+   :cve_nist:`2026-90174`, :cve_nist:`2026-90175`, :cve_nist:`2026-90176`, :cve_nist:`2026-90179`,
+   :cve_nist:`2026-90180`, :cve_nist:`2026-90182`, :cve_nist:`2026-90183`, :cve_nist:`2026-90184`,
+   :cve_nist:`2026-90185`, :cve_nist:`2026-90186`, :cve_nist:`2026-90187`, :cve_nist:`2026-90188`,
+   :cve_nist:`2026-90189`, :cve_nist:`2026-90190`, :cve_nist:`2026-90194`, :cve_nist:`2026-90196`,
+   :cve_nist:`2026-90198`, :cve_nist:`2026-90199`, :cve_nist:`2026-90200`, :cve_nist:`2026-90202`,
+   :cve_nist:`2026-90203`, :cve_nist:`2026-90204`, :cve_nist:`2026-90205`, :cve_nist:`2026-90206`,
+   :cve_nist:`2026-90207`, :cve_nist:`2026-90208`, :cve_nist:`2026-90209`, :cve_nist:`2026-90213`,
+   :cve_nist:`2026-90214`, :cve_nist:`2026-90216`, :cve_nist:`2026-90218`, :cve_nist:`2026-90219`,
+   :cve_nist:`2026-90221`, :cve_nist:`2026-90222`, :cve_nist:`2026-90223`, :cve_nist:`2026-90224`,
+   :cve_nist:`2026-90225`, :cve_nist:`2026-90226`, :cve_nist:`2026-90227`, :cve_nist:`2026-90228`,
+   :cve_nist:`2026-90229`, :cve_nist:`2026-90230`, :cve_nist:`2026-90232`, :cve_nist:`2026-90234`,
+   :cve_nist:`2026-90235`, :cve_nist:`2026-90245`, :cve_nist:`2026-90247`, :cve_nist:`2026-90248`,
+   :cve_nist:`2026-90249`, :cve_nist:`2026-90250`, :cve_nist:`2026-90251`, :cve_nist:`2026-90253`,
+   :cve_nist:`2026-90254`, :cve_nist:`2026-90255`, :cve_nist:`2026-90256`, :cve_nist:`2026-90257`,
+   :cve_nist:`2026-90259`, :cve_nist:`2026-90262`, :cve_nist:`2026-90263`, :cve_nist:`2026-90264`,
+   :cve_nist:`2026-90265`, :cve_nist:`2026-90267`, :cve_nist:`2026-90273`, :cve_nist:`2026-90274`,
+   :cve_nist:`2026-90275`, :cve_nist:`2026-90279`, :cve_nist:`2026-90280`, :cve_nist:`2026-90281`,
+   :cve_nist:`2026-90282`, :cve_nist:`2026-90283`, :cve_nist:`2026-90284`, :cve_nist:`2026-90285`,
+   :cve_nist:`2026-90286`, :cve_nist:`2026-90287`, :cve_nist:`2026-90289`, :cve_nist:`2026-90290`,
+   :cve_nist:`2026-90291`, :cve_nist:`2026-90292`, :cve_nist:`2026-90293`, :cve_nist:`2026-90294`,
+   :cve_nist:`2026-90295`, :cve_nist:`2026-90296`, :cve_nist:`2026-90297`, :cve_nist:`2026-90298`,
+   :cve_nist:`2026-90300`, :cve_nist:`2026-90301`, :cve_nist:`2026-90302`, :cve_nist:`2026-90303`,
+   :cve_nist:`2026-90307`, :cve_nist:`2026-90308`, :cve_nist:`2026-90309`, :cve_nist:`2026-90311`,
+   :cve_nist:`2026-90313`, :cve_nist:`2026-90314`, :cve_nist:`2026-90316`, :cve_nist:`2026-90318`,
+   :cve_nist:`2026-90319`, :cve_nist:`2026-90320`, :cve_nist:`2026-90321`, :cve_nist:`2026-90322`,
+   :cve_nist:`2026-90324`, :cve_nist:`2026-90325`, :cve_nist:`2026-90326`, :cve_nist:`2026-90327`,
+   :cve_nist:`2026-90328`, :cve_nist:`2026-90329`, :cve_nist:`2026-90330`, :cve_nist:`2026-90334`,
+   :cve_nist:`2026-90335`, :cve_nist:`2026-90336`, :cve_nist:`2026-90337`, :cve_nist:`2026-90341`,
+   :cve_nist:`2026-90343`, :cve_nist:`2026-90345`, :cve_nist:`2026-90346`, :cve_nist:`2026-90347`,
+   :cve_nist:`2026-90348`, :cve_nist:`2026-90352`, :cve_nist:`2026-90353`, :cve_nist:`2026-90354`,
+   :cve_nist:`2026-90357`, :cve_nist:`2026-90358`, :cve_nist:`2026-90360`, :cve_nist:`2026-90361`,
+   :cve_nist:`2026-90362`, :cve_nist:`2026-90364`, :cve_nist:`2026-90365`, :cve_nist:`2026-90366`,
+   :cve_nist:`2026-90367`, :cve_nist:`2026-90368`, :cve_nist:`2026-90370`, :cve_nist:`2026-90372`,
+   :cve_nist:`2026-90374`, :cve_nist:`2026-90375`, :cve_nist:`2026-90378`, :cve_nist:`2026-90382`,
+   :cve_nist:`2026-90383`, :cve_nist:`2026-90385`, :cve_nist:`2026-90386`, :cve_nist:`2026-90387`,
+   :cve_nist:`2026-90388`, :cve_nist:`2026-90391`, :cve_nist:`2026-90392`, :cve_nist:`2026-90393`,
+   :cve_nist:`2026-90394`, :cve_nist:`2026-90395`, :cve_nist:`2026-90397`, :cve_nist:`2026-90398`,
+   :cve_nist:`2026-90399`, :cve_nist:`2026-90403`, :cve_nist:`2026-90404`, :cve_nist:`2026-90407`,
+   :cve_nist:`2026-90408`, :cve_nist:`2026-90410`, :cve_nist:`2026-90411`, :cve_nist:`2026-90413`,
+   :cve_nist:`2026-90414`, :cve_nist:`2026-90415`, :cve_nist:`2026-90416`, :cve_nist:`2026-90417`,
+   :cve_nist:`2026-90418`, :cve_nist:`2026-90419`, :cve_nist:`2026-90420`, :cve_nist:`2026-90421`,
+   :cve_nist:`2026-90422`, :cve_nist:`2026-90431`, :cve_nist:`2026-90433`, :cve_nist:`2026-90434`,
+   :cve_nist:`2026-90435`, :cve_nist:`2026-92476`, :cve_nist:`2026-92477`, :cve_nist:`2026-92480`,
+   :cve_nist:`2026-92481`, :cve_nist:`2026-92482`, :cve_nist:`2026-92484`, :cve_nist:`2026-92485`,
+   :cve_nist:`2026-92488`, :cve_nist:`2026-92489`, :cve_nist:`2026-92490`, :cve_nist:`2026-92494`,
+   :cve_nist:`2026-92495`, :cve_nist:`2026-92496`, :cve_nist:`2026-92497`, :cve_nist:`2026-92498`,
+   :cve_nist:`2026-92501`, :cve_nist:`2026-92502`, :cve_nist:`2026-92503`, :cve_nist:`2026-92504`,
+   :cve_nist:`2026-92506`, :cve_nist:`2026-92507`, :cve_nist:`2026-92508`, :cve_nist:`2026-92509`,
+   :cve_nist:`2026-92510`, :cve_nist:`2026-92511`, :cve_nist:`2026-92512`, :cve_nist:`2026-92514`,
+   :cve_nist:`2026-92519`, :cve_nist:`2026-92520`, :cve_nist:`2026-92521`, :cve_nist:`2026-92522`,
+   :cve_nist:`2026-92523`, :cve_nist:`2026-92524`, :cve_nist:`2026-92525`, :cve_nist:`2026-93037`,
+   :cve_nist:`2026-93039`, :cve_nist:`2026-93040`, :cve_nist:`2026-93041`, :cve_nist:`2026-93042`,
+   :cve_nist:`2026-93046`, :cve_nist:`2026-93048`, :cve_nist:`2026-93049`, :cve_nist:`2026-93050`,
+   :cve_nist:`2026-93051`, :cve_nist:`2026-93052`, :cve_nist:`2026-93053`, :cve_nist:`2026-93054`,
+   :cve_nist:`2026-93055`, :cve_nist:`2026-93056`, :cve_nist:`2026-93058`, :cve_nist:`2026-93061`,
+   :cve_nist:`2026-93062`, :cve_nist:`2026-93063`, :cve_nist:`2026-93064`, :cve_nist:`2026-93065`,
+   :cve_nist:`2026-93067`, :cve_nist:`2026-93072`, :cve_nist:`2026-93073`, :cve_nist:`2026-93081`,
+   :cve_nist:`2026-93083`, :cve_nist:`2026-93084`, :cve_nist:`2026-93085`, :cve_nist:`2026-93086`,
+   :cve_nist:`2026-93089`, :cve_nist:`2026-93090`, :cve_nist:`2026-93092`, :cve_nist:`2026-93093`,
+   :cve_nist:`2026-93095`, :cve_nist:`2026-93097`, :cve_nist:`2026-93098`, :cve_nist:`2026-93100`,
+   :cve_nist:`2026-93101`, :cve_nist:`2026-93102`, :cve_nist:`2026-93103`, :cve_nist:`2026-93104`,
+   :cve_nist:`2026-93105`, :cve_nist:`2026-93107`, :cve_nist:`2026-93108`, :cve_nist:`2026-93109`,
+   :cve_nist:`2026-93110`, :cve_nist:`2026-93114`, :cve_nist:`2026-93115`, :cve_nist:`2026-93116`,
+   :cve_nist:`2026-93117`, :cve_nist:`2026-93118`, :cve_nist:`2026-93120`, :cve_nist:`2026-93122`,
+   :cve_nist:`2026-93125`, :cve_nist:`2026-93126`, :cve_nist:`2026-93128`, :cve_nist:`2026-93129`,
+   :cve_nist:`2026-93130`, :cve_nist:`2026-93131`, :cve_nist:`2026-93136`, :cve_nist:`2026-93137`,
+   :cve_nist:`2026-93138`, :cve_nist:`2026-93140`, :cve_nist:`2026-93141`, :cve_nist:`2026-93142`,
+   :cve_nist:`2026-93144`, :cve_nist:`2026-93145`, :cve_nist:`2026-93146`, :cve_nist:`2026-93148`,
+   :cve_nist:`2026-93149`, :cve_nist:`2026-93150`, :cve_nist:`2026-93151`, :cve_nist:`2026-93152`,
+   :cve_nist:`2026-93155`, :cve_nist:`2026-93156`, :cve_nist:`2026-93158`, :cve_nist:`2026-93159`,
+   :cve_nist:`2026-93160`, :cve_nist:`2026-93161`, :cve_nist:`2026-93163`, :cve_nist:`2026-93165`,
+   :cve_nist:`2026-93167`, :cve_nist:`2026-93168`, :cve_nist:`2026-93170`, :cve_nist:`2026-93172`,
+   :cve_nist:`2026-93174`, :cve_nist:`2026-93175`, :cve_nist:`2026-93176`, :cve_nist:`2026-93177`,
+   :cve_nist:`2026-93178`, :cve_nist:`2026-93179`, :cve_nist:`2026-93182`, :cve_nist:`2026-93183`,
+   :cve_nist:`2026-93185`, :cve_nist:`2026-93186`, :cve_nist:`2026-93188`, :cve_nist:`2026-93189`,
+   :cve_nist:`2026-93190`, :cve_nist:`2026-93191`, :cve_nist:`2026-93192`, :cve_nist:`2026-93196`,
+   :cve_nist:`2026-93199`, :cve_nist:`2026-93200`, :cve_nist:`2026-93202`, :cve_nist:`2026-93203`,
+   :cve_nist:`2026-93204`, :cve_nist:`2026-93205`, :cve_nist:`2026-93206`, :cve_nist:`2026-93207`,
+   :cve_nist:`2026-93208`, :cve_nist:`2026-93209`, :cve_nist:`2026-93210`, :cve_nist:`2026-93213`,
+   :cve_nist:`2026-93214`, :cve_nist:`2026-93216`, :cve_nist:`2026-93219`, :cve_nist:`2026-93221`,
+   :cve_nist:`2026-93222`, :cve_nist:`2026-93223`, :cve_nist:`2026-93226`, :cve_nist:`2026-93228`,
+   :cve_nist:`2026-93231`, :cve_nist:`2026-93234`, :cve_nist:`2026-93235`, :cve_nist:`2026-93236`,
+   :cve_nist:`2026-93238`, :cve_nist:`2026-93239`, :cve_nist:`2026-93240`, :cve_nist:`2026-93242`,
+   :cve_nist:`2026-93243`, :cve_nist:`2026-93244`, :cve_nist:`2026-93245`, :cve_nist:`2026-93247`,
+   :cve_nist:`2026-93250`, :cve_nist:`2026-93251`, :cve_nist:`2026-93252`, :cve_nist:`2026-93256`,
+   :cve_nist:`2026-93259`, :cve_nist:`2026-93260`, :cve_nist:`2026-93261`, :cve_nist:`2026-93262`,
+   :cve_nist:`2026-93264`, :cve_nist:`2026-93268`, :cve_nist:`2026-93269`, :cve_nist:`2026-93271`,
+   :cve_nist:`2026-93272`, :cve_nist:`2026-93273`, :cve_nist:`2026-93274`, :cve_nist:`2026-93278`,
+   :cve_nist:`2026-93279`, :cve_nist:`2026-93280`, :cve_nist:`2026-93281`, :cve_nist:`2026-93282`,
+   :cve_nist:`2026-93283`, :cve_nist:`2026-93285`, :cve_nist:`2026-93286`, :cve_nist:`2026-93287`,
+   :cve_nist:`2026-93288`, :cve_nist:`2026-93781`, :cve_nist:`2026-93782`, :cve_nist:`2026-93783`,
+   :cve_nist:`2026-93784`, :cve_nist:`2026-93785`, :cve_nist:`2026-93786`, :cve_nist:`2026-93787`,
+   :cve_nist:`2026-93788`, :cve_nist:`2026-93789`, :cve_nist:`2026-93790`, :cve_nist:`2026-93791`,
+   :cve_nist:`2026-93792`, :cve_nist:`2026-93793`, :cve_nist:`2026-93794`, :cve_nist:`2026-93795`,
+   :cve_nist:`2026-93796`, :cve_nist:`2026-93797`, :cve_nist:`2026-93798`, :cve_nist:`2026-93799`,
+   :cve_nist:`2026-93800`, :cve_nist:`2026-93801`, :cve_nist:`2026-93802`, :cve_nist:`2026-93803`,
+   :cve_nist:`2026-93804`, :cve_nist:`2026-93805`, :cve_nist:`2026-93806`, :cve_nist:`2026-93807`,
+   :cve_nist:`2026-93808`, :cve_nist:`2026-93810`, :cve_nist:`2026-93811`, :cve_nist:`2026-93812`,
+   :cve_nist:`2026-93813`, :cve_nist:`2026-93814`, :cve_nist:`2026-93815`, :cve_nist:`2026-93816`,
+   :cve_nist:`2026-93817`, :cve_nist:`2026-93819`, :cve_nist:`2026-93820`, :cve_nist:`2026-93821`,
+   :cve_nist:`2026-93822`, :cve_nist:`2026-93823`, :cve_nist:`2026-93824`, :cve_nist:`2026-93825`,
+   :cve_nist:`2026-93826`, :cve_nist:`2026-93828`, :cve_nist:`2026-93829`, :cve_nist:`2026-93830`,
+   :cve_nist:`2026-97407`, :cve_nist:`2026-97408`, :cve_nist:`2026-97409`, :cve_nist:`2026-97411`,
+   :cve_nist:`2026-97412`, :cve_nist:`2026-97413`, :cve_nist:`2026-97415`, :cve_nist:`2026-97416`,
+   :cve_nist:`2026-97417`, :cve_nist:`2026-97418`, :cve_nist:`2026-97419`, :cve_nist:`2026-97420`,
+   :cve_nist:`2026-97421`, :cve_nist:`2026-97422`, :cve_nist:`2026-97424`, :cve_nist:`2026-97425`,
+   :cve_nist:`2026-97427`, :cve_nist:`2026-97428`, :cve_nist:`2026-97429`, :cve_nist:`2026-97430`,
+   :cve_nist:`2026-97432`, :cve_nist:`2026-97434`, :cve_nist:`2026-97435`, :cve_nist:`2026-97436`,
+   :cve_nist:`2026-97437`, :cve_nist:`2026-97438`, :cve_nist:`2026-97439`, :cve_nist:`2026-97440`,
+   :cve_nist:`2026-97441`, :cve_nist:`2026-97442`, :cve_nist:`2026-97444`, :cve_nist:`2026-97445`,
+   :cve_nist:`2026-97446`, :cve_nist:`2026-97448`, :cve_nist:`2026-97449`, :cve_nist:`2026-97450`,
+   :cve_nist:`2026-97451`, :cve_nist:`2026-97452`, :cve_nist:`2026-97453`, :cve_nist:`2026-97454`,
+   :cve_nist:`2026-97455`, :cve_nist:`2026-97456`, :cve_nist:`2026-97472`, :cve_nist:`2026-97475`,
+   :cve_nist:`2026-97476`, :cve_nist:`2026-97477`, :cve_nist:`2026-97478`, :cve_nist:`2026-97479`,
+   :cve_nist:`2026-97480`, :cve_nist:`2026-97481`, :cve_nist:`2026-97482`, :cve_nist:`2026-97483`,
+   :cve_nist:`2026-97484`, :cve_nist:`2026-97485`, :cve_nist:`2026-97486`, :cve_nist:`2026-97487`,
+   :cve_nist:`2026-97488`, :cve_nist:`2026-97489`, :cve_nist:`2026-97490`, :cve_nist:`2026-97491`,
+   :cve_nist:`2026-97492`, :cve_nist:`2026-97493`, :cve_nist:`2026-97494`, :cve_nist:`2026-97495`,
+   :cve_nist:`2026-97496`, :cve_nist:`2026-97497`, :cve_nist:`2026-97500`, :cve_nist:`2026-97501`,
+   :cve_nist:`2026-97502`, :cve_nist:`2026-97503`, :cve_nist:`2026-97505`, :cve_nist:`2026-97506`,
+   :cve_nist:`2026-97507`, :cve_nist:`2026-97508`, :cve_nist:`2026-97509`, :cve_nist:`2026-97510`,
+   :cve_nist:`2026-97512`, :cve_nist:`2026-97516`, :cve_nist:`2026-97517`, :cve_nist:`2026-97518`,
+   :cve_nist:`2026-97522`, :cve_nist:`2026-97523`, :cve_nist:`2026-97524`, :cve_nist:`2026-97527`,
+   :cve_nist:`2026-97528`, :cve_nist:`2026-97529`, :cve_nist:`2026-97530`, :cve_nist:`2026-97531`,
+   :cve_nist:`2026-97532`, :cve_nist:`2026-97534`, :cve_nist:`2026-97535`, :cve_nist:`2026-97536`,
+   :cve_nist:`2026-97537`, :cve_nist:`2026-97539`, :cve_nist:`2026-97540`, :cve_nist:`2026-97541`,
+   :cve_nist:`2026-97542`, :cve_nist:`2026-97554`, :cve_nist:`2026-97555`, :cve_nist:`2026-97556`,
+   :cve_nist:`2026-97557`, :cve_nist:`2026-97558`, :cve_nist:`2026-97559`, :cve_nist:`2026-97560`,
+   :cve_nist:`2026-97561`, :cve_nist:`2026-97562`, :cve_nist:`2026-97564`, :cve_nist:`2026-97566`,
+   :cve_nist:`2026-97567`, :cve_nist:`2026-97568`, :cve_nist:`2026-97572`, :cve_nist:`2026-97573`,
+   :cve_nist:`2026-97575`, :cve_nist:`2026-97576`, :cve_nist:`2026-97577`, :cve_nist:`2026-97578`,
+   :cve_nist:`2026-97579`, :cve_nist:`2026-97581`, :cve_nist:`2026-97582`, :cve_nist:`2026-97587`,
+   :cve_nist:`2026-97592`, :cve_nist:`2026-97594`, :cve_nist:`2026-97595`, :cve_nist:`2026-97596`,
+   :cve_nist:`2026-97597`, :cve_nist:`2026-97598`, :cve_nist:`2026-97599`, :cve_nist:`2026-97600`,
+   :cve_nist:`2026-97601`, :cve_nist:`2026-97602`, :cve_nist:`2026-97604`, :cve_nist:`2026-97605`,
+   :cve_nist:`2026-97607`, :cve_nist:`2026-97608`, :cve_nist:`2026-97609`, :cve_nist:`2026-97611`,
+   :cve_nist:`2026-97612`, :cve_nist:`2026-97613`, :cve_nist:`2026-97615`, :cve_nist:`2026-97616`,
+   :cve_nist:`2026-97619`, :cve_nist:`2026-97899`, :cve_nist:`2026-97900`, :cve_nist:`2026-97901`,
+   :cve_nist:`2026-97904`, :cve_nist:`2026-97905`, :cve_nist:`2026-97906`, :cve_nist:`2026-97907`,
+   :cve_nist:`2026-97908`, :cve_nist:`2026-97909`, :cve_nist:`2026-97910`, :cve_nist:`2026-97915`,
+   :cve_nist:`2026-97916`, :cve_nist:`2026-97917`, :cve_nist:`2026-97918`, :cve_nist:`2026-97919`,
+   :cve_nist:`2026-97920`, :cve_nist:`2026-97921`, :cve_nist:`2026-97922`, :cve_nist:`2026-97923`,
+   :cve_nist:`2026-97924`, :cve_nist:`2026-97925`, :cve_nist:`2026-97926`, :cve_nist:`2026-97927`,
+   :cve_nist:`2026-97929`, :cve_nist:`2026-97930`, :cve_nist:`2026-97931`, :cve_nist:`2026-97933`,
+   :cve_nist:`2026-97934`, :cve_nist:`2026-97935`, :cve_nist:`2026-97936`, :cve_nist:`2026-97938`,
+   :cve_nist:`2026-97939`, :cve_nist:`2026-97940`, :cve_nist:`2026-97945`, :cve_nist:`2026-97948`,
+   :cve_nist:`2026-97949`, :cve_nist:`2026-97950`, :cve_nist:`2026-97951`, :cve_nist:`2026-97952`,
+   :cve_nist:`2026-97953`, :cve_nist:`2026-97954`, :cve_nist:`2026-97957`, :cve_nist:`2026-97958`,
+   :cve_nist:`2026-97959`, :cve_nist:`2026-97960`, :cve_nist:`2026-97961`, :cve_nist:`2026-97962`,
+   :cve_nist:`2026-97963`, :cve_nist:`2026-97964`, :cve_nist:`2026-97965`, :cve_nist:`2026-97966`,
+   :cve_nist:`2026-97969`, :cve_nist:`2026-97970`, :cve_nist:`2026-97973`, :cve_nist:`2026-97975`,
+   :cve_nist:`2026-97977`, :cve_nist:`2026-97978`, :cve_nist:`2026-97979`, :cve_nist:`2026-97981`,
+   :cve_nist:`2026-97982`, :cve_nist:`2026-97984`, :cve_nist:`2026-97985`, :cve_nist:`2026-97986`,
+   :cve_nist:`2026-97987`, :cve_nist:`2026-97988`, :cve_nist:`2026-97989`, :cve_nist:`2026-97990`,
+   :cve_nist:`2026-97991`, :cve_nist:`2026-97992`, :cve_nist:`2026-97993`, :cve_nist:`2026-97994`,
+   :cve_nist:`2026-97995`, :cve_nist:`2026-97997`, :cve_nist:`2026-97998`, :cve_nist:`2026-98003`,
+   :cve_nist:`2026-98006`, :cve_nist:`2026-98007`, :cve_nist:`2026-98008`, :cve_nist:`2026-98009`,
+   :cve_nist:`2026-98010`, :cve_nist:`2026-98011`, :cve_nist:`2026-98012`, :cve_nist:`2026-98013`,
+   :cve_nist:`2026-98014`, :cve_nist:`2026-98015`, :cve_nist:`2026-98016`, :cve_nist:`2026-98017`,
+   :cve_nist:`2026-98019`, :cve_nist:`2026-98020`, :cve_nist:`2026-98021`, :cve_nist:`2026-98022`,
+   :cve_nist:`2026-98023`, :cve_nist:`2026-98024`, :cve_nist:`2026-98025`, :cve_nist:`2026-98026`,
+   :cve_nist:`2026-98027`, :cve_nist:`2026-98030`, :cve_nist:`2026-98031`, :cve_nist:`2026-98033`,
+   :cve_nist:`2026-98034`, :cve_nist:`2026-98041`, :cve_nist:`2026-98043`, :cve_nist:`2026-98046`,
+   :cve_nist:`2026-98051`, :cve_nist:`2026-98052`, :cve_nist:`2026-98055`, :cve_nist:`2026-98056`,
+   :cve_nist:`2026-98058`, :cve_nist:`2026-98063`, :cve_nist:`2026-98064`, :cve_nist:`2026-98066`,
+   :cve_nist:`2026-98067`, :cve_nist:`2026-98068`, :cve_nist:`2026-98069`, :cve_nist:`2026-98070`,
+   :cve_nist:`2026-98071`, :cve_nist:`2026-98072`, :cve_nist:`2026-98073`, :cve_nist:`2026-98074`,
+   :cve_nist:`2026-98075`, :cve_nist:`2026-98076`, :cve_nist:`2026-98077`, :cve_nist:`2026-98078`,
+   :cve_nist:`2026-98079`, :cve_nist:`2026-98080`, :cve_nist:`2026-98081`, :cve_nist:`2026-98082`,
+   :cve_nist:`2026-98083`, :cve_nist:`2026-98084`, :cve_nist:`2026-98085`, :cve_nist:`2026-98086`,
+   :cve_nist:`2026-98088`, :cve_nist:`2026-98089`, :cve_nist:`2026-98090`, :cve_nist:`2026-98091`,
+   :cve_nist:`2026-98092`, :cve_nist:`2026-98094`, :cve_nist:`2026-98095`, :cve_nist:`2026-98096`,
+   :cve_nist:`2026-98097`, :cve_nist:`2026-98098`, :cve_nist:`2026-98099`, :cve_nist:`2026-98101`,
+   :cve_nist:`2026-98102`, :cve_nist:`2026-98103`, :cve_nist:`2026-98104`, :cve_nist:`2026-98107`,
+   :cve_nist:`2026-98108`, :cve_nist:`2026-98109`, :cve_nist:`2026-98111`, :cve_nist:`2026-98113`,
+   :cve_nist:`2026-98114`, :cve_nist:`2026-98116`, :cve_nist:`2026-98121`, :cve_nist:`2026-98122`,
+   :cve_nist:`2026-98123`, :cve_nist:`2026-98124`, :cve_nist:`2026-98125`, :cve_nist:`2026-98126`,
+   :cve_nist:`2026-98127`, :cve_nist:`2026-98128`, :cve_nist:`2026-98129`, :cve_nist:`2026-98130`,
+   :cve_nist:`2026-98134`, :cve_nist:`2026-98142`, :cve_nist:`2026-98148`, :cve_nist:`2026-98154`,
+   :cve_nist:`2026-98155`, :cve_nist:`2026-98156`, :cve_nist:`2026-98157`, :cve_nist:`2026-98158`,
+   :cve_nist:`2026-98159`, :cve_nist:`2026-98160`, :cve_nist:`2026-98161`, :cve_nist:`2026-98162`,
+   :cve_nist:`2026-98164`, :cve_nist:`2026-98167`, :cve_nist:`2026-98168`, :cve_nist:`2026-98169`,
+   :cve_nist:`2026-98170`, :cve_nist:`2026-98171`, :cve_nist:`2026-98172`, :cve_nist:`2026-98173`,
+   :cve_nist:`2026-98174`, :cve_nist:`2026-98175`, :cve_nist:`2026-98181`, :cve_nist:`2026-98185`,
+   :cve_nist:`2026-98186`, :cve_nist:`2026-98187`, :cve_nist:`2026-98188`, :cve_nist:`2026-98189`,
+   :cve_nist:`2026-98190`, :cve_nist:`2026-98191`, :cve_nist:`2026-98192`, :cve_nist:`2026-98193`,
+   :cve_nist:`2026-98194`, :cve_nist:`2026-98195`, :cve_nist:`2026-98196`, :cve_nist:`2026-98197`,
+   :cve_nist:`2026-98198`, :cve_nist:`2026-98199`, :cve_nist:`2026-98200`, :cve_nist:`2026-98201`,
+   :cve_nist:`2026-98202`, :cve_nist:`2026-98203`, :cve_nist:`2026-98204`, :cve_nist:`2026-98205`,
+   :cve_nist:`2026-98206`, :cve_nist:`2026-98207`, :cve_nist:`2026-98208`, :cve_nist:`2026-98209`,
+   :cve_nist:`2026-98210`, :cve_nist:`2026-98212`, :cve_nist:`2026-98213`, :cve_nist:`2026-98214`,
+   :cve_nist:`2026-98215`, :cve_nist:`2026-98216`, :cve_nist:`2026-98217`, :cve_nist:`2026-98218`,
+   :cve_nist:`2026-98221`, :cve_nist:`2026-98227`, :cve_nist:`2026-98231`, :cve_nist:`2026-98232`,
+   :cve_nist:`2026-98233`, :cve_nist:`2026-98234`, :cve_nist:`2026-98236`, :cve_nist:`2026-98237`,
+   :cve_nist:`2026-98238`, :cve_nist:`2026-98239`, :cve_nist:`2026-98241`, :cve_nist:`2026-98245`,
+   :cve_nist:`2026-98246`, :cve_nist:`2026-98247`, :cve_nist:`2026-98249`, :cve_nist:`2026-98251`,
+   :cve_nist:`2026-98252`, :cve_nist:`2026-98253`, :cve_nist:`2026-98255`, :cve_nist:`2026-98257`,
+   :cve_nist:`2026-98260`, :cve_nist:`2026-98261`, :cve_nist:`2026-98262`, :cve_nist:`2026-98263`,
+   :cve_nist:`2026-98264`, :cve_nist:`2026-98265`, :cve_nist:`2026-98269`, :cve_nist:`2026-98270`,
+   :cve_nist:`2026-98272`, :cve_nist:`2026-98275`, :cve_nist:`2026-98276`, :cve_nist:`2026-98282`,
+   :cve_nist:`2026-98283`, :cve_nist:`2026-98287`, :cve_nist:`2026-98290`, :cve_nist:`2026-98293`,
+   :cve_nist:`2026-98298`, :cve_nist:`2026-98299`, :cve_nist:`2026-98300`, :cve_nist:`2026-98301`,
+   :cve_nist:`2026-98302`, :cve_nist:`2026-98303`, :cve_nist:`2026-98306`, :cve_nist:`2026-98308`,
+   :cve_nist:`2026-98309`, :cve_nist:`2026-98311`, :cve_nist:`2026-98312`, :cve_nist:`2026-98314`,
+   :cve_nist:`2026-98316`, :cve_nist:`2026-98319`, :cve_nist:`2026-98320`, :cve_nist:`2026-98322`,
+   :cve_nist:`2026-98323`, :cve_nist:`2026-98325`, :cve_nist:`2026-98326`, :cve_nist:`2026-98328`,
+   :cve_nist:`2026-98331`, :cve_nist:`2026-98336`, :cve_nist:`2026-98339`, :cve_nist:`2026-98340`,
+   :cve_nist:`2026-98342`, :cve_nist:`2026-98343`, :cve_nist:`2026-98344`, :cve_nist:`2026-98345`,
+   :cve_nist:`2026-98347`, :cve_nist:`2026-98348`, :cve_nist:`2026-98349`, :cve_nist:`2026-98351`,
+   :cve_nist:`2026-98352`, :cve_nist:`2026-98354`, :cve_nist:`2026-98357`, :cve_nist:`2026-98358`,
+   :cve_nist:`2026-98359`, :cve_nist:`2026-98360`, :cve_nist:`2026-98362`, :cve_nist:`2026-98363`,
+   :cve_nist:`2026-98365`, :cve_nist:`2026-98366`, :cve_nist:`2026-98367`, :cve_nist:`2026-98368`,
+   :cve_nist:`2026-98369`, :cve_nist:`2026-98370`, :cve_nist:`2026-98373`, :cve_nist:`2026-98374`,
+   :cve_nist:`2026-98375`, :cve_nist:`2026-98377`, :cve_nist:`2026-98378`, :cve_nist:`2026-98379`,
+   :cve_nist:`2026-98380`, :cve_nist:`2026-98381`, :cve_nist:`2026-98382`, :cve_nist:`2026-98383`,
+   :cve_nist:`2026-98384`, :cve_nist:`2026-98386`, :cve_nist:`2026-98388`, :cve_nist:`2026-98398`,
+   :cve_nist:`2026-98399`, :cve_nist:`2026-98400`, :cve_nist:`2026-98402`, :cve_nist:`2026-98404`,
+   :cve_nist:`2026-98405`, :cve_nist:`2026-98406`, :cve_nist:`2026-98407`, :cve_nist:`2026-98409`,
+   :cve_nist:`2026-98410`, :cve_nist:`2026-98413`, :cve_nist:`2026-98416`, :cve_nist:`2026-98417`,
+   :cve_nist:`2026-98419`, :cve_nist:`2026-98421`, :cve_nist:`2026-98422`, :cve_nist:`2026-98423`,
+   :cve_nist:`2026-98426`, :cve_nist:`2026-98428`, :cve_nist:`2026-98429`, :cve_nist:`2026-98430`,
+   :cve_nist:`2026-98432`, :cve_nist:`2026-98433`, :cve_nist:`2026-98441`, :cve_nist:`2026-98442`,
+   :cve_nist:`2026-98443`, :cve_nist:`2026-98450`, :cve_nist:`2026-98451`, :cve_nist:`2026-98453`,
+   :cve_nist:`2026-98454`, :cve_nist:`2026-98455`, :cve_nist:`2026-98456`, :cve_nist:`2026-98457`,
+   :cve_nist:`2026-98459`, :cve_nist:`2026-98460`, :cve_nist:`2026-98461`, :cve_nist:`2026-98462`,
+   :cve_nist:`2026-98464`, :cve_nist:`2026-98465`, :cve_nist:`2026-98476`, :cve_nist:`2026-98477`,
+   :cve_nist:`2026-98479`, :cve_nist:`2026-98481`, :cve_nist:`2026-98482`, :cve_nist:`2026-98483`,
+   :cve_nist:`2026-98484`, :cve_nist:`2026-98485`, :cve_nist:`2026-98486`, :cve_nist:`2026-98488`,
+   :cve_nist:`2026-98489`, :cve_nist:`2026-98490`, :cve_nist:`2026-98491`, :cve_nist:`2026-98493`,
+   :cve_nist:`2026-98494`, :cve_nist:`2026-98495`, :cve_nist:`2026-98498`, :cve_nist:`2026-98499`,
+   :cve_nist:`2026-98501`, :cve_nist:`2026-98502`, :cve_nist:`2026-98504`, :cve_nist:`2026-98505`,
+   :cve_nist:`2026-98507`, :cve_nist:`2026-98508`, :cve_nist:`2026-98509`, :cve_nist:`2026-98511`,
+   :cve_nist:`2026-98514`, :cve_nist:`2026-98515`, :cve_nist:`2026-98516`, :cve_nist:`2026-98517`,
+   :cve_nist:`2026-98519`, :cve_nist:`2026-98521`, :cve_nist:`2026-98524`, :cve_nist:`2026-98526`,
+   :cve_nist:`2026-98527`, :cve_nist:`2026-98529`, :cve_nist:`2026-98531`, :cve_nist:`2026-98532`,
+   :cve_nist:`2026-98535`, :cve_nist:`2026-98536`, :cve_nist:`2026-98537`, :cve_nist:`2026-98538`,
+   :cve_nist:`2026-98541`, :cve_nist:`2026-98544`, :cve_nist:`2026-98545`, :cve_nist:`2026-98547`,
+   :cve_nist:`2026-98548`, :cve_nist:`2026-98549`, :cve_nist:`2026-98550`, :cve_nist:`2026-98553`,
+   :cve_nist:`2026-98554`, :cve_nist:`2026-98555`, :cve_nist:`2026-98559`, :cve_nist:`2026-98561`,
+   :cve_nist:`2026-98565`, :cve_nist:`2026-98567`, :cve_nist:`2026-98568`, :cve_nist:`2026-98569`,
+   :cve_nist:`2026-98572`, :cve_nist:`2026-98573`, :cve_nist:`2026-98575`, :cve_nist:`2026-98576`,
+   :cve_nist:`2026-98577`, :cve_nist:`2026-98578`, :cve_nist:`2026-98579`, :cve_nist:`2026-98580`,
+   :cve_nist:`2026-98581`, :cve_nist:`2026-98582`, :cve_nist:`2026-98583`, :cve_nist:`2026-98586`,
+   :cve_nist:`2026-98588`, :cve_nist:`2026-98590`, :cve_nist:`2026-98591`, :cve_nist:`2026-98593`,
+   :cve_nist:`2026-98594`, :cve_nist:`2026-98597`, :cve_nist:`2026-98602`, :cve_nist:`2026-98605`,
+   :cve_nist:`2026-98606`, :cve_nist:`2026-98607`, :cve_nist:`2026-98608`, :cve_nist:`2026-98609`,
+   :cve_nist:`2026-98610`, :cve_nist:`2026-98612`, :cve_nist:`2026-98614`, :cve_nist:`2026-98620`,
+   :cve_nist:`2026-98621`, :cve_nist:`2026-98622`, :cve_nist:`2026-98623`, :cve_nist:`2026-98624`,
+   :cve_nist:`2026-98625`, :cve_nist:`2026-98626`, :cve_nist:`2026-98629`, :cve_nist:`2026-98631`,
+   :cve_nist:`2026-98632`, :cve_nist:`2026-98636`, :cve_nist:`2026-98640`, :cve_nist:`2026-98643`,
+   :cve_nist:`2026-98644`, :cve_nist:`2026-98646`, :cve_nist:`2026-98647`, :cve_nist:`2026-98655`,
+   :cve_nist:`2026-98656`, :cve_nist:`2026-98657`, :cve_nist:`2026-98660`, :cve_nist:`2026-98662`,
+   :cve_nist:`2026-98663`, :cve_nist:`2026-98664`, :cve_nist:`2026-98665`, :cve_nist:`2026-98666`,
+   :cve_nist:`2026-98668`, :cve_nist:`2026-98669`, :cve_nist:`2026-98670`, :cve_nist:`2026-98671`,
+   :cve_nist:`2026-98672`, :cve_nist:`2026-98677`, :cve_nist:`2026-98679`, :cve_nist:`2026-98681`,
+   :cve_nist:`2026-98686`, :cve_nist:`2026-98687`, :cve_nist:`2026-98694`, :cve_nist:`2026-98695`,
+   :cve_nist:`2026-98696`, :cve_nist:`2026-98697`, :cve_nist:`2026-98698`, :cve_nist:`2026-98699`,
+   :cve_nist:`2026-98700`, :cve_nist:`2026-98701`, :cve_nist:`2026-98703`, :cve_nist:`2026-98704`,
+   :cve_nist:`2026-98705`, :cve_nist:`2026-98706`, :cve_nist:`2026-98707`, :cve_nist:`2026-98708`,
+   :cve_nist:`2026-98709`, :cve_nist:`2026-98710`, :cve_nist:`2026-98711`, :cve_nist:`2026-98716`,
+   :cve_nist:`2026-98717`, :cve_nist:`2026-98721`, :cve_nist:`2026-98722`, :cve_nist:`2026-98725`,
+   :cve_nist:`2026-98726`, :cve_nist:`2026-98732`, :cve_nist:`2026-98733`, :cve_nist:`2026-98734`,
+   :cve_nist:`2026-98735`, :cve_nist:`2026-98736`, :cve_nist:`2026-98737`, :cve_nist:`2026-98738`,
+   :cve_nist:`2026-98739`, :cve_nist:`2026-98741`, :cve_nist:`2026-98742`, :cve_nist:`2026-98743`,
+   :cve_nist:`2026-98744`, :cve_nist:`2026-98745`, :cve_nist:`2026-98746`, :cve_nist:`2026-98748`,
+   :cve_nist:`2026-98749`, :cve_nist:`2026-98750`, :cve_nist:`2026-98751`, :cve_nist:`2026-98752`,
+   :cve_nist:`2026-98753`, :cve_nist:`2026-98754`, :cve_nist:`2026-98755`, :cve_nist:`2026-98756`,
+   :cve_nist:`2026-98757`, :cve_nist:`2026-98760`, :cve_nist:`2026-98761`, :cve_nist:`2026-98762`,
+   :cve_nist:`2026-98763`, :cve_nist:`2026-98764`, :cve_nist:`2026-98765`, :cve_nist:`2026-98766`,
+   :cve_nist:`2026-98767`, :cve_nist:`2026-98768`, :cve_nist:`2026-98769`, :cve_nist:`2026-98770`,
+   :cve_nist:`2026-98771`, :cve_nist:`2026-98772`, :cve_nist:`2026-98773`, :cve_nist:`2026-98775`,
+   :cve_nist:`2026-98777`, :cve_nist:`2026-98778`, :cve_nist:`2026-98779`, :cve_nist:`2026-98780`,
+   :cve_nist:`2026-98781`, :cve_nist:`2026-98782`, :cve_nist:`2026-98783`, :cve_nist:`2026-98784`,
+   :cve_nist:`2026-98785`, :cve_nist:`2026-98790`, :cve_nist:`2026-98792`, :cve_nist:`2026-98793`,
+   :cve_nist:`2026-98794`, :cve_nist:`2026-98796`, :cve_nist:`2026-98798`, :cve_nist:`2026-98805`,
+   :cve_nist:`2026-98808`, :cve_nist:`2026-98809`, :cve_nist:`2026-98811`, :cve_nist:`2026-98812`,
+   :cve_nist:`2026-98819`, :cve_nist:`2026-98822`, :cve_nist:`2026-98823`, :cve_nist:`2026-98825`,
+   :cve_nist:`2026-98830`, :cve_nist:`2026-98831`, :cve_nist:`2026-98833`, :cve_nist:`2026-98835`,
+   :cve_nist:`2026-98836`, :cve_nist:`2026-98837`, :cve_nist:`2026-98838`, :cve_nist:`2026-98840`,
+   :cve_nist:`2026-98846`, :cve_nist:`2026-98847`, :cve_nist:`2026-98848`, :cve_nist:`2026-98850`,
+   :cve_nist:`2026-98851`, :cve_nist:`2026-98852`, :cve_nist:`2026-98854`, :cve_nist:`2026-98855`,
+   :cve_nist:`2026-98856`, :cve_nist:`2026-98857`, :cve_nist:`2026-98859`, :cve_nist:`2026-98862`,
+   :cve_nist:`2026-98872`, :cve_nist:`2026-98873`, :cve_nist:`2026-98876`, :cve_nist:`2026-98877`,
+   :cve_nist:`2026-98879`, :cve_nist:`2026-98880`, :cve_nist:`2026-98881`, :cve_nist:`2026-98884`,
+   :cve_nist:`2026-98885`, :cve_nist:`2026-98886`, :cve_nist:`2026-98887`, :cve_nist:`2026-98888`,
+   :cve_nist:`2026-98889`, :cve_nist:`2026-98890`, :cve_nist:`2026-98891`, :cve_nist:`2026-98892`,
+   :cve_nist:`2026-98893`, :cve_nist:`2026-98896`, :cve_nist:`2026-98898`, :cve_nist:`2026-98899`,
+   :cve_nist:`2026-98900`, :cve_nist:`2026-98901`, :cve_nist:`2026-98902`, :cve_nist:`2026-98908`,
+   :cve_nist:`2026-98909`, :cve_nist:`2026-98910`, :cve_nist:`2026-98911`, :cve_nist:`2026-98912`,
+   :cve_nist:`2026-98913`, :cve_nist:`2026-98915`, :cve_nist:`2026-98916`, :cve_nist:`2026-98923`,
+   :cve_nist:`2026-98925`, :cve_nist:`2026-98931`, :cve_nist:`2026-98933`, :cve_nist:`2026-98934`,
+   :cve_nist:`2026-98935`, :cve_nist:`2026-98936`, :cve_nist:`2026-98940`, :cve_nist:`2026-98944`,
+   :cve_nist:`2026-98945`, :cve_nist:`2026-98948`, :cve_nist:`2026-98950`, :cve_nist:`2026-98955`,
+   :cve_nist:`2026-98956`, :cve_nist:`2026-98959`, :cve_nist:`2026-98964`, :cve_nist:`2026-98967`,
+   :cve_nist:`2026-98968`, :cve_nist:`2026-98969`, :cve_nist:`2026-98970`, :cve_nist:`2026-98971`,
+   :cve_nist:`2026-98977`, :cve_nist:`2026-98979`, :cve_nist:`2026-98981`, :cve_nist:`2026-98984`,
+   :cve_nist:`2026-98985`, :cve_nist:`2026-98990`, :cve_nist:`2026-98992`, :cve_nist:`2026-98993`,
+   :cve_nist:`2026-99002`, :cve_nist:`2026-99005`, :cve_nist:`2026-99006`, :cve_nist:`2026-99007`,
+   :cve_nist:`2026-99008`, :cve_nist:`2026-99009`, :cve_nist:`2026-99010`, :cve_nist:`2026-99012`,
+   :cve_nist:`2026-99014`, :cve_nist:`2026-99015`, :cve_nist:`2026-99019`, :cve_nist:`2026-99020`,
+   :cve_nist:`2026-99022`, :cve_nist:`2026-99024`, :cve_nist:`2026-99025`, :cve_nist:`2026-99027`,
+   :cve_nist:`2026-99031`, :cve_nist:`2026-99032`, :cve_nist:`2026-99033`, :cve_nist:`2026-99034`,
+   :cve_nist:`2026-99035`, :cve_nist:`2026-99036`, :cve_nist:`2026-99037`, :cve_nist:`2026-99038`,
+   :cve_nist:`2026-99039`, :cve_nist:`2026-99040`, :cve_nist:`2026-99041`, :cve_nist:`2026-99043`,
+   :cve_nist:`2026-99045`, :cve_nist:`2026-99049`, :cve_nist:`2026-99052`, :cve_nist:`2026-99053`,
+   :cve_nist:`2026-99054`, :cve_nist:`2026-99056`, :cve_nist:`2026-99057`, :cve_nist:`2026-99058`,
+   :cve_nist:`2026-99059`, :cve_nist:`2026-99060`, :cve_nist:`2026-99061`, :cve_nist:`2026-99063`,
+   :cve_nist:`2026-99067`, :cve_nist:`2026-99070`, :cve_nist:`2026-99071`, :cve_nist:`2026-99072`,
+   :cve_nist:`2026-99074`, :cve_nist:`2026-99077`, :cve_nist:`2026-99078`, :cve_nist:`2026-99079`,
+   :cve_nist:`2026-99080`, :cve_nist:`2026-99081`, :cve_nist:`2026-99082`, :cve_nist:`2026-99083`,
+   :cve_nist:`2026-99088`, :cve_nist:`2026-99089`, :cve_nist:`2026-99090`, :cve_nist:`2026-99091`,
+   :cve_nist:`2026-99095`, :cve_nist:`2026-99100`, :cve_nist:`2026-99106`, :cve_nist:`2026-99110`,
+   :cve_nist:`2026-99112`, :cve_nist:`2026-99113`, :cve_nist:`2026-99114`, :cve_nist:`2026-99115`,
+   :cve_nist:`2026-99117`, :cve_nist:`2026-99118`, :cve_nist:`2026-99121`, :cve_nist:`2026-99123`,
+   :cve_nist:`2026-99124`, :cve_nist:`2026-99126`, :cve_nist:`2026-99127`, :cve_nist:`2026-99128`,
+   :cve_nist:`2026-99130`, :cve_nist:`2026-99131`, :cve_nist:`2026-99132`, :cve_nist:`2026-99133`,
+   :cve_nist:`2026-99135`, :cve_nist:`2026-99136`, :cve_nist:`2026-99138`, :cve_nist:`2026-99139`,
+   :cve_nist:`2026-99140`, :cve_nist:`2026-99142`, :cve_nist:`2026-99143`, :cve_nist:`2026-99147`,
+   :cve_nist:`2026-99150`, :cve_nist:`2026-99152`, :cve_nist:`2026-99153`, :cve_nist:`2026-99154`,
+   :cve_nist:`2026-99155`, :cve_nist:`2026-99156`, :cve_nist:`2026-99157`, :cve_nist:`2026-99161`,
+   :cve_nist:`2026-99163`, :cve_nist:`2026-99165`, :cve_nist:`2026-99166`, :cve_nist:`2026-99167`,
+   :cve_nist:`2026-99169`, :cve_nist:`2026-99171`, :cve_nist:`2026-99173`, :cve_nist:`2026-99174`,
+   :cve_nist:`2026-99175`, :cve_nist:`2026-99176`, :cve_nist:`2026-99179`, :cve_nist:`2026-99180`,
+   :cve_nist:`2026-99181`, :cve_nist:`2026-99182`, :cve_nist:`2026-99187`, :cve_nist:`2026-99191`,
+   :cve_nist:`2026-99192`, :cve_nist:`2026-99201`, :cve_nist:`2026-99202`, :cve_nist:`2026-99203`,
+   :cve_nist:`2026-99204`, :cve_nist:`2026-99206`, :cve_nist:`2026-99211`, :cve_nist:`2026-99212`,
+   :cve_nist:`2026-99213`, :cve_nist:`2026-99216`, :cve_nist:`2026-99218`, :cve_nist:`2026-99219`,
+   :cve_nist:`2026-99220`, :cve_nist:`2026-99221`, :cve_nist:`2026-99222`, :cve_nist:`2026-99223`,
+   :cve_nist:`2026-99224`, :cve_nist:`2026-99225`, :cve_nist:`2026-99226`, :cve_nist:`2026-99228`,
+   :cve_nist:`2026-99229`, :cve_nist:`2026-99233`, :cve_nist:`2026-99234`, :cve_nist:`2026-99235`,
+   :cve_nist:`2026-99236`, :cve_nist:`2026-99239`, :cve_nist:`2026-99244`, :cve_nist:`2026-99245`,
+   :cve_nist:`2026-99246`, :cve_nist:`2026-99247`, :cve_nist:`2026-99249`, :cve_nist:`2026-99251`,
+   :cve_nist:`2026-99254`, :cve_nist:`2026-99255`, :cve_nist:`2026-99256`, :cve_nist:`2026-99313`,
+   :cve_nist:`2026-99999`, :cve_nist:`2026-100070`, :cve_nist:`2026-100071`,
+   :cve_nist:`2026-100072`, :cve_nist:`2026-100074`, :cve_nist:`2026-100075`,
+   :cve_nist:`2026-100076`, :cve_nist:`2026-100077`, :cve_nist:`2026-100078`,
+   :cve_nist:`2026-100079`, :cve_nist:`2026-100080`,
+   :cve_nist:`2026-100081` and :cve_nist:`2026-100082`
+-  linux-yocto/6.6: Ignore :cve_nist:`2023-7356`, :cve_nist:`2025-39965`, :cve_nist:`2026-23295`,
+   :cve_nist:`2026-31514`, :cve_nist:`2026-31710`, :cve_nist:`2026-31775`, :cve_nist:`2026-43188`,
+   :cve_nist:`2026-43446`, :cve_nist:`2026-52960`, :cve_nist:`2026-72315`, :cve_nist:`2026-72345`,
+   :cve_nist:`2026-72493`, :cve_nist:`2026-74533`, :cve_nist:`2026-74534`, :cve_nist:`2026-80543`,
+   :cve_nist:`2026-80544`, :cve_nist:`2026-80545`, :cve_nist:`2026-80546`, :cve_nist:`2026-80685`,
+   :cve_nist:`2026-80734`, :cve_nist:`2026-80927`, :cve_nist:`2026-80929`, :cve_nist:`2026-80934`,
+   :cve_nist:`2026-80936`, :cve_nist:`2026-80939`, :cve_nist:`2026-80940`, :cve_nist:`2026-80942`,
+   :cve_nist:`2026-80943`, :cve_nist:`2026-80945`, :cve_nist:`2026-80946`, :cve_nist:`2026-80950`,
+   :cve_nist:`2026-80953`, :cve_nist:`2026-80954`, :cve_nist:`2026-80955`, :cve_nist:`2026-80956`,
+   :cve_nist:`2026-80957`, :cve_nist:`2026-80958`, :cve_nist:`2026-80959`, :cve_nist:`2026-80960`,
+   :cve_nist:`2026-80961`, :cve_nist:`2026-80962`, :cve_nist:`2026-80970`, :cve_nist:`2026-80975`,
+   :cve_nist:`2026-80981`, :cve_nist:`2026-80985`, :cve_nist:`2026-80986`, :cve_nist:`2026-80993`,
+   :cve_nist:`2026-80995`, :cve_nist:`2026-80997`, :cve_nist:`2026-80998`, :cve_nist:`2026-81004`,
+   :cve_nist:`2026-81006`, :cve_nist:`2026-81015`, :cve_nist:`2026-81018`, :cve_nist:`2026-89436`,
+   :cve_nist:`2026-89445`, :cve_nist:`2026-89446`, :cve_nist:`2026-89447`, :cve_nist:`2026-89449`,
+   :cve_nist:`2026-89450`, :cve_nist:`2026-89453`, :cve_nist:`2026-89454`, :cve_nist:`2026-89455`,
+   :cve_nist:`2026-89459`, :cve_nist:`2026-89486`, :cve_nist:`2026-89499`, :cve_nist:`2026-89500`,
+   :cve_nist:`2026-89501`, :cve_nist:`2026-89502`, :cve_nist:`2026-89503`, :cve_nist:`2026-89505`,
+   :cve_nist:`2026-89506`, :cve_nist:`2026-89507`, :cve_nist:`2026-89509`, :cve_nist:`2026-89513`,
+   :cve_nist:`2026-89514`, :cve_nist:`2026-89516`, :cve_nist:`2026-89517`, :cve_nist:`2026-89518`,
+   :cve_nist:`2026-89519`, :cve_nist:`2026-89521`, :cve_nist:`2026-89522`, :cve_nist:`2026-89523`,
+   :cve_nist:`2026-89529`, :cve_nist:`2026-89535`, :cve_nist:`2026-89546`, :cve_nist:`2026-89556`,
+   :cve_nist:`2026-89558`, :cve_nist:`2026-89568`, :cve_nist:`2026-89570`, :cve_nist:`2026-89571`,
+   :cve_nist:`2026-89577`, :cve_nist:`2026-89578`, :cve_nist:`2026-89581`, :cve_nist:`2026-89584`,
+   :cve_nist:`2026-89588`, :cve_nist:`2026-89589`, :cve_nist:`2026-89590`, :cve_nist:`2026-89591`,
+   :cve_nist:`2026-89592`, :cve_nist:`2026-89593`, :cve_nist:`2026-89600`, :cve_nist:`2026-89602`,
+   :cve_nist:`2026-89612`, :cve_nist:`2026-89613`, :cve_nist:`2026-89614`, :cve_nist:`2026-89619`,
+   :cve_nist:`2026-89620`, :cve_nist:`2026-89629`, :cve_nist:`2026-89630`, :cve_nist:`2026-89635`,
+   :cve_nist:`2026-89639`, :cve_nist:`2026-89641`, :cve_nist:`2026-89646`, :cve_nist:`2026-89651`,
+   :cve_nist:`2026-89658`, :cve_nist:`2026-89660`, :cve_nist:`2026-89661`, :cve_nist:`2026-89664`,
+   :cve_nist:`2026-89667`, :cve_nist:`2026-89668`, :cve_nist:`2026-89670`, :cve_nist:`2026-89677`,
+   :cve_nist:`2026-89678`, :cve_nist:`2026-89679`, :cve_nist:`2026-89681`, :cve_nist:`2026-89683`,
+   :cve_nist:`2026-89687`, :cve_nist:`2026-89688`, :cve_nist:`2026-89689`, :cve_nist:`2026-89690`,
+   :cve_nist:`2026-89691`, :cve_nist:`2026-89692`, :cve_nist:`2026-89695`, :cve_nist:`2026-89698`,
+   :cve_nist:`2026-89700`, :cve_nist:`2026-89701`, :cve_nist:`2026-89703`, :cve_nist:`2026-89705`,
+   :cve_nist:`2026-89714`, :cve_nist:`2026-89715`, :cve_nist:`2026-89716`, :cve_nist:`2026-89721`,
+   :cve_nist:`2026-89727`, :cve_nist:`2026-89728`, :cve_nist:`2026-89731`, :cve_nist:`2026-89734`,
+   :cve_nist:`2026-89737`, :cve_nist:`2026-89743`, :cve_nist:`2026-89745`, :cve_nist:`2026-89747`,
+   :cve_nist:`2026-89748`, :cve_nist:`2026-89754`, :cve_nist:`2026-89758`, :cve_nist:`2026-89760`,
+   :cve_nist:`2026-89764`, :cve_nist:`2026-89766`, :cve_nist:`2026-89767`, :cve_nist:`2026-89768`,
+   :cve_nist:`2026-89769`, :cve_nist:`2026-89770`, :cve_nist:`2026-89771`, :cve_nist:`2026-89772`,
+   :cve_nist:`2026-89773`, :cve_nist:`2026-89774`, :cve_nist:`2026-89775`, :cve_nist:`2026-89790`,
+   :cve_nist:`2026-89791`, :cve_nist:`2026-89798`, :cve_nist:`2026-89804`, :cve_nist:`2026-89805`,
+   :cve_nist:`2026-89807`, :cve_nist:`2026-89809`, :cve_nist:`2026-89812`, :cve_nist:`2026-89814`,
+   :cve_nist:`2026-89815`, :cve_nist:`2026-89819`, :cve_nist:`2026-89820`, :cve_nist:`2026-89825`,
+   :cve_nist:`2026-89826`, :cve_nist:`2026-89828`, :cve_nist:`2026-89829`, :cve_nist:`2026-89830`,
+   :cve_nist:`2026-89831`, :cve_nist:`2026-89836`, :cve_nist:`2026-89841`, :cve_nist:`2026-89866`,
+   :cve_nist:`2026-89867`, :cve_nist:`2026-89868`, :cve_nist:`2026-89869`, :cve_nist:`2026-89873`,
+   :cve_nist:`2026-89875`, :cve_nist:`2026-89882`, :cve_nist:`2026-89885`, :cve_nist:`2026-89886`,
+   :cve_nist:`2026-89889`, :cve_nist:`2026-89898`, :cve_nist:`2026-89904`, :cve_nist:`2026-89905`,
+   :cve_nist:`2026-89907`, :cve_nist:`2026-89908`, :cve_nist:`2026-89909`, :cve_nist:`2026-89910`,
+   :cve_nist:`2026-89911`, :cve_nist:`2026-89914`, :cve_nist:`2026-89915`, :cve_nist:`2026-89916`,
+   :cve_nist:`2026-89917`, :cve_nist:`2026-89918`, :cve_nist:`2026-89919`, :cve_nist:`2026-89928`,
+   :cve_nist:`2026-89931`, :cve_nist:`2026-89935`, :cve_nist:`2026-89940`, :cve_nist:`2026-89941`,
+   :cve_nist:`2026-89942`, :cve_nist:`2026-89943`, :cve_nist:`2026-89950`, :cve_nist:`2026-89963`,
+   :cve_nist:`2026-89966`, :cve_nist:`2026-89967`, :cve_nist:`2026-89971`, :cve_nist:`2026-89974`,
+   :cve_nist:`2026-89976`, :cve_nist:`2026-89977`, :cve_nist:`2026-89978`, :cve_nist:`2026-89981`,
+   :cve_nist:`2026-89985`, :cve_nist:`2026-89986`, :cve_nist:`2026-89990`, :cve_nist:`2026-89991`,
+   :cve_nist:`2026-89994`, :cve_nist:`2026-90001`, :cve_nist:`2026-90004`, :cve_nist:`2026-90005`,
+   :cve_nist:`2026-90006`, :cve_nist:`2026-90008`, :cve_nist:`2026-90009`, :cve_nist:`2026-90010`,
+   :cve_nist:`2026-90012`, :cve_nist:`2026-90014`, :cve_nist:`2026-90028`, :cve_nist:`2026-90038`,
+   :cve_nist:`2026-90039`, :cve_nist:`2026-90040`, :cve_nist:`2026-90043`, :cve_nist:`2026-90046`,
+   :cve_nist:`2026-90047`, :cve_nist:`2026-90051`, :cve_nist:`2026-90059`, :cve_nist:`2026-90064`,
+   :cve_nist:`2026-90065`, :cve_nist:`2026-90069`, :cve_nist:`2026-90077`, :cve_nist:`2026-90079`,
+   :cve_nist:`2026-90080`, :cve_nist:`2026-90082`, :cve_nist:`2026-90085`, :cve_nist:`2026-90086`,
+   :cve_nist:`2026-90089`, :cve_nist:`2026-90094`, :cve_nist:`2026-90095`, :cve_nist:`2026-90096`,
+   :cve_nist:`2026-90100`, :cve_nist:`2026-90101`, :cve_nist:`2026-90113`, :cve_nist:`2026-90117`,
+   :cve_nist:`2026-90118`, :cve_nist:`2026-90120`, :cve_nist:`2026-90121`, :cve_nist:`2026-90123`,
+   :cve_nist:`2026-90127`, :cve_nist:`2026-90131`, :cve_nist:`2026-90132`, :cve_nist:`2026-90133`,
+   :cve_nist:`2026-90134`, :cve_nist:`2026-90136`, :cve_nist:`2026-90142`, :cve_nist:`2026-90144`,
+   :cve_nist:`2026-90145`, :cve_nist:`2026-90147`, :cve_nist:`2026-90159`, :cve_nist:`2026-90163`,
+   :cve_nist:`2026-90164`, :cve_nist:`2026-90171`, :cve_nist:`2026-90172`, :cve_nist:`2026-90173`,
+   :cve_nist:`2026-90177`, :cve_nist:`2026-90178`, :cve_nist:`2026-90181`, :cve_nist:`2026-90191`,
+   :cve_nist:`2026-90192`, :cve_nist:`2026-90193`, :cve_nist:`2026-90195`, :cve_nist:`2026-90197`,
+   :cve_nist:`2026-90201`, :cve_nist:`2026-90210`, :cve_nist:`2026-90211`, :cve_nist:`2026-90212`,
+   :cve_nist:`2026-90215`, :cve_nist:`2026-90217`, :cve_nist:`2026-90220`, :cve_nist:`2026-90231`,
+   :cve_nist:`2026-90233`, :cve_nist:`2026-90236`, :cve_nist:`2026-90238`, :cve_nist:`2026-90239`,
+   :cve_nist:`2026-90240`, :cve_nist:`2026-90241`, :cve_nist:`2026-90242`, :cve_nist:`2026-90243`,
+   :cve_nist:`2026-90244`, :cve_nist:`2026-90246`, :cve_nist:`2026-90252`, :cve_nist:`2026-90258`,
+   :cve_nist:`2026-90260`, :cve_nist:`2026-90266`, :cve_nist:`2026-90268`, :cve_nist:`2026-90269`,
+   :cve_nist:`2026-90270`, :cve_nist:`2026-90271`, :cve_nist:`2026-90272`, :cve_nist:`2026-90276`,
+   :cve_nist:`2026-90277`, :cve_nist:`2026-90278`, :cve_nist:`2026-90288`, :cve_nist:`2026-90299`,
+   :cve_nist:`2026-90304`, :cve_nist:`2026-90305`, :cve_nist:`2026-90306`, :cve_nist:`2026-90312`,
+   :cve_nist:`2026-90323`, :cve_nist:`2026-90331`, :cve_nist:`2026-90332`, :cve_nist:`2026-90338`,
+   :cve_nist:`2026-90339`, :cve_nist:`2026-90340`, :cve_nist:`2026-90342`, :cve_nist:`2026-90344`,
+   :cve_nist:`2026-90349`, :cve_nist:`2026-90350`, :cve_nist:`2026-90351`, :cve_nist:`2026-90355`,
+   :cve_nist:`2026-90356`, :cve_nist:`2026-90363`, :cve_nist:`2026-90369`, :cve_nist:`2026-90371`,
+   :cve_nist:`2026-90376`, :cve_nist:`2026-90377`, :cve_nist:`2026-90380`, :cve_nist:`2026-90381`,
+   :cve_nist:`2026-90384`, :cve_nist:`2026-90390`, :cve_nist:`2026-90396`, :cve_nist:`2026-90400`,
+   :cve_nist:`2026-90402`, :cve_nist:`2026-90405`, :cve_nist:`2026-90406`, :cve_nist:`2026-90409`,
+   :cve_nist:`2026-90412`, :cve_nist:`2026-90423`, :cve_nist:`2026-90424`, :cve_nist:`2026-90425`,
+   :cve_nist:`2026-90426`, :cve_nist:`2026-90427`, :cve_nist:`2026-90428`, :cve_nist:`2026-90429`,
+   :cve_nist:`2026-90430`, :cve_nist:`2026-90432`, :cve_nist:`2026-92478`, :cve_nist:`2026-92479`,
+   :cve_nist:`2026-92483`, :cve_nist:`2026-92486`, :cve_nist:`2026-92487`, :cve_nist:`2026-92492`,
+   :cve_nist:`2026-92505`, :cve_nist:`2026-92513`, :cve_nist:`2026-92515`, :cve_nist:`2026-92516`,
+   :cve_nist:`2026-92517`, :cve_nist:`2026-92518`, :cve_nist:`2026-93038`, :cve_nist:`2026-93043`,
+   :cve_nist:`2026-93044`, :cve_nist:`2026-93045`, :cve_nist:`2026-93057`, :cve_nist:`2026-93059`,
+   :cve_nist:`2026-93060`, :cve_nist:`2026-93066`, :cve_nist:`2026-93068`, :cve_nist:`2026-93069`,
+   :cve_nist:`2026-93070`, :cve_nist:`2026-93071`, :cve_nist:`2026-93074`, :cve_nist:`2026-93075`,
+   :cve_nist:`2026-93076`, :cve_nist:`2026-93077`, :cve_nist:`2026-93078`, :cve_nist:`2026-93079`,
+   :cve_nist:`2026-93080`, :cve_nist:`2026-93082`, :cve_nist:`2026-93094`, :cve_nist:`2026-93096`,
+   :cve_nist:`2026-93106`, :cve_nist:`2026-93111`, :cve_nist:`2026-93112`, :cve_nist:`2026-93113`,
+   :cve_nist:`2026-93119`, :cve_nist:`2026-93121`, :cve_nist:`2026-93124`, :cve_nist:`2026-93127`,
+   :cve_nist:`2026-93132`, :cve_nist:`2026-93133`, :cve_nist:`2026-93134`, :cve_nist:`2026-93135`,
+   :cve_nist:`2026-93139`, :cve_nist:`2026-93143`, :cve_nist:`2026-93147`, :cve_nist:`2026-93153`,
+   :cve_nist:`2026-93157`, :cve_nist:`2026-93162`, :cve_nist:`2026-93164`, :cve_nist:`2026-93166`,
+   :cve_nist:`2026-93169`, :cve_nist:`2026-93171`, :cve_nist:`2026-93173`, :cve_nist:`2026-93180`,
+   :cve_nist:`2026-93181`, :cve_nist:`2026-93187`, :cve_nist:`2026-93193`, :cve_nist:`2026-93194`,
+   :cve_nist:`2026-93195`, :cve_nist:`2026-93197`, :cve_nist:`2026-93198`, :cve_nist:`2026-93201`,
+   :cve_nist:`2026-93211`, :cve_nist:`2026-93212`, :cve_nist:`2026-93215`, :cve_nist:`2026-93217`,
+   :cve_nist:`2026-93218`, :cve_nist:`2026-93220`, :cve_nist:`2026-93224`, :cve_nist:`2026-93225`,
+   :cve_nist:`2026-93227`, :cve_nist:`2026-93229`, :cve_nist:`2026-93230`, :cve_nist:`2026-93232`,
+   :cve_nist:`2026-93233`, :cve_nist:`2026-93241`, :cve_nist:`2026-93246`, :cve_nist:`2026-93248`,
+   :cve_nist:`2026-93249`, :cve_nist:`2026-93253`, :cve_nist:`2026-93254`, :cve_nist:`2026-93255`,
+   :cve_nist:`2026-93257`, :cve_nist:`2026-93258`, :cve_nist:`2026-93263`, :cve_nist:`2026-93265`,
+   :cve_nist:`2026-93266`, :cve_nist:`2026-93267`, :cve_nist:`2026-93270`, :cve_nist:`2026-93275`,
+   :cve_nist:`2026-93276`, :cve_nist:`2026-93277`, :cve_nist:`2026-93284`, :cve_nist:`2026-93809`,
+   :cve_nist:`2026-93818`, :cve_nist:`2026-93827`, :cve_nist:`2026-97410`, :cve_nist:`2026-97414`,
+   :cve_nist:`2026-97423`, :cve_nist:`2026-97426`, :cve_nist:`2026-97431`, :cve_nist:`2026-97433`,
+   :cve_nist:`2026-97443`, :cve_nist:`2026-97447`, :cve_nist:`2026-97473`, :cve_nist:`2026-97474`,
+   :cve_nist:`2026-97498`, :cve_nist:`2026-97504`, :cve_nist:`2026-97511`, :cve_nist:`2026-97513`,
+   :cve_nist:`2026-97514`, :cve_nist:`2026-97515`, :cve_nist:`2026-97519`, :cve_nist:`2026-97520`,
+   :cve_nist:`2026-97521`, :cve_nist:`2026-97525`, :cve_nist:`2026-97526`, :cve_nist:`2026-97533`,
+   :cve_nist:`2026-97538`, :cve_nist:`2026-97543`, :cve_nist:`2026-97544`, :cve_nist:`2026-97545`,
+   :cve_nist:`2026-97546`, :cve_nist:`2026-97547`, :cve_nist:`2026-97548`, :cve_nist:`2026-97549`,
+   :cve_nist:`2026-97550`, :cve_nist:`2026-97551`, :cve_nist:`2026-97552`, :cve_nist:`2026-97553`,
+   :cve_nist:`2026-97569`, :cve_nist:`2026-97570`, :cve_nist:`2026-97571`, :cve_nist:`2026-97574`,
+   :cve_nist:`2026-97580`, :cve_nist:`2026-97583`, :cve_nist:`2026-97584`, :cve_nist:`2026-97585`,
+   :cve_nist:`2026-97586`, :cve_nist:`2026-97588`, :cve_nist:`2026-97589`, :cve_nist:`2026-97590`,
+   :cve_nist:`2026-97591`, :cve_nist:`2026-97593`, :cve_nist:`2026-97603`, :cve_nist:`2026-97606`,
+   :cve_nist:`2026-97610`, :cve_nist:`2026-97614`, :cve_nist:`2026-97617`, :cve_nist:`2026-97620`,
+   :cve_nist:`2026-97621`, :cve_nist:`2026-97902`, :cve_nist:`2026-97903`, :cve_nist:`2026-97911`,
+   :cve_nist:`2026-97912`, :cve_nist:`2026-97913`, :cve_nist:`2026-97914`, :cve_nist:`2026-97928`,
+   :cve_nist:`2026-97932`, :cve_nist:`2026-97937`, :cve_nist:`2026-97941`, :cve_nist:`2026-97942`,
+   :cve_nist:`2026-97943`, :cve_nist:`2026-97944`, :cve_nist:`2026-97946`, :cve_nist:`2026-97947`,
+   :cve_nist:`2026-97955`, :cve_nist:`2026-97956`, :cve_nist:`2026-97967`, :cve_nist:`2026-97968`,
+   :cve_nist:`2026-97971`, :cve_nist:`2026-97972`, :cve_nist:`2026-97974`, :cve_nist:`2026-97976`,
+   :cve_nist:`2026-97980`, :cve_nist:`2026-97983`, :cve_nist:`2026-97996`, :cve_nist:`2026-98000`,
+   :cve_nist:`2026-98001`, :cve_nist:`2026-98002`, :cve_nist:`2026-98004`, :cve_nist:`2026-98005`,
+   :cve_nist:`2026-98018`, :cve_nist:`2026-98028`, :cve_nist:`2026-98029`, :cve_nist:`2026-98032`,
+   :cve_nist:`2026-98035`, :cve_nist:`2026-98036`, :cve_nist:`2026-98037`, :cve_nist:`2026-98038`,
+   :cve_nist:`2026-98039`, :cve_nist:`2026-98040`, :cve_nist:`2026-98042`, :cve_nist:`2026-98044`,
+   :cve_nist:`2026-98045`, :cve_nist:`2026-98047`, :cve_nist:`2026-98048`, :cve_nist:`2026-98049`,
+   :cve_nist:`2026-98050`, :cve_nist:`2026-98053`, :cve_nist:`2026-98054`, :cve_nist:`2026-98057`,
+   :cve_nist:`2026-98059`, :cve_nist:`2026-98060`, :cve_nist:`2026-98061`, :cve_nist:`2026-98062`,
+   :cve_nist:`2026-98065`, :cve_nist:`2026-98093`, :cve_nist:`2026-98105`, :cve_nist:`2026-98106`,
+   :cve_nist:`2026-98110`, :cve_nist:`2026-98112`, :cve_nist:`2026-98117`, :cve_nist:`2026-98118`,
+   :cve_nist:`2026-98119`, :cve_nist:`2026-98120`, :cve_nist:`2026-98132`, :cve_nist:`2026-98133`,
+   :cve_nist:`2026-98135`, :cve_nist:`2026-98136`, :cve_nist:`2026-98137`, :cve_nist:`2026-98138`,
+   :cve_nist:`2026-98139`, :cve_nist:`2026-98140`, :cve_nist:`2026-98141`, :cve_nist:`2026-98143`,
+   :cve_nist:`2026-98144`, :cve_nist:`2026-98145`, :cve_nist:`2026-98146`, :cve_nist:`2026-98147`,
+   :cve_nist:`2026-98149`, :cve_nist:`2026-98150`, :cve_nist:`2026-98151`, :cve_nist:`2026-98152`,
+   :cve_nist:`2026-98153`, :cve_nist:`2026-98163`, :cve_nist:`2026-98166`, :cve_nist:`2026-98178`,
+   :cve_nist:`2026-98183`, :cve_nist:`2026-98184`, :cve_nist:`2026-98219`, :cve_nist:`2026-98220`,
+   :cve_nist:`2026-98223`, :cve_nist:`2026-98224`, :cve_nist:`2026-98225`, :cve_nist:`2026-98226`,
+   :cve_nist:`2026-98228`, :cve_nist:`2026-98230`, :cve_nist:`2026-98235`, :cve_nist:`2026-98240`,
+   :cve_nist:`2026-98242`, :cve_nist:`2026-98243`, :cve_nist:`2026-98244`, :cve_nist:`2026-98250`,
+   :cve_nist:`2026-98256`, :cve_nist:`2026-98258`, :cve_nist:`2026-98259`, :cve_nist:`2026-98267`,
+   :cve_nist:`2026-98268`, :cve_nist:`2026-98274`, :cve_nist:`2026-98277`, :cve_nist:`2026-98278`,
+   :cve_nist:`2026-98280`, :cve_nist:`2026-98281`, :cve_nist:`2026-98291`, :cve_nist:`2026-98296`,
+   :cve_nist:`2026-98297`, :cve_nist:`2026-98305`, :cve_nist:`2026-98310`, :cve_nist:`2026-98315`,
+   :cve_nist:`2026-98318`, :cve_nist:`2026-98324`, :cve_nist:`2026-98346`, :cve_nist:`2026-98350`,
+   :cve_nist:`2026-98356`, :cve_nist:`2026-98361`, :cve_nist:`2026-98371`, :cve_nist:`2026-98372`,
+   :cve_nist:`2026-98376`, :cve_nist:`2026-98385`, :cve_nist:`2026-98389`, :cve_nist:`2026-98390`,
+   :cve_nist:`2026-98391`, :cve_nist:`2026-98392`, :cve_nist:`2026-98395`, :cve_nist:`2026-98396`,
+   :cve_nist:`2026-98397`, :cve_nist:`2026-98408`, :cve_nist:`2026-98411`, :cve_nist:`2026-98412`,
+   :cve_nist:`2026-98414`, :cve_nist:`2026-98415`, :cve_nist:`2026-98418`, :cve_nist:`2026-98431`,
+   :cve_nist:`2026-98434`, :cve_nist:`2026-98436`, :cve_nist:`2026-98437`, :cve_nist:`2026-98438`,
+   :cve_nist:`2026-98440`, :cve_nist:`2026-98444`, :cve_nist:`2026-98445`, :cve_nist:`2026-98446`,
+   :cve_nist:`2026-98447`, :cve_nist:`2026-98448`, :cve_nist:`2026-98463`, :cve_nist:`2026-98467`,
+   :cve_nist:`2026-98468`, :cve_nist:`2026-98469`, :cve_nist:`2026-98470`, :cve_nist:`2026-98472`,
+   :cve_nist:`2026-98474`, :cve_nist:`2026-98475`, :cve_nist:`2026-98478`, :cve_nist:`2026-98480`,
+   :cve_nist:`2026-98487`, :cve_nist:`2026-98492`, :cve_nist:`2026-98496`, :cve_nist:`2026-98497`,
+   :cve_nist:`2026-98500`, :cve_nist:`2026-98510`, :cve_nist:`2026-98512`, :cve_nist:`2026-98513`,
+   :cve_nist:`2026-98518`, :cve_nist:`2026-98520`, :cve_nist:`2026-98522`, :cve_nist:`2026-98523`,
+   :cve_nist:`2026-98528`, :cve_nist:`2026-98530`, :cve_nist:`2026-98533`, :cve_nist:`2026-98534`,
+   :cve_nist:`2026-98540`, :cve_nist:`2026-98542`, :cve_nist:`2026-98543`, :cve_nist:`2026-98546`,
+   :cve_nist:`2026-98552`, :cve_nist:`2026-98557`, :cve_nist:`2026-98560`, :cve_nist:`2026-98562`,
+   :cve_nist:`2026-98563`, :cve_nist:`2026-98564`, :cve_nist:`2026-98566`, :cve_nist:`2026-98570`,
+   :cve_nist:`2026-98571`, :cve_nist:`2026-98574`, :cve_nist:`2026-98584`, :cve_nist:`2026-98585`,
+   :cve_nist:`2026-98587`, :cve_nist:`2026-98592`, :cve_nist:`2026-98595`, :cve_nist:`2026-98596`,
+   :cve_nist:`2026-98600`, :cve_nist:`2026-98601`, :cve_nist:`2026-98603`, :cve_nist:`2026-98604`,
+   :cve_nist:`2026-98611`, :cve_nist:`2026-98613`, :cve_nist:`2026-98615`, :cve_nist:`2026-98616`,
+   :cve_nist:`2026-98617`, :cve_nist:`2026-98618`, :cve_nist:`2026-98619`, :cve_nist:`2026-98627`,
+   :cve_nist:`2026-98630`, :cve_nist:`2026-98633`, :cve_nist:`2026-98635`, :cve_nist:`2026-98637`,
+   :cve_nist:`2026-98638`, :cve_nist:`2026-98639`, :cve_nist:`2026-98641`, :cve_nist:`2026-98645`,
+   :cve_nist:`2026-98648`, :cve_nist:`2026-98649`, :cve_nist:`2026-98650`, :cve_nist:`2026-98651`,
+   :cve_nist:`2026-98653`, :cve_nist:`2026-98658`, :cve_nist:`2026-98659`, :cve_nist:`2026-98667`,
+   :cve_nist:`2026-98673`, :cve_nist:`2026-98674`, :cve_nist:`2026-98675`, :cve_nist:`2026-98676`,
+   :cve_nist:`2026-98678`, :cve_nist:`2026-98680`, :cve_nist:`2026-98689`, :cve_nist:`2026-98690`,
+   :cve_nist:`2026-98691`, :cve_nist:`2026-98692`, :cve_nist:`2026-98693`, :cve_nist:`2026-98702`,
+   :cve_nist:`2026-98712`, :cve_nist:`2026-98713`, :cve_nist:`2026-98718`, :cve_nist:`2026-98719`,
+   :cve_nist:`2026-98723`, :cve_nist:`2026-98724`, :cve_nist:`2026-98727`, :cve_nist:`2026-98728`,
+   :cve_nist:`2026-98729`, :cve_nist:`2026-98730`, :cve_nist:`2026-98731`, :cve_nist:`2026-98759`,
+   :cve_nist:`2026-98774`, :cve_nist:`2026-98776`, :cve_nist:`2026-98787`, :cve_nist:`2026-98788`,
+   :cve_nist:`2026-98791`, :cve_nist:`2026-98804`, :cve_nist:`2026-98806`, :cve_nist:`2026-98813`,
+   :cve_nist:`2026-98817`, :cve_nist:`2026-98818`, :cve_nist:`2026-98821`, :cve_nist:`2026-98832`,
+   :cve_nist:`2026-98841`, :cve_nist:`2026-98842`, :cve_nist:`2026-98843`, :cve_nist:`2026-98844`,
+   :cve_nist:`2026-98845`, :cve_nist:`2026-98849`, :cve_nist:`2026-98858`, :cve_nist:`2026-98860`,
+   :cve_nist:`2026-98861`, :cve_nist:`2026-98864`, :cve_nist:`2026-98865`, :cve_nist:`2026-98866`,
+   :cve_nist:`2026-98867`, :cve_nist:`2026-98868`, :cve_nist:`2026-98869`, :cve_nist:`2026-98870`,
+   :cve_nist:`2026-98871`, :cve_nist:`2026-98874`, :cve_nist:`2026-98875`, :cve_nist:`2026-98878`,
+   :cve_nist:`2026-98882`, :cve_nist:`2026-98883`, :cve_nist:`2026-98894`, :cve_nist:`2026-98895`,
+   :cve_nist:`2026-98905`, :cve_nist:`2026-98907`, :cve_nist:`2026-98918`, :cve_nist:`2026-98919`,
+   :cve_nist:`2026-98920`, :cve_nist:`2026-98921`, :cve_nist:`2026-98922`, :cve_nist:`2026-98927`,
+   :cve_nist:`2026-98928`, :cve_nist:`2026-98939`, :cve_nist:`2026-98942`, :cve_nist:`2026-98949`,
+   :cve_nist:`2026-98952`, :cve_nist:`2026-98953`, :cve_nist:`2026-98958`, :cve_nist:`2026-98960`,
+   :cve_nist:`2026-98961`, :cve_nist:`2026-98962`, :cve_nist:`2026-98963`, :cve_nist:`2026-98965`,
+   :cve_nist:`2026-98973`, :cve_nist:`2026-98974`, :cve_nist:`2026-98976`, :cve_nist:`2026-98982`,
+   :cve_nist:`2026-98986`, :cve_nist:`2026-98987`, :cve_nist:`2026-98988`, :cve_nist:`2026-98991`,
+   :cve_nist:`2026-98994`, :cve_nist:`2026-98995`, :cve_nist:`2026-98997`, :cve_nist:`2026-98998`,
+   :cve_nist:`2026-98999`, :cve_nist:`2026-99000`, :cve_nist:`2026-99001`, :cve_nist:`2026-99003`,
+   :cve_nist:`2026-99004`, :cve_nist:`2026-99011`, :cve_nist:`2026-99013`, :cve_nist:`2026-99016`,
+   :cve_nist:`2026-99017`, :cve_nist:`2026-99018`, :cve_nist:`2026-99023`, :cve_nist:`2026-99028`,
+   :cve_nist:`2026-99029`, :cve_nist:`2026-99030`, :cve_nist:`2026-99042`, :cve_nist:`2026-99044`,
+   :cve_nist:`2026-99046`, :cve_nist:`2026-99047`, :cve_nist:`2026-99048`, :cve_nist:`2026-99050`,
+   :cve_nist:`2026-99051`, :cve_nist:`2026-99055`, :cve_nist:`2026-99062`, :cve_nist:`2026-99064`,
+   :cve_nist:`2026-99065`, :cve_nist:`2026-99066`, :cve_nist:`2026-99068`, :cve_nist:`2026-99069`,
+   :cve_nist:`2026-99073`, :cve_nist:`2026-99075`, :cve_nist:`2026-99084`, :cve_nist:`2026-99085`,
+   :cve_nist:`2026-99086`, :cve_nist:`2026-99092`, :cve_nist:`2026-99093`, :cve_nist:`2026-99094`,
+   :cve_nist:`2026-99096`, :cve_nist:`2026-99097`, :cve_nist:`2026-99098`, :cve_nist:`2026-99099`,
+   :cve_nist:`2026-99101`, :cve_nist:`2026-99102`, :cve_nist:`2026-99103`, :cve_nist:`2026-99104`,
+   :cve_nist:`2026-99105`, :cve_nist:`2026-99107`, :cve_nist:`2026-99108`, :cve_nist:`2026-99111`,
+   :cve_nist:`2026-99116`, :cve_nist:`2026-99119`, :cve_nist:`2026-99120`, :cve_nist:`2026-99125`,
+   :cve_nist:`2026-99129`, :cve_nist:`2026-99134`, :cve_nist:`2026-99137`, :cve_nist:`2026-99141`,
+   :cve_nist:`2026-99144`, :cve_nist:`2026-99145`, :cve_nist:`2026-99148`, :cve_nist:`2026-99149`,
+   :cve_nist:`2026-99151`, :cve_nist:`2026-99158`, :cve_nist:`2026-99159`, :cve_nist:`2026-99160`,
+   :cve_nist:`2026-99162`, :cve_nist:`2026-99164`, :cve_nist:`2026-99168`, :cve_nist:`2026-99170`,
+   :cve_nist:`2026-99177`, :cve_nist:`2026-99183`, :cve_nist:`2026-99184`, :cve_nist:`2026-99185`,
+   :cve_nist:`2026-99186`, :cve_nist:`2026-99188`, :cve_nist:`2026-99190`, :cve_nist:`2026-99193`,
+   :cve_nist:`2026-99194`, :cve_nist:`2026-99195`, :cve_nist:`2026-99196`, :cve_nist:`2026-99197`,
+   :cve_nist:`2026-99198`, :cve_nist:`2026-99199`, :cve_nist:`2026-99200`, :cve_nist:`2026-99205`,
+   :cve_nist:`2026-99207`, :cve_nist:`2026-99208`, :cve_nist:`2026-99209`, :cve_nist:`2026-99210`,
+   :cve_nist:`2026-99214`, :cve_nist:`2026-99227`, :cve_nist:`2026-99230`, :cve_nist:`2026-99231`,
+   :cve_nist:`2026-99232`, :cve_nist:`2026-99237`, :cve_nist:`2026-99238`, :cve_nist:`2026-99240`,
+   :cve_nist:`2026-99241`, :cve_nist:`2026-99242`, :cve_nist:`2026-99248`, :cve_nist:`2026-99250`,
+   :cve_nist:`2026-99253`, :cve_nist:`2026-99257`, :cve_nist:`2026-99258`, :cve_nist:`2026-99259`,
+   :cve_nist:`2026-99260`, :cve_nist:`2026-99261`, :cve_nist:`2026-99269`, :cve_nist:`2026-99276`,
+   :cve_nist:`2026-99277`, :cve_nist:`2026-99278`, :cve_nist:`2026-99279`, :cve_nist:`2026-99280`,
+   :cve_nist:`2026-99286`, :cve_nist:`2026-99289`, :cve_nist:`2026-99291`, :cve_nist:`2026-99293`,
+   :cve_nist:`2026-99301`, :cve_nist:`2026-99321`, :cve_nist:`2026-99322`, :cve_nist:`2026-99325`,
+   :cve_nist:`2026-99326`, :cve_nist:`2026-99329`, :cve_nist:`2026-99332`, :cve_nist:`2026-99335`,
+   :cve_nist:`2026-99336`, :cve_nist:`2026-99337`, :cve_nist:`2026-99338`, :cve_nist:`2026-99340`,
+   :cve_nist:`2026-99356`, :cve_nist:`2026-99359`, :cve_nist:`2026-99364`, :cve_nist:`2026-99372`,
+   :cve_nist:`2026-99373`, :cve_nist:`2026-99374`, :cve_nist:`2026-99386`, :cve_nist:`2026-99390`,
+   :cve_nist:`2026-99391`, :cve_nist:`2026-99392`, :cve_nist:`2026-99393`, :cve_nist:`2026-99394`,
+   :cve_nist:`2026-99397`, :cve_nist:`2026-99398`, :cve_nist:`2026-99401`, :cve_nist:`2026-99402`,
+   :cve_nist:`2026-99405`, :cve_nist:`2026-99406`, :cve_nist:`2026-99407`, :cve_nist:`2026-99408`,
+   :cve_nist:`2026-99409`, :cve_nist:`2026-99410`, :cve_nist:`2026-99411`, :cve_nist:`2026-99412`,
+   :cve_nist:`2026-99421`, :cve_nist:`2026-99435`, :cve_nist:`2026-99436`, :cve_nist:`2026-99437`,
+   :cve_nist:`2026-99439`, :cve_nist:`2026-99440`, :cve_nist:`2026-99442`, :cve_nist:`2026-99443`,
+   :cve_nist:`2026-99445`, :cve_nist:`2026-99447`, :cve_nist:`2026-99450`, :cve_nist:`2026-99457`,
+   :cve_nist:`2026-99458`, :cve_nist:`2026-99459`, :cve_nist:`2026-99462`, :cve_nist:`2026-99463`,
+   :cve_nist:`2026-99472`, :cve_nist:`2026-99473`, :cve_nist:`2026-99476`, :cve_nist:`2026-99477`,
+   :cve_nist:`2026-99478`, :cve_nist:`2026-99480`, :cve_nist:`2026-99481`, :cve_nist:`2026-99485`,
+   :cve_nist:`2026-99486`, :cve_nist:`2026-99487`, :cve_nist:`2026-99498`, :cve_nist:`2026-99499`,
+   :cve_nist:`2026-99500`, :cve_nist:`2026-99501`, :cve_nist:`2026-99502`, :cve_nist:`2026-99504`,
+   :cve_nist:`2026-99515`, :cve_nist:`2026-99517`, :cve_nist:`2026-99518`, :cve_nist:`2026-99519`,
+   :cve_nist:`2026-99520`, :cve_nist:`2026-99523`, :cve_nist:`2026-99524`, :cve_nist:`2026-99527`,
+   :cve_nist:`2026-99530`, :cve_nist:`2026-99533`, :cve_nist:`2026-99536`, :cve_nist:`2026-99553`,
+   :cve_nist:`2026-99559`, :cve_nist:`2026-99560`, :cve_nist:`2026-99562`, :cve_nist:`2026-99563`,
+   :cve_nist:`2026-99564`, :cve_nist:`2026-99572`, :cve_nist:`2026-99580`, :cve_nist:`2026-99581`,
+   :cve_nist:`2026-99584`, :cve_nist:`2026-99585`, :cve_nist:`2026-99592`, :cve_nist:`2026-99595`,
+   :cve_nist:`2026-99605`, :cve_nist:`2026-99612`, :cve_nist:`2026-99615`, :cve_nist:`2026-99621`,
+   :cve_nist:`2026-99622`, :cve_nist:`2026-99623`, :cve_nist:`2026-99624`, :cve_nist:`2026-99626`,
+   :cve_nist:`2026-99627`, :cve_nist:`2026-99630`, :cve_nist:`2026-99631`, :cve_nist:`2026-99636`,
+   :cve_nist:`2026-99639`, :cve_nist:`2026-99640`, :cve_nist:`2026-99641`, :cve_nist:`2026-99642`,
+   :cve_nist:`2026-99645`, :cve_nist:`2026-99647`, :cve_nist:`2026-99648`, :cve_nist:`2026-99649`,
+   :cve_nist:`2026-99652`, :cve_nist:`2026-99653`, :cve_nist:`2026-99663`, :cve_nist:`2026-99664`,
+   :cve_nist:`2026-99666`, :cve_nist:`2026-99667`, :cve_nist:`2026-99668`, :cve_nist:`2026-99681`,
+   :cve_nist:`2026-99686`, :cve_nist:`2026-99699`, :cve_nist:`2026-99700`, :cve_nist:`2026-99702`,
+   :cve_nist:`2026-99705`, :cve_nist:`2026-99706`, :cve_nist:`2026-99708`, :cve_nist:`2026-99714`,
+   :cve_nist:`2026-99715`, :cve_nist:`2026-99716`, :cve_nist:`2026-99720`, :cve_nist:`2026-99724`,
+   :cve_nist:`2026-99726`, :cve_nist:`2026-99727`, :cve_nist:`2026-99728`, :cve_nist:`2026-99733`,
+   :cve_nist:`2026-99737`, :cve_nist:`2026-99738`, :cve_nist:`2026-99739`, :cve_nist:`2026-99745`,
+   :cve_nist:`2026-99746`, :cve_nist:`2026-99747`, :cve_nist:`2026-99755`, :cve_nist:`2026-99762`,
+   :cve_nist:`2026-99766`, :cve_nist:`2026-99767`, :cve_nist:`2026-99769`, :cve_nist:`2026-99772`,
+   :cve_nist:`2026-99776`, :cve_nist:`2026-99777`, :cve_nist:`2026-99778`, :cve_nist:`2026-99779`,
+   :cve_nist:`2026-99780`, :cve_nist:`2026-99781`, :cve_nist:`2026-99782`, :cve_nist:`2026-99783`,
+   :cve_nist:`2026-99787`, :cve_nist:`2026-99789`, :cve_nist:`2026-99790`, :cve_nist:`2026-99795`,
+   :cve_nist:`2026-99800`, :cve_nist:`2026-99801`, :cve_nist:`2026-99802`,
+   :cve_nist:`2026-99803` and :cve_nist:`2026-100073`
+-  mesa: Fix :cve_nist:`2026-40393`
+-  nasm: Fix :cve_nist:`2026-6067` and :cve_nist:`2026-6068`
+-  openssh: Fix :cve_nist:`2026-73281`, :cve_nist:`2026-73282`, :cve_nist:`2026-73283` and
+   :cve_nist:`2026-123158`
+-  openssh: Ignore :cve_nist:`2026-55653`, :cve_nist:`2026-55654` and :cve_nist:`2026-55655`
+-  openssl: Fix :cve_nist:`2026-35189`, :cve_nist:`2026-35191`, :cve_nist:`2026-42772`,
+   :cve_nist:`2026-54872`, :cve_nist:`2026-54873`, :cve_nist:`2026-54875`, :cve_nist:`2026-72897`,
+   :cve_nist:`2026-75804`, :cve_nist:`2026-75805`, :cve_nist:`2026-75806`, :cve_nist:`2026-77696`,
+   :cve_nist:`2026-84782` and :cve_nist:`2026-84784`
+-  popt: Fix :cve_nist:`2026-18739`, :cve_nist:`2026-18743` and :cve_nist:`2026-18839`
+-  python3: Fix :cve_nist:`2024-3220`, :cve_nist:`2026-15310`, :cve_nist:`2026-15806`,
+   :cve_nist:`2026-17084`, :cve_nist:`2026-19445`, :cve_nist:`2026-19553`, :cve_nist:`2026-19672`,
+   :cve_nist:`2026-77214`, :cve_nist:`2026-82049`, :cve_nist:`2026-87910`, :cve_nist:`2026-102633`,
+   :cve_nist:`2026-114583` and :cve_nist:`2026-115557`
+-  python3-click: Fix :cve_nist:`2026-7246`
+-  python3-py: ignore :cve_nist:`2022-42969`
+-  python3-urllib3: Fix :cve_nist:`2026-97687` and :cve_nist:`2026-97689`
+-  ruby: Fix :cve_nist:`2026-97229`
+-  speex: Fix :cve_nist:`2026-116741`
+-  sqlite3: Fix :cve_nist:`2026-119371`, :cve_nist:`2026-119372`, :cve_nist:`2026-119373`,
+   :cve_nist:`2026-119374`, :cve_nist:`2026-119375`, :cve_nist:`2026-119376`,
+   :cve_nist:`2026-119377`, :cve_nist:`2026-119378`,
+   :cve_nist:`2026-119379` and :cve_nist:`2026-119591`
+-  systemd: Fix :cve_nist:`2026-4105`
+-  util-linux: Fix :cve_nist:`2026-53612`, :cve_nist:`2026-53613`, :cve_nist:`2026-53614`,
+   :cve_nist:`2026-53615`, :cve_nist:`2026-76642`, :cve_nist:`2026-78408` and :cve_nist:`2026-78410`
+-  vim: Fix :cve_nist:`2026-73076`
+-  vim: Ignore :cve_nist:`2026-51400` and :cve_nist:`2026-51401`
+
+
+Fixes in Yocto-5.0.22
+~~~~~~~~~~~~~~~~~~~~~
+
+-  aspell: Backport a fix to build with gcc-15/clang-19
+-  aspell: upgrade to 0.60.8.3
+-  bitbake: prserv: commit new revisions when a request succeeds
+-  build-appliance-image: Update to scarthgap head revisions
+-  ca-certificates: Disable compromised CA certificates
+-  connman: fix syslog identity with glibc
+-  contributor-guide: Adopt new AI-Assisted Contribution Policy
+-  devtool: standard: fix update-recipe/finish --initial-rev override
+-  docs-wide: convert diagrams that use Nimbus Roman to use Nimbus Sans
+-  glibc: add tests for :cve_nist:`2026-77117` and CVE-2026-80489.
+-  glibc: stable 2.39 branch updates to b7a0de2c8f
+-  gstreamer1.0: disable an intermittently failing test
+-  gstreamer: skip test_queue:test_leaky_downstream test as it's flakey
+-  kernel-dev/maint-appx.rst: fix the kernel cache repository name
+-  libaio: update :term:`SRC_URI`
+-  libpcre2: update to latest release branch hash 50b3c0d7ce
+-  libpng: patch :cve_nist:`2026-33416` regression
+-  linux-yocto/6.6: aufs: refresh to upstream aufs6.6.84
+-  linux-yocto/6.6: perf cs-etm: fix a compilation issue in cs_etm_decoder__set_tid()
+-  linux-yocto/6.6: update to v6.6.162
+-  migration-guide: add release notes for 5.0.21
+-  migration-guides/release-notes-5.0.17.rst: fix the oecore download URL
+-  oeqa/selftest/devtool: cover update-recipe --initial-rev
+-  oeqa/selftest/recipetool: Update create_go test.
+-  openssl: upgrade to 3.5.9
+-  poky.conf: Bump version for 5.0.22 release
+-  populate_sdk_ext: Fix locale error handling in SDK
+-  pseudo: Upgrade to 1.9.12+git
+-  python3-certifi: correct license to MPL-2.0
+-  python3-certifi: upgrade to 2026.10.19
+-  python3-py: correct :term:`CVE_PRODUCT` mapping
+-  python3-pyelftools: add python3-logging to :term:`RDEPENDS`
+-  python3: upgrade to 3.12.16
+-  qemu: restore 64-bit file lock handling for 32-bit guests
+-  README.hardware.md: Add scarthgap subject-prefix to git-send-email suggestion
+-  ref-manual/release-process.rst: add textual legend
+-  ref-manual/svg/releases.svg: update diagram
+-  ref-manual: drop "partition" as a wic kickstart command
+-  ruby: Upgrade to 3.3.14
+-  rust-llvm: build and install the LLVM shared library
+-  rust-llvm: Disable libedit
+-  rust: enable dynamic LLVM linking by default
+-  scripts/install-buildtools: Update to 5.0.21
+-  shadow-native: Disable syslog usage
+-  standards.md: recommend Nimbus Sans instead of Nimbus Roman
+-  standards.md: update our admonitions encouraged usage
+-  systemd: replace a bunch of assert() with friendlier checks
+-  systemd: try AT_EMPTY_PATH for access_fd() first
+-  theme_overrides.css: rework admonition colors
+-  tzdata/tzcode-native: upgrade to 2026f
+-  util-linux: patch :cve_nist:`2024-28085` regression
+-  yocto-bsps: update to v6.6.162
+
+Known Issues in Yocto-5.0.22
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+- N/A
+
+Contributors to Yocto-5.0.22
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Thanks to the following people who contributed to this release:
+
+-  Adarsh Jagadish Kamini
+-  Alexander Kanavin
+-  Alexander Yurkov
+-  Anders Heimer
+-  Ankur Tyagi
+-  Antonin Godard
+-  Arpit Patel
+-  Babanpreet Singh
+-  Benhur Tessele
+-  Bruce Ashfield
+-  Colin Pinnell McAllister
+-  Darsh Kelaiya
+-  Deepak Rathore
+-  Devansh Patel
+-  Erik Lindsten
+-  Fabien Thomas
+-  Gaël PORTAY
+-  Hetvi Thakar
+-  Jaipaul Cheernam
+-  Jakub Szczudlo (Nokia)
+-  João Marcos Costa (Schneider Electric)
+-  Khem Raj
+-  Kris Gavvala
+-  Lee Chee Yang
+-  Leon Anavi
+-  Paul Barker
+-  Peter Marko
+-  Prasanth R
+-  Richard Purdie
+-  Rohini Sangam
+-  Ross Burton
+-  Sunil Dora
+-  Suresh H A
+-  Theo GAIGE
+-  Tim Orling
+-  Trevor Woerner
+-  Vijay Anusuri
+-  Wadim Mueller
+-  Wang Mingyu
+-  Yoann Congal
+-  Yogita Urade
+
+Repositories / Downloads for Yocto-5.0.22
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+yocto-docs
+
+-  Repository Location: :yocto_git:`/yocto-docs`
+-  Branch: :yocto_git:`scarthgap </yocto-docs/log/?h=scarthgap>`
+-  Tag:  :yocto_git:`yocto-5.0.22 </yocto-docs/log/?h=yocto-5.0.22>`
+-  Git Revision: :yocto_git:`fbefb1b1018cec911ebd026c5e3c16134e4e5335
+   </yocto-docs/commit/?id=fbefb1b1018cec911ebd026c5e3c16134e4e5335>`
+-  Release Artefact: yocto-docs-fbefb1b1018cec911ebd026c5e3c16134e4e5335
+-  sha: 5f12e634d94437879a5c7fccb66d09ddced6d97c21af6f03da9e835a2f4eea07
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/yocto-docs-fbefb1b1018cec911ebd026c5e3c16134e4e5335.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/yocto-docs-fbefb1b1018cec911ebd026c5e3c16134e4e5335.tar.bz2
+
+poky
+
+-  Repository Location: :yocto_git:`/poky`
+-  Branch: :yocto_git:`scarthgap </poky/log/?h=scarthgap>`
+-  Tag:  :yocto_git:`yocto-5.0.22 </poky/log/?h=yocto-5.0.22>`
+-  Git Revision: :yocto_git:`0096c7084e2bcfb9f136e827a7fe94920744ac6a
+   </poky/commit/?id=0096c7084e2bcfb9f136e827a7fe94920744ac6a>`
+-  Release Artefact: poky-0096c7084e2bcfb9f136e827a7fe94920744ac6a
+-  sha: 1cf3ffb5ab7b66bc19c13c0cdf46c1abc78db39cec46fec0914b3a27666ca266
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/poky-0096c7084e2bcfb9f136e827a7fe94920744ac6a.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/poky-0096c7084e2bcfb9f136e827a7fe94920744ac6a.tar.bz2
+
+openembedded-core
+
+-  Repository Location: :oe_git:`/openembedded-core`
+-  Branch: :oe_git:`scarthgap </openembedded-core/log/?h=scarthgap>`
+-  Tag:  :oe_git:`yocto-5.0.22 </openembedded-core/log/?h=yocto-5.0.22>`
+-  Git Revision: :oe_git:`f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
+   </openembedded-core/commit/?id=f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305>`
+-  Release Artefact: oecore-f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
+-  sha: 8e259c20109bd50294cac74b8b23a3ab9b6db013b79e68f503498bceaa0750a3
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/oecore-f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/oecore-f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305.tar.bz2
+
+meta-yocto
+
+-  Repository Location: :yocto_git:`/meta-yocto`
+-  Branch: :yocto_git:`scarthgap </meta-yocto/log/?h=scarthgap>`
+-  Tag:  :yocto_git:`yocto-5.0.22 </meta-yocto/log/?h=yocto-5.0.22>`
+-  Git Revision: :yocto_git:`89753e62f7c954e8887c16c003ac916e7d34087b
+   </meta-yocto/commit/?id=89753e62f7c954e8887c16c003ac916e7d34087b>`
+-  Release Artefact: meta-yocto-89753e62f7c954e8887c16c003ac916e7d34087b
+-  sha: e2c23829e8c77818a11e81c035e83ae8189d82afeb2568eef76593b0c12c5b55
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/meta-yocto-89753e62f7c954e8887c16c003ac916e7d34087b.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/meta-yocto-89753e62f7c954e8887c16c003ac916e7d34087b.tar.bz2
+
+meta-mingw
+
+-  Repository Location: :yocto_git:`/meta-mingw`
+-  Branch: :yocto_git:`scarthgap </meta-mingw/log/?h=scarthgap>`
+-  Tag:  :yocto_git:`yocto-5.0.22 </meta-mingw/log/?h=yocto-5.0.22>`
+-  Git Revision: :yocto_git:`a2065f321a3dbca1e69f070502917c76653d9105
+   </meta-mingw/commit/?id=a2065f321a3dbca1e69f070502917c76653d9105>`
+-  Release Artefact: meta-mingw-a2065f321a3dbca1e69f070502917c76653d9105
+-  sha: 02042144a265ca5a25a8345688bb626636639a96f33d2b7b8c581edcf2d8df4e
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/meta-mingw-a2065f321a3dbca1e69f070502917c76653d9105.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/meta-mingw-a2065f321a3dbca1e69f070502917c76653d9105.tar.bz2
+
+bitbake
+
+-  Repository Location: :oe_git:`/bitbake`
+-  Branch: :oe_git:`2.8 </bitbake/log/?h=2.8>`
+-  Tag:  :oe_git:`yocto-5.0.22 </bitbake/log/?h=yocto-5.0.22>`
+-  Git Revision: :oe_git:`6b443060ee96a62efb94723c97f22b51c9b20507
+   </bitbake/commit/?id=6b443060ee96a62efb94723c97f22b51c9b20507>`
+-  Release Artefact: bitbake-6b443060ee96a62efb94723c97f22b51c9b20507
+-  sha: e35f7408f806c151b4be0e768a4d7e5fb4f2b5e7fbe5048c599a358265e56c76
+-  Download Locations:
+
+   https://downloads.yoctoproject.org/releases/yocto/yocto-5.0.22/bitbake-6b443060ee96a62efb94723c97f22b51c9b20507.tar.bz2
+
+   https://mirrors.edge.kernel.org/yocto/yocto/yocto-5.0.22/bitbake-6b443060ee96a62efb94723c97f22b51c9b20507.tar.bz2
+
-- 
2.53.0

