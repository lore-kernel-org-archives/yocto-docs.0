Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.37513.1796223381683065873
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=YRNTBVvF;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 059BB1A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D086D6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E9F7711EA1BCF;
	Wed, 02 Dec 2026 15:56:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223375; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9yciLqV1BNIx5CJT7Xlwp0JXb2BX0o+6psg0Zx5EuR4=;
	b=YRNTBVvFKxH8//+RP5198O6HZhE2+/dcGEH9ZFaocBZM/vLSmBmc1SXv3XER13x84t8UXc
	H9z/OVD2hbq8m5F15ztMY/siSYbNOsg5mpdns+yXr365+iP839113xWc8GUaVK31CFeOE/
	7SaNrvONwenY5+9vfNA+AotDiVGh2NJJ8JtfFcDRZ6iGykB17KwhJA17f5llpiC4+6MpLQ
	XUxCUHNyHSwVmnCGmOv8aa5me8gfyevLzLfIoPASoqKtubNCd2OGeX1zSW+oH/ri5tmZu7
	mq7ONsRL0H1Vj2Eo1TJ3qQqtrXstXwVKyij036v79DrH2ArWhKq/7sFC47MotA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:51 +0100
Subject: [PATCH 16/18] dev-manual/new-recipe.rst: remove obsolete BBFILES
 statement
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-16-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1792;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=jUxDbVR8n3jN2TWCkTBDhV5LG5buqXdD0/l246HYoe4=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFvkKaQI5G/XQOi6o338tL7Qe3kR7vC7lWKI
 gLzTuS7souJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbwAKCRDRgEFAKaOo
 NpyvD/9cyrkRbywLWuIgfpynhIzUziWYWbk8aDI5QmkX6rY/qPD7Th331CgXL/gFgzXpi+mCU+6
 aHdtpf/LN8aNMR9e+59PfH+1VcUBMPgiVXw5aRevroYTPO2MbOrh7GbKDSX82AhtPFX6Qq8Qj38
 pXkgKmhYT6RJ8x/eYedQfMZ7DhljtMpTO89Dcb11/XSl0E9Qa0DJy+pFffxInwb7RcXpmtinfVJ
 L4cRRmTiyE43dI4TXy1jnsXdoLATfF+Pr0uN3CpfeJFPD0+yC6rFsp8Js4TzqfXiiNNjJxn1l9W
 YUTbJvW4JjiufE7qyfX1gmc4ieY+IibUxYYMbZsBVqOqKa8IZf1ITwEOZOtl9QDaLk3WdohJiPX
 J3Rmhe84Bby0QZXz2MNkDweyPC93b8jdR+tFpEC8LJBcW6BxVexSVy9Tt46SZfK/V58vzVscmyw
 BH5tEWvejfHNGf5xUHhxFqECjniAnhwjNsw6uvYp17F8xlywWjQes+xO1z8uezKxA4ZwlO3EN7J
 i7J4fTHxPvM8fFIui4HNMIXlTr2/ypi+ZF8LswJ8q2PMURyfzH+S7hmdWTagnAFEHQrGE/zIvXL
 SCP4Pke/6akgBz2pJijsdwX3AmBtyB1IaZjrkYYOSjKo//55qtPtQiNxVg7vTwUWeTtE9sX2/Sz
 n4wES/VbGO/HmBg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10903

Remove an obsolete BBFILES statement (after the layer configuration
format changes) and link to where location is determined in the
bitbake user manual.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/dev-manual/new-recipe.rst | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/documentation/dev-manual/new-recipe.rst b/documentation/dev-manual/new-recipe.rst
index a270d82b5..264509587 100644
--- a/documentation/dev-manual/new-recipe.rst
+++ b/documentation/dev-manual/new-recipe.rst
@@ -166,20 +166,13 @@ name it appropriately. Locating it correctly ensures that the
 OpenEmbedded build system can find it when you use BitBake to process
 the recipe.
 
--  *Storing Your Recipe:* The OpenEmbedded build system locates your
-   recipe through the layer's ``conf/layer.conf`` file and the
-   :term:`BBFILES` variable. This
-   variable sets up a path from which the build system can locate
-   recipes. Here is the typical use::
-
-      BBFILES += "${LAYERDIR}/recipes-*/*/*.bb \
-                  ${LAYERDIR}/recipes-*/*/*.bbappend"
-
-   Consequently, you need to be sure you locate your new recipe inside
-   your layer such that it can be found.
+-  *Storing Your Recipe:* :term:`BitBake` locates your
+   recipe through the layer's :ref:`structure-conf-layer.conf` file and the
+   :term:`BBFILES` variable.
 
    You can find more information on how layers are structured in the
-   ":ref:`dev-manual/layers:understanding and creating layers`" section.
+   ":ref:`bitbake-user-manual/bitbake-user-manual-execution:Locating and Parsing
+   Recipes`" section.
 
 -  *Naming Your Recipe:* When you name your recipe, you need to follow
    this naming convention::

-- 
2.56.0

