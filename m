Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.96599.1797327889257203611
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 01:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=BLJZ7U4y;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 465FEC08CA6
	for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:45:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 831E66009E;
	Tue, 15 Dec 2026 09:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1B98E103C1CB4;
	Tue, 15 Dec 2026 10:44:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=bZVwjrWlL9yb04aMGXqgMvlgn4IuuViMlnCesizhuFY=;
	b=BLJZ7U4y8xVcX0csD7u8PAtwQPtjRe2geERNDznfe1veWhRDXxADQgt2iE0CGHr0tmNFRX
	txxQuu2SkQ3eWVJjY6OrPeGNFvRluZTKuJOcWXcq+5RigF/7qMpxyk3UoySjxdw0z5770K
	0woulniVAlzKELGT364magJHsd3OtW//IB6nlhW2dLf7ine86gnAn/NkaJH6NO2eLhuoW/
	CTuU0cVdrK29HiEMS1rY1NKevOl2Q7mLlxSWj0xf2iBek19TliIzaWwaL2klSfx5oeGJCt
	DJYHhjATC4hTeX623k+lZx2cE7uocFGzUa12WRaFigOkCblA1Mzj1Qaz6x/THA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:44:44 +0100
Message-Id: <DNL7K7IEFDUS.17W5PE33HFCTH@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
Subject: [master] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:44:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10961

The following changes since commit 7a3d4cf57d2b1ee398f234df1fa0e73c1fa06bf0=
:

  security-manual/vulnerabilities.rst: rename core -> oe-core in JSON snipp=
et (2026-12-08 14:55:38 +0000)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs master-next

for you to fetch changes up to bc5ab7c73c1735d6d6bd024375a18ccdca12db98:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:07:44 +0100)

----------------------------------------------------------------
Antonin Godard (1):
      ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points

Daniel Turull (1):
      contributor-guide/submit-changes.rst: document sending patches via B4=
 Relay

Trevor Woerner (18):
      docs: show the prompt on commands that lack one
      test-manual/understand-autobuilder.rst: drop trailing JSON commas
      brief-yoctoprojectqs: state the language of the blocks that are not B=
itBake
      bsp-manual: state the language of the blocks that are not BitBake
      contributor-guide: state the language of the blocks that are not BitB=
ake
      dev-manual: state the language of the blocks that are not BitBake
      kernel-dev: state the language of the blocks that are not BitBake
      migration-guides: state the language of the blocks that are not BitBa=
ke
      overview-manual: state the language of the blocks that are not BitBak=
e
      profile-manual: state the language of the blocks that are not BitBake
      ref-manual: state the language of the blocks that are not BitBake
      security-manual: state the language of the blocks that are not BitBak=
e
      test-manual: state the language of the blocks that are not BitBake
      toaster-manual: state the language of the blocks that are not BitBake
      docs: show the examples the BitBake lexer misreads as text
      docs: drop the file-wide highlight directives
      conf.py: default the highlight language to bitbake
      standards: describe how a code block states its language

 documentation/brief-yoctoprojectqs/index.rst       |   8 +-
 documentation/bsp-manual/bsp.rst                   |  80 +++--
 documentation/conf.py                              |   3 +
 .../ai-assisted-contribution-policy.rst            |   8 +-
 .../contributor-guide/recipe-style-guide.rst       |  24 +-
 documentation/contributor-guide/submit-changes.rst | 200 +++++++++--
 documentation/dev-manual/bblock.rst                |  36 +-
 documentation/dev-manual/bmaptool.rst              |  24 +-
 documentation/dev-manual/build-quality.rst         |  16 +-
 documentation/dev-manual/building.rst              |  32 +-
 documentation/dev-manual/creating-fragments.rst    |  16 +-
 .../custom-template-configuration-directory.rst    |  12 +-
 documentation/dev-manual/debugging.rst             | 176 +++++++---
 documentation/dev-manual/development-shell.rst     |   8 +-
 documentation/dev-manual/devtool.rst               | 148 ++++++--
 documentation/dev-manual/disk-space.rst            |   8 +-
 .../dev-manual/efficiently-fetching-sources.rst    |   4 +-
 documentation/dev-manual/error-reporting-tool.rst  |   8 +-
 documentation/dev-manual/gobject-introspection.rst |   4 +-
 documentation/dev-manual/hashequivserver.rst       |   8 +-
 documentation/dev-manual/layers.rst                |  52 ++-
 documentation/dev-manual/libraries.rst             |   8 +-
 documentation/dev-manual/limiting-resources.rst    |   8 +-
 documentation/dev-manual/multiconfig.rst           |  20 +-
 documentation/dev-manual/new-machine.rst           |   4 +-
 documentation/dev-manual/new-recipe.rst            |  36 +-
 documentation/dev-manual/packages.rst              |  62 +++-
 documentation/dev-manual/prebuilt-libraries.rst    |   4 +-
 .../dev-manual/python-development-shell.rst        |   4 +-
 documentation/dev-manual/qemu.rst                  |  56 ++-
 documentation/dev-manual/quilt.rst                 |  16 +-
 documentation/dev-manual/sstate-mirrors-setup.rst  |   4 +-
 documentation/dev-manual/start.rst                 |  24 +-
 documentation/dev-manual/temporary-source-code.rst |  12 +-
 documentation/dev-manual/upgrading-recipes.rst     |  76 +++-
 documentation/dev-manual/wayland.rst               |   8 +-
 documentation/dev-manual/x32-psabi.rst             |   4 +-
 documentation/kernel-dev/advanced.rst              |  74 ++--
 documentation/kernel-dev/common.rst                | 206 ++++++++---
 documentation/kernel-dev/concepts-appx.rst         |   8 +-
 documentation/kernel-dev/maint-appx.rst            |  20 +-
 documentation/migration-guides/migration-1.3.rst   |   4 +-
 documentation/migration-guides/migration-1.4.rst   |   8 +-
 documentation/migration-guides/migration-1.7.rst   |   4 +-
 documentation/migration-guides/migration-2.0.rst   |   4 +-
 documentation/migration-guides/migration-2.1.rst   |   8 +-
 documentation/migration-guides/migration-2.2.rst   |  16 +-
 documentation/migration-guides/migration-2.3.rst   |   8 +-
 documentation/migration-guides/migration-2.5.rst   |   8 +-
 documentation/migration-guides/migration-2.6.rst   |   8 +-
 documentation/migration-guides/migration-3.4.rst   |   4 +-
 documentation/migration-guides/migration-4.0.rst   |   8 +-
 documentation/migration-guides/migration-4.1.rst   |   8 +-
 documentation/migration-guides/migration-5.2.rst   |  12 +-
 documentation/migration-guides/migration-5.3.rst   |  24 +-
 documentation/migration-guides/migration-6.0.rst   |  22 +-
 documentation/migration-guides/migration-6.1.rst   |   8 +-
 .../migration-guides/release-notes-4.2.rst         |   4 +-
 .../migration-guides/release-notes-5.1.rst         |   4 +-
 .../migration-guides/release-notes-5.3.rst         |  16 +-
 documentation/overview-manual/concepts.rst         |  48 ++-
 .../overview-manual/development-environment.rst    |   8 +-
 documentation/profile-manual/intro.rst             |   8 +-
 documentation/profile-manual/usage.rst             | 387 +++++++++++++++--=
----
 documentation/ref-manual/classes.rst               |  78 +++--
 documentation/ref-manual/devtool-reference.rst     |  80 +++--
 documentation/ref-manual/faq.rst                   |  20 +-
 documentation/ref-manual/features.rst              |   4 +-
 documentation/ref-manual/fragments.rst             |  32 +-
 documentation/ref-manual/images.rst                |   4 +-
 documentation/ref-manual/qa-checks.rst             |  24 +-
 documentation/ref-manual/structure.rst             |  28 +-
 documentation/ref-manual/system-requirements.rst   |  64 +++-
 documentation/ref-manual/tasks.rst                 |  44 ++-
 documentation/ref-manual/terms.rst                 |  16 +-
 .../ubuntu-debian-host-packages-nodocs.rst         |  16 +-
 documentation/ref-manual/variables.rst             | 186 +++++++---
 documentation/security-manual/vulnerabilities.rst  |  12 +-
 documentation/standards.md                         |  32 ++
 documentation/test-manual/intro.rst                |  72 +++-
 documentation/test-manual/ptest.rst                |  12 +-
 documentation/test-manual/reproducible-builds.rst  |   4 +-
 documentation/test-manual/runtime-testing.rst      |  36 +-
 .../test-manual/understand-autobuilder.rst         |  24 +-
 documentation/toaster-manual/reference.rst         |  26 +-
 documentation/toaster-manual/setup-and-use.rst     | 136 ++++++--
 documentation/toaster-manual/start.rst             |  18 +-
 87 files changed, 2352 insertions(+), 774 deletions(-)
