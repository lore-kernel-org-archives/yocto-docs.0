Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72057.1797935883348221660
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=H3ull6xr;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BEEA71A1BAD
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 95AEE602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE8BB103C2051;
	Tue, 22 Dec 2026 11:38:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935881; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ArmDFh2jiX+ZcxaWxYHLfAdssDvdtjGKqlcujs7E5Hg=;
	b=H3ull6xr417RMGs3tvA2tIQ535Jnvy4w+Q5XCYET34aIWiC6kkIYHXgoBYjPS+OgAb+5FD
	3gotgCxCrsfrP8g7Hk73aMG5LdVf0/mkoe4xxkhGqIpL5X0xIA38RQFws5h8Bk27x1/xtu
	kqt5ajsxXb3DvYcBbP8rDc/KF0ZqKLX8ovMR/Y4d6gZF343uZ+/hNyINLOebIyf/2zlp2T
	GMS67G7jRrMQWbPSPm+Qg+QNASl4ZLYcNOOjWp8hYbbemOHoQ2mWvy2REIEtOHJc+Xh4Cn
	KlsXContbPRTaoXHZRQh6W3xKR5CyAdmUwMYv3bkMNTnCDTKlf0OmM29Jn9apA==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:37:52 +0100
Subject: [PATCH v2 4/5] index.rst: link to the tags overview page
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tags-v2-4-b3ed6dc62604@bootlin.com>
References: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
In-Reply-To: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1498;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=Hg8bpc3OR9rT1S60LFdQvangkZjDqKvdt1bRF1+N78M=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlMA4HFCSaBjhKTnx1OD1tYTaMcBhwPg/lfXu
 8ouVWV5/NSJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypTAAAKCRDRgEFAKaOo
 NjXKD/9mz3PF+lOu96KlRSGM1Pe2Fq8kSsEwNb5/VEPR898ENd16QuY/iw5kU8sc9MGVfQIL4tR
 zfpce2U88QL0en43tXKkL3Dpek/7TKMvlCxmxwvnzqBQ4Sa3U0jw03y7deHeVJiHVP1X3ymRB5x
 bL5G6DR2V8Brclzq/r3yZia2O/JfdJEvii8g9jqEM5oSLN2w6FsP3LBwCUczN7qdyiNcc+aWg+K
 7Ys8Xc1k9AeeL2k60CdezXEr1VSpPH6Jq7cOXzXpI6DSugxhA/jtrTz75pKL6Pmo7z3jl7tPDOy
 8DoSq6KYNGVXKyVrkxuA8Dims5Y0CCTQrrN8TJ5dWSlXcKo79KeBSOdN17wu3tq2KqLYbvbI//I
 YsEn8fscjh56iBKXy8xvXVkjH7XjESL3muNzRUXRg+O5/e47CCJX3ShWKxDlpUogNRlkPiffEuX
 JBS99yZQg8fOEKF1KWMjUVR8jHoIzq1bRgcTbylao72iWqxTwYYWLCkYo9vIrgLKzz/0it8wbO9
 B0MXOXfly10+X8LlXiDLk3yyk+ruMbjv6H2XkNXUnaFn/q75RAXmT+AHaWp6R4DOsiiDAR/8zzM
 fHJwepYbgsZE0/I9ovjG+vPtoFZHG4o0k4Vu7RtVTPkGbIz/+18M3o8jux5tKWylpvDXwiBZ86m
 07TPU4thalB6cfg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10990

The sphinx-tag extension only works for the builder_html build type.
However, adding a toctree entry with the '.. only::' directive is not
possible with Sphinx (see the warning admonition in [1]).

For that reason, only add a sentence that references this tag overview
page.

[1]: https://www.sphinx-doc.org/en/master/usage/restructuredtext/directives.html#directive-only

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/index.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/documentation/index.rst b/documentation/index.rst
index f8a84677d..398e8ef7d 100644
--- a/documentation/index.rst
+++ b/documentation/index.rst
@@ -41,6 +41,17 @@ Additional introductory resources.
 -  `Technical Overview (external website) <https://www.yoctoproject.org/development/technical-overview/>`__
 -  `Tips and Tricks Wiki (external website) <https://wiki.yoctoproject.org/wiki/TipsAndTricks>`__
 
+..
+   The conditional note below cannot hold a toctree directive properly: the
+   toctree addition would appear in all documentation types (singlehtml, pdf,
+   ...). Use a bare sentence instead as tags are only supported in the "html"
+   sphinx build mode.
+
+.. only:: builder_html
+
+   Sections of this documentation are also grouped by categories with tags. An
+   overview is available at the following page: :ref:`tagoverview`.
+
 Contributing to the Yocto Project
 =================================
 

-- 
2.56.0

