Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12816.1798040170373067615
 for <docs@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:36:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=gQSCRzu3;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 689CC1A1BBE
	for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3D4976088F;
	Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6ED77103C1216;
	Wed, 23 Dec 2026 16:36:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798040163; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=GxlBgu3+uAzzLA8kJDYWbDMfpTrU6yTc/S9P/6wki1I=;
	b=gQSCRzu3nCs7VhKMY1uJJ7+uI2zZCeMEQrN2Q/rYLOn8xNOZYKaduq/aKhPL9p4tnvGXiW
	DuwBCq/fi6iY2f5nzJAj6cWQCRASIzLSsMoCL1UPXsy/x5YRhotnG4PzElq9irWap+xGhw
	qVP2OI00Ft7ZyYWQBRVSh0R0glhxJ3O/XgwBdAj0yI9SdAQOU5oNqUHmZyEi5VE6S8sn0l
	zK4GwV4Z+BaXhTMPLBwZmRvEhWGmJpecUpiRy8KjFUQxa2a6Uts73VQxQSi1dr+WTUWZRB
	mHJ42TSF6mWf4L+PdLVHDR9k/RfR36wtdElJE9EG98MNLWg8pftOv4TOq5llXw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:36:01 +0100
Message-Id: <DNS81J20G34E.1QS1XOGDAVIMM@bootlin.com>
Subject: [scarthgap] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:14 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10993

The following changes since commit 27ff9612266e4329d8d378de9f3be1a635557406=
:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:39 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs scarthgap-next

for you to fetch changes up to 088ce608591beeda3b69f980c2968b332138f5a3:

  ref-manual: classes: remove sdl bbclass (2026-12-23 15:38:44 +0100)

----------------------------------------------------------------
Lee Chee Yang (1):
      migration-guide: add release notes for 5.0.22

Maxin B. John (3):
      ref-manual: classes: remove prserv bbclass
      ref-manual: classes: remove gzipnative bbclass
      ref-manual: classes: remove sdl bbclass

 documentation/migration-guides/release-5.0.rst     |    1 +
 .../migration-guides/release-notes-5.0.22.rst      | 1257 ++++++++++++++++=
++++
 documentation/ref-manual/classes.rst               |   32 -
 3 files changed, 1258 insertions(+), 32 deletions(-)
 create mode 100644 documentation/migration-guides/release-notes-5.0.22.rst
