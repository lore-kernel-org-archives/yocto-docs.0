Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37915.1796223375732203497
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=sU+N3Vi5;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5F2EB1A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2D48B6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EF7C311EA1BDF;
	Wed, 02 Dec 2026 15:56:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223373; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=gaNVRg98IDV8kBN9ZhnGtZkBCbrlzNZfBSVdp/xeGCg=;
	b=sU+N3Vi5jyD0HMci/w2R6NUqHS932/ZTnJAw2IYwWX1gz/E0X4GsIhxlurAP1vIlgl9xe5
	Bmmjn/YYLy+n7E0soB3zW/gmW4eHF8FZaV3BhrMD0C1sNnvNPyimi5ZRmDqllpHzLUhOY0
	UFl9ojqYPZJjTM3JVbY2Ohi2sOqyprjMycTJDAA5BrsTsYTKHFBQb1tpl9y8nY1P7LmGvk
	//JYLz++xsFKsHc04pULBJ32dZfhWUcR+gt6dDjm0AHmDiRcb3X8zJQ3oQYaLzQ4Bi/xio
	AhuUp3VkG3ocQDKnWcs9qBKdW53LvRy1BLzu10GoU3KCRM+CrDXUl/Jo9PwQyw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:49 +0100
Subject: [PATCH 14/18] dev-manual/creating-fragments.rst: remove obsolete
 BBFILE_COLLECTIONS reference
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-14-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1087;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=CvLnXbE3Zjh2JiYOi0YkApGOuJ/0XmyT2NVFAMdSoqU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFvkz18FlheNxudbcxNjIBsuC/cJ+YBxGGbP
 Dwjgo5a9h2JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbwAKCRDRgEFAKaOo
 NhN4D/907lfuFqi4nd4/7DWfOiBwpSEgFDdBbqaC4NN9dq39S4DFhP2MZum8zw584lvYTacAwvl
 X9M+zRJ0qjP2IwkWc6SXxwq1dgyLuu/B6CDt9iI8Tj4blBm5d9YOCxbfvMXu1myX95SVJWDwA4f
 dhwNX/AizsSKRlErPD1RNXIL3B3aBAAtdT2xqOyST5zjnEdqWICWHHmpWsFFWchAZdk+kg7+EC0
 ByDRYClsSjDQG+XQ9HhjiJuSAYejSvcmZNWYsmaDpl6i1YpwvLkJuCgfYY93LJYaAUzgCu0jfSU
 sFCUEj4TIMYSBePo/ewCMOgFsDK5bP2UOCWNJj7Y1GzrE97uuy2Iqib3e2dTjYBInzTtgb/+YKO
 A9bzsKaXXVdBx8mBBJhkgSB2t8WWBRS+K4IHPMYBdmX5BXnazeC4ZlBBOto9na+wmM1kSePUCCf
 aJ5HzyIIR4QEon5eXS6Da+n+sEcup9iVYEDCBWZqOQmCgAXzrMNv6xSzuTGyyrraLPinRIpwEZ5
 tt5+ERK7hIjYS6asCr+6l3xClUcW8mtp+M8tx+7X09hqWf5jwdV1eudI1J1k2jbg/hvA8rXnaMV
 L8YCPM/z6pJHBI+KQSECXu3DizxF8oD5zbLpW256OWScqWljLvoNvcSrc3Hh5db5eod1COxmgYM
 kDxqpuNM29KAPDA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10901

Layer names are now stored in LAYERNAME. Replace and add link to
layer.conf definition.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/dev-manual/creating-fragments.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/documentation/dev-manual/creating-fragments.rst b/documentation/dev-manual/creating-fragments.rst
index cd87341e9..45c4a2342 100644
--- a/documentation/dev-manual/creating-fragments.rst
+++ b/documentation/dev-manual/creating-fragments.rst
@@ -91,8 +91,8 @@ command::
 .. note::
 
    The ``meta-custom`` prefix in the above command depends on the name of your
-   layer. This name is defined by the :term:`BBFILE_COLLECTIONS` variable in
-   the ``conf/layer.conf`` file of your layer.
+   layer. This name is defined by the :term:`LAYERNAME` variable in
+   the :ref:`structure-conf-layer.conf` file of your layer.
 
 Standard Configuration fragments can be organized in a more complex way. For
 example, it's possible to create sub-directories to organize your fragments::

-- 
2.56.0

