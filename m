Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13177.1796138600186199952
 for <docs@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 07:23:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=zpaZlRoR;
 spf=pass (domain: gmail.com, ip: 209.85.167.178, mailfrom: twoerner@gmail.com)
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-4af81963f35so8401401b6e.0
        for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 07:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138599; x=1796743399; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IBYNyf/HOlQY3fiB3OlZPH9SGTzQCpq6OWTADXlPsB0=;
        b=zpaZlRoRd+v8GX6spjgV4oxakEyscNDZgh+rtCqLo2PDPsggVQeIFtk8Y/bGqvumxj
         ewthWMZqTt6HgAK6GAXMN3c2/BzLqtQ5yjP5gdWEhighhpY5lxKRg6TQEgqiQ2L6sLE8
         CDGcVquCF2O7tEi1qvPfimKgsYGgAFqA++xL61eCasiUSwE+9IxVEcHMbt39O9XZhOUV
         w0HaacRNjmYht8TObreHltBWG/gfevH7eU5/v/HE5usQ5VD8P6iX1wmOTlmu3DHkqGKF
         OPwoLLF8vC9ZC/ezFOFq0Kvw/VIAjBssQj0q5bly0E2whvT0qxXMYI6Hby1VEXnb9D/E
         6sZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138599; x=1796743399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IBYNyf/HOlQY3fiB3OlZPH9SGTzQCpq6OWTADXlPsB0=;
        b=XK6j97fg22PFbTLRO1iF0XgV+X2BX6Nus9XnKZfC5TTxgLVPDSoX4wKfap0be0MKDP
         C2d+I6jYqNAdWNd0+oSg5P0eMXGDgR7Zc1VWrXYwhaCBzMwfxxp8Hg2n97rc0xlp3sUd
         oa56CUeKrki7oCUx8PY5S+6NIRoXeXLoUhU6N6GaJBLTMGCL02xZkYwgSZouBupgVUzh
         7OtjSSi9Wxwb6qKglWWZXogv+OmsTNsmYux0Lx6AlSiHm2mN04TdTlNg70yMp/+6HTnK
         xdbVksufZ7JD1lffNwiJ0wlwX3/LEPiaQNlIusfUAoletSaGu5gJkDjm+UPOWsIW3vkn
         kKHQ==
X-Gm-Message-State: APuU4Z++OmXIAT/yh7P9W3WusHOuu0R3ZdjO8RVYq6p2hwtFD/R6Y2Zj
	MEpiCae6gTgt4laSZ3etXeYJc59ObwHhffc2yRJmjn40sygnwULs4+ErfcgD1w==
X-Gm-Gg: AZFdTZcr6u4XhsN2kRQuSdiUDwj5jGf9MdJ3PjTq7A0ODAzkNeFuvjgW0/ELzGwgna8
	expoo879vmtQwLNVo4vfGbr8T7hgGN3yaR3gevAfdH43fhU2sYIM3b7nV6X/TuHLn1jHDC/hy69
	drl1J7086YPk2M1ntCe+10UnlmkNu0dAlhA+azgNBJxjsyt7PNDE3iS+LQqzK4s+JLjiVAbGIQF
	B8iTOXnYsp8zdY8hQMDkw0nxAioFU2kxJHtN6WYf3DslDcYc753zlcPaH2FT4B8TxKgO62RPKFR
	Vvd5IAg2tZSFjG7ixwLGwEnDFRcAspZZUUdhLqYZ9huSlKu2wI1Wq8F2TzsPZlKDUPwL6hpN3tu
	q0JMEJ7alIX98GqpLavXj2pED9G0xo47eMouyaHdbfvHIVLlQkuGyS/i+7SxdpZy7A5HNgCvLk0
	jryL4L6cqpIpCFMil9M+efUKn1X45LTUEPUlgmARSOcozJ2OXwwf7vDcvwV4lcXIX6VCVS39it6
	aBOGQK71xNbZKEndcOU8vwPc9Zusjk+zSi+MeTA7FhXjFcnwqr3ZW2ljSQgGX4flXLHGuFtajQe
	8TbICC2SmrC3ymI/xvKwVo7yXON9Q4I1mTP7/slDuscZZMhKjbBWcFKvWj3lWqpI/YsDFesJL/0
	qKetzLYb3YAg+aPqEOIg3hv6bZ+A7Mcg=
X-Received: by 2002:a05:6808:3a0d:b0:4d6:9252:48c9 with SMTP id 5614622812f47-57a0c0a214cmr36198099b6e.53.1796138599084;
        Tue, 01 Dec 2026 07:23:19 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm27818249b6e.1.2026.12.01.07.23.16
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:23:16 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 10/16] security-manual: state the language of the blocks that are not BitBake
Date: Tue,  1 Dec 2026 10:22:43 -0500
Message-ID: <20261201152251.2742634-11-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261201152251.2742634-1-twoerner@gmail.com>
References: <20261201152251.2742634-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 15:23:20 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10869
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 documentation/security-manual/vulnerabilities.rst | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/documentation/security-manual/vulnerabilities.rst b/documentation/security-manual/vulnerabilities.rst
index 38fbd2c7e358..8525464b90a5 100644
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

