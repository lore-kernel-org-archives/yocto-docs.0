Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37910.1796223370630599466
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=F7KsXvlY;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 018BF1A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CBAEA6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2935511EA1BE3;
	Wed, 02 Dec 2026 15:56:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223364; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=bkvbnmM6teOfTGi3rP/PTLuAZYL2D9G+yA8snYBds7c=;
	b=F7KsXvlYXV4tFRSs7fNEyZYDzGZ0gNljqMjlDPJQXmbbvogECtEgnbj6UUmD8RxXpo0zUY
	aM8Dp81BPVvYw7WAuqlZ2B5sWSWrVDF6hfFgPGcxQXx1HpuZU7+6lUMV3nasEc0Hsc+uqs
	Pr1yPMoCDyClwSJGCtSu7KzzD/OkcIwHfiEQDXuqY6uEX3pjg+K/rmmoIgGPGuQEJqroBn
	vzy0PFbc4wDGohw0lY/lCc2RtutBVNUaqZcwKRFQ9qo6IcmhlVIVbKrhcKGnIMR4rAZExE
	4/JeLoR8DelUr16Xxj3Y3uJHPZzW+mAELUobXDydLkXOww+nohEEEdeOBb5JLA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:43 +0100
Subject: [PATCH 08/18] migration-guides/migration-6.2.rst: add a section on
 the new core layer names
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-8-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2902;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=BGjms9f6sejYmdyehHtjiecDm1BO73tRadziIq3WHxI=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFtuztxJay+6Q8MiEixtevlUvWDBb54QTEF4
 HiA6zK/9ieJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbQAKCRDRgEFAKaOo
 NhTnD/0b58s/Q7cSQaxY54UCNaaNmIIwgk87gVO1tKc4B8McBcQyV82l/PaoKqkQGJmH3V+giX8
 XwfmCU8unGXnLkRpXhiWitErWdRIrirJVZpwJ971BqsE8T9WwLxFwh8prdRVWu1nGK5gpySD8xY
 Y2fHRKQEjT09i3Xpv8ho9D1YDfhmBRfzybXAKPWfEd4Kp7Evd9ZDBu6LFsElCuV8a4h1qR/Mlmk
 grr2OaySfx7WRXM6B+sjjH+sov94urkBY4Ktm8zuaSh6Q5AUFLzJgcPoRWQLRVJYsiA0FUFjKR+
 mcLGXU3SbsIoogoZJdW3hzMvNMYKJZ0ub06z7SAonUOsPi/pZ8+noqVgUpUjvoQbiKY8RYSHZ4g
 zQCs1jJXzm355v3GkWStWaL6Y9qD/c9EeeZpLhKTKMxgb6wDU4ZwxaQ+99X++ypLNNjcaS+vq92
 oPhnXNRomo3VXRRCUrQ1Y9grok5QVlHHlkCRlYxQmNlujPEDy+9Ox6j2dDNpEiwwgGkQdLc50pf
 7TpgG08nxzE1fJVXAs0fccWtQhs1Y+jS48K7sQHtXnkiH0Wk/FHl3L6anwcnzGtNpY+CbKc9vO8
 IM6cfrM3+rU3peHJmj40b8Mldd4tQv+ivLdwYjYp4UCbKcY1/UneQOZtWIWLmvx1SHcqblScGWz
 VoodZx8AXGcLmpQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:12 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10895

Core layer have had their layer names changed. Document it in a
migration guide section in a table.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/migration-guides/migration-6.2.rst | 58 ++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/documentation/migration-guides/migration-6.2.rst b/documentation/migration-guides/migration-6.2.rst
index 638f62c23..d697b77c5 100644
--- a/documentation/migration-guides/migration-6.2.rst
+++ b/documentation/migration-guides/migration-6.2.rst
@@ -122,6 +122,64 @@ to do to update your configuration file accordingly.
 
    Otherwise, a recipe can set the :term:`DEFAULT_PREFERENCE` variable.
 
+   See :ref:`bitbake-user-manual/bitbake-user-manual-execution:Parsing Order And
+   Priorities` for more information on how the new priorities work.
+
+New layer names
+---------------
+
+The following layers have had their layer name (:term:`LAYERNAME`) changed:
+
+.. list-table::
+   :widths: 30 35 35
+   :header-rows: 1
+
+   * - Layer
+     - Previous name
+     - New name
+   * - :oe_git:`openembedded-core </openembedded-core>`
+     - ``core``
+     - ``oe-core``
+   * - :yocto_git:`meta-poky </meta-yocto/tree/meta-poky>`
+     - ``yocto``
+     - ``meta-yocto-poky``
+   * - :yocto_git:`meta-yocto-bsp </meta-yocto/tree/meta-yocto-bsp>`
+     - ``yoctobsp``
+     - ``meta-yocto-bsp``
+   * - :oe_git:`meta-oe </meta-openembedded/tree/meta-oe>`
+     - ``openembedded-layer``
+     - ``meta-oe``
+   * - :oe_git:`meta-filesystems </meta-openembedded/tree/meta-filesystems>`
+     - ``filesystems-layer``
+     - ``meta-oe-filesystems``
+   * - :oe_git:`meta-gnome </meta-openembedded/tree/meta-gnome>`
+     - ``gnome-layer``
+     - ``meta-oe-gnome``
+   * - :oe_git:`meta-initramfs </meta-openembedded/tree/meta-initramfs>`
+     - ``meta-initramfs``
+     - ``meta-oe-initramfs``
+   * - :oe_git:`meta-multimedia </meta-openembedded/tree/meta-multimedia>`
+     - ``multimedia-layer``
+     - ``meta-oe-multimedia``
+   * - :oe_git:`meta-networking </meta-openembedded/tree/meta-networking>`
+     - ``networking-layer``
+     - ``meta-oe-networking``
+   * - :oe_git:`meta-perl </meta-openembedded/tree/meta-perl>`
+     - ``perl-layer``
+     - ``meta-oe-perl``
+   * - :oe_git:`meta-python </meta-openembedded/tree/meta-python>`
+     - ``meta-python``
+     - ``meta-oe-python``
+   * - :oe_git:`meta-webserver </meta-openembedded/tree/meta-webserver>`
+     - ``webserver``
+     - ``meta-oe-webserver``
+   * - :oe_git:`meta-xfce </meta-openembedded/tree/meta-xfce>`
+     - ``xfce-layer``
+     - ``meta-oe-xfce``
+
+These layers are usually used in :term:`LAYERDEPENDS` definitions or when
+selecting :term:`configuration fragments <Configuration Fragment>`.
+
 Removed recipes
 ---------------
 

-- 
2.56.0

