Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96868.1797327889098066667
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 01:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=qjM3ERro;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 690EFC026C4
	for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:45:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BE9F360080;
	Tue, 15 Dec 2026 09:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A50AB103C1CB3;
	Tue, 15 Dec 2026 10:44:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=ac8Ge66Y6WrY0xP768i0ZWpBw9h9Y9SmL+E00s67XW0=;
	b=qjM3ERroYVcmHmXHRZDsZQB+kkEgA1txMM+iMlCvfie7ZxXPlYvOULNwumZN2qacaB26KD
	nKHgt27c7MnBbpTVwaeKlAl5MMT9DsCVC5VcdKQfFaFo1FLxCxNqjTUt7LsoZh3lz81EmR
	QbJuk1JfXkuZuVwWzhzabkx5r4QYDzLY2YIH/3XF4o7mIEKVR7ZMsmwpKbs62YHDzfqeLI
	rGSo4TI7K+NkuSm1PxVrGK5xpQW+LaKLa8mc+SwllU3HbvIpkWvssyKrLIf1BBeNvoxyoX
	ewphalK0h2TLpHcmknTUthLEDK2Kz+OqMawN3jja1yJJ/tZ3m78t2WtGp2A5dA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:44:44 +0100
Message-Id: <DNL7K7AJDHDB.29S1IHP4LVO9J@bootlin.com>
Subject: [blacksail] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:44:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10959

The following changes since commit 7287ad900f724cabe3b0674dfbb5aba70a969912=
:

  migration-guide: add release notes for 6.1.1 (2026-12-03 15:34:23 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs blacksail-next

for you to fetch changes up to 96efc50b1ebe0fe4517f67a732a822277080a38e:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:29 +0100)

----------------------------------------------------------------
Antonin Godard (1):
      ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points

Daniel Turull (1):
      contributor-guide/submit-changes.rst: document sending patches via B4=
 Relay

 documentation/contributor-guide/submit-changes.rst | 56 ++++++++++++++++++=
++++
 documentation/ref-manual/variables.rst             |  6 +--
 2 files changed, 59 insertions(+), 3 deletions(-)
