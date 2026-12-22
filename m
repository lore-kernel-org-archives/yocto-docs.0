Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72055.1797935882603692187
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=P3vTynzb;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2D1511A1BAC
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E6C74602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 08F91103C2050;
	Tue, 22 Dec 2026 11:37:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935880; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ednRaEbkQxwv5ADFVA3cKM6Ij0fEujTNW/cgrzv53g8=;
	b=P3vTynzbKj434qHiqW5ppw2b2rAqY3ydjIZeu+TvEE+niiZ+LRA8XVSoGWoee7nSET9gxO
	CtNLH3+6+AE1KIO5Vc4P3dZ5TPF/foNt/ZCbU1PsyyDPJBIblF1rgjqZ9bKWLkYfsYl3j5
	arSba3YThpnrthk7iHJWqEAno1uJLmkaY3yJZQrSDRr/3Q5PCJosOw2UaB0a0x90K2gpdV
	kJOMde4hhu/MnCjF1WjD7TJGSPqIlE7/r/hfeldJQCHkD+X0yqUEzo2MQoTtRlDJi106kL
	R/w+UeLvMUWzYq6x9BKfTjYmvCp9d256Drh4Ny1E0AjLIzQLpehoh9kdJg36Ug==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 22 Dec 2026 11:37:51 +0100
Subject: [PATCH v2 3/5] docs-wide: tag sections
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-tags-v2-3-b3ed6dc62604@bootlin.com>
References: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
In-Reply-To: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=45933;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=iiJUGtx/+QpyEL52SgOJlNT5h/GfQ4tDXRBVC4KS4vE=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlMA66dJZOep78gkVJXnDkdu+gbYkRW9b5EIl
 sRdqhKe0L+JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypTAAAKCRDRgEFAKaOo
 NgAhEACwJ4C3x2CUY4v2Nu14KgXLh+2WdHjWDgAm/t9LGOTUFusnftaJrg9I5IqXgR+1Yj9z78U
 0DuK8quCM0w3w82RVx7E05MF27EsAVyusTORMmtYZixhd9jZ7mwprQ6Q/cAHh/lCWcdlQnuFfuW
 Tk6UfVAccgNq5X6tOLRiy6EL347M9Y/0wakRJBVXtCQ48ZJlupKWloeBPmqCu95Bir3Gi2bgqci
 2+B8FMIoWFQyIjW7c0O4lX+MDFpXusrcduoZ8T7tmWqG2/45TklJn1Vmjh/mzkspJCMJ4Yc7o5D
 6KrV7Dq5F83IQ5foF56Lv7ckD557Ck5fEvRfAI9W4HsCi+kq5cgGnsQrrU46m/lD7S9Ix3ZGRrp
 vXo2J7DNbl+0qz5VnhZQxiBXsUgTWpRO7cH0YN5HgoXMRBr0Te5cz0sNT/eTBT9i6UXn8OIqnsT
 0pIvf0S0nB5Oa0gw7/4heqTT58r5Q+OwJ6D5MgdL7IXYaTSh+4Av+wlnHxLfDfhRsJ+9+3tubtF
 m+Y3pLfFPfJFDwfSE6yc3oQLH2Me6LXR5DEFHqEX+ICPV0xS6PmveNhSvO3TPX4I4n4tO05L8QB
 Kiz+wYwjd2z8Z6reQblYTJu7G9oLMscRfAIlQ2AXtjeNWZ2CxmUuQSJeawVt/6QdaRt71qvikjc
 lPFSG+0CgI8BhtA==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10989

Make use of the sphinx-tags extension to tag section with category.

After this commit, the following tags (with appearance count) are created:

- app-dev (2)
- bitbake (1)
- build-configuration (7)
- cli-tool (8)
- config-fragments (2)
- contributing (6)
- conventions (3)
- core-api (1)
- debugging (7)
- devtool (3)
- distro (1)
- fakeroot (1)
- flashing (2)
- governance (4)
- hash-equivalence (2)
- host-configuration (12)
- image-customization (2)
- libraries (2)
- license-compliance (2)
- linux-kernel (1)
- multiconfig (1)
- oe-concepts (6)
- packaging (1)
- profiling (1)
- pseudo (1)
- qemu (1)
- release-process (2)
- reproducibility (1)
- runtime-testing (2)
- sdk (1)
- security (7)
- sstate (3)
- target-configuration (5)
- toolchains (4)
- wic (2)

The rationale was to create distinctive tags that could allow sections
from different parts of the documentation to be linked together.

Some tags only have one count: those still improve discoverability when
looking at the tags overview page.

Tags are only compatible with the regular HTML build (not
singlehtml or epub). For that reason use the .. only directive to show
them only for splithtml.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 documentation/bitbake.rst                                            | 4 ++++
 documentation/contributor-guide/ai-assisted-contribution-policy.rst  | 4 ++++
 documentation/contributor-guide/identify-component.rst               | 4 ++++
 documentation/contributor-guide/recipe-style-guide.rst               | 4 ++++
 documentation/contributor-guide/report-defect.rst                    | 4 ++++
 documentation/contributor-guide/submit-changes.rst                   | 4 ++++
 documentation/conventions.rst                                        | 4 ++++
 documentation/dev-manual/bblock.rst                                  | 3 +++
 documentation/dev-manual/bmaptool.rst                                | 4 ++++
 documentation/dev-manual/build-quality.rst                           | 3 +++
 documentation/dev-manual/building.rst                                | 3 +++
 documentation/dev-manual/creating-fragments.rst                      | 4 ++++
 documentation/dev-manual/custom-distribution.rst                     | 4 ++++
 documentation/dev-manual/custom-template-configuration-directory.rst | 3 +++
 documentation/dev-manual/customizing-images.rst                      | 3 +++
 documentation/dev-manual/debugging.rst                               | 3 +++
 documentation/dev-manual/development-shell.rst                       | 3 +++
 documentation/dev-manual/device-manager.rst                          | 3 +++
 documentation/dev-manual/devtool.rst                                 | 4 ++++
 documentation/dev-manual/disk-space.rst                              | 4 ++++
 documentation/dev-manual/efficiently-fetching-sources.rst            | 3 +++
 documentation/dev-manual/error-reporting-tool.rst                    | 3 +++
 documentation/dev-manual/external-scm.rst                            | 3 +++
 documentation/dev-manual/external-toolchain.rst                      | 4 ++++
 documentation/dev-manual/gobject-introspection.rst                   | 3 +++
 documentation/dev-manual/hashequivserver.rst                         | 4 ++++
 documentation/dev-manual/init-manager.rst                            | 4 ++++
 documentation/dev-manual/layers.rst                                  | 3 +++
 documentation/dev-manual/libraries.rst                               | 3 +++
 documentation/dev-manual/licenses.rst                                | 3 +++
 documentation/dev-manual/limiting-resources.rst                      | 4 ++++
 documentation/dev-manual/multiconfig.rst                             | 4 ++++
 documentation/dev-manual/new-machine.rst                             | 3 +++
 documentation/dev-manual/new-recipe.rst                              | 3 +++
 documentation/dev-manual/packages.rst                                | 3 +++
 documentation/dev-manual/poky-manual-setup.rst                       | 4 ++++
 documentation/dev-manual/prebuilt-libraries.rst                      | 3 +++
 documentation/dev-manual/python-development-shell.rst                | 3 +++
 documentation/dev-manual/qemu.rst                                    | 4 ++++
 documentation/dev-manual/quilt.rst                                   | 3 +++
 documentation/dev-manual/sbom.rst                                    | 4 ++++
 documentation/dev-manual/speeding-up-build.rst                       | 3 +++
 documentation/dev-manual/sstate-mirrors-setup.rst                    | 4 ++++
 documentation/dev-manual/start.rst                                   | 4 ++++
 documentation/dev-manual/temporary-source-code.rst                   | 4 ++++
 documentation/dev-manual/upgrading-recipes.rst                       | 3 +++
 documentation/dev-manual/wayland.rst                                 | 3 +++
 documentation/dev-manual/wic.rst                                     | 3 +++
 documentation/dev-manual/x32-psabi.rst                               | 3 +++
 documentation/governance/history.rst                                 | 4 ++++
 documentation/governance/leadership.rst                              | 4 ++++
 documentation/kernel-dev/index.rst                                   | 4 ++++
 documentation/overview-manual/concepts.rst                           | 4 ++++
 documentation/overview-manual/development-environment.rst            | 4 ++++
 documentation/overview-manual/yp-intro.rst                           | 4 ++++
 documentation/profile-manual/index.rst                               | 4 ++++
 documentation/ref-manual/devtool-reference.rst                       | 4 ++++
 documentation/ref-manual/fragments.rst                               | 4 ++++
 documentation/ref-manual/kickstart.rst                               | 4 ++++
 documentation/ref-manual/layers.rst                                  | 4 ++++
 documentation/ref-manual/library-functions.rst                       | 4 ++++
 documentation/ref-manual/release-process.rst                         | 4 ++++
 documentation/ref-manual/yocto-project-supported-features.rst        | 4 ++++
 documentation/sdk-manual/index.rst                                   | 4 ++++
 documentation/security-manual/build-process-security.rst             | 4 ++++
 documentation/security-manual/read-only-rootfs.rst                   | 3 +++
 documentation/security-manual/securing-images.rst                    | 3 +++
 documentation/security-manual/sstate-signing.rst                     | 4 ++++
 documentation/security-manual/vulnerabilities.rst                    | 3 +++
 documentation/security-reference/index.rst                           | 4 ++++
 documentation/security-reference/security-team.rst                   | 4 ++++
 documentation/test-manual/ptest.rst                                  | 4 ++++
 documentation/test-manual/reproducible-builds.rst                    | 4 ++++
 documentation/test-manual/runtime-testing.rst                        | 3 +++
 documentation/test-manual/test-process.rst                           | 4 ++++
 documentation/toaster-manual/index.rst                               | 4 ++++
 76 files changed, 274 insertions(+)

diff --git a/documentation/bitbake.rst b/documentation/bitbake.rst
index c9ce8a0fd..8e800dcc3 100644
--- a/documentation/bitbake.rst
+++ b/documentation/bitbake.rst
@@ -17,3 +17,7 @@ Today, BitBake is the primary build tool of OpenEmbedded based projects, such as
 the Yocto Project.
 
 The BitBake documentation can be found :doc:`here <bitbake:index>`.
+
+.. only:: builder_html
+
+   .. tags:: bitbake
diff --git a/documentation/contributor-guide/ai-assisted-contribution-policy.rst b/documentation/contributor-guide/ai-assisted-contribution-policy.rst
index f9bf07535..4e175393f 100644
--- a/documentation/contributor-guide/ai-assisted-contribution-policy.rst
+++ b/documentation/contributor-guide/ai-assisted-contribution-policy.rst
@@ -201,3 +201,7 @@ the project's `Code of Conduct`_ policy.
 
 .. _Linux Foundation Generative AI Policy: https://www.linuxfoundation.org/legal/generative-ai
 .. _Code of Conduct: https://www.yoctoproject.org/code-of-conduct
+
+.. only:: builder_html
+
+   .. tags:: contributing, conventions
diff --git a/documentation/contributor-guide/identify-component.rst b/documentation/contributor-guide/identify-component.rst
index 3fbd9553e..e263e6494 100644
--- a/documentation/contributor-guide/identify-component.rst
+++ b/documentation/contributor-guide/identify-component.rst
@@ -20,3 +20,7 @@ If the issue is in the core metadata layer (OpenEmbedded-Core) or in BitBake,
 issues can be reported in the :yocto_bugs:`Yocto Project Bugzilla <>`. The
 :yocto_lists:`yocto </g/yocto>` mailing list is a general "catch-all" location
 where questions can be sent if you can't work out where something should go.
+
+.. only:: builder_html
+
+   .. tags:: contributing
diff --git a/documentation/contributor-guide/recipe-style-guide.rst b/documentation/contributor-guide/recipe-style-guide.rst
index 76671e7f8..b699fdac0 100644
--- a/documentation/contributor-guide/recipe-style-guide.rst
+++ b/documentation/contributor-guide/recipe-style-guide.rst
@@ -452,3 +452,7 @@ you can use `Git` configuration settings:
 
 .. note::
    Patches generated or updated by ``devtool`` are created with no signature.
+
+.. only:: builder_html
+
+   .. tags:: contributing, conventions
diff --git a/documentation/contributor-guide/report-defect.rst b/documentation/contributor-guide/report-defect.rst
index 8ef133b84..20dffec6d 100644
--- a/documentation/contributor-guide/report-defect.rst
+++ b/documentation/contributor-guide/report-defect.rst
@@ -65,3 +65,7 @@ medium and long term. We do encourage people to file bugs so issues are
 at least known about. It helps other users when they find somebody having
 the same issue as they do, and an issue that is unknown is much less likely
 to ever be fixed!
+
+.. only:: builder_html
+
+   .. tags:: contributing
diff --git a/documentation/contributor-guide/submit-changes.rst b/documentation/contributor-guide/submit-changes.rst
index da15c3cb7..4453ab175 100644
--- a/documentation/contributor-guide/submit-changes.rst
+++ b/documentation/contributor-guide/submit-changes.rst
@@ -976,3 +976,7 @@ branches in both the "openembedded-core" and "meta-yocto" repositories.
 Other layers may have similar testing branches but there is no formal
 requirement or standard for these so please check the documentation for the
 layers you are contributing to.
+
+.. only:: builder_html
+
+  .. tags:: contributing
diff --git a/documentation/conventions.rst b/documentation/conventions.rst
index 3bba4223a..5354be717 100644
--- a/documentation/conventions.rst
+++ b/documentation/conventions.rst
@@ -54,3 +54,7 @@ command:
 
    # This is a comment, not a command to run as root.
    $ bitbake core-image-minimal
+
+.. only:: builder_html
+
+   .. tags:: conventions
diff --git a/documentation/dev-manual/bblock.rst b/documentation/dev-manual/bblock.rst
index 59207383e..efd79367c 100644
--- a/documentation/dev-manual/bblock.rst
+++ b/documentation/dev-manual/bblock.rst
@@ -145,3 +145,6 @@ the following:
   SIGGEN_LOCKEDSIGS_x86_64 += "python3-native:do_create_manifest:24f0abbec221d27bbb2909b6e846288b12cab419f1faf9f5006ed80423d37e28"
   SIGGEN_LOCKEDSIGS_x86_64 += "python3-native:do_addto_recipe_sysroot:bcb6a1905f113128de3f88d702b706befd6a786267c045ee82532759a7c214d7"
 
+.. only:: builder_html
+
+   .. tags:: host-configuration, cli-tool
diff --git a/documentation/dev-manual/bmaptool.rst b/documentation/dev-manual/bmaptool.rst
index 496b5b4ab..fc63a1541 100644
--- a/documentation/dev-manual/bmaptool.rst
+++ b/documentation/dev-manual/bmaptool.rst
@@ -76,3 +76,7 @@ For help on the ``bmaptool`` command, use the following command:
    is simply a transitional package which exists solely to
    ensure backward compatibility and smooth upgrades from
    older installations.
+
+.. only:: builder_html
+
+   .. tags:: cli-tool, flashing
diff --git a/documentation/dev-manual/build-quality.rst b/documentation/dev-manual/build-quality.rst
index 77a7c812f..c4f341abc 100644
--- a/documentation/dev-manual/build-quality.rst
+++ b/documentation/dev-manual/build-quality.rst
@@ -414,3 +414,6 @@ Here is a sample screenshot of the interface:
 .. image:: figures/buildhistory-web.png
    :width: 100%
 
+.. only:: builder_html
+
+   .. tags:: cli-tool, build-configuration
diff --git a/documentation/dev-manual/building.rst b/documentation/dev-manual/building.rst
index 0bb8033a1..9d09b6fef 100644
--- a/documentation/dev-manual/building.rst
+++ b/documentation/dev-manual/building.rst
@@ -868,3 +868,6 @@ directory:
          those recipes to set :term:`SRCREV` to specific versions of the
          software.
 
+.. only:: builder_html
+
+   .. tags:: build-configuration
diff --git a/documentation/dev-manual/creating-fragments.rst b/documentation/dev-manual/creating-fragments.rst
index 666d19308..976a64826 100644
--- a/documentation/dev-manual/creating-fragments.rst
+++ b/documentation/dev-manual/creating-fragments.rst
@@ -152,3 +152,7 @@ set a value to the ``CUSTOM_VARIABLE`` variable:
 .. code-block:: console
 
    $ bitbake-config-build enable-fragment custom-builtin-fragment/somevalue
+
+.. only:: builder_html
+
+   .. tags:: build-configuration, config-fragments
diff --git a/documentation/dev-manual/custom-distribution.rst b/documentation/dev-manual/custom-distribution.rst
index 7129439dd..bd2d29699 100644
--- a/documentation/dev-manual/custom-distribution.rst
+++ b/documentation/dev-manual/custom-distribution.rst
@@ -139,3 +139,7 @@ This is fine, however if you do this you should keep the following in mind:
 -  More generally, the Poky distribution configuration enables a lot more
    than you likely need for your production use case. You should evaluate *every*
    configuration choice made in your copy to determine if it is needed.
+
+.. only:: builder_html
+
+   .. tags:: build-configuration, distro
diff --git a/documentation/dev-manual/custom-template-configuration-directory.rst b/documentation/dev-manual/custom-template-configuration-directory.rst
index 8a0f98494..e64689cc0 100644
--- a/documentation/dev-manual/custom-template-configuration-directory.rst
+++ b/documentation/dev-manual/custom-template-configuration-directory.rst
@@ -56,3 +56,6 @@ when running the ``oe-init-build-env`` setup script. These can be
 edited further if needed to improve or change the build configurations
 available to the users, and provide useful summaries and detailed usage notes.
 
+.. only:: builder_html
+
+   .. tags:: build-configuration
diff --git a/documentation/dev-manual/customizing-images.rst b/documentation/dev-manual/customizing-images.rst
index ab12e342b..6748d74c6 100644
--- a/documentation/dev-manual/customizing-images.rst
+++ b/documentation/dev-manual/customizing-images.rst
@@ -220,3 +220,6 @@ unsets the variable in a configuration file::
 Having no default hostname in the filesystem is suitable for
 environments that use dynamic hostnames such as virtual machines.
 
+.. only:: builder_html
+
+   .. tags:: image-customization
diff --git a/documentation/dev-manual/debugging.rst b/documentation/dev-manual/debugging.rst
index bd96e0f2a..30df827b7 100644
--- a/documentation/dev-manual/debugging.rst
+++ b/documentation/dev-manual/debugging.rst
@@ -1364,3 +1364,6 @@ Here are some other tips that you might find useful:
       that are purely internal and have a limited scope (e.g. internal
       variables used to implement a single ``.bbclass`` file).
 
+.. only:: builder_html
+
+   .. tags:: debugging
diff --git a/documentation/dev-manual/development-shell.rst b/documentation/dev-manual/development-shell.rst
index 373223dd2..484f463a9 100644
--- a/documentation/dev-manual/development-shell.rst
+++ b/documentation/dev-manual/development-shell.rst
@@ -84,3 +84,6 @@ terminal window.
    -  It is also worth noting that ``devshell`` still works over X11
       forwarding and similar situations.
 
+.. only:: builder_html
+
+   .. tags:: debugging
diff --git a/documentation/dev-manual/device-manager.rst b/documentation/dev-manual/device-manager.rst
index cc27b667a..87cd0d372 100644
--- a/documentation/dev-manual/device-manager.rst
+++ b/documentation/dev-manual/device-manager.rst
@@ -72,3 +72,6 @@ your :ref:`structure-build-conf-local.conf` configuration file::
    # VIRTUAL-RUNTIME_dev_manager = "busybox-mdev"
    # VIRTUAL-RUNTIME_dev_manager = "systemd"
 
+.. only:: builder_html
+
+   .. tags:: build-configuration
diff --git a/documentation/dev-manual/devtool.rst b/documentation/dev-manual/devtool.rst
index 210f2c396..0bb7278ab 100644
--- a/documentation/dev-manual/devtool.rst
+++ b/documentation/dev-manual/devtool.rst
@@ -1834,3 +1834,7 @@ target machine.
    device (e.g. RPM or OPKG). Consequently, you should not intermingle
    ``devtool deploy-target`` and package manager operations on the target
    device. Doing so could result in a conflicting set of files.
+
+.. only:: builder_html
+
+   .. tags:: app-dev, cli-tool, devtool
diff --git a/documentation/dev-manual/disk-space.rst b/documentation/dev-manual/disk-space.rst
index b9acc63e0..0e55fdc37 100644
--- a/documentation/dev-manual/disk-space.rst
+++ b/documentation/dev-manual/disk-space.rst
@@ -63,3 +63,7 @@ Run ``sstate-cache-management.py`` for more details about this script.
    As this command is much more cautious and selective, removing only cache files,
    it will execute much slower than the simple ``find`` command described above.
    Therefore, it may not be your best option to trim huge cache directories.
+
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/efficiently-fetching-sources.rst b/documentation/dev-manual/efficiently-fetching-sources.rst
index 05e5e0799..6a8c778ef 100644
--- a/documentation/dev-manual/efficiently-fetching-sources.rst
+++ b/documentation/dev-manual/efficiently-fetching-sources.rst
@@ -68,3 +68,6 @@ variation of the BitBake command guarantees that you have all the
 sources for that BitBake target should you disconnect from the Internet
 and want to do the build later offline.
 
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/error-reporting-tool.rst b/documentation/dev-manual/error-reporting-tool.rst
index 9eb927241..a7d61a430 100644
--- a/documentation/dev-manual/error-reporting-tool.rst
+++ b/documentation/dev-manual/error-reporting-tool.rst
@@ -85,3 +85,6 @@ If you want to set up your own error reporting server, you can obtain
 the code from the Git repository at :yocto_git:`/error-report-web/`.
 Instructions on how to set it up are in the README document.
 
+.. only:: builder_html
+
+   .. tags:: cli-tool, contributing, debugging
diff --git a/documentation/dev-manual/external-scm.rst b/documentation/dev-manual/external-scm.rst
index bab5055f7..b52ae7770 100644
--- a/documentation/dev-manual/external-scm.rst
+++ b/documentation/dev-manual/external-scm.rst
@@ -69,3 +69,6 @@ development source for numerous packages.
    The ``poky-bleeding`` distribution is not tested on a regular basis. Keep
    this in mind if you use it.
 
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/external-toolchain.rst b/documentation/dev-manual/external-toolchain.rst
index 94b4e67a8..f9581d2ae 100644
--- a/documentation/dev-manual/external-toolchain.rst
+++ b/documentation/dev-manual/external-toolchain.rst
@@ -40,3 +40,7 @@ supporting GNU toolchains released by ARM.
 
 You can find further information by reading about the :term:`TCMODE` variable
 in the Yocto Project Reference Manual's variable glossary.
+
+.. only:: builder_html
+
+   .. tags:: toolchains
diff --git a/documentation/dev-manual/gobject-introspection.rst b/documentation/dev-manual/gobject-introspection.rst
index 748a51b85..f51c8fce8 100644
--- a/documentation/dev-manual/gobject-introspection.rst
+++ b/documentation/dev-manual/gobject-introspection.rst
@@ -155,3 +155,6 @@ Here are know issues in GObject Introspection Support:
    under 32-bit host machines. In particular, "qemumips64" is known to
    not work under i686.
 
+.. only:: builder_html
+
+   .. tags:: target-configuration
diff --git a/documentation/dev-manual/hashequivserver.rst b/documentation/dev-manual/hashequivserver.rst
index b7397e3d8..b97705c2e 100644
--- a/documentation/dev-manual/hashequivserver.rst
+++ b/documentation/dev-manual/hashequivserver.rst
@@ -131,3 +131,7 @@ as:
 .. code-block:: text
 
    NOTE: Task <recipe.bb>:do_<task> unihash changed to dc0da29c62a2d78d8d853fbb9c173778fe7d6fa4a68c67494b17afffe8ca1894
+
+.. only:: builder_html
+
+   .. tags:: hash-equivalence, host-configuration
diff --git a/documentation/dev-manual/init-manager.rst b/documentation/dev-manual/init-manager.rst
index c9d344a88..3b5239099 100644
--- a/documentation/dev-manual/init-manager.rst
+++ b/documentation/dev-manual/init-manager.rst
@@ -160,3 +160,7 @@ increasing levels of complexity and functionality:
 
 .. [#footnote-systemd-size] Using systemd increases the ``core-image-minimal``
    image size by 160\% for ``qemux86-64`` on Mickledore (4.2), compared to SysVinit.
+
+.. only:: builder_html
+
+   .. tags:: target-configuration
diff --git a/documentation/dev-manual/layers.rst b/documentation/dev-manual/layers.rst
index a260efa02..bc784bdc2 100644
--- a/documentation/dev-manual/layers.rst
+++ b/documentation/dev-manual/layers.rst
@@ -882,3 +882,6 @@ above:
    Both the ``create-layers-setup`` and the ``setup-layers`` provided several additional options
    that customize their behavior - you are welcome to study them via ``--help`` command line parameter.
 
+.. only:: builder_html
+
+   .. tags:: oe-concepts
diff --git a/documentation/dev-manual/libraries.rst b/documentation/dev-manual/libraries.rst
index 791381a79..bcd9b4904 100644
--- a/documentation/dev-manual/libraries.rst
+++ b/documentation/dev-manual/libraries.rst
@@ -240,3 +240,6 @@ the following in your recipe::
 
    DEPENDS = "clutter-1.8"
 
+.. only:: builder_html
+
+   .. tags:: libraries, target-configuration
diff --git a/documentation/dev-manual/licenses.rst b/documentation/dev-manual/licenses.rst
index e316293b4..87113fb27 100644
--- a/documentation/dev-manual/licenses.rst
+++ b/documentation/dev-manual/licenses.rst
@@ -524,3 +524,6 @@ the license from the fetched source::
 
    NO_GENERIC_LICENSE[Firmware-Abilis] = "LICENSE.Abilis.txt"
 
+.. only:: builder_html
+
+   .. tags:: license-compliance, target-configuration
diff --git a/documentation/dev-manual/limiting-resources.rst b/documentation/dev-manual/limiting-resources.rst
index b779fbb83..86aa5ea03 100644
--- a/documentation/dev-manual/limiting-resources.rst
+++ b/documentation/dev-manual/limiting-resources.rst
@@ -151,3 +151,7 @@ details.
    This variable has no effect when any of :term:`BB_PRESSURE_MAX_CPU`,
    :term:`BB_PRESSURE_MAX_IO` or :term:`BB_PRESSURE_MAX_MEMORY` is set, as it
    was designed for systems that do not have pressure information available.
+
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/multiconfig.rst b/documentation/dev-manual/multiconfig.rst
index f021985ee..3b28a0b54 100644
--- a/documentation/dev-manual/multiconfig.rst
+++ b/documentation/dev-manual/multiconfig.rst
@@ -320,3 +320,7 @@ We can then add a :ref:`ref-tasks-install` task to ``my-parent-firmware``::
 
 Doing the above will allow the firmware binary to be transferred and packaged
 into the Linux context and rootfs.
+
+.. only:: builder_html
+
+   .. tags:: multiconfig, toolchains
diff --git a/documentation/dev-manual/new-machine.rst b/documentation/dev-manual/new-machine.rst
index 4d7c332fa..c058874f0 100644
--- a/documentation/dev-manual/new-machine.rst
+++ b/documentation/dev-manual/new-machine.rst
@@ -118,3 +118,6 @@ Here is an example for "qemuarm" machine:
    DISPLAY_DPI=150
    DISPLAY_SUBPIXEL_ORDER=vrgb
 
+.. only:: builder_html
+
+   .. tags:: oe-concepts
diff --git a/documentation/dev-manual/new-recipe.rst b/documentation/dev-manual/new-recipe.rst
index 52d47c35e..397a12c35 100644
--- a/documentation/dev-manual/new-recipe.rst
+++ b/documentation/dev-manual/new-recipe.rst
@@ -1687,3 +1687,6 @@ in the BitBake User Manual.
    might wish to use. If in doubt, you should check with multiple
    implementations --- including those from BusyBox.
 
+.. only:: builder_html
+
+   .. tags:: oe-concepts
diff --git a/documentation/dev-manual/packages.rst b/documentation/dev-manual/packages.rst
index 35d00077b..97cd3c52e 100644
--- a/documentation/dev-manual/packages.rst
+++ b/documentation/dev-manual/packages.rst
@@ -1199,3 +1199,6 @@ packages::
 
    PACKAGE_ADD_METADATA_IPK = "Vendor: CustomIpk\nGroup:Applications/Spreadsheets"
 
+.. only:: builder_html
+
+   .. tags:: packaging
diff --git a/documentation/dev-manual/poky-manual-setup.rst b/documentation/dev-manual/poky-manual-setup.rst
index 74dd46dca..f0854e106 100644
--- a/documentation/dev-manual/poky-manual-setup.rst
+++ b/documentation/dev-manual/poky-manual-setup.rst
@@ -160,3 +160,7 @@ an entire Linux distribution, including the toolchain, from source.
 
 #.  **Exit QEMU:** Exit QEMU by either clicking on the shutdown icon or by typing
     ``Ctrl-C`` in the QEMU transcript window from which you evoked QEMU.
+
+.. only:: builder_html
+
+   .. tags:: build-configuration
diff --git a/documentation/dev-manual/prebuilt-libraries.rst b/documentation/dev-manual/prebuilt-libraries.rst
index 542220050..4894eb7b5 100644
--- a/documentation/dev-manual/prebuilt-libraries.rst
+++ b/documentation/dev-manual/prebuilt-libraries.rst
@@ -209,3 +209,6 @@ versioned library example. The "magic" is setting the :term:`SOLIBS` and
            install -m 0755 ${UNPACKDIR}/libfoo.so ${D}${libdir}
    }
 
+.. only:: builder_html
+
+   .. tags:: libraries
diff --git a/documentation/dev-manual/python-development-shell.rst b/documentation/dev-manual/python-development-shell.rst
index f518dc40e..eff6f84e1 100644
--- a/documentation/dev-manual/python-development-shell.rst
+++ b/documentation/dev-manual/python-development-shell.rst
@@ -51,3 +51,6 @@ controls what type of shell is opened.
 When you are finished using ``pydevshell``, you can exit the shell
 either by using Ctrl+d or closing the terminal window.
 
+.. only:: builder_html
+
+   .. tags:: debugging
diff --git a/documentation/dev-manual/qemu.rst b/documentation/dev-manual/qemu.rst
index e79e6a8b6..c00d224a3 100644
--- a/documentation/dev-manual/qemu.rst
+++ b/documentation/dev-manual/qemu.rst
@@ -501,3 +501,7 @@ command line:
       readable or writable and "slirp-enabled".
 
 -  ``publicvnc``: Enables a VNC server open to all hosts.
+
+.. only:: builder_html
+
+   .. tags:: debugging, qemu
diff --git a/documentation/dev-manual/quilt.rst b/documentation/dev-manual/quilt.rst
index 511a34b31..e8c5c5a12 100644
--- a/documentation/dev-manual/quilt.rst
+++ b/documentation/dev-manual/quilt.rst
@@ -95,3 +95,6 @@ Follow these general steps:
 
       SRC_URI += "file://my_changes.patch"
 
+.. only:: builder_html
+
+   .. tags:: app-dev, cli-tool
diff --git a/documentation/dev-manual/sbom.rst b/documentation/dev-manual/sbom.rst
index 45b63ed8e..7202cfa51 100644
--- a/documentation/dev-manual/sbom.rst
+++ b/documentation/dev-manual/sbom.rst
@@ -96,3 +96,7 @@ See also Joshua Watt's presentations
 at FOSDEM 2023 and
 `SPDX in the Yocto Project <https://fosdem.org/2024/schedule/event/fosdem-2024-3318-spdx-in-the-yocto-project/>`__
 at FOSDEM 2024.
+
+.. only:: builder_html
+
+   .. tags:: license-compliance, security
diff --git a/documentation/dev-manual/speeding-up-build.rst b/documentation/dev-manual/speeding-up-build.rst
index 262935313..36a22f690 100644
--- a/documentation/dev-manual/speeding-up-build.rst
+++ b/documentation/dev-manual/speeding-up-build.rst
@@ -107,3 +107,6 @@ that can help you speed up the build:
          the static libraries. If so, you might need to exclude them as
          well.
 
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/sstate-mirrors-setup.rst b/documentation/dev-manual/sstate-mirrors-setup.rst
index 32f23770e..d4f90cfa4 100644
--- a/documentation/dev-manual/sstate-mirrors-setup.rst
+++ b/documentation/dev-manual/sstate-mirrors-setup.rst
@@ -194,3 +194,7 @@ module, the following logs are shown:
 Some artifacts may be found (returning 200 above). Some others will not be found
 because the expected artifacts on the client is not present on the server, in
 which case the client will rebuild the task (and its dependencies).
+
+.. only:: builder_html
+
+   .. tags:: host-configuration, sstate
diff --git a/documentation/dev-manual/start.rst b/documentation/dev-manual/start.rst
index d65913159..c70be02a3 100644
--- a/documentation/dev-manual/start.rst
+++ b/documentation/dev-manual/start.rst
@@ -549,3 +549,7 @@ Where To Go From Here
 -  Configure your build: follow :ref:`overview-manual/concepts:User Configuration`.
 
 -  Learn how and what to build with :term:`BitBake`: follow :doc:`/dev-manual/building`.
+
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/dev-manual/temporary-source-code.rst b/documentation/dev-manual/temporary-source-code.rst
index 1a899070d..56e8e638d 100644
--- a/documentation/dev-manual/temporary-source-code.rst
+++ b/documentation/dev-manual/temporary-source-code.rst
@@ -79,3 +79,7 @@ build system uses to build the package would be as follows:
    To learn how to use ``devtool`` to add, modify, upgrade recipes and more,
    see the :ref:`dev-manual/devtool:Using the \`\`devtool\`\` command-line tool`
    section of this Development Tasks Manual.
+
+.. only:: builder_html
+
+   .. tags:: debugging
diff --git a/documentation/dev-manual/upgrading-recipes.rst b/documentation/dev-manual/upgrading-recipes.rst
index b664bbc8a..9a386e7f0 100644
--- a/documentation/dev-manual/upgrading-recipes.rst
+++ b/documentation/dev-manual/upgrading-recipes.rst
@@ -435,3 +435,6 @@ To manually upgrade recipe versions, follow these general steps:
    builds work and any testing is successful, you can create commits for
    any changes in the layer holding your upgraded recipe.
 
+.. only:: builder_html
+
+   .. tags:: devtool
diff --git a/documentation/dev-manual/wayland.rst b/documentation/dev-manual/wayland.rst
index 7113aa30d..b118e303a 100644
--- a/documentation/dev-manual/wayland.rst
+++ b/documentation/dev-manual/wayland.rst
@@ -92,3 +92,6 @@ the CLI, you need to do the following after your image is built:
 
       user@machine:~$ weston
 
+.. only:: builder_html
+
+   .. tags:: image-customization
diff --git a/documentation/dev-manual/wic.rst b/documentation/dev-manual/wic.rst
index 07e165abe..1e4c8b134 100644
--- a/documentation/dev-manual/wic.rst
+++ b/documentation/dev-manual/wic.rst
@@ -795,3 +795,6 @@ the existing kernel, and then inserts a new kernel:
 
       Using ``bmaptool`` is generally 10 to 20 times faster than using ``dd``.
 
+.. only:: builder_html
+
+   .. tags:: cli-tool, flashing, wic
diff --git a/documentation/dev-manual/x32-psabi.rst b/documentation/dev-manual/x32-psabi.rst
index 592c0e30b..8f178d660 100644
--- a/documentation/dev-manual/x32-psabi.rst
+++ b/documentation/dev-manual/x32-psabi.rst
@@ -54,3 +54,6 @@ the x32 psABI. Here is an example:
 
    $ bitbake core-image-sato
 
+.. only:: builder_html
+
+   .. tags:: target-configuration
diff --git a/documentation/governance/history.rst b/documentation/governance/history.rst
index 6c6096c1f..e09b34e85 100644
--- a/documentation/governance/history.rst
+++ b/documentation/governance/history.rst
@@ -341,3 +341,7 @@ maintenance burdens. The big downside to the work was only having Richard to
 oversee it, so in the short term, the burn out problem became much worse,
 the opposite hope of the work. Overall for the project, this work was a
 huge success though and moved the project forward in many different areas.
+
+.. only:: builder_html
+
+   .. tags:: governance
diff --git a/documentation/governance/leadership.rst b/documentation/governance/leadership.rst
index d41924b97..7e6b73075 100644
--- a/documentation/governance/leadership.rst
+++ b/documentation/governance/leadership.rst
@@ -77,3 +77,7 @@ Ecosystem Engineering and Operations Lead
 =========================================
 
 - Paul Barker 2026/01 - Current
+
+.. only:: builder_html
+
+   .. tags:: governance
diff --git a/documentation/kernel-dev/index.rst b/documentation/kernel-dev/index.rst
index bd20e371e..6e63e7e85 100644
--- a/documentation/kernel-dev/index.rst
+++ b/documentation/kernel-dev/index.rst
@@ -17,4 +17,8 @@ Yocto Project Linux Kernel Development Manual
    maint-appx
    faq
 
+.. only:: builder_html
+
+   .. tags:: linux-kernel
+
 .. include:: /boilerplate.rst
diff --git a/documentation/overview-manual/concepts.rst b/documentation/overview-manual/concepts.rst
index 007d4ec8c..0ae1c4f96 100644
--- a/documentation/overview-manual/concepts.rst
+++ b/documentation/overview-manual/concepts.rst
@@ -2395,3 +2395,7 @@ executes to accomplish that.
 
 .. image:: svg/bitbake_tasks_map.*
    :width: 100%
+
+.. only:: builder_html
+
+   .. tags:: fakeroot, hash-equivalence, oe-concepts, pseudo, toolchains, sstate
diff --git a/documentation/overview-manual/development-environment.rst b/documentation/overview-manual/development-environment.rst
index bdfeaf3b5..9c55ae63f 100644
--- a/documentation/overview-manual/development-environment.rst
+++ b/documentation/overview-manual/development-environment.rst
@@ -634,3 +634,7 @@ source licensing during the lifecycle of a product created using the
 Yocto Project, see the
 ":ref:`dev-manual/licenses:maintaining open source license compliance during your product's lifecycle`"
 section in the Yocto Project Development Tasks Manual.
+
+.. only:: builder_html
+
+   .. tags:: host-configuration
diff --git a/documentation/overview-manual/yp-intro.rst b/documentation/overview-manual/yp-intro.rst
index ef7e66d03..e30d8dd54 100644
--- a/documentation/overview-manual/yp-intro.rst
+++ b/documentation/overview-manual/yp-intro.rst
@@ -751,3 +751,7 @@ helpful for getting started:
    dependencies for libraries or for other recipes as well as
    configuration and compilation options. Related recipes are
    consolidated into a layer.
+
+.. only:: builder_html
+
+   .. tags:: oe-concepts
diff --git a/documentation/profile-manual/index.rst b/documentation/profile-manual/index.rst
index 0270932ca..b860d198d 100644
--- a/documentation/profile-manual/index.rst
+++ b/documentation/profile-manual/index.rst
@@ -15,4 +15,8 @@ Yocto Project Profiling and Tracing Manual
    usage
    examples
 
+.. only:: builder_html
+
+   .. tags:: debugging, profiling
+
 .. include:: /boilerplate.rst
diff --git a/documentation/ref-manual/devtool-reference.rst b/documentation/ref-manual/devtool-reference.rst
index 79450b7dd..83b4f6d99 100644
--- a/documentation/ref-manual/devtool-reference.rst
+++ b/documentation/ref-manual/devtool-reference.rst
@@ -730,3 +730,7 @@ and create a remote debugging configuration for the recipe. Similarly to
 For further details on the ``devtool ide-sdk`` command, see the
 ":doc:`/sdk-manual/extensible`" chapter in the Yocto Project Application
 Development and the Extensible Software Development Kit (eSDK) manual.
+
+.. only:: builder_html
+
+   .. tags:: devtool
diff --git a/documentation/ref-manual/fragments.rst b/documentation/ref-manual/fragments.rst
index ec98b90e6..15521e1d1 100644
--- a/documentation/ref-manual/fragments.rst
+++ b/documentation/ref-manual/fragments.rst
@@ -305,3 +305,7 @@ The ``oe-core/yocto-autobuilder/multilib-x86-lib64`` fragment enables
 :ref:`multilib <dev-manual/libraries:Combining Multiple Versions of Library
 Files into One Image>` configurations for supporting 64-bit libraries on 32-bit
 :wikipedia:`X86 <X86>` builds.
+
+.. only:: builder_html
+
+   .. tags:: cli-tool, config-fragments
diff --git a/documentation/ref-manual/kickstart.rst b/documentation/ref-manual/kickstart.rst
index c2b7d6aa1..a2d3fe14b 100644
--- a/documentation/ref-manual/kickstart.rst
+++ b/documentation/ref-manual/kickstart.rst
@@ -379,3 +379,7 @@ For files that are included with the :ref:`include
 <ref-manual/kickstart:Directive: include>` directive presented above, variable
 expansion is *always* done by :term:`wic`'s own parser, using the
 :term:`WICVARS` variable.
+
+.. only:: builder_html
+
+   .. tags:: wic
diff --git a/documentation/ref-manual/layers.rst b/documentation/ref-manual/layers.rst
index 58cb7b872..63994e82a 100644
--- a/documentation/ref-manual/layers.rst
+++ b/documentation/ref-manual/layers.rst
@@ -166,3 +166,7 @@ on layers:
 
 Layers can also be cloned and automatically setup with ``bitbake-setup``: see the
 :doc:`bitbake:bitbake-user-manual/bitbake-user-manual-environment-setup`.
+
+.. only:: builder_html
+
+   .. tags:: oe-concepts
diff --git a/documentation/ref-manual/library-functions.rst b/documentation/ref-manual/library-functions.rst
index 6b075c55d..a5cb66933 100644
--- a/documentation/ref-manual/library-functions.rst
+++ b/documentation/ref-manual/library-functions.rst
@@ -70,3 +70,7 @@ Reference documentation for modules in :oecore_path:`meta/lib/oe`.
       integer,
       path,
       regex,
+
+.. only:: builder_html
+
+   .. tags:: core-api
diff --git a/documentation/ref-manual/release-process.rst b/documentation/ref-manual/release-process.rst
index a75d916bf..7efed0ba7 100644
--- a/documentation/ref-manual/release-process.rst
+++ b/documentation/ref-manual/release-process.rst
@@ -389,3 +389,7 @@ takes the Autobuilder workers several hours.
 Finally, in addition to the Autobuilder's tests, the Yocto Project QA
 team also performs testing on a variety of platforms, which includes
 actual hardware, to ensure expected results.
+
+.. only:: builder_html
+
+   .. tags:: release-process
diff --git a/documentation/ref-manual/yocto-project-supported-features.rst b/documentation/ref-manual/yocto-project-supported-features.rst
index e209e54c4..12ef2959b 100644
--- a/documentation/ref-manual/yocto-project-supported-features.rst
+++ b/documentation/ref-manual/yocto-project-supported-features.rst
@@ -265,3 +265,7 @@ it is on a best effort only basis.
      - No maintainers
      - qemuppc64,
        qemuppc64-tc
+
+.. only:: builder_html
+
+   .. tags:: governance
diff --git a/documentation/sdk-manual/index.rst b/documentation/sdk-manual/index.rst
index a5c35caba..5b9a41530 100644
--- a/documentation/sdk-manual/index.rst
+++ b/documentation/sdk-manual/index.rst
@@ -18,4 +18,8 @@ Yocto Project Application Development and Software Development Kits (SDK/eSDK) M
    appendix-customizing
    appendix-customizing-standard
 
+.. only:: builder_html
+
+   .. tags:: sdk, toolchains
+
 .. include:: /boilerplate.rst
diff --git a/documentation/security-manual/build-process-security.rst b/documentation/security-manual/build-process-security.rst
index 0c8da967a..25a4ee3d6 100644
--- a/documentation/security-manual/build-process-security.rst
+++ b/documentation/security-manual/build-process-security.rst
@@ -48,3 +48,7 @@ consider that:
    being set up in such a way that if such an issue were ever discovered, which at
    some point could happen, the build environments themselves could be simply
    destroyed and rebuilt cleanly, i.e. they're disposable.
+
+.. only:: builder_html
+
+   .. tags:: security
diff --git a/documentation/security-manual/read-only-rootfs.rst b/documentation/security-manual/read-only-rootfs.rst
index 823ddcecd..d73a7a070 100644
--- a/documentation/security-manual/read-only-rootfs.rst
+++ b/documentation/security-manual/read-only-rootfs.rst
@@ -87,3 +87,6 @@ make sure that you configure processes and applications that attempt
 these types of writes do so to directories with write access (e.g.
 ``/tmp`` or ``/var/run``).
 
+.. only:: builder_html
+
+   .. tags:: security
diff --git a/documentation/security-manual/securing-images.rst b/documentation/security-manual/securing-images.rst
index 3aa55c2aa..1484742cc 100644
--- a/documentation/security-manual/securing-images.rst
+++ b/documentation/security-manual/securing-images.rst
@@ -138,3 +138,6 @@ The Yocto Project provides tools for making your image more secure. You
 can find these tools in the ``meta-security`` layer of the
 :yocto_git:`Yocto Project Source Repositories <>`.
 
+.. only:: builder_html
+
+   .. tags:: security
diff --git a/documentation/security-manual/sstate-signing.rst b/documentation/security-manual/sstate-signing.rst
index 74a5d6bf0..b18e4a500 100644
--- a/documentation/security-manual/sstate-signing.rst
+++ b/documentation/security-manual/sstate-signing.rst
@@ -283,3 +283,7 @@ Let's verify that signature verification works:
 
    As you can see, this does not prevent :term:`BitBake` from continuing, but
    the real task is executed instead of re-using the shared state.
+
+.. only:: builder_html
+
+   .. tags:: host-configuration, security, sstate
diff --git a/documentation/security-manual/vulnerabilities.rst b/documentation/security-manual/vulnerabilities.rst
index 39eb1f0fc..d23bb06bb 100644
--- a/documentation/security-manual/vulnerabilities.rst
+++ b/documentation/security-manual/vulnerabilities.rst
@@ -521,3 +521,6 @@ Example of output for a CVE rejected by the Linux CNA:
       "description": "Rejected by CNA"
    }
 
+.. only:: builder_html
+
+   .. tags:: security
diff --git a/documentation/security-reference/index.rst b/documentation/security-reference/index.rst
index c20a54d1a..a5f70245d 100644
--- a/documentation/security-reference/index.rst
+++ b/documentation/security-reference/index.rst
@@ -11,4 +11,8 @@ Yocto Project Security Reference
    security-team
    reporting-vulnerabilities
 
+.. only:: builder_html
+
+   .. tags:: security
+
 .. include:: /boilerplate.rst
diff --git a/documentation/security-reference/security-team.rst b/documentation/security-reference/security-team.rst
index 169d503e9..9483bc14c 100644
--- a/documentation/security-reference/security-team.rst
+++ b/documentation/security-reference/security-team.rst
@@ -120,3 +120,7 @@ information in the subject line.
 -  Marta Rybczynska: <marta DOT rybczynska [at] ygreky [dot] com> `Public key <https://keys.openpgp.org/search?q=marta.rybczynska@ygreky.com>`__
 
 -  Paul Barker <paul [at] pbarker [dot] dev> `Public key <https://keys.openpgp.org/search?q=paul@pbarker.dev>`__
+
+.. only:: builder_html
+
+   .. tags:: governance
diff --git a/documentation/test-manual/ptest.rst b/documentation/test-manual/ptest.rst
index 7b097c606..3c94ff9a1 100644
--- a/documentation/test-manual/ptest.rst
+++ b/documentation/test-manual/ptest.rst
@@ -190,3 +190,7 @@ test. Here is what you have to do for each recipe:
    ``install-ptest`` to run the tests. If this is not enough, you need
    to create a ``do_install_ptest`` function and make sure it gets
    called after the "make install-ptest" completes.
+
+.. only:: builder_html
+
+   .. tags:: runtime-testing
diff --git a/documentation/test-manual/reproducible-builds.rst b/documentation/test-manual/reproducible-builds.rst
index f3ea8c3a7..966b74e6f 100644
--- a/documentation/test-manual/reproducible-builds.rst
+++ b/documentation/test-manual/reproducible-builds.rst
@@ -167,3 +167,7 @@ You can have finer control on the test with:
 - :term:`OEQA_REPRODUCIBLE_TEST_TARGET`: lists recipes to be built,
 - :term:`OEQA_REPRODUCIBLE_TEST_SSTATE_TARGETS`: lists recipes that will
   be built using :ref:`Shared State <overview-manual/concepts:Shared State>`.
+
+.. only:: builder_html
+
+   .. tags:: reproducibility
diff --git a/documentation/test-manual/runtime-testing.rst b/documentation/test-manual/runtime-testing.rst
index 1102a683e..0be72118e 100644
--- a/documentation/test-manual/runtime-testing.rst
+++ b/documentation/test-manual/runtime-testing.rst
@@ -616,3 +616,6 @@ Once the test is complete, the packages are removed from the DUT:
          ]
      }
 
+.. only:: builder_html
+
+   .. tags:: runtime-testing
diff --git a/documentation/test-manual/test-process.rst b/documentation/test-manual/test-process.rst
index 00215385b..365c82aa4 100644
--- a/documentation/test-manual/test-process.rst
+++ b/documentation/test-manual/test-process.rst
@@ -97,3 +97,7 @@ The next steps include:
 
 -  A final decision on whether to release is made by the YP TSC who have
    final oversight on release readiness.
+
+.. only:: builder_html
+
+   .. tags:: release-process
diff --git a/documentation/toaster-manual/index.rst b/documentation/toaster-manual/index.rst
index 3ff4c6913..8880d33e7 100644
--- a/documentation/toaster-manual/index.rst
+++ b/documentation/toaster-manual/index.rst
@@ -15,4 +15,8 @@ Toaster User Manual
    setup-and-use
    reference
 
+.. only:: builder_html
+
+   .. tags:: host-configuration
+
 .. include:: /boilerplate.rst

-- 
2.56.0

