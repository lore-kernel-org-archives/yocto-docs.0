Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72051.1797935881355754726
 for <docs@lists.yoctoproject.org>;
 Tue, 22 Dec 2026 02:38:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=gUwsXTMt;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 19B4D1A1BA8
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:37:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D3A62602E5
	for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:37:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 182A4103C204D;
	Tue, 22 Dec 2026 11:37:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797935878; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=SdNtIxw6RUsDA58IhdQItosoNLQQJQ1v9aakkFQ0Jq4=;
	b=gUwsXTMtU3m4xL5TJOU9+tE4DN4exNXoMHD5yRP+qKKaS43Vh95elj9NqsHhXPqTZoJUVk
	EazYuIZbqpOGDauXjRZgskE7pEXFqmD5Xk5Ek4b9471Ier3u67/vA7SDyMOpoZlI064Td6
	kicg4jJOdvC1mAWfGmnUlvO94Qyuc12n43X+Nqa1nzmtvG8bMGOv+A61NvGvjEQMztNXKw
	uvB77bnQn8AWEAn6fYv622oQDBZINUc4dcXk3/GZ/6CZgk4B4VgaMg6F3w55VNbDCOHbnq
	1iG4IvQ7cGUKiwOsN4tiYjDGq39DQEx36S4BcLb+tecv2uFP89OVLRo131m3oA==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v2 0/5] Add support for documentation tags
Date: Tue, 22 Dec 2026 11:37:48 +0100
Message-Id: <20261222-tags-v2-0-b3ed6dc62604@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWNQQ6CMBBFr0JmbU2nBq2uvIdh0cIIY5SStjYa0
 rtbIC5f8v77MwTyTAEu1QyeEgd2YwG1q6AdzNiT4K4wKKmOKBWKaPogDlbX2uBJWVJQ1MnTnT9
 r5tZsHN72QW1ctosxcIjOf9efhIv3T+otmVBI0dWmkyjxTIau1rn45HHfuhc0OecfNWji1KwAA
 AA=
X-Change-ID: 20261021-tags-3b858a172be2
To: docs@lists.yoctoproject.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7334;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=MytpPgR8HRIKyMuCF+eUKhSjfeyW7QD7YxWgdxfAKgE=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKlL/V7vreMSW8P4Lv82XIIUhJgjHuWXzxzzc/
 B09FZrrHBKJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaypS/wAKCRDRgEFAKaOo
 NlcWD/0YIGQhnoUNWYkfpZaDb4cgmy5oYlBcYPElNpeG+Ymda2of209q9CZCVy2WkFLFRCjtTPc
 WwclUiItLxe0R7kD6nnN5QnmRL5KX/SQLiig61feWf9OYLSkw17wYfaa83MJFpVb8tgBWD+axel
 lY9VKkLSMQdO13sxcblCHgXxAAjPaw61Wzd0XC1sYChQ6pppJ/unaf8nQpt8FoGolCXUCldcmL7
 HHum5zhudUIKQIJC33MAehgkq3dKoSbiUBUPj9LIk56zlc0fBy+/+gWpQQMMPKdNcfotBFwAqBF
 ndnq1Tvwc+fCLyF9sWksYQTpFs9Om8qVbX7DZT4ye45cXFjpa+GxGNVG4u8yVGqI1r3KQsHjV+w
 yV2qAEFUM96r1cDHw26ZgMQopxLq3trxxVyNU0YKjSw8AFo7mOv1K9Izro5NCuZNsnUIz5nndo4
 Rn1oQgpMuRapno3AWMxgAvaGuXrTtNb9PYIqlPwBqIfNDWRMhxqAf9d28U68Abj7dR93C2/pRNb
 PmrBpOTE/Hb7CDHZR3nh827Fqe+7ZMJdkgvAFcfLcp4/1cQ0QOmByERwRFF0y2ezXe5Jrz/D7/Z
 Th7dYQ88+T3acZpwA1dfF04L5cmzdW9nORlHL23xwh3hpiKtUOOhtMYeyK4Gq5HXL/9OY3QOD36
 a0F/LXrCav4tOfg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 22 Dec 2026 10:38:06 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10987

This series aims at making discovering documentation easier for users.
The Yocto Project documentation is a long-lasting repository and
nowadays has *lots* of documentation:

=E2=9D=AF cat -p $(find . -name "*.rst" | grep -v migration-guides) | wc =
-l
61530

Looking for documentation has always been a trouble of mine, so this
series adds support for tags. Tags are keywords that show at the bottom
of pages and that group different sections of the documentation by a
common category.

For example, all sstate related pages are grouped under the 'sstate'
tag. Users wanting to learn about its concept or how to use it can know
where to go from the 'sstate' tag page.

A tag overview page is also created and lists all known documentation tag=
s.

A series will be sent to OE-Core to add sphinx-tags to the buildtools
tarball used on the Autobuilder for the docs build (update: now merged).

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Changes in v2:
- rebase on master-next
- add the governance tag for the governance section and add it for the
  security team and supported features pages
- add the core-api tag for the library functions section
- tag the new ref-manual layers page with oe-concepts
- add the bitbake tag for the page linking to the bitbake user manual
- squash patch 1 to 3, detail why sphinx-design is needed in commit
  message
- remove makefile patch for splithtml tag, just use builder_html which
  preexists and is the same
- thanks Quentin for the reviews!
- Link to v1: https://patch.msgid.link/20261028-tags-v1-0-d5ad01019eae@bo=
otlin.com

---
Antonin Godard (5):
      conf.py: enable the sphinx-tags extension
      sphinx-static/theme_overrides.css: customize tags appearance
      docs-wide: tag sections
      index.rst: link to the tags overview page
      standards.md: add note about document tags

 documentation/.gitignore                           |  1 +
 documentation/Makefile                             |  2 +-
 documentation/Pipfile                              |  2 ++
 documentation/bitbake.rst                          |  4 ++++
 documentation/conf.py                              |  8 ++++++++
 .../ai-assisted-contribution-policy.rst            |  4 ++++
 .../contributor-guide/identify-component.rst       |  4 ++++
 .../contributor-guide/recipe-style-guide.rst       |  4 ++++
 documentation/contributor-guide/report-defect.rst  |  4 ++++
 documentation/contributor-guide/submit-changes.rst |  4 ++++
 documentation/conventions.rst                      |  4 ++++
 documentation/dev-manual/bblock.rst                |  3 +++
 documentation/dev-manual/bmaptool.rst              |  4 ++++
 documentation/dev-manual/build-quality.rst         |  3 +++
 documentation/dev-manual/building.rst              |  3 +++
 documentation/dev-manual/creating-fragments.rst    |  4 ++++
 documentation/dev-manual/custom-distribution.rst   |  4 ++++
 .../custom-template-configuration-directory.rst    |  3 +++
 documentation/dev-manual/customizing-images.rst    |  3 +++
 documentation/dev-manual/debugging.rst             |  3 +++
 documentation/dev-manual/development-shell.rst     |  3 +++
 documentation/dev-manual/device-manager.rst        |  3 +++
 documentation/dev-manual/devtool.rst               |  4 ++++
 documentation/dev-manual/disk-space.rst            |  4 ++++
 .../dev-manual/efficiently-fetching-sources.rst    |  3 +++
 documentation/dev-manual/error-reporting-tool.rst  |  3 +++
 documentation/dev-manual/external-scm.rst          |  3 +++
 documentation/dev-manual/external-toolchain.rst    |  4 ++++
 documentation/dev-manual/gobject-introspection.rst |  3 +++
 documentation/dev-manual/hashequivserver.rst       |  4 ++++
 documentation/dev-manual/init-manager.rst          |  4 ++++
 documentation/dev-manual/layers.rst                |  3 +++
 documentation/dev-manual/libraries.rst             |  3 +++
 documentation/dev-manual/licenses.rst              |  3 +++
 documentation/dev-manual/limiting-resources.rst    |  4 ++++
 documentation/dev-manual/multiconfig.rst           |  4 ++++
 documentation/dev-manual/new-machine.rst           |  3 +++
 documentation/dev-manual/new-recipe.rst            |  3 +++
 documentation/dev-manual/packages.rst              |  3 +++
 documentation/dev-manual/poky-manual-setup.rst     |  4 ++++
 documentation/dev-manual/prebuilt-libraries.rst    |  3 +++
 .../dev-manual/python-development-shell.rst        |  3 +++
 documentation/dev-manual/qemu.rst                  |  4 ++++
 documentation/dev-manual/quilt.rst                 |  3 +++
 documentation/dev-manual/sbom.rst                  |  4 ++++
 documentation/dev-manual/speeding-up-build.rst     |  3 +++
 documentation/dev-manual/sstate-mirrors-setup.rst  |  4 ++++
 documentation/dev-manual/start.rst                 |  4 ++++
 documentation/dev-manual/temporary-source-code.rst |  4 ++++
 documentation/dev-manual/upgrading-recipes.rst     |  3 +++
 documentation/dev-manual/wayland.rst               |  3 +++
 documentation/dev-manual/wic.rst                   |  3 +++
 documentation/dev-manual/x32-psabi.rst             |  3 +++
 documentation/governance/history.rst               |  4 ++++
 documentation/governance/leadership.rst            |  4 ++++
 documentation/index.rst                            | 11 +++++++++++
 documentation/kernel-dev/index.rst                 |  4 ++++
 documentation/overview-manual/concepts.rst         |  4 ++++
 .../overview-manual/development-environment.rst    |  4 ++++
 documentation/overview-manual/yp-intro.rst         |  4 ++++
 documentation/profile-manual/index.rst             |  4 ++++
 documentation/ref-manual/devtool-reference.rst     |  4 ++++
 documentation/ref-manual/fragments.rst             |  4 ++++
 documentation/ref-manual/kickstart.rst             |  4 ++++
 documentation/ref-manual/layers.rst                |  4 ++++
 documentation/ref-manual/library-functions.rst     |  4 ++++
 documentation/ref-manual/release-process.rst       |  4 ++++
 .../yocto-project-supported-features.rst           |  4 ++++
 documentation/sdk-manual/index.rst                 |  4 ++++
 .../security-manual/build-process-security.rst     |  4 ++++
 documentation/security-manual/read-only-rootfs.rst |  3 +++
 documentation/security-manual/securing-images.rst  |  3 +++
 documentation/security-manual/sstate-signing.rst   |  4 ++++
 documentation/security-manual/vulnerabilities.rst  |  3 +++
 documentation/security-reference/index.rst         |  4 ++++
 documentation/security-reference/security-team.rst |  4 ++++
 documentation/sphinx-static/theme_overrides.css    | 23 ++++++++++++++++=
++++++
 documentation/standards.md                         | 15 ++++++++++++++
 documentation/test-manual/ptest.rst                |  4 ++++
 documentation/test-manual/reproducible-builds.rst  |  4 ++++
 documentation/test-manual/runtime-testing.rst      |  3 +++
 documentation/test-manual/test-process.rst         |  4 ++++
 documentation/toaster-manual/index.rst             |  4 ++++
 .../tools/host_packages_scripts/pip3_docs.sh       |  2 +-
 84 files changed, 336 insertions(+), 2 deletions(-)
---
base-commit: 6fd8f9c83cf10afef5fecb4375917a3ac5e45d10
change-id: 20261021-tags-3b858a172be2

