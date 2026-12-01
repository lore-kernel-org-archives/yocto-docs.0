Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13174.1796138593131981229
 for <docs@lists.yoctoproject.org>;
 Tue, 01 Dec 2026 07:23:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=A6oD2mDK;
 spf=pass (domain: gmail.com, ip: 209.85.160.53, mailfrom: twoerner@gmail.com)
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4ada9579947so7303603fac.1
        for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 07:23:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138592; x=1796743392; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2DRvxoTXE1bo8e/xTlwvwbaTxpv/xD7uzKSSPzqBX1c=;
        b=A6oD2mDKLepsOvdWrBIeCHvS+ee8vL3aWbHbeHFqzq0vVdkAUErsRAYM2LI752PIL2
         zH9VjXpOQjzFeaa2FKRWn7pXeXPE8afbFxoweA8uLKeumJfD3EeEh4/y1cSoDYzbV4qv
         nichyw4Phj6oEdX4/lD4RM3N6sNhB7u+9Iv0fhShXxUAm59Wq+rAbGuVAMGZ0DaA6TQY
         pgIWYZ4A5y4u+tN170km4eMXC/0t17s5JxbNUjRcd6XJ1jLc1hG4JdWb84cYiyQBgArc
         Tn5fztfOO3381xsLYe+KO4Inmy5ooLekQseLgAy28rHBQ3VZVLb0bYsJQh86fsAJm1CN
         EKTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138592; x=1796743392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2DRvxoTXE1bo8e/xTlwvwbaTxpv/xD7uzKSSPzqBX1c=;
        b=2GOIx8cudTmdv2kwLbX3AMIEYvy5Xh7/tnViehX9xTDPdYCv5U1/cN/c26iBSL+/iR
         JToYm7ycYdQc9No/n2eUXEYr7EyfwjGPYlmei9iBuXlVQkILPZ9UAekChR6z7wZxiNyq
         EdVGMaPV4SWaSUEkQqog9mj0EZX6e81XnwaymmW72ulujOmPo5h6fx8p7gl2o9KOICJV
         ZhkpiojYFvGAqcYxsYpgDDNOILj5SZ9HNJYXfiQUCHEMkse2x4M/ixUTT3q3Sgc0nVhL
         CX8mvLdFfUhz6XsE5Xq5p8c0+RacTUwomqN/zFQ01RPhr/4iAeH58oo5WnmLWEAyXAaW
         3DJQ==
X-Gm-Message-State: APuU4Z96f+w7j1tcb2/NYId3dwaaGmVE37wuxjSkkxxraGCQTC4ue7h7
	eQhqtqBatMi9xg9m3FlhhuG2GWW7H/st8byJt982MNKdCN+6TxdHWTda+pR2SQ==
X-Gm-Gg: AZFdTZeJ1fiIg7lPqEUz7U9jYGHCoCkNcw3r8KCYYezogEdb8MgbNFvEqmZSlaYAa8x
	gwgIz/i3xr/sl7x3TzIiny9PNPsKVM9bHuFZ4vZYLMRpdYRg/P4Kx0fIX67GHRx1Ay+tvt3vloN
	maykv1gucK9UxKzdIL52mQ7mXE2XjIIptv8PsrK9GCKWosF/hvWpgySZEDnSMMnfBHtuK9PXkU0
	2CB+0a4Lg8TfFo30tiboZJN93WIcxvkqDHwZGF1QX4xU2Wm9IRhLeH6uOylatoze5mwUycgrYhC
	OcehQ+aelWtgOed3L+RNEH9ZLh7458YqGKcwphUVWwbSysuqZ0UPvy0ZEt79IhiISsUjTGIg524
	5dCDRflXvQVSNLMsMuplRzx2IlB/1z2lS7MxyfY2nOb4/Bfz2eqPzKVeJ5mPkS8UToN50x/42ZQ
	rl6vV5FLZC4e4VO2onqjPNzLFtQJlwO787Q9nmoFOboSo1/c/exmBdmuC2d+Q/W9CDNFdrOmjEw
	SyXBX/3S0K4SziP5fwQJPWIVzqd4oK4d44EzaugvqGGmnEdj5seXemFjVVnMt1p+QpRxusHmNqn
	eqsQE6jn+QihYGHyAWgj6WghNK5GXp9y6Fo91ZXHCjRp/eCB6jim1dy3g/G9LqsLx+ZkXmOiBUY
	dKa5hDOtBJ7/3m4F1DRS/cFroxn+GJFXRc+stQKsflrUp8gJ+zzdS
X-Received: by 2002:a05:6808:178c:b0:53a:2f73:29ff with SMTP id 5614622812f47-57a0771527dmr39036254b6e.6.1796138591747;
        Tue, 01 Dec 2026 07:23:11 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a31929223sm27818249b6e.1.2026.12.01.07.23.10
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:23:10 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH 07/16] overview-manual: state the language of the blocks that are not BitBake
Date: Tue,  1 Dec 2026 10:22:40 -0500
Message-ID: <20261201152251.2742634-8-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261201152251.2742634-1-twoerner@gmail.com>
References: <20261201152251.2742634-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 01 Dec 2026 15:23:21 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10866
Content-Type: text/plain; charset="utf-8"

The manuals are moving to a default of bitbake for code blocks, so a
BitBake block needs no language and every other block needs one. This
gives the blocks in this manual that are not BitBake their language.

AI-Generated: codex/claude-opus 5.5 (xhigh)
Signed-off-by: Trevor Woerner <twoerner@gmail.com>
---
 documentation/overview-manual/concepts.rst    | 48 ++++++++++++++-----
 .../development-environment.rst               |  8 +++-
 2 files changed, 42 insertions(+), 14 deletions(-)

diff --git a/documentation/overview-manual/concepts.rst b/documentation/overview-manual/concepts.rst
index 1e9c6d3a6f0b..007d4ec8c6ce 100644
--- a/documentation/overview-manual/concepts.rst
+++ b/documentation/overview-manual/concepts.rst
@@ -63,7 +63,9 @@ This section briefly introduces BitBake. If you want more information on
 BitBake, see the :doc:`BitBake User Manual <bitbake:index>`.
 
 To see a list of the options BitBake supports, use either of the
-following commands::
+following commands:
+
+.. code-block:: console
 
    $ bitbake -h
    $ bitbake --help
@@ -73,7 +75,9 @@ The most common usage for BitBake is ``bitbake recipename``, where
 to as the "target"). The target often equates to the first part of a
 recipe's filename (e.g. "foo" for a recipe file named ``foo_1.3.0.bb``).
 So, to process the ``matchbox-desktop_1.2.3.bb`` recipe file, you might
-type the following::
+type the following:
+
+.. code-block:: console
 
    $ bitbake matchbox-desktop
 
@@ -913,7 +917,9 @@ list of files for ``${PN}-dev``, also defined in :oe_git:`bitbake.conf
 
 The paths in this list must be *absolute* paths from the point of view of the
 root filesystem on the target, and must *not* make a reference to the variable
-:term:`D` or any :term:`WORKDIR` related variable. A correct example would be::
+:term:`D` or any :term:`WORKDIR` related variable. A correct example would be:
+
+.. code-block:: text
 
   ${sysconfdir}/foo.conf
 
@@ -930,7 +936,9 @@ package.
 .. note::
 
   To find out which package installs a file, the ``oe-pkgdata-util``
-  command-line utility can be used::
+  command-line utility can be used:
+
+  .. code-block:: console
 
     $ oe-pkgdata-util find-path '/etc/fstab'
     base-files: /etc/fstab
@@ -1057,13 +1065,17 @@ the image. The formats used for the root filesystem depend on the
 support compression.
 
 As an example, a dynamically created task when creating a particular
-image type would take the following form::
+image type would take the following form:
+
+.. code-block:: text
 
    do_image_type
 
 So, if the type
 as specified by the :term:`IMAGE_FSTYPES` were ``ext4``, the dynamically
-generated task would be as follows::
+generated task would be as follows:
+
+.. code-block:: text
 
    do_image_ext4
 
@@ -1456,7 +1468,9 @@ compiler is what BitBake uses to compile source files when creating the target
 image. You can think of it simply as an automatically generated
 cross-compiler that is used internally within BitBake only.
 
-The chain of events that occurs when the standard toolchain is bootstrapped::
+The chain of events that occurs when the standard toolchain is bootstrapped:
+
+.. code-block:: text
 
    gcc -> virtual/cross-binutils -> linux-libc-headers -> virtual/cross-cc -> libgcc-initial -> virtual/libc -> libgcc -> virtual/compilerlibs
 
@@ -1505,7 +1519,9 @@ Host.
    can take advantage of pre-built images that ship with the Yocto
    Project and already contain cross-development toolchain installers.
 
-Here is the bootstrap process for the relocatable toolchain::
+Here is the bootstrap process for the relocatable toolchain:
+
+.. code-block:: text
 
    gcc -> virtual/cross-binutils -> linux-libc-headers -> virtual/cross-cc -> libgcc-initial -> virtual/libc -> gcc-cross-canadian/clang-cross-canadian
 
@@ -2252,7 +2268,9 @@ which is integrating ``sayhello`` in our root file system:
 #.  Add ``sayhello`` to :term:`IMAGE_INSTALL` to integrate it into
     the root file system
 
-The contents of ``libhello/Makefile`` are::
+The contents of ``libhello/Makefile`` are:
+
+.. code-block:: make
 
    LIB=libhello.so
 
@@ -2280,7 +2298,9 @@ The contents of ``libhello/Makefile`` are::
    and ``CFLAGS`` as BitBake will set them as environment variables according
    to your build configuration.
 
-The contents of ``libhello/hellolib.h`` are::
+The contents of ``libhello/hellolib.h`` are:
+
+.. code-block:: c
 
    #ifndef HELLOLIB_H
    #define HELLOLIB_H
@@ -2289,7 +2309,9 @@ The contents of ``libhello/hellolib.h`` are::
 
    #endif
 
-The contents of ``libhello/hellolib.c`` are::
+The contents of ``libhello/hellolib.c`` are:
+
+.. code-block:: c
 
    #include <stdio.h>
 
@@ -2312,7 +2334,9 @@ The contents of ``sayhello/Makefile`` are:
    clean:
       rm -rf $(EXEC) *.o
 
-The contents of ``sayhello/sayhello.c`` are::
+The contents of ``sayhello/sayhello.c`` are:
+
+.. code-block:: c
 
    #include <hellolib.h>
 
diff --git a/documentation/overview-manual/development-environment.rst b/documentation/overview-manual/development-environment.rst
index 920908577cc4..bdfeaf3b528c 100644
--- a/documentation/overview-manual/development-environment.rst
+++ b/documentation/overview-manual/development-environment.rst
@@ -400,7 +400,9 @@ local working area (also called a branch) that tracks a specific
 development branch from the upstream source Git repository. In other
 words, you can define your local Git environment to work on any
 development branch in the repository. To help illustrate, consider the
-following example Git commands::
+following example Git commands:
+
+.. code-block:: console
 
    $ cd ~
    $ git clone https://git.yoctoproject.org/yocto-docs -b &DISTRO_NAME_NO_CAP;
@@ -439,7 +441,9 @@ create and check out a local working Git branch based on a tag name. When
 you do this, you get a snapshot of the Git repository that reflects the
 state of the files when the change was made associated with that tag.
 The most common use is to check out a working branch that matches a
-specific Yocto Project release. Here is an example::
+specific Yocto Project release. Here is an example:
+
+.. code-block:: console
 
    $ cd ~
    $ git clone https://git.yoctoproject.org/yocto-docs
-- 
2.50.0.173.g8b6f19ccfc3a

