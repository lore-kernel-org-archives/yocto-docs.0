Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12818.1798040172661858917
 for <docs@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:36:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=1ErNJlOA;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5B664C0D60B
	for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1DB666088F;
	Wed, 23 Dec 2026 15:36:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4B192103C1210;
	Wed, 23 Dec 2026 16:36:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798040165; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=sYNZXD1lCfNvte+4HmqGugRKI2cd6pGDo5vkjzs+Ly0=;
	b=1ErNJlOAc7FZjPSoduu2QzsLzS4N980kaxcXgyKHN/jCDBFehZrKNMfpIUAOy3QcCbgFvm
	ZMa11fCy/C620SeiSTpLYFx++ypcXSziqxiAZqwGrQOLNvjAaNX/YCYybtQgSKJba88AND
	HfZBdMOUxbJr4vWVh0z+PuATh4Z4LEf1zacdcFx8oMh+OXKvEra942CGKq9iu8BThtX/9/
	b1GwrFxEY0JBge4GA57HV6FZ+UTroYXqjBlKNb91HquR4tze0MrDvXVnemr/kXPVuiAmfD
	nJsWKwBJbN+OuqFj0QmIebyPqyQLF7V//9kmsu3NWYFG1hd7jlT33yl0CY7OJw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:36:04 +0100
Message-Id: <DNS81KK4DM60.1410F4UIM4H3E@bootlin.com>
Subject: [master] Pull request
Cc: <docs@lists.yoctoproject.org>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10996

The following changes since commit bc5ab7c73c1735d6d6bd024375a18ccdca12db98=
:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:07:44 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs master-next

for you to fetch changes up to a56f22d50ede998383d9f8fe16a4b108ec8b897f:

  test-manual/intro: add a section on providing your own selftests (2026-12=
-23 15:34:07 +0100)

----------------------------------------------------------------
Antonin Godard (7):
      conf.py: enable the sphinx-tags extension
      sphinx-static/theme_overrides.css: customize tags appearance
      docs-wide: tag sections
      index.rst: link to the tags overview page
      standards.md: add note about document tags
      ref-manual/library-functions.rst: remove oe.types.boolean
      test-manual/intro: add a section on providing your own selftests

Lee Chee Yang (1):
      migration-guide: add release notes for 5.0.22

Maxin B. John (4):
      release-notes-5.1: refer to the PR service instead of prserv
      ref-manual: classes: remove prserv bbclass
      ref-manual: classes: remove gzipnative bbclass
      ref-manual: classes: remove sdl bbclass

Tim Orling (1):
      ref-manual/qa-checks.rst: document perl-rdeps

 documentation/.gitignore                           |    1 +
 documentation/Makefile                             |    2 +-
 documentation/Pipfile                              |    2 +
 documentation/bitbake.rst                          |    4 +
 documentation/conf.py                              |    8 +
 .../ai-assisted-contribution-policy.rst            |    4 +
 .../contributor-guide/identify-component.rst       |    4 +
 .../contributor-guide/recipe-style-guide.rst       |    4 +
 documentation/contributor-guide/report-defect.rst  |    4 +
 documentation/contributor-guide/submit-changes.rst |    4 +
 documentation/conventions.rst                      |    4 +
 documentation/dev-manual/bblock.rst                |    3 +
 documentation/dev-manual/bmaptool.rst              |    4 +
 documentation/dev-manual/build-quality.rst         |    3 +
 documentation/dev-manual/building.rst              |    3 +
 documentation/dev-manual/creating-fragments.rst    |    4 +
 documentation/dev-manual/custom-distribution.rst   |    4 +
 .../custom-template-configuration-directory.rst    |    3 +
 documentation/dev-manual/customizing-images.rst    |    3 +
 documentation/dev-manual/debugging.rst             |    3 +
 documentation/dev-manual/development-shell.rst     |    3 +
 documentation/dev-manual/device-manager.rst        |    3 +
 documentation/dev-manual/devtool.rst               |    4 +
 documentation/dev-manual/disk-space.rst            |    4 +
 .../dev-manual/efficiently-fetching-sources.rst    |    3 +
 documentation/dev-manual/error-reporting-tool.rst  |    3 +
 documentation/dev-manual/external-scm.rst          |    3 +
 documentation/dev-manual/external-toolchain.rst    |    4 +
 documentation/dev-manual/gobject-introspection.rst |    3 +
 documentation/dev-manual/hashequivserver.rst       |    4 +
 documentation/dev-manual/init-manager.rst          |    4 +
 documentation/dev-manual/layers.rst                |    3 +
 documentation/dev-manual/libraries.rst             |    3 +
 documentation/dev-manual/licenses.rst              |    3 +
 documentation/dev-manual/limiting-resources.rst    |    4 +
 documentation/dev-manual/multiconfig.rst           |    4 +
 documentation/dev-manual/new-machine.rst           |    3 +
 documentation/dev-manual/new-recipe.rst            |    3 +
 documentation/dev-manual/packages.rst              |    3 +
 documentation/dev-manual/poky-manual-setup.rst     |    4 +
 documentation/dev-manual/prebuilt-libraries.rst    |    3 +
 .../dev-manual/python-development-shell.rst        |    3 +
 documentation/dev-manual/qemu.rst                  |    4 +
 documentation/dev-manual/quilt.rst                 |    3 +
 documentation/dev-manual/sbom.rst                  |    4 +
 documentation/dev-manual/speeding-up-build.rst     |    3 +
 documentation/dev-manual/sstate-mirrors-setup.rst  |    4 +
 documentation/dev-manual/start.rst                 |    4 +
 documentation/dev-manual/temporary-source-code.rst |    4 +
 documentation/dev-manual/upgrading-recipes.rst     |    3 +
 documentation/dev-manual/wayland.rst               |    3 +
 documentation/dev-manual/wic.rst                   |    3 +
 documentation/dev-manual/x32-psabi.rst             |    3 +
 documentation/governance/history.rst               |    4 +
 documentation/governance/leadership.rst            |    4 +
 documentation/index.rst                            |   11 +
 documentation/kernel-dev/index.rst                 |    4 +
 documentation/migration-guides/release-5.0.rst     |    1 +
 .../migration-guides/release-notes-5.0.22.rst      | 1257 ++++++++++++++++=
++++
 .../migration-guides/release-notes-5.1.rst         |    5 +-
 documentation/overview-manual/concepts.rst         |    4 +
 .../overview-manual/development-environment.rst    |    4 +
 documentation/overview-manual/yp-intro.rst         |    4 +
 documentation/profile-manual/index.rst             |    4 +
 documentation/ref-manual/classes.rst               |   32 -
 documentation/ref-manual/devtool-reference.rst     |    4 +
 documentation/ref-manual/fragments.rst             |    4 +
 documentation/ref-manual/kickstart.rst             |    4 +
 documentation/ref-manual/layers.rst                |    4 +
 documentation/ref-manual/library-functions.rst     |    5 +-
 documentation/ref-manual/qa-checks.rst             |   26 +
 documentation/ref-manual/release-process.rst       |    4 +
 .../yocto-project-supported-features.rst           |    4 +
 documentation/sdk-manual/index.rst                 |    4 +
 .../security-manual/build-process-security.rst     |    4 +
 documentation/security-manual/read-only-rootfs.rst |    3 +
 documentation/security-manual/securing-images.rst  |    3 +
 documentation/security-manual/sstate-signing.rst   |    4 +
 documentation/security-manual/vulnerabilities.rst  |    3 +
 documentation/security-reference/index.rst         |    4 +
 documentation/security-reference/security-team.rst |    4 +
 documentation/sphinx-static/theme_overrides.css    |   23 +
 documentation/standards.md                         |   15 +
 documentation/test-manual/intro.rst                |   22 +
 documentation/test-manual/ptest.rst                |    4 +
 documentation/test-manual/reproducible-builds.rst  |    4 +
 documentation/test-manual/runtime-testing.rst      |    3 +
 documentation/test-manual/test-process.rst         |    4 +
 documentation/toaster-manual/index.rst             |    4 +
 .../tools/host_packages_scripts/pip3_docs.sh       |    2 +-
 90 files changed, 1645 insertions(+), 37 deletions(-)
 create mode 100644 documentation/migration-guides/release-notes-5.0.22.rst
