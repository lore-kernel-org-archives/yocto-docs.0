Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77512.1797261688878893306
 for <docs@lists.yoctoproject.org>;
 Mon, 14 Dec 2026 07:21:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=qD4r1kWw;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E22C6C0A2BB
	for <docs@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:21:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9DA4760223
	for <docs@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:21:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD040103C1BB0;
	Mon, 14 Dec 2026 16:21:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797261681; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=4BoVN4V5BmaHjZhvQsKd66wd00vtCIBpSNPB3SMKVNU=;
	b=qD4r1kWw4LIvePXUdtMC1t6zSEmEuNZtFK44oB54/2woXRqiQOC1u8fwfvw4PH3/NQbdLB
	zbE/bSUeDpgnfl8QjoioW4HQVDhH1g8o63ZGIHBOM3LkO+8QLJ3QwMg2KxQi//MPzJRltG
	WP8J6a0H763ud/sGkgtOJTjtVoYa+J7F0LA6OiptxiPJxFme8AkA77ZflZcEZOPErV3EX+
	lNiTm1/qDEERE0Pa4A4DAuL+VCCmwXt9xGODOEkmp4rTlLwJo8V8FPnA5o2KvEPVLf9vTb
	hm2AemLVzTd2LIwUx4ntMNp3uyRwBwX3SEwhK4/laPZUw4JO8yog6v4F/VNuQg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Mon, 14 Dec 2026 16:21:18 +0100
Subject: [PATCH] ref-manual/variables.rst: SRC_URI: fix intro phrases to
 bullet points
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-srcuri-vardef-v1-1-6672716b0321@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAyF4asgz7UUMsSEq1QdIJhihoDsgpAQd
 ydtx0967z/BWIUN2uoE5V1MllxQPypIU5ffjDIUg3c+1N5FHOVA07Sp4N7pwCM6chRioJ6ogfJ
 blcvo13y+/ratnzl9viG4rhuZJ9khdQAAAA==
X-Change-ID: 20261209-fix-srcuri-vardef-07076967b778
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1659;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=+NpoE1o1h54SA7uFXTsv+VIpeNF9MSSOS4BYhWM6YZM=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrIAlu7O2K0x9qwGpnLC4DckiIDpIWhaaSb/jOd
 W4DjJnUjCCJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayAJbgAKCRDRgEFAKaOo
 NskzD/0e12bs0Js/YrkXuqzQhHxRCNMf+kCaPl9Y6VqZ9ZNXjvghbIXFl+vkloGA60+C9qEzKER
 NJMn/wyu0tKYlbfdD3QzjrJEPLmP8UNO1F0gSIBSswkYaA+S99ilw2/VRRugwvJr+kdEWlgO2OG
 CJzmfc6v4nj8p+TbVTiQb57tenXv/xntNCwaPqLAHzIFjiuzglnAw+Nj0tjYv2uUMpkxejghi2p
 69bFXfqWuxfLg3R3hF2m7Gk4C6LnSWZmIsS7cPHo0m6XJzxhDKGfaImR0xyrrPT16WkADDCVnt6
 vJYYMIyeLXQU69NmclIJME2ZFhsPhn5KVYWGyLqPmrNxvalZunG1EnVzUbGujHy6Rsu2JKBLM82
 Mr+dif78ccW+G4b6ikoX4uvbHPb+EwRqQaRPzb3qOE/cAcdjkes6wRHWhCtuDsYr2JFZ6EbG37n
 wCdKAmX+/5s0WPfvjVuc8j+Dtqae+lx9CCdlvWQui9vkCTF8u76YoszgDUfab6Y6Hl9xhy3SMv0
 3L2Y/47tOKIHXKy9wJbfebk/X1i4LbSwNx7pzyXbJAmdOM0JRf4cpStPH0xRkX4nApqVvf7yT/M
 7OO1kiiC9aYpkxj0Tdg609nBQF8TF6LMRzgT535BHgZE42ORol2HSzgZ7OmSzTr5F3tUSxjyLY2
 tEIt1AGCwacrUJw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Mon, 14 Dec 2026 15:21:31 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10957

The OE specific additions to SRC_URI entries that are listed in this
variable definition is specific to patch files. Make this clear in the
phrase leading the lists.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/ref-manual/variables.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index 3b15fe32a..0918bcf93 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -9992,7 +9992,7 @@ system and gives an overview of their function and contents.
 
       The following features are added by OpenEmbedded and the Yocto Project.
 
-      There are standard and recipe-specific options. Here are standard ones:
+      Here are options specific to applying patches:
 
       -  ``apply`` --- whether to apply the patch or not. The default
          action is to apply the patch.
@@ -10003,8 +10003,8 @@ system and gives an overview of their function and contents.
       -  ``patchdir`` --- specifies the directory in which the patch should
          be applied. The default is ``${``\ :term:`S`\ ``}``.
 
-      Here are options specific to recipes building code from a revision
-      control system:
+      Here are options specific to applying patches on top of source code
+      managed with a revision control system:
 
       -  ``mindate`` --- apply the patch only if
          :term:`SRCDATE` is equal to or greater than

---
base-commit: 7a3d4cf57d2b1ee398f234df1fa0e73c1fa06bf0
change-id: 20261209-fix-srcuri-vardef-07076967b778

