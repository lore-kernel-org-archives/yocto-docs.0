Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13573.1796138608175487819
 for <docs@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 07:23:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=y6+D88uD;
 spf=pass (domain: gmail.com, ip: 209.85.167.179, mailfrom: twoerner@gmail.com)
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-55650fe1f0dso6628519b6e.2
        for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 07:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138607; x=1796743407; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SSRUmQYGOw5d44zTHp64/JXSvJ+R3X2veNfP0TAgOt4=;
        b=y6+D88uDgCKW9CNlXOA00jc2U6SuztyIBtH29Bnh6MHa0gh+ZOfd9lDDLmqlCPIvkO
         wIjPjT/1mi0j4SE3btYkzcK+fyo671OrTidKl1mlsmUOSMye0NmaG8oFfYn1txalg1jJ
         iIy9dbsdCI/C7y/m26iG41xSdJ6VYdT6P0NOi5MLbtjrWE+kAunqmmRvAFuciGKJCI3C
         CSC98J2TsN9PmeRltRWDkEy9PfudkWWRbYV961m9e+1OBLhPfPRFokF5wc3Kcb0TAF/1
         4NVlR1SO3bCO8DP6+UEELXOiu3JpZR0xRvNfAd7a/faUH1/wtafgaHDcaHHcAWtdJlxj
         fftA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138607; x=1796743407;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SSRUmQYGOw5d44zTHp64/JXSvJ+R3X2veNfP0TAgOt4=;
        b=G21gVAMGuxEEbmPMi2BJ807+t+NVg1wWmGNP2NeMhM6tC+6zYQSazcS0+l72LWKh2e
         xm/1Lx5mA0sp56wBiwwSeVCiq2MG+OYsG/Y8qylPb8Yb1EIMfC/hli3apgVJQqFR2DzC
         mNOraqCYB7e5iWyG+d/sUJMcvQnFATwY9zE4Ml5kqKRbVvh0AR8lEfnTMOIXx9WtwmI2
         KK+dFP63bQDryfPPrg5Jpb673Uu6ZLUqXPaadJ3O4JAN7ucr+8svwYizjv7/P6rmutWg
         cYPM9bfLkwBQPM4h+mqfUwiWZR73nUFgQNmj9hYnF0j15zxcDwrQCjAPa6uEm7mh9ur/
         46HQ==
X-Gm-Message-State: APuU4Z928ZdgHcDWjopiK1d9c5xsJTa/+wQYlbxBsIbIicda52CDXHuk
	MOmFYAJr7HlcgeRqKZ6h19wMaUnR6O3A2UsfeYzOgVd2Y0I/VHAOwRjobj/Xcg==
X-Gm-Gg: AZFdTZcAVflXDBCfBqiX23higDOnvQU0Ch99VN9mjQPC0GMOn3OzgWfk8++eDA6WGmC
	sieTxTUirxobYrsLKAJceE423vly9Gm3V5femwIwNLpdIsE3B4m96pjhnVuR70GMYHCEZXH9CaA
	1HZ2cj+KsYgUm9a2YwigHl5YtypQJrfxgmt9Ok7Za7bSQ4Fv+EKtLM7LUQo+cevywfx3Flkgo7J
	f1uAn2akKugRD2fIvbRn0nLv0o+EHbsC7ZJVX1/eTg3H6/t9q9NuAReZTvrg/UdI+7RMpBRbAmc
	X7OLzO2u2JX0L13qgZRmx8TQB3+lvmKPIHnsgn42wxrzOZISmNnadFrbAItJKRD9dZUH3Ue4L6s
	jlMQCU5HBTOS/iztEeoacoRpx6OowAkeEQM7fs+HYMmwGA0k7X44ea6SC55B8ycMfeB4+4Rl5YO
	1nmhmgI/Jf5LcQLwSNSN9hPkUrv3X3bhVnGBC5oSJBPGuYw31r13IREpPvGW1dMrGNboE6L0/Jb
	WqWMEoSDPIGH8RlzIx2Nc+gaAtWKDP1tga+099NRaH5bXxzMR4KHd6IPM+G3pfznF9nBv8kJfOS
	Tx3l3vmnVvlEddaeqcIApkQbxTx+DFehE7VLmzuaAGxXPaYNuRVQbqE3PLMzpmm3H4lxpxJux4k
	zjxBykK86MXx3EvpWw+k2k1Sry+DpTu3ccQu+B2x7cPvn/eGv+ZBu
X-Received: by 2002:a05:6808:c211:b0:573:b907:d551 with SMTP id 5614622812f47-57a0650ba20mr35999336b6e.6.1796138607167;
        Tue, 01 Dec 2026 07:23:27 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm27818249b6e.1.2026.12.01.07.23.23
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:23:25 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 14/16] docs: drop the file-wide highlight directives
Date: Tue,  1 Dec 2026 10:22:47 -0500
Message-ID: <20261201152251.2742634-15-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261201152251.2742634-1-twoerner@gmail.com>
References: <20261201152251.2742634-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 15:23:32 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10873
Content-Type: text/plain; charset="utf-8"

A few pages set their whole file to the shell language, which hides the
language of every block on them and mislabels the BitBake ones. The
blocks that are not BitBake state their own language, so the directives
only do harm.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 documentation/profile-manual/usage.rst         | 1 -
 documentation/toaster-manual/setup-and-use.rst | 2 --
 documentation/toaster-manual/start.rst         | 2 --
 3 files changed, 5 deletions(-)

diff --git a/documentation/profile-manual/usage.rst b/documentation/profile-manual/usage.rst
index c9397816f973..ac638586d830 100644
--- a/documentation/profile-manual/usage.rst
+++ b/documentation/profile-manual/usage.rst
@@ -1,5 +1,4 @@
 .. SPDX-License-Identifier: CC-BY-SA-2.0-UK
-.. highlight:: shell
 
 ***************************************************************
 Basic Usage (with examples) for each of the Yocto Tracing Tools
diff --git a/documentation/toaster-manual/setup-and-use.rst b/documentation/toaster-manual/setup-and-use.rst
index 66469434dbd5..2b67cb1c89d7 100644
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

