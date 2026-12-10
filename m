Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12335.1796869224620111338
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 18:20:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Qnnaj4br;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: twoerner@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921ddd1c983so1354286d6.2
        for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 18:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869224; x=1797474024; darn=lists.yoctoproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2+txyoe58wIwIHFUPc2hqbq7HxGdD1YtKvzKXQ0rdBo=;
        b=Qnnaj4brj5WVIKV4VoOhyMNiYrdZu8FQZ0nyyeEKPOMeaPzj4nSlCLb7NFDK53V0P0
         hdrWzJ7EvXas3R/YioCBCwHUgiujNqcSjADqXBJu8asidrPtPObqiarnC+0I9ynSOlf4
         s6B0igObUS52O9n6rg83zhJcBBiH1SjVNCSsXBESYuZSXs/SDuKrhRQLxeOITPbVFMwp
         T+hR2b8Qh63D1hFFzalRnJUd7b8Sza4LzgtWmcQxoWxvy8hzyMeU/vQDXjmUrG28a9h/
         5nvoaL6UBrpOUKyaiiG/e7A8l6JDnfuicvO1PkQpPfnLDkR76OH2qvmZp1ns5uiz7r5I
         LloQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869224; x=1797474024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2+txyoe58wIwIHFUPc2hqbq7HxGdD1YtKvzKXQ0rdBo=;
        b=rKl7jnNakEpS7/uT9soOOhwtsjF7I+RWNvvqjsv/guZoLQt7254pHEPZekAeH2mbDb
         gDw4oy/FSbZYew7AyGbzd/94CJ4+7CsXs+oRk1iNIc3smMCzWcSxo+WjalhLhVZ5cTpK
         35cNMEaFT/B4ehZWXQYWQF53NKSz1Fco48aaUJ43Wf0Ui23bKDgtUKawhctr2tPAyAnE
         quuMSM0qs4ypd3APA0p8efdibxNrsAY6toUzYoTCzSEhu/1VU/5HJ5QvhXohziZLZZc0
         3eTJgpux9p16fFiG0MZJ/hGWrCSlZyTwPdF4P631M2OnA6uQ8fEiPQXhyjnhDBYTi0ca
         XncQ==
X-Gm-Message-State: AB4q+uH3BaGcJXOc5zIEYVEwt/jMkZfIfHuwE9rr/k3O4XQADJFZiscy
	SKa1+CR+zY4kNBJm5ee1kcvl7DzJhsWYkgSWrMyn9VnFQsvjiuGC1O/rr3P1Dw==
X-Gm-Gg: AZFdTZcVG0QAdBOBbhMdLhRsak9WXbksJgD2KGurJCABHSc+ayEO56ddaNKLOOSO5Cq
	ZPKow9FONZguhCX5Pfq51MAifAm28RQKzET6hJFdgTq9AhpJi2Lq3/nRYg9hExkmGgFgyKVu+EW
	FgJsb54RjEw0YRS3OX47gcRq6Be8/8mkAFNj3RVYdm8R+h/0tcG/CWwAlvIAnPaDvXzUuyFQilv
	nXnz3W8fZ6A0wamIFjaiVd9Tkh+DYyvXl5Qj0gphlWd6c1zZ7Y2nMjtCi+fu7R+rbVQYQGDujKQ
	sQSNlqj7P+iMaACIcmZbdncwul8ZZeWeY1WqKRi6LTw68DiDJsDyMg5ehNW9Q2vPo3IPTx0oOdW
	cdQyc0PYHTKwOADXdb6562zR+x1SvqBf4z+pyEjSRmhL584DmTFu7y/RM6ffXRLMWM23r5sFlS3
	4Ev0IL6XO2/dynLTDeqmrU0Qu4aZm+VSYPOsz/IEBe2U3Ybj0gRm5KuoovL6NWWWmvViahMr6tY
	JEN6/6bfJWn009Bj2NcWq8oPPWZCBBKPfakDl/qu1Xo72+zrxEAwrkVuo4Ar1SZNo3waHLLds4K
	aIu9eqh5J1bKTSsLOWD3FqLnrc2CAXa6kckVxVftAkRwwjg5wAS6Sfr629OySOTftuIEucfq+FK
	b9IQRVYJO9y1ZNZMqBBJlSnjz49ob8K4=
X-Received: by 2002:a05:6214:2f0c:b0:921:aecb:1107 with SMTP id 6a1803df08f44-923c371b527mr69858776d6.49.1796869223598;
        Wed, 09 Dec 2026 18:20:23 -0800 (PST)
Return-Path: <twoerner@gmail.com>
Received: from localhost.localdomain (pppoe-209-91-167-254.vianet.ca. [209.91.167.254])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c31570f4sm31500196d6.23.2026.12.09.18.20.22
        for <docs@lists.yoctoproject.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:20:22 -0800 (PST)
From: Trevor Woerner <twoerner@gmail.com>
To: docs@lists.yoctoproject.org
Subject: [PATCH v2 09/18] overview-manual: state the language of the blocks that are not BitBake
Date: Wed,  9 Dec 2026 21:19:45 -0500
Message-ID: <20261210021957.659483-10-twoerner@gmail.com>
X-Mailer: git-send-email 2.51.3
In-Reply-To: <20261210021957.659483-1-twoerner@gmail.com>
References: <20261210021957.659483-1-twoerner@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 10 Dec 2026 02:20:29 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10943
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

