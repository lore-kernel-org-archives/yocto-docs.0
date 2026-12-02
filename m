Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37916.1796223377061276187
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=VHXR7TMi;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 620F71A18E1
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 302B06075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DED4211EA1BD0;
	Wed, 02 Dec 2026 15:56:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223374; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=2ETL6QCj1WEwomEeCbHi9dENNpzJdBOerML/dhSt5Ss=;
	b=VHXR7TMi6bje97p6d8XJzXpT2/Xlkd7CapzXKlS2ry/imE9H4PdXAvtAuYZFRwMAnirn0l
	wDe93JwIfvl/kf7mGi8c2eNXeTS/r/3UkOFXboy1OFC3N5SiKl4gMsTcdzGZey1+aN1okG
	bLyaiPhaOd3PeaqDK1KUtzcstukg57H2fipLU5vMuyi38sr67eFGFPHx5jNPD3dk3u1PEW
	C4ncZvan8MQmRhrgUs9snW1Gp5O+zVBOsz9sB+7umIdY5PRPabxtleFxqJHMg5SwMS+UZC
	qKKgYVWMPd3k0nhYhW0xqnaY5EzroNOU9QS/zvKJj+1RDg9Rud3tqE3jDTMO/Q==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:50 +0100
Subject: [PATCH 15/18] dev-manual/licenses.rst: refresh obsolete
 bblayers.conf.sample example
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-15-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=967;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=2EoCObSwgVBMVNLskikUr8e3FVmncbRB2xjgAuEGpvA=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFvx/vNHoCqtJr6t5v/exL9jMYsDWg2RoAYq
 ZPIgx0UwhWJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbwAKCRDRgEFAKaOo
 NqgAEACKF0CAqZh5ECLFNYvHQ/WWzh8KUI/6NxhL8cRHMTi/SgjeKJ2oj9ZCx+waNP+t3zLYAps
 JVZY8Jjc3grYDYY1rcUrfiqEwwodtq5LReldyMFVkifsgNa4bcC/Nu4VkGCoXgaG1P96eoCdcMG
 sgKkQkrQA8idG2yNKdHCeMeWabtaosI9CJJv1GSiptPzX5sb//pybGNdBI4a0BnvSNITv16U3aw
 jQIpEmndtPBkgcMpw1isrKvQtwUv9xkHfsYtrlO8pEyKBglwBFnClGK1tV3KNcPPIp/3TTd6yXl
 /aynI42lc1ZsSExJ6i6Poq7n+Ow9n2l/Ep9W0m4Kv2woIRBWSYquNZOPiZWvQ9z96vAY2T5zIs1
 L6pF0ZonVNN2SWWGYDvD7tGd2juz1YMHEsKhO9fZTDYKe+AD7TIii2po1ZXuj+8j1Ktujqzu+ei
 jWzgoyWodq4kYBHwkY0mrgtAvR5K/diA6mhMCBSmuOiPSm8ACVRzJgpybgLSJQ6hnEc1FoAPT9R
 tpqdc2nPqDSyhou0GMt/BQIdsHODQxV3Yuqfhsv3EcKEQKmMV/nNvovJXimk3ddA6YevWWxDcRJ
 ZYkPR2C4VF6IVgOp2HflDh6e9AZTSmK7F0j7fCSeoPUnDWx85D8Xn87zrSkzc4rfkuljFWgL3xj
 hYFSH6Bx44w9Njg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10902

This file is now simpler and only needs to contain the BBLAYERS variable.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/dev-manual/licenses.rst | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/documentation/dev-manual/licenses.rst b/documentation/dev-manual/licenses.rst
index 46a5a69dd..e316293b4 100644
--- a/documentation/dev-manual/licenses.rst
+++ b/documentation/dev-manual/licenses.rst
@@ -474,13 +474,6 @@ the end user utilizes the released build system to build an image, the
 development organization's layers are included in the :ref:`structure-build-conf-bblayers.conf` file
 automatically::
 
-   # POKY_BBLAYERS_CONF_VERSION is increased each time build/conf/bblayers.conf
-   # changes incompatibly
-   POKY_BBLAYERS_CONF_VERSION = "2"
-
-   BBPATH = "${TOPDIR}"
-   BBFILES ?= ""
-
    BBLAYERS ?= " \
      ##OEROOT##/meta \
      ##OEROOT##/../meta-yocto/meta-poky \

-- 
2.56.0

