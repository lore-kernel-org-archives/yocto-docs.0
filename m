Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1501.1796403132188733138
 for <docs@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:52:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=0NGIXdn1;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2719DC026D8
	for <docs@lists.yoctoproject.org>; Fri,  4 Dec 2026 16:52:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 14F6D6088A;
	Fri,  4 Dec 2026 16:52:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DC58911EA04FF;
	Fri, 04 Dec 2026 17:52:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796403124; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=VLF9EdECAwDQFKZjwyyPjY/nGPfifzKgBTmoXDnrBvw=;
	b=0NGIXdn1TJOHlAepA5aIgwd5IgtgW8IvKJ+IQJvSBMDmJkBG9rl2XAZlTfD+xbbEz20YZT
	gZFG0uGV+SegB4khKtf3kvD/hja5qdtbOZf6eDY+QBsElub11kKveS/YpC8KbfI1jmM32S
	/+pex+A6YIoD+bzdMwyxvkiCzLH904Qic1dVNopJJhR6iBAXF7vUDngyKtQd6nY2tQ/rbw
	LSODSpssEN43tk1VL11JeugvTdr1/RF856GX3Sx1matC8naZ/u2psdDsYjZcEvFcO/hn7P
	l3ZjxnXYyoeuY1epIcTrzUtrII3gTWNWFeHQogfmKRw9p9vq3zHjVeUAxUOBfw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 17:52:01 +0100
Message-Id: <DNC3RDDFFNLW.K0TLROOW3RW9@bootlin.com>
Subject: [wrynose] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:52:22 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10919

The following changes since commit 3f1ac4dc4fd3055888000f2fbb72b3f7becc76c6=
:

  migration-guides/release-notes-5.0.17.rst: fix the oecore download URL (2=
026-11-20 13:22:13 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs wrynose-next

for you to fetch changes up to b7543428e9c5f445d5c169ded1faefa0591e5378:

  migration-guide: add release notes for 6.0.5 (2026-12-03 15:34:34 +0100)

----------------------------------------------------------------
Lee Chee Yang (1):
      migration-guide: add release notes for 6.0.5

 documentation/migration-guides/release-6.0.rst     |   1 +
 .../migration-guides/release-notes-6.0.5.rst       | 299 +++++++++++++++++=
++++
 2 files changed, 300 insertions(+)
 create mode 100644 documentation/migration-guides/release-notes-6.0.5.rst
fatal: the remote end hung up unexpectedly
