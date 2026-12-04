Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1500.1796403131425423214
 for <docs@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:52:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=1gl8GuLJ;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2EEA04E41890
	for <docs@lists.yoctoproject.org>; Fri,  4 Dec 2026 16:52:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D232E603C4;
	Fri,  4 Dec 2026 16:52:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AE6B911EA1761;
	Fri, 04 Dec 2026 17:52:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796403124; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=rCRKSUU6cgkhupKfIYuCeAoAeP20iY9eQK7n1N5qKtE=;
	b=1gl8GuLJpd/HSOqwlBGnZNKYCoFtEEIc8xuHQNhZTIr4fc7ttodVcnM3Bce+YN4zmvy54b
	UzxYo5Ncmht7wlyCrahEss9dZLgX23CyHrC01rfjUIpWw0J9aqUdLlliKcsdWAMUROQTKM
	h0SxOoEe5SiI4USKkvMNO096ZOrsR9ylzqAN+XQRfrrbeKQQ29EoI+0yNH85IeGlUw9qdD
	+btWZqNH+jAiq6Lx2wqjgiv47Zy6N8Hc73rOWVJx2VmgmQI47/sBh7jLS9kGG20dXAKyRU
	1xlPmUOz9Y4LFrpYXdtAIe0JPok1hcob7XlMuuBM608glQh7xVBYC3Uq20odaQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 17:52:03 +0100
Message-Id: <DNC3RE2WOJJ4.BZ41NIL07G0J@bootlin.com>
Subject: [master] Pull request
Cc: <docs@lists.yoctoproject.org>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:52:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10920

The following changes since commit 1ced0db0c39bb85213a3c20dd32158430944ea4e=
:

  tools/gen-releases-svg: simplify tempfile usage (2026-11-20 09:29:07 +010=
0)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs master-next

for you to fetch changes up to 4b719f8868b343ec7e65c6a35c1c3e2e49b6eccd:

  migration-guide: add release notes for 6.1.1 (2026-12-03 15:04:53 +0100)

----------------------------------------------------------------
Antonin Godard (3):
      conf.py: enable sphinx.ext.autodoc
      ref-manual/terms.rst: add the Datastore definition
      ref-manual: add a Library Functions section

Lee Chee Yang (2):
      migration-guide: add release notes for 6.0.5
      migration-guide: add release notes for 6.1.1

Sean Nyekjaer (1):
      ref-manual/variables.rst: INCOMPATIBLE_LICENSE: document SDK check op=
t-out

Trevor Woerner (4):
      sphinx: add a lexer for wic kickstart files
      docs: use the wks lexer for the kickstart examples
      sphinx: add a lexer for pydevshell sessions
      dev-manual: use the pydevshell lexer for the session example

 documentation/README                               |  21 ++
 documentation/conf.py                              |  37 ++-
 .../dev-manual/python-development-shell.rst        |   4 +-
 documentation/dev-manual/wic.rst                   |   6 +-
 documentation/migration-guides/release-6.0.rst     |   1 +
 documentation/migration-guides/release-6.1.rst     |   1 +
 .../migration-guides/release-notes-6.0.5.rst       | 299 +++++++++++++++++=
++++
 .../migration-guides/release-notes-6.1.1.rst       | 263 +++++++++++++++++=
+
 documentation/ref-manual/index.rst                 |   1 +
 documentation/ref-manual/kickstart.rst             |  16 +-
 documentation/ref-manual/library-functions.rst     |  72 +++++
 documentation/ref-manual/terms.rst                 |   3 +
 documentation/ref-manual/variables.rst             |  20 +-
 documentation/sphinx/pydevshell-lexer.py           |  51 ++++
 documentation/sphinx/wks-lexer.py                  |  60 +++++
 15 files changed, 842 insertions(+), 13 deletions(-)
 create mode 100644 documentation/migration-guides/release-notes-6.0.5.rst
 create mode 100644 documentation/migration-guides/release-notes-6.1.1.rst
 create mode 100644 documentation/ref-manual/library-functions.rst
 create mode 100644 documentation/sphinx/pydevshell-lexer.py
 create mode 100644 documentation/sphinx/wks-lexer.py
