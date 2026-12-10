Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12337.1796869230720377191
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=JpVuBUpj;
 spf=pass (domain: gmail.com, ip: 209.85.219.43, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921d1820958so5434166d6.1
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869230; x=1797474030; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=62quKQW3mGb23FDkEHDZaYAFQe+C9Ezp+qleXIbhL5Q=;
        b=JpVuBUpjm72ra6bEKCK3YK4QBGKwcKf/4ZH9euJBIc/zCEVt1OvJNyXgfN/nU4zSZr
         24iFgS5LA6mHsLXtXsUYM/6RsrP6qhOkjCC4MZdA5dFRTklc6dunVLncFTK2b/KCntEW
         w2UyNIkksaHksc/J6s8JHtaAlar7lJ/4Zoy64bk7b4TsKyC8mbcFoxngo5GzTRA8YioV
         EmZdm++FcA7qRW55LFYsNK/IdnjIFAAw8XYkeyFb+znxV2bbrWTYQfaDVpzBytBrZyBW
         L95XP7kTBgaWszAyh9iHAdxaEi2gaPzwUzzkaf6WVsQVCZNExnhi+98PUXtSnf9/3hVL
         UnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869230; x=1797474030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=62quKQW3mGb23FDkEHDZaYAFQe+C9Ezp+qleXIbhL5Q=;
        b=dN9p5flfjgeU7TWAyMeaqE/czAGZAiK2mE6cUwkJTAjSM0y0ViKmkRNkyLEkJ/b8YS
         guTMt8QHlgieZGByY0DpWm3iVg7gnFjHzygu3NtH4bTDsL/ozf+xnFh+XPIiVd3y6yDM
         Wul8kr4qcOh+6z7teZeNEHKJcjBRtc2J693fnQIdsI7eWcnZzWUATW01PJXI9lHtCznL
         sf8LsKYxw6RxC3AxC/aaHg6/5/fj1i8ApAEpdyph7oZMNkL0RVaGDNWJmZfNNrwY13Tt
         6fZh+6W76KPca+OAnrMYmhTx6ySa1ABhVZeonQuJDy5nYy+q2ygF4UKHVhmPuoQqQCxY
         68MQ==
X-Gm-Message-State: AB4q+uEZTG2wJS47f0ZfNAO7CpnmOFUgVZdL/5nkgimfZ1KknzFngMUA
	Maq3pwGXO5h03fQLHaKtsz2DLaYpeyrkfhQP8bN+XRKX52viP3KIWXN62NLH9g==
X-Gm-Gg: AZFdTZdiqnvb7EPw+rIhSpp0jnTe1xMupvwlEfbvXWkC3Cz0y4zSr5FPdLfgtANm1C0
	25o2RKobRkcFeWYGhdYwBbc4Y4WRJ+8iuVmd9VkVSg1ADMqQhe8kqWsgfeWJW8Mo2VmV3l7guti
	Gf/zh5SS52LGuWZX52Qt3DmPBNJpyi66feFlFzgMcI3bkyBAlv3f+7TpyVcwKzsWDAE6PVOlKxp
	k4ioplfVr6V6EhklIj/g2NjZ9TfqcuXpikzccw4ZlaDOWXqQoIuP04Bi1LjECUctc3+4vj2R5Na
	flpMSsLVjSnIvsU2W4COS/au3uISID4pqEntur9KGhzvhRbOv1bSzkG++V3ZQ+OPETdU9mpmpo6
	0bi50NzgxOdXzgwlpRFYeGRw8z+8W5IxDSFnetvQH0QOM5oKJ4lQhgNGLPoTzjrrZ4vInLqL//O
	mzp2krpdq02nZKCcLdaJEGUWFI4C3/Lycpfh/oGn74EhFPMh6lWyjJv3WLlr8atbDMGoqGfdNxp
	2qUVDPd2wBf5czOoLURHYQc6KQftpeSnog234da/HZDi6yWsGCAcgbUi5L+nGWY36lZpca3O2nd
	4QP09rnedEpU7MyK7nbSQ4X/ZgguPtQ06v9vrCgm+85ANawOys8fQrCG9ioIU5OjHIYImcNR7+t
	MYaLrZbtGCXrK8mG8fRNlmoQNopDcwAspl5BB1zMGQDrIvaU79iOg
X-Received: by 2002:a05:6214:3f8f:b0:923:ba16:cc95 with SMTP id 6a1803df08f44-923d2782b97mr19881426d6.27.1796869229804;
        Wed, 09 Dec 2026 18:20:29 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.28
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:28 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 12/18] security-manual: state the language of the blocks that are not BitBake
Date: Wed,  9 Dec 2026 21:19:48 -0500
Message-ID: <20261210021957.659483-13-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:39 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10945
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
 documentation/security-manual/vulnerabilities.rst | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/documentation/security-manual/vulnerabilities.rst b/documentation/security-manual/vulnerabilities.rst
index e9a14628fdc4..39eb1f0fc5e8 100644
--- a/documentation/security-manual/vulnerabilities.rst
+++ b/documentation/security-manual/vulnerabilities.rst
@@ -224,7 +224,9 @@ Modify the patch adding OE-related metadata. We will follow the example of the
 ``CVE-2022-3341.patch``.
 
 The original `commit message <https://github.com/FFmpeg/FFmpeg/commit/9cf652cef49d74afe3d454f27d49eb1a1394951e.patch/>`__
-is::
+is:
+
+.. code-block:: diff
 
    From 9cf652cef49d74afe3d454f27d49eb1a1394951e Mon Sep 17 00:00:00 2001
    From: Jiasheng Jiang <jiasheng@iscas.ac.cn>
@@ -242,7 +244,9 @@ is::
 
 For the correct operations of :ref:`ref-classes-sbom-cve-check`, it requires the CVE
 identification in a ``CVE:`` tag of the patch file commit message using
-the format::
+the format:
+
+.. code-block:: text
 
    CVE: CVE-2022-3341
 
@@ -251,7 +255,9 @@ to the original patch and sign-off by people working on the backport.
 If there are any modifications to the original patch, note them in
 the ``Comments:`` tag.
 
-With the additional information, the header of the patch file in OE-core becomes::
+With the additional information, the header of the patch file in OE-core becomes:
+
+.. code-block:: diff
 
    From 9cf652cef49d74afe3d454f27d49eb1a1394951e Mon Sep 17 00:00:00 2001
    From: Jiasheng Jiang <jiasheng@iscas.ac.cn>
-- 
2.50.0.173.g8b6f19ccfc3a

