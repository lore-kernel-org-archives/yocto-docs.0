Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12329.1796869213211298897
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jiHrfk9U;
 spf=pass (domain: gmail.com, ip: 209.85.160.178, mailfrom: twoerner@gmail.com)
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-53639b8903bso5281831cf.0
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869212; x=1797474012; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FFowrVT/GebAYL8epRaTfOudm91jNugwLQMd+PQfFoM=;
        b=jiHrfk9UsRF2lJk6umvdItRvAVAgTJOrn49Q9vEHkRIYyB+pNFA48Oq7R56dDrJ2mk
         O2JIVTO6oU8Yvza37ZcEybQ/5GqaThd7tjE9eUpMOm2UsuFQ5wd+LJKWKIvuziSw1Rys
         2VJimXZXJLc+zOnAG2LDEz3h5FIx52utHQZmuIEZANOg11WImSJbGtd+aovN3jWJe7xU
         5C/FFqtj6Nrt/JRBKa5Cqjp8NZyStI+tY/4jm62Ov4qnlrIRNlPVEg6WUHd7TTuEUt5K
         thkwGHmPDBJ5UYRj3YtnJpNttWZd9/HO2wzRok90ufE1K415cqOsgVpjeu/ah7ewsz9L
         xo7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869212; x=1797474012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFowrVT/GebAYL8epRaTfOudm91jNugwLQMd+PQfFoM=;
        b=ZgYUMuVoB4IE6Wt2JY8UeOF5sQlWTuZx48ZT1Sz3Lw+1qPC1nRsUimjjTxQeqhPIvv
         N2TjGZC9/YFjn2FNhN0k6GWZN/KnX5VTHDSaTI+pq8/tKFBif+b55FMmmHvk3OD1QPa2
         eMDHDN2pBAILQAFqi2+k3rLwvP3R1AG3pmx67V1wbAbShTCfivReVA/A5SF9kZecImQL
         YMEDCLcmLFKQzSWY2WENajAVkOyuITPkCBBDW+EUPBgiBc5kx3y8G8e3ke7I8YdSiKhK
         FHYpsj4UOIJ9ceI3F4ToSF4Lgyr0HI6CPlWrWdVZrxj0PXq1CZ4bQOiPDluK8kRjTOaJ
         +TxA==
X-Gm-Message-State: APuU4Z+qNx0qLbRlb19WWZP+aZrr4mFoBNTqaMUFmuH2DiJVd3YCOGLT
	en+sn1SO1wYQKPAdBxeZpebGWBmH1fkRHgWdm5g7Tpci6M0PM2hLuHDYUtpXTg==
X-Gm-Gg: AZFdTZd1n7PI+kGkGC9HUYEY+wt5aeSnoG24m9CGhK4eUyjkRELFXRMjSfGdNln3yHj
	iueFO7pNKazJh+ARyftikMgO0NyNL2xYSBdNI3jBykHskuFF9CjrNIcBTWiqR9V28O3VP/ZC5J3
	ZsMiVvqVfngfRYK2nqpHTzXQgTjbijbo/RbCDIwAIZZlwP64dejyJ1Zj0tFN/T11QumqKDYen1Z
	rj5CRl5BPTaSd6xDVUDA+AHw+zPfRqhMlio/aK9DevKEtSNPBVCDOT+HA4W2uwidbNiUS3Ga1VD
	w8gkzHmzS26+2b8SMRrOF8vTuH4Wn7LViM+Nwp/58hZwPn21Jq/lmyfMX+D1W7WL0ZVS/ysg5EN
	Y9VGtufOatEsPAhx3edDPJkR9ewsuxQLXPLp6LhcwUDlUlgq0P2ngSb7PDFlwYmHtU/9Q0SpbCc
	q0SSaQ3CHmPpvWb6l/N6y6aJN/cVhSL7FNCiYHWjqTCbc0QHNoRxvWS5mCxPu34rQbXQ1ihawBh
	uPv7317erRVaGOK3mTK2HftMXaIBYzmGRHxySKo51Uq3VzvxShb1hDw5Oa46ilL6BE+n65oYC1h
	mvyYDiDlsr5l66clsSxTCSJRfGtWEDs/P+aedlaupMJTNHUM5ToPi0aaxxjvIVrpPT0iFGV13mA
	4amgsKHSc6Rx0O7YCZaPt5e7OMbiqWyk=
X-Received: by 2002:a05:622a:8b82:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-55e8a8d8091mr21228821cf.1.1796869212082;
        Wed, 09 Dec 2026 18:20:12 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.10
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:11 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 03/18] brief-yoctoprojectqs: state the language of the blocks that are not BitBake
Date: Wed,  9 Dec 2026 21:19:39 -0500
Message-ID: <20261210021957.659483-4-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:19 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10937
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- no change
---
 documentation/brief-yoctoprojectqs/index.rst | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/documentation/brief-yoctoprojectqs/index.rst b/documentation/brief-yoctoprojectqs/index.rst
index 6d6800afdc09..275d2432cc5a 100644
--- a/documentation/brief-yoctoprojectqs/index.rst
+++ b/documentation/brief-yoctoprojectqs/index.rst
@@ -305,7 +305,9 @@ an entire Linux distribution, including the toolchain, from source.
        can download these artifacts faster than you would be able to build them.
 
        To use such mirrors, enable the
-       :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment::
+       :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment:
+
+       .. code-block:: console
 
           $ bitbake-config-build enable-fragment oe-core/yocto/sstate-mirror-cdn
 
@@ -371,7 +373,9 @@ layer>`:
     adds the :yocto_git:`meta-raspberrypi </meta-raspberrypi>` BSP
     layer.
 
-    First, clone the layer next to the other layers::
+    First, clone the layer next to the other layers:
+
+    .. code-block:: console
 
       $ git clone -b &DISTRO_NAME_NO_CAP; https://git.yoctoproject.org/meta-raspberrypi ../layers/meta-raspberrypi
 
-- 
2.50.0.173.g8b6f19ccfc3a

