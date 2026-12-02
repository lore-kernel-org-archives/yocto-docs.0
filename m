Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37914.1796223375000110749
 for <docs@lists.yoctoproject.org>;
 Wed, 02 Dec 2026 06:56:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=kqMi9aL7;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 55D291A18E3
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2A7FB6075F
	for <docs@lists.yoctoproject.org>; Wed,  2 Dec 2026 14:56:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 18DFC11EA1BCF;
	Wed, 02 Dec 2026 15:56:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796223372; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=E3Wnmu2Ov/kof3hdEGxZlDilk8YqHAxUSG1qr3wU3qE=;
	b=kqMi9aL7wf4FfylRCiAiZKu74Sq/XASxIY8qlV0Z+Ij4zw02dyp2MHydkr2Hf+tSkcYSeS
	MjFSACu63F3TZpEypNjSkk45fiX8fCt/Axy97DyPU2FMun8sYMVsYz13jtXhpUTqdbM5fw
	ZCWbFPD/iFpn+3j3hj91leR8esd+y9oBF2GSXGOBnZWdaPGVbRaG7I0YO57+NIut/eZJzX
	B2WBhZWkHWCQOrIDIBwaLtQyXy2KsOxvNEKJQyucaK8nb8nJzDzghuSLLQ/LP2sH6MIstT
	V7WAyux7JnevdmpgiPRYLDYWdqi4oyeu7OSyNqvotnFlJ+Ymqpx7SVhL8DDUFw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 02 Dec 2026 15:55:48 +0100
Subject: [PATCH 13/18] docs-wide: rename core/* fragments to oe-core/*
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-layer-conf-changes-v1-13-da34d4c770c6@bootlin.com>
References: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
In-Reply-To: <20261202-layer-conf-changes-v1-0-da34d4c770c6@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=10975;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=DZ8NhJOSfIlDCWE9o9o0ZXwjrEBbrUpMXzXBYqzYGvU=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrEDFu4mrpENg1cpN8ZVOzj2y5PguJ9l9pnkbTW
 9a02SJ2mXOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxAxbgAKCRDRgEFAKaOo
 Nn79D/4lokDCR/7e2nsuGBFFHaQplvuTbyC6remM59yG4o8EFVVdn4v9sdzsZvAPxgvA6rlN5g1
 6KJAP7TpUmwmT7JyTkT9fEqWtTWTRnUdsAT4oQCU2aqhKy4heZVT41I1eDV8FQzRk1GufQd60zf
 r3pn+mqMlzMi5QbccAROe53uAsD4ns5unXmhk7aqUsPfTtWt0qQXNJaM/SUctCk8sZgCMFPAXmT
 7M9dmZYBLBOLsdRl9XDYMFJxU6dkDqYZyZn4sCNO/P8VitYhVb/NyylDvW4D10h7l+n+gmgLLGe
 wu9pOLxv7ZRW7qjQItEXyigizPSJ6tzSDOuXvQwdlDq5wt/dpcSQlNhhVf+lSR05y2kPY8mQdzQ
 vCcf1LVZfk6qaWtvZDzfoNhAWmPSniJEeA7E3z0cjkU60uzEuty6RIs7s/BgVFdENXQ2flm7Ldp
 oUoD7yTvarnx6UHDP/AxIaWYKxtqysgW5IMUKlSUqbpYWJ4OY1imtHV9EQDF3QG0pR6q7ZKu/4v
 vk5xg7qoM0PYVitdaO+XKfA64zmC3vedGbB5aWsnLbJ3dkeff16ggN0iUfpLQYXmrEz3G2tJSsq
 EUuqaTQDDFdOZDFIHEL5ka6MKL0wsyCafO252EuRYRjxrZLPliu6TGgtURrsWcq/q2kgqFkHzg/
 g+i3bcBP+4kCRXw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 02 Dec 2026 14:56:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10900

Rename all the occurrences of core/(*/<fragment>) to oe-core/$1. This is
because upstream layers have been renamed as documented in the 6.2
migration guide.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/brief-yoctoprojectqs/index.rst      |  4 +-
 documentation/dev-manual/poky-manual-setup.rst    |  2 +-
 documentation/ref-manual/classes.rst              |  2 +-
 documentation/ref-manual/fragments.rst            | 60 +++++++++++------------
 documentation/security-manual/vulnerabilities.rst |  4 +-
 5 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/documentation/brief-yoctoprojectqs/index.rst b/documentation/brief-yoctoprojectqs/index.rst
index 45c058c76..6d6800afd 100644
--- a/documentation/brief-yoctoprojectqs/index.rst
+++ b/documentation/brief-yoctoprojectqs/index.rst
@@ -293,7 +293,7 @@ an entire Linux distribution, including the toolchain, from source.
 
     .. code-block:: console
 
-       $ bitbake-config-build enable-fragment core/yocto/root-login-with-empty-password
+       $ bitbake-config-build enable-fragment oe-core/yocto/root-login-with-empty-password
 
     .. note::
 
@@ -307,7 +307,7 @@ an entire Linux distribution, including the toolchain, from source.
        To use such mirrors, enable the
        :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment::
 
-          $ bitbake-config-build enable-fragment core/yocto/sstate-mirror-cdn
+          $ bitbake-config-build enable-fragment oe-core/yocto/sstate-mirror-cdn
 
        The hash equivalence server needs the websockets python module version 9.1
        or later. Debian GNU/Linux 12 (Bookworm) and later, Fedora, CentOS Stream
diff --git a/documentation/dev-manual/poky-manual-setup.rst b/documentation/dev-manual/poky-manual-setup.rst
index ca8539b6b..74dd46dca 100644
--- a/documentation/dev-manual/poky-manual-setup.rst
+++ b/documentation/dev-manual/poky-manual-setup.rst
@@ -122,7 +122,7 @@ an entire Linux distribution, including the toolchain, from source.
 
        .. code-block:: console
 
-         $ bitbake-config-build enable-fragment core/yocto/sstate-mirror-cdn
+         $ bitbake-config-build enable-fragment oe-core/yocto/sstate-mirror-cdn
 
        The hash equivalence server needs the websockets python module version 9.1
        or later. Debian GNU/Linux 12 (Bookworm) and later, Fedora, CentOS Stream
diff --git a/documentation/ref-manual/classes.rst b/documentation/ref-manual/classes.rst
index 7b67ae8cc..42daa6a3c 100644
--- a/documentation/ref-manual/classes.rst
+++ b/documentation/ref-manual/classes.rst
@@ -2728,7 +2728,7 @@ fragment:
 
 .. code-block:: console
 
-   $ bitbake-config-build enable-fragment core/yocto/sbom-cve-check
+   $ bitbake-config-build enable-fragment oe-core/yocto/sbom-cve-check
 
 After building an image, ``sbom-cve-check`` will generate one or more reports in
 the :term:`DEPLOY_DIR_IMAGE` directory depending on the current value of
diff --git a/documentation/ref-manual/fragments.rst b/documentation/ref-manual/fragments.rst
index c5640b826..8c9367ced 100644
--- a/documentation/ref-manual/fragments.rst
+++ b/documentation/ref-manual/fragments.rst
@@ -53,7 +53,7 @@ enabled or disabled.
 
 The :ref:`ref-bitbake-config-build-show-fragment` command is used to show the
 location and value of a fragment. For example, running ``bitbake-config-build
-show-fragment core/yocto/sstate-mirror-cdn`` will show the content of the
+show-fragment oe-core/yocto/sstate-mirror-cdn`` will show the content of the
 :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment.
 
 .. _ref-bitbake-config-build-enable-fragment:
@@ -72,7 +72,7 @@ command, you can determine which fragments can be enabled for your build.
 For example, the following command would enable the
 :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment::
 
-   $ bitbake-config-build enable-fragment core/yocto/sstate-mirror-cdn
+   $ bitbake-config-build enable-fragment oe-core/yocto/sstate-mirror-cdn
 
 .. note::
 
@@ -118,7 +118,7 @@ command. The list of enabled fragments can be obtained with
 For example, the following command disables the
 :ref:`ref-fragments-core-yocto-sstate-mirror-cdn` fragment::
 
-   $ bitbake-config-build disable-fragment core/yocto/sstate-mirror-cdn
+   $ bitbake-config-build disable-fragment oe-core/yocto/sstate-mirror-cdn
 
 Likewise, :term:`Built-in Fragments <Built-in Fragment>` are disabled the
 same way. For example, this would disable the ``machine/qemuarm64`` fragment::
@@ -181,10 +181,10 @@ general.
 
 .. _ref-fragments-core-yocto-sstate-mirror-cdn:
 
-``core/yocto/sstate-mirror-cdn``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto/sstate-mirror-cdn``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto/sstate-mirror-cdn`` :term:`configuration fragment` can be used
+The ``oe-core/yocto/sstate-mirror-cdn`` :term:`configuration fragment` can be used
 to set up :term:`BB_HASHSERVE_UPSTREAM` and :term:`SSTATE_MIRRORS` to use
 pre-built :ref:`shared state cache <overview-manual/concepts:shared state
 cache>` artifacts for standard Yocto build configurations.
@@ -197,19 +197,19 @@ which will depend on your network configuration.
 
 .. _ref-fragments-root-login-with-empty-password:
 
-``core/yocto/root-login-with-empty-password``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto/root-login-with-empty-password``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto/root-login-with-empty-password`` :term:`configuration fragment`
+The ``oe-core/yocto/root-login-with-empty-password`` :term:`configuration fragment`
 can be used to allow to login as the ``root`` user to login without a password
 on the serial console and over SSH.
 
 .. _ref-fragments-core-yocto-sbom-cve-check:
 
-``core/yocto/sbom-cve-check``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto/sbom-cve-check``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto/sbom-cve-check`` :term:`configuration fragment` can be used
+The ``oe-core/yocto/sbom-cve-check`` :term:`configuration fragment` can be used
 to set up the build to use the :ref:`ref-classes-sbom-cve-check` class.
 
 This configuration fragment does multiple things:
@@ -226,10 +226,10 @@ This configuration fragment does multiple things:
 
 .. _ref-fragments-core-yocto-monitor-disk-space:
 
-``core/yocto/monitor-disk-space``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto/monitor-disk-space``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto/monitor-disk-space`` :term:`configuration fragment` can be used
+The ``oe-core/yocto/monitor-disk-space`` :term:`configuration fragment` can be used
 to produce warnings or errors when the disk currently in use during the build
 is out of space, by setting a sensible value for the :term:`BB_DISKMON_DIRS`
 variable. See the definition of :term:`BB_DISKMON_DIRS` for more information.
@@ -243,28 +243,28 @@ the Yocto Project Test Environment Manual.
 
 .. _ref-fragment-core-yocto-autobuilder-autobuilder:
 
-``core/yocto-autobuilder/autobuilder``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto-autobuilder/autobuilder``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto-autobuilder/autobuilder`` fragment defines common variables
+The ``oe-core/yocto-autobuilder/autobuilder`` fragment defines common variables
 used in builds started by the Yocto Project Autobuilder.
 
 .. _ref-fragment-core-yocto-autobuilder-autobuilder-resource-constraints:
 
-``core/yocto-autobuilder/autobuilder-resource-constraints``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto-autobuilder/autobuilder-resource-constraints``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto-autobuilder/autobuilder`` fragment defines variables for
+The ``oe-core/yocto-autobuilder/autobuilder`` fragment defines variables for
 limiting the resources used by the Yocto Project Autobuilder during builds. For
 more details on how to limit resources, see the :doc:`/dev-manual/limiting-resources`
 section of the Yocto Project Development Tasks Manual.
 
 .. _ref-fragment-core-yocto-autobuilder-multilib-mips64-n32:
 
-``core/yocto-autobuilder/multilib-mips64-n32``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto-autobuilder/multilib-mips64-n32``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto-autobuilder/multilib-mips64-n32`` fragment enables
+The ``oe-core/yocto-autobuilder/multilib-mips64-n32`` fragment enables
 tri-architecture :ref:`multilib <dev-manual/libraries:Combining Multiple
 Versions of Library Files into One Image>` configurations for :wikipedia:`MIPS64
 <MIPS_architecture>` machines, which includes ``mips64-n32``, ``mips64``, and
@@ -272,20 +272,20 @@ Versions of Library Files into One Image>` configurations for :wikipedia:`MIPS64
 
 .. _ref-fragment-core-yocto-autobuilder-multilib-x86-lib32:
 
-``core/yocto-autobuilder/multilib-x86-lib32``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto-autobuilder/multilib-x86-lib32``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto-autobuilder/multilib-x86-lib32`` fragment enables
+The ``oe-core/yocto-autobuilder/multilib-x86-lib32`` fragment enables
 :ref:`multilib <dev-manual/libraries:Combining Multiple Versions of Library
 Files into One Image>` configurations for supporting 32-bit libraries on 64-bit
 :wikipedia:`X86 <X86>` builds.
 
 .. _ref-fragment-core-yocto-autobuilder-multilib-x86-lib64:
 
-``core/yocto-autobuilder/multilib-x86-lib64``
-^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
+``oe-core/yocto-autobuilder/multilib-x86-lib64``
+^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
 
-The ``core/yocto-autobuilder/multilib-x86-lib64`` fragment enables
+The ``oe-core/yocto-autobuilder/multilib-x86-lib64`` fragment enables
 :ref:`multilib <dev-manual/libraries:Combining Multiple Versions of Library
 Files into One Image>` configurations for supporting 64-bit libraries on 32-bit
 :wikipedia:`X86 <X86>` builds.
diff --git a/documentation/security-manual/vulnerabilities.rst b/documentation/security-manual/vulnerabilities.rst
index 38fbd2c7e..04c3fcbcf 100644
--- a/documentation/security-manual/vulnerabilities.rst
+++ b/documentation/security-manual/vulnerabilities.rst
@@ -33,11 +33,11 @@ Directory`:
 
 .. code-block:: console
 
-   $ bitbake-config-build enable-fragment core/yocto/sbom-cve-check
+   $ bitbake-config-build enable-fragment oe-core/yocto/sbom-cve-check
 
 Or add the following statement to a :term:`configuration file`::
 
-   OE_FRAGMENTS += "core/yocto/sbom-cve-check"
+   OE_FRAGMENTS += "oe-core/yocto/sbom-cve-check"
 
 This will enable the :ref:`ref-classes-sbom-cve-check` class and set the
 recommended settings to use it.

-- 
2.56.0

