Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37902.1796223352374233287
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:55:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=DYsfdEFr;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id AC3AA1A18D2
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7B68B6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:55:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5A70C11EA1BDB;
	Wed, 02 Dec 2026 15:55:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223349; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=lNZkNVZDTYPKR0QZgXwfWt49DNQEaQiFlIIyPlJPkpY=;
	b=DYsfdEFrbIFz32cRhEzKOLhBoeryoKQ0lA+8mT8ls2XHol431XrQ/5x1xn1a8xT0+1Kqrg
	Ma9keLj1b5Adury9jZvHjtR4W/Im8Td66GhVAElbcDBIf4k7e0vfOoKRqGhjYI0Ixj4axA
	uWGkAtuamoNO9wJEse4+ZBSr0f+d3vrSR0+tb6f3hF3+MfnDfhIwmjcnVZ7gh+fVp9XIM0
	EZdk38h1qTAf0T6U3dMQY+ZhJw5JnBNker1aCiltyvRbw6wkCPHIR2+kd2yeVVT5TdkD+U
	4Eb52o8aR4/rnaUfNg2fH9OGijL5EfUQmX45uwX77AyK4GbUx+BW4XveRSjPgA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:39 +0100
Subject: [PATCH 04/18] ref-manual/variables.rst: drop LAYERDIR_RE
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-4-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=893;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=PYjSrQnzM9o+jYELgJtenoveE/cm6yAkELUmN53hHwM=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFtjGh+HA6QB3liveLdnOhruqVfTibMwGEMy
 015w0O3HqCJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbQAKCRDRgEFAKaOo
 Ng0/D/9OMOuirph+Io0wJIXWwv2o5ISTwaqEQo8U1F8vzqi/fflbczWUwTzcX+EmSS2PLfOsLVH
 ijDgWVZyCgbH3JKe1Jdnh49uxwhm0ws0OdgPsALnAomh/lUM1KWOfPYxetGS7B/ouHC8icVQqLO
 +k7G7afN74Jqb4Wq+bqCKXZozwuAvzX0wY4JNxMh/IJOxLADXcjrpt3hLXw0qXqmjovrcAl4VGD
 WlkXgBWlsuKY4QTq5wii4Yt2Ba4ngyLu9os6Vyf3V7jKPENnzUBu5t0v5mZ7yFJdG3rLjMXcuyF
 Hl7q1wsK7TlnflFOwiNzGyMWQFbC77UzzobDqMsiaQflL9KU9O5t3g7AMexnH3iD4cSzOm4dP6K
 HWGE9NdK0ceLINQ6++2+B3smaKC7sxIdWMCEAbZAT5oCNkwtPKFwCs26nk5AfHq4FsDXv3EP0Xj
 TGQqKjmLTZZ3DwUv3ovDYGwmg7+rKf1it45PhaKxEQpTh+fkdsflzFOr8BU13EKZz0SWIJ4olPA
 4PV//zDHVgrVKP1ibxOiI5ulYSFj6WhbwfYHzmMAKkZ4/aTp+CgyN1FAF/TtqZDtzBX5mCaz/8W
 sE7+EwxxnvZvHT3WSImvv3jngxWKPASGRjevhtBbiDU+qBz3zXiyzs71EoBHg1eQpJIIoJQ3cKv
 1rpg5o+zirX+y4w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:02 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10891

This variable has been dropped after the layer configuration format
changes.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/ref-manual/variables.rst | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index 4beb77bb1..2f491b3ef 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -5854,9 +5854,6 @@ system and gives an overview of their function and contents.
       available outside of ``layer.conf`` and references are expanded
       immediately when parsing of the file completes.
 
-   :term:`LAYERDIR_RE`
-      See :term:`bitbake:LAYERDIR_RE` in the BitBake manual.
-
    :term:`LAYERRECOMMENDS`
       Lists the layers, separated by spaces, recommended for use with this
       layer.

-- 
2.56.0

