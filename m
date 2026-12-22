Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72053.1797935881653889639
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=XPfyaxUS;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 444EC1A1BAB
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 19E11602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 51E7C103C1B77;
	Tue, 22 Dec 2026 11:37:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935879; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LZc9gEkqH8SMGFu9OkCeQVJltEixxq9AvORCswCBOeo=;
	b=XPfyaxUSauSUfJ2/OmHqUuzKa0vtgdYRpg/b5XiGBpiwWVZvAObNCk+Y0ZNIWNjUGchjgK
	D7E/BArmUoe/wQFYQLIZiu5osCma5IN1wRX8tRlL3TUbTXMGIOydiEaGksaYe+j5aE8gNf
	okXTJ+cbxuVxmE4tVLwQN8A7QmjGTWD0X3sSnW9fzenMRb5HkYPhd/cpU2SOHdvOvDtpfq
	iNmsLeCxrZvnLC3EMTNHwCCJolI1O++KXxZlDTh/FLQkwfeGi4QKtjMiTJRxhJpxrQZjfJ
	eNCDTb0ndsNc9llDB+mFAqYZMgB9bjOfKV3SikAbJqXox8S4VJV292L7n8Viow==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:37:50 +0100
Subject: [PATCH v2 2/5] sphinx-static/theme_overrides.css: customize tags
 appearance
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tags-v2-2-b3ed6dc62604@bootlin.com>
References: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
In-Reply-To: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1391;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=D/qmSScM+pEHF9lehx9JJ0Cum2c/sPJKR0ownhfsqzA=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlMAt/4zdPthr7YAEFO7Zj8N+5yU7DsmecFOT
 ghZxIKpV/6JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypTAAAKCRDRgEFAKaOo
 NnHwD/kBifPo2HNN2vQxr1L2ymdex3xJsjW69mIPOSvHL7/owZRQB6XPnrA/uQJJc0Nn+Gx7ALL
 NCFeWIZwZ/WRzZHt3LP+UnZnWgHRyKVGMDARJx2wBKicVfrwXx8r+J5bgPYO2JCMLX51BbYeqG+
 CutvPAEf0cRITZrUD5H8yalgncw8NKjWHk4GZjx4W9+jdHRGFi9EY6OiaamJK1EZZ7vGiBJiHZg
 ih3TcjXYLsZr4hL1bTbNMcKlUf12LQo0SLrvToIRoWiJ8ja/g0nCCA1/skcuU/hJcyM0MdJSIFu
 oedK+/dilC+NbHN3otZhohjQiyheEiQOZ3b3Lx87p6weZOrHFbpQT/WT/S+6EJsACumKjxH7eDd
 LbtdLMZcPMPcOgDVx9NBVL+pZqMOVfclxtRrVLPqXIN8Hn8ROFELu0IhUu4FmLMKyoOpQfYGiFx
 qy6sFqr6j//IO0A6lBepLlyaqSORAWtumt25NgIhvNPudaU0aMcIbm1oT1nDep28cak0LQS+LkF
 2ZIi52zjNL5oNDofdljpdkus0j9B+j8i3lCoqfdR/5FNePEsWGs1aPaJc0qIG0eK/sw+G7LzgFn
 7b0/H35/32BGSi3+eSujtP6EpvgYsPD9Y4RfUcKXLHRt5j5/knpX0upt1vC/Z1IFzMNMsG9RzE0
 MMANRXSd38SM95A==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:05 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10986

Customize the tags appearance so that they match our color theme. This
is a customization of the sphinx-design badges CSS the sphinx-tags
extension makes use of when badges are enabled.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/sphinx-static/theme_overrides.css | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/documentation/sphinx-static/theme_overrides.css b/documentation/sphinx-static/theme_overrides.css
index 81915b19c..85f01eafb 100644
--- a/documentation/sphinx-static/theme_overrides.css
+++ b/documentation/sphinx-static/theme_overrides.css
@@ -140,6 +140,29 @@ section#welcome-to-the-yocto-project-documentation p.caption {
     border-radius: 0 0 4px 4px;
 }
 
+/* Custom sphinx-design badge */
+.sd-badge {
+    display: inline-block;
+    padding: .35em .65em;
+    font-size: .75em;
+    font-weight: 700;
+    line-height: 1;
+    text-align: center;
+    white-space: nowrap;
+    vertical-align: baseline;
+    border-radius: .25rem;
+    color: #00557d !important;
+    background-color: #fcfcfc;
+    border-color: #00557d;
+    border-width: 1px;
+    border-style: solid;
+}
+
+/* Remove the underline from the link in the badge */
+a.sd-badge {
+    text-decoration: none;
+}
+
 @media screen {
     .wy-nav-content {
        max-width: 1000px;

-- 
2.56.0

