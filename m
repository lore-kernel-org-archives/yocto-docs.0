Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12376.1796869211084850685
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FR1k6wXm;
 spf=pass (domain: gmail.com, ip: 209.85.219.53, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921e822b7f1so20865986d6.3
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869210; x=1797474010; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/oFj7SdfV34CJXDqAHidcbfjaupxk6OpwfttJH8bUlo=;
        b=FR1k6wXmrBT7XuQypcYBDuCQqtlz5VCx/+aHrmq70AwPjH6gDRBIl7kvvqn9GwPZ88
         4Lcps2l2lq3A4pQbLKngICUxxftu6qDW+aGyUhu3o0E/rDY4unDXN8IYDQGENJ9DBcTj
         8yXsld9qFKfig/Fy3plHfL8qMVPq4q2yJgEe9dkxjntbtWXoSwxO1hnFRyaLXkA0JmzU
         dgXxCAIG3B25F94YJcU4AaGlwxRsuDXxA7dHQvqWqltGmFNXyiyxyK2Js9ja9v15DXQ6
         U7+poIA6fj9KSlyw1D7r5ZLZBKOr6omgPo1mhDPKf3Q6QI4RdzMFgttd0lsVQKf+Ed/r
         QhhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869210; x=1797474010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/oFj7SdfV34CJXDqAHidcbfjaupxk6OpwfttJH8bUlo=;
        b=YtkO0bxM4tfjqwcPBl6vpmRxvCNFP2g5A00hpnTIcyjWMTDkYQG9RElvnM7ZYErg45
         Azc1vCMNiHO2VeQwnFexCL2Wzx6s+0hd2VjdijaCeL+k/OCgEMAiDSQ72Xy5mxsnCAEz
         dUQrIJc6UUvfvd21OszgVANskLOE28fysrjbTZLomuRhFQ6ZJ8x7DfieuxPF86m+Fdpa
         Ym14/REFJbPcGfOCQaD+oCe5+udlMvw3v3315FEE3WEf1lX/ks6eQ55/2Nq32N15MUSg
         fz5EmnNOOUeN/VrN1YKuENfeEYf6xGFSN9HDc1o67wxLa0fDRMbIdrBnRh+/Vmk5D2KW
         umhA==
X-Gm-Message-State: AB4q+uEJHvjV8/m3OhpfXRPj5zXWQZVaRBVoRoAKXH7rbO/E7ulH4ySq
	zbK4r34K+S2DDjB9MmO2AN1cY04wiH3AHNvmnWPAGp6tLsVQTMdYmaDqz0Ik7Q==
X-Gm-Gg: AZFdTZcbm7FvbRo/1zus0yZp7XeySOVnaoEbcg/lgXA5Oc+Vi9Dbnb+wdC9Z2doGK5+
	rKl/4poz5tAwGIi489MoQvikr6OeOptX65kFpfcpvltWwoA4+xhD4KUcSeqzAhFAyLmyRtskE1/
	QYPLDc694vZvyvK353C1bsVV5uPND1W70p6YOIXQIIrC/z5Bzza7tRQuq/yLKGNqMDeTTIHtiRx
	urYSH9OFqBVaTAQd9MxWqgaF5uIvcYw2fRgpjPIS+xwJh4T0sC2I2jrQxCG1mZyXZomao0sQibY
	WQKFm6t4QU0agKUQpHx2L4IAhjLBgHvyD6VQS0m1p72PXbDtIibBQe8m0nNhzQa3ReMXCGr9NkE
	Y1hjsZzyfi88v2CyfjF62AA4XLpyRQCg3AjX+6mXOEOKvOTWTZR523QwFVvMqPrqvwzx+0CY2AH
	Kc6B9W56x/KmzN+sRHqbeu66xpwI6aaJ2eAjeZ0ZFOZ0T/3sD1qXxPKXsz3ib+o01Xcjmv+FTfB
	wNnzmd7n6Gjan2vKnG0MeiIYcY4UsmU10q+9LWM1rvIqekLFMe602dBVh+YCiohA11EfWZ69DJN
	nDCh05M4KYoHRI0Uft4QJrt23aX1CzvuUJyFv3vX0BJTS11XrOPhuEOMPPa2tOr5SPiDI3CUtwp
	eP0NQV3tFikSzALeKlERR5jcou9uKOhm33xpIuoBRJsZQsAIuKy4h
X-Received: by 2002:a05:6214:250e:b0:921:1090:2dbb with SMTP id 6a1803df08f44-923c36e7630mr76238296d6.22.1796869209852;
        Wed, 09 Dec 2026 18:20:09 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.08
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:08 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 01/18] docs: show the prompt on commands that lack one
Date: Wed,  9 Dec 2026 21:19:37 -0500
Message-ID: <20261210021957.659483-2-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:18 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10935
Content-Type: text/plain; charset="utf-8"

A few commands the reader runs on the host are shown without the "$ "
prompt the manuals use for commands, so they cannot be shown as console
sessions. Add it.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
changes in v2:
- new: lets those commands be shown as console, as asked in review
---
 documentation/dev-manual/qemu.rst      | 4 ++--
 documentation/ref-manual/classes.rst   | 4 ++--
 documentation/ref-manual/variables.rst | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/documentation/dev-manual/qemu.rst b/documentation/dev-manual/qemu.rst
index d7e0b2f2f44f..80cef97c6875 100644
--- a/documentation/dev-manual/qemu.rst
+++ b/documentation/dev-manual/qemu.rst
@@ -208,7 +208,7 @@ using an NFS server.
 
    .. code-block:: none
 
-      runqemu-extract-sdk ./tmp/deploy/images/qemux86-64/core-image-sato-qemux86-64.tar.bz2 test-nfs
+      $ runqemu-extract-sdk ./tmp/deploy/images/qemux86-64/core-image-sato-qemux86-64.tar.bz2 test-nfs
 
 #. *Start QEMU:* Once you have extracted the file system, you can run
    ``runqemu`` normally with the additional location of the file system.
@@ -218,7 +218,7 @@ using an NFS server.
 
    .. code-block:: none
 
-      runqemu qemux86-64 ./test-nfs
+      $ runqemu qemux86-64 ./test-nfs
 
 .. note::
 
diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index 42daa6a3c93f..9e1f5b485ff3 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -456,7 +456,7 @@ the main :ref:`ref-classes-cmake` class by default.
 One use case is the execution of cross-compiled unit tests with CTest on the build
 machine. If ``CMAKE_CROSSCOMPILING_EMULATOR`` is configured::
 
-   cmake --build --target test
+   $ cmake --build --target test
 
 works transparently with QEMU user-mode.
 
@@ -797,7 +797,7 @@ Here is an example that uses this class in an image recipe::
 Here is an example that adds two users named "tester-jim" and "tester-sue" and assigns
 passwords. First on host, create the (escaped) password hash::
 
-   printf "%q" $(mkpasswd -m sha256crypt tester01)
+   $ printf "%q" $(mkpasswd -m sha256crypt tester01)
 
 The resulting hash is set to a variable and used in ``useradd`` command parameters::
 
diff --git a/documentation/ref-manual/variables.rst b/documentation/ref-manual/variables.rst
index 3b15fe32a32a..b99449984603 100644
--- a/documentation/ref-manual/variables.rst
+++ b/documentation/ref-manual/variables.rst
@@ -2944,7 +2944,7 @@ system and gives an overview of their function and contents.
       Here is an example that adds two users named "tester-jim" and "tester-sue" and assigns
       passwords. First on host, create the (escaped) password hash::
 
-         printf "%q" $(mkpasswd -m sha256crypt tester01)
+         $ printf "%q" $(mkpasswd -m sha256crypt tester01)
 
       The resulting hash is set to a variable and used in ``useradd`` command parameters::
 
-- 
2.50.0.173.g8b6f19ccfc3a

