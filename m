Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72058.1797935883750491741
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=IxEuT4oy;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 671B31A1BA8
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3DE7F602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 739B3103C2052;
	Tue, 22 Dec 2026 11:38:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935881; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=q/UN6R/oCYnsNY9Q2HyVi60sJBvhRmqwkdf9Ve+5c18=;
	b=IxEuT4oyIkOM0FaP1YNHvilwMARf2Yfhtv8QsouphC4Vdk0UcJEqjjZE/eIneJxaqfn4f4
	d25AQV7C/OOwfBpqmwXGshvIKNNTfIQy9fTdalvpVxTFvtv0n//g6Sg/EEhQrLkmM9J5ag
	o+vnmGj6kBqyJP0diD9Po7IaunIhFfO578xKKf05yKXGV6uOwVa88b1xw6Cfcra/WerJUw
	79XZQajugGCWAVK9hrcm4VtqqZcPiVEA8yLM53XfmHHKOePmnVDbdMeASV+ywOPfWu591l
	DT7MTAEHRp9HNYt9lxuWGfnO8dL4KD0ozvTXd2Rdllm6PYRIfdOm30I2dJ5ezg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:37:53 +0100
Subject: [PATCH v2 5/5] standards.md: add note about document tags
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tags-v2-5-b3ed6dc62604@bootlin.com>
References: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
In-Reply-To: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=982;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=jX0Qfo45tLiXsoHMtppBP3ss+PvvNAZR1Atc6BJtPhU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlMBuRONa4uS0EMe6oIogHR/qLG6biJgsXaJG
 4BHAh1aKieJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypTAQAKCRDRgEFAKaOo
 NmNdEACQG0FhnpURw3DjDnkhD6CUD38jDSxmUrBboZm6Nlo9sNI4rY4vuqyj5m0pty2wZguahIU
 zMUlY/jdZGepTVNr7LqSG1JrxjgiV+p1GlGfiwiyPl4m3Chh8U2mcVQ6/T0O2wlp8Q4N0rkwnln
 0zvee8/8k4E0T4cXulua0icFvzVntKRFbPIH2fWhDzGGKqsAX2i4JNJdVMO7ng44RLJKx9Ycjnr
 DCHwHGv/ke1D/LQFq2ed9w3DnyludbxOCVakLNZydQpLGINqTI28z/Ofqsy8VYOOjhPR6Iv/g/o
 XIC5ZjQvblgOPl86ToHh01sMsnZVjbdsRa4DyioJBl95USFEdGkvVaslctyoffgIWqRegF+fmK1
 12ZqguDTTiNzzUmv3NUeuEvMvRU+unZgFP/4oy+nVJysYjWXFImGMtF/zD+03fKS4T+Ffa695I3
 ncjEgmg2Bv3JXI4rfpnBNXjB9MBHYOkAh91dg4/fHn9+2IT4fxstwFkLdiA8BgCswJmCXb9/2Nc
 hccg0HNk0qXrRoZR9q44zUyrOTPpoXNVRYt2wohhDhN5Ti1mHVwpWA8VqmRfk9VBleBRXSOkhLX
 bb68fa5lRYHRJa/Q5wqpL7qSkmhlktVjJOmWerWJLiVQu3UPXHdOBFgv1OgPI6rgkOStBoqcAw8
 C0vqREbHvmpTxHg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:07 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10991

Add a note on adding tags to new documents.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/standards.md | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/documentation/standards.md b/documentation/standards.md
index 28d61c219..d0a70d2d4 100644
--- a/documentation/standards.md
+++ b/documentation/standards.md
@@ -166,6 +166,21 @@ lexer is fixed:
 
     .. code-block:: text
 
+## Tagging new sections
+
+When adding a new document, consider adding one or more tags at the bottom of
+the file with the following format:
+
+```rst
+.. only:: builder_html
+
+   .. tags:: <tag1>, <tag2>, ...
+```
+
+When adding tags, try to use one or more of the existing tags (see
+https://docs.yoctoproject.org/_tags/tagsindex.html#tagoverview), unless none of
+these fit for the document being added, then add new one(s).
+
 ## Adding screenshots
 
 The preferred format for adding screenshots is

-- 
2.56.0

