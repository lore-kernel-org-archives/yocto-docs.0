Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11302.1798035754120725451
 for <docs@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 06:22:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=a5yZBj3W;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E298BC0D608
	for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 14:22:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 98CE66088F
	for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 14:22:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 69E26103C1A89;
	Wed, 23 Dec 2026 15:22:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798035747; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=hdP+bprxIKyAamMfak88sGK39R2N6M1xrty962cFD2w=;
	b=a5yZBj3WH+ZBJ4G5ndIYU7w0utK+qfkv+rR841hipPnja5riDFJ0pp0GNSjGisgCd6p1pi
	J42ha3BNW4rRK6IcLESYi6/jmxoAXF/9t7XOL6KyIDVczZbdMyP0NpNP/E62YKXmod9VFK
	QRgc1SnZZ7c2azcH6iiFIyhSPNXEPcgXzX6dOYPztQ2UVkRR+p6uP/gdjZe2P2wwfLUukX
	t1kWydD/h9CLYDjHyaff9d+1N6DCBGyQI8TdO5Cywyn6RPkBOJ6q1S2e/wrYef6qkPwFsn
	DglTDLigcIWVU6psQxhfMOVQty6x81tOGzDpZ257CrHsZ2X33p6LfL1ZTcJXGA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 23 Dec 2026 15:22:22 +0100
Subject: [PATCH] ref-manual/library-functions.rst: remove oe.types.boolean
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-fix-missing-library-member-v1-1-d4d8cf44d24c@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QrCMAxA0V8ZeTawxjE2f0V8aLtsRmyVZIpj7
 N9X9fHA5a5grMIGp2oF5beYPHKBO1QQrz5PjDIUA9XUOqIjjvLBJGaSJ7xLUK8LJk6BFUdPru+
 aEF3bQxk8lUv9m58vf9sr3DjO3yNs2w6kkjwgfgAAAA==
X-Change-ID: 20261223-fix-missing-library-member-fa21984bc169
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=819;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=zmfFSHJWUFZY8PXVvTM+/XeQzFc05vk1LnRIWtQLsiQ=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrK9kefIKIo67mx8aXkI7DnbRLDLYDqTTMoRthZ
 MjA5eOd/6qJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayvZHgAKCRDRgEFAKaOo
 Njq/EACWd8oJYDUT5S6Te3u5O3VhVeYp1BQPBfg2AJ2iksU1dr769ZyrJpq6jagoybZj3Vx7oqR
 7hGraP7Y8dJ4OyU1u00woX/kLL+J0eETDfdi/w1tk9bjgG/c47mrnpKvIcoRVa7cTKt592QSXYG
 3BsnxexqTiykJ5afEzA6WGKyvbifcIzpe+rweZnppLOOENnNGJ+/bFY3hJ6z1Cy49VKo2nYXa0D
 FeKUMOY/FBCWWUQmFo5678OEF7WWgbtKHOCwxJlV8hLv04haoahzP1BBr2AdwmI0ylmYTGlCrDz
 N3I7YaKHmPGTBErTzl79OooFlPRL7uls5RQf7TxjnOi1o9+KmIigDyLJxwgalb2ME1As5zFd/6C
 sEZ1kV9tq7LniAAlud4bKKoRZTn7xEp+GDi4lW9/yhSEhB5SQzjNUfq13ssTNgrDuyXLuPGhg1J
 P02DYgFh28KiixJOR4ZFGSBcWmCG0ISswFkn0YGdyET1gB7CaVWMQ0G8NkdIK1NT7IaFl+LLqGn
 0Jx+RD6nHN1l9wvW33Xcyc/Dd7m+3Cu8erZONbd4Yek1v7+ug4tz23LSqWAmPnsrHGJ4q6xetxZ
 EIv/beeiiSEvvKfKMlPxGG5arYvdkB7elC71ccClohr3iQlp1LkWr7Vh4TmUZcc/syynzJ+rzfM
 Y1D5qhEUb/HbxBQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 14:22:41 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10992

This type was removed with commit f7efa524a612 ("oe/types: Drop boolean
type") in OE-Core.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/ref-manual/library-functions.rst | 1 -
 1 file changed, 1 deletion(-)

diff --git a/documentation/ref-manual/library-functions.rst b/documentation/ref-manual/library-functions.rst
index a5cb66933..c494e101f 100644
--- a/documentation/ref-manual/library-functions.rst
+++ b/documentation/ref-manual/library-functions.rst
@@ -65,7 +65,6 @@ Reference documentation for modules in :oecore_path:`meta/lib/oe`.
 
 .. automodule:: oe.types
    :members:
-      boolean,
       float,
       integer,
       path,

---
base-commit: 05a0faf2c45af5021c419b05349a6bef259e138a
change-id: 20261223-fix-missing-library-member-fa21984bc169

