Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37503.1796223371585402145
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=yqNx7d/h;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 3F6A51A18E1
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 144366075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B396011EA1BD0;
	Wed, 02 Dec 2026 15:56:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223369; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FuSYZPOpSaqc0LUfK7BYL/oSi/hb4LN1W9/1FBBRVUs=;
	b=yqNx7d/hdFDNIe74Q9WlH+VZ9GaoMuvW3L/QTbnJpr7fDEJbMXQaWcF9BUWpTIafAvLMPy
	r+4kDhy1uoEIAQevelJ1QQpkotQ0gGkCw+GZ6LxEitJOPTIt9Op0LOc2xMv/H9Vw4rmQjC
	tZN4lMzfoBlzTZCTts/bWkyrZKTwovJVHFphqrpmKZEHjRmUDMxNvtyOYYAcA1PLXjZaQ0
	+FN+20X4VYPF3lWTVnTdbvS+2a7mjk09bA0U+e54N0wyBurfVsyn8I6h+oSw1/fX9YfkA9
	dBq12gklqorwX7FrsVuyeX0BJwrCI4hSdbFGyC/PBcR8qwXS7ZuvYtNjb9lQyA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:44 +0100
Subject: [PATCH 09/18] dev-manual/layers.rst: remove a leftover poky repo
 reference
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-9-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1118;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=OhYBjKBZtkdJl0mlZTXjgdxMVX3lt5ViHWY2sBh1X+4=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFuXVvrBvDHaqxeerl+zDXehmbDFpUxaOGdk
 vRuuXY6JiCJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbgAKCRDRgEFAKaOo
 NmdZD/9uJ2dJOP5547A6O9LWp4c229r1/Xft1MNjRGNvqWdsDl2mZnN6ewT+2lJByYPjsq/f1ji
 3y0iQGhHNKVUuKvJzM0tU+0jZnSSQJmpeWRy09+fEGekG06ppxf/wfCRprHkZpwednNkMFqVmw5
 qQpz0bodPHH+MGAVzrg/d7nVS5cG7HRPbrSZZnX+OJ0vLi8yCptA9hTfyDIrrKs2wu7Y8e5zTo0
 DZLapSHU5F+GyynUgZFGPUMSg4XaIDjINLhoQFz1uXGZCWQ98XVwLT7p3PRGzMae4E1E0eG16bf
 kRxf/BtzlI4Ce8iXiUTTKr1pK6Mqb+BB8jz+ItUXty1vt0xDcm19yPKDLrM14zBbdDJZL45Nbm0
 EhzUn4O+1TjThGB29slFoupTfYyHIhl/6iRUQPwEVx8B+CkJOkc+sKwknKW+vz+ac2Wv8nfGEHn
 gCrToFaz2EH4pgTLEXdxb1ZK69YXtysqAj1SGVi5U+GdrmjBALric1JR6P06BQEquJaADrqJ4Ir
 cQe/3696oOsXTZxid+g+ebJ7f/TNsem5bl9ZuKARhp+I8gxQOx1D43nQ+wDe3f6ivx8c+Z7Sjyn
 +RmzvmWYLLtE7BVRgyjR8mgMWheB7gER47X//AET4ZSaC5m6BJRoRbT9wXCO95hdEXT5r7H84tG
 wrIlj4b8skWvrVg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10896

Poky, as in the repository, was removed. Remove this leftover
reference.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/dev-manual/layers.rst | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/documentation/dev-manual/layers.rst b/documentation/dev-manual/layers.rst
index babf2f023..cfe476624 100644
--- a/documentation/dev-manual/layers.rst
+++ b/documentation/dev-manual/layers.rst
@@ -504,9 +504,7 @@ Before the OpenEmbedded build system can use your new layer, you need to
 enable it. To enable your layer, simply add your layer's path to the
 :term:`BBLAYERS` variable in your :ref:`structure-build-conf-bblayers.conf` file, which is
 found in the :term:`Build Directory`. The following example shows how to
-enable your new ``meta-mylayer`` layer (note how your new layer exists
-outside of the official ``poky`` repository which you would have checked
-out earlier)::
+enable your new ``meta-mylayer`` layer::
 
    # POKY_BBLAYERS_CONF_VERSION is increased each time build/conf/bblayers.conf
    # changes incompatibly

-- 
2.56.0

