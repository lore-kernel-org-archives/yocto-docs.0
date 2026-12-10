Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12342.1796869242036039013
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kx2Ac3Gm;
 spf=pass (domain: gmail.com, ip: 209.85.219.44, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921cf98f9e4so724756d6.3
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869241; x=1797474041; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lFG3h6HAcu3hMIIplTwyk8yiHwgBvmSN4ScUsdQa2P8=;
        b=kx2Ac3Gmm45K/6YkoeZsBZfUznWXtOU6Kak7jPLbG/w7VprTNXytQCMTslkV8DYDzA
         pilpNHX66e0P44ozuV/qEeu7U5REr1NImcM85gJNZ9/rhkNU788AYUoS+18LZvzGtvUq
         BVIGEWATlYAqweXR4kYKtRnDxoMK3wdTZNVgw26nP4cbi2CNC+ZjT0WcnTiPhnZT2UCy
         K8dWq2UfBvK9QQ9vnOoY/gz85G3KUUiyhE3td0WY+Udk0vuT5OukGJWtskLQoA+MnwVA
         8NJLi2HnzVXhRgzuuhWWWjnud3EaRpKVo4+bTj/hiKz/t38pDcR8QDfG3Qy4RP50vAFb
         qYSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869241; x=1797474041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lFG3h6HAcu3hMIIplTwyk8yiHwgBvmSN4ScUsdQa2P8=;
        b=gCvF4hTEiZigi6mNbsWpc0o/513x/8gnO7e0SFeUlt/h2m9TF8pU0Qk4RHbeBrNg8d
         jKna5xKIEzY0z0ox3KlBN+0aYFHw7ZnJCB/kGNtreGVUky+Ft9v3Jxui0bbbjduVXOga
         i2QuPQim0RbMOK500e/p9eMhc9WOb3OHNY9L/qfMGvJMPuSoPr5SiNHuHQg+jtZAQTT3
         nABb1jgL512WKp7G0ooG8h/JOGrscNCtOl0crh03DtpuVN7Uy18ilyBDWKIsrCnG8nqD
         r625I4T4BAQCiw7fkOuuIpAITiC+GR7AHyW+jzFHBRfEW79pZ4jqH29GOVDUIxWNU486
         KW9g==
X-Gm-Message-State: AB4q+uGV7MBpZOsriEBlTrSafZoCgEqTmIbMRxp4WCsl7a+ZXuHTNIF5
	REEyw9+rFVUMnOZlfxS2v5DZYT8TLbhtOy3E+Y++99c4SJgZ7Di8ajkGYHYQJA==
X-Gm-Gg: AZFdTZeIbD6MFvPsbvRZTMjuFvGdapNd+CQdgPuB8jZ0UBjk/j2KixVYif4grDJo1gS
	opdQqAzJOJUnYgIgY3SsS772yCKXRCc1oX7oE6tD57eDNQZNridbFao+nNFNt812PhMATkErT4z
	mC3++Jb8WOlMx9/hfkKxy3Q3X1pjyPliBgYQ0AyeAielQynAx8CMz5wh1aaOBoikf3+j94cQu+K
	QOqnzzadY1c3+E87xayA8S0B4UC9gDnXLil21lYn0xb4N4TxSTTJjmIJjcbFtEXI6+piitE2nj8
	8W9Z1F30VIpO+vSZ6Lny0KJ9zA5uG4C1eeN01ocKjwhWOJ14ewrjhqMlNraa6k+7NU7CGf8cfNU
	r9o/i/dCtyjLmUQkS/wougy5bPBGaf6UIf2Dm8x9hmcE9FGcIWql3eIo7Xqo2fyzBhENS3KsG6Y
	y5AmJtg0e8LUj+wpMsrlx0qkCddJqHuqk9qR4r8gDGMpAG77dP+o6Kvx8HOICiGU+xRLBkoMXNQ
	GFwxZ3Q+9hfTJwo/WH68bU3z1UKvN0dI7mnO+8Fh/lD1RkC4Fyj+u8fhRlSXWyCjQSqveofJq1n
	ecqwauRnub7vTr4gfSuO7ZO/3q6AvUlacwNJXD6gHmPZRAO21BmF88Ym9imlHVztjKADGeu7n0V
	OvDsyUZzYCIt7Uvs8akWMPYnAZSLo3kaNeAjL8gdEgcXM6lJocRwk
X-Received: by 2002:ad4:5c6e:0:b0:921:33f6:8a51 with SMTP id 6a1803df08f44-923c370dabfmr75782576d6.49.1796869241078;
        Wed, 09 Dec 2026 18:20:41 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.39
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:40 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 16/18] docs: drop the file-wide highlight directives
Date: Wed,  9 Dec 2026 21:19:52 -0500
Message-ID: <20261210021957.659483-17-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:50 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10950
Content-Type: text/plain; charset="utf-8"

A few pages set their whole file to the shell language, which hides the
language of every block on them and mislabels the BitBake ones. The
blocks that are not BitBake state their own language, so the directives
only do harm.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- no change
---
 documentation/profile-manual/usage.rst         | 1 -
 documentation/toaster-manual/setup-and-use.rst | 2 --
 documentation/toaster-manual/start.rst         | 2 --
 3 files changed, 5 deletions(-)

diff --git a/documentation/profile-manual/usage.rst b/documentation/profile-manual/usage.rst
index bbe0ae6b2f86..ba3dfe3b91ad 100644
--- a/documentation/profile-manual/usage.rst
+++ b/documentation/profile-manual/usage.rst
@@ -1,5 +1,4 @@
 .. SPDX-License-Identifier: CC-BY-SA-2.0-UK
-.. highlight:: shell
 
 ***************************************************************
 Basic Usage (with examples) for each of the Yocto Tracing Tools
diff --git a/documentation/toaster-manual/setup-and-use.rst b/documentation/toaster-manual/setup-and-use.rst
index 5bd3bb89be94..506baffbe8a3 100644
--- a/documentation/toaster-manual/setup-and-use.rst
+++ b/documentation/toaster-manual/setup-and-use.rst
@@ -1,6 +1,4 @@
 .. SPDX-License-Identifier: CC-BY-SA-2.0-UK
-.. Set default pygment highlighting to 'shell' for this document
-.. highlight:: shell
 
 ****************************
 Setting Up and Using Toaster
diff --git a/documentation/toaster-manual/start.rst b/documentation/toaster-manual/start.rst
index bb42f296b585..28d18089254a 100644
--- a/documentation/toaster-manual/start.rst
+++ b/documentation/toaster-manual/start.rst
@@ -1,6 +1,4 @@
 .. SPDX-License-Identifier: CC-BY-SA-2.0-UK
-.. Set default pygments highlighting to shell for this document
-.. highlight:: shell
 
 ************************
 Preparing to Use Toaster
-- 
2.50.0.173.g8b6f19ccfc3a

