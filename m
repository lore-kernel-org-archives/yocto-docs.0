Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1404.1796403131471646004
 for <docs@lists.yoctoproject.org>;
 Fri, 04 Dec 2026 08:52:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=mOoyEqd/;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 5F5031A1957;
	Fri,  4 Dec 2026 16:52:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1FFFF6088C;
	Fri,  4 Dec 2026 16:52:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id DD59C11EA0778;
	Fri, 04 Dec 2026 17:52:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796403124; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=Sd5P6PEuaRdrMozcm9oF86dCMqxEsxS/Jfwom110rSM=;
	b=mOoyEqd/CAE35sHqiEvNGPbRwS6ysXQcpaCkphDsczjj0S0PJ4YBZcr/gy+hs//OwH/ggM
	PAXMga7SQ2OCm6CO2pB2B1cqJZhr7wUv+Ejy7lvv1iUHjqRPTCFzOD3HUMR1LTnKd+sutv
	NzYEX4gGEhY9nO2FAeqHOfSuVJJ0LNc+9PHF1R0vrEF0CJIKAoEyI8YFhqoFc231rKKJSN
	1cJS4t2E5fNZjgTmXelxovSc3JpiOxPpfQ5nTILhcsFv0wt/4zlyFG0obg/TP0r7suMqvv
	uf/NT54QkEeJWDj4PzOU6bHJZIXKCaPF07gFBoY33l4wHThJorEkbSv6IuKp3g==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 17:52:02 +0100
Message-Id: <DNC3RDP75YR2.3Q74OPDYT6KUX@bootlin.com>
Subject: [blacksail] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Fri, 04 Dec 2026 16:52:23 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10921

The following changes since commit 47e90081e183a871a94a048193eded1452001c58=
:

  migration-guides/release-notes-5.0.17.rst: fix the oecore download URL (2=
026-11-20 13:21:58 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs blacksail-next

for you to fetch changes up to 7287ad900f724cabe3b0674dfbb5aba70a969912:

  migration-guide: add release notes for 6.1.1 (2026-12-03 15:34:23 +0100)

----------------------------------------------------------------
Lee Chee Yang (2):
      migration-guide: add release notes for 6.0.5
      migration-guide: add release notes for 6.1.1

 documentation/migration-guides/release-6.0.rst     |   1 +
 documentation/migration-guides/release-6.1.rst     |   1 +
 .../migration-guides/release-notes-6.0.5.rst       | 299 +++++++++++++++++=
++++
 .../migration-guides/release-notes-6.1.1.rst       | 263 +++++++++++++++++=
+
 4 files changed, 564 insertions(+)
 create mode 100644 documentation/migration-guides/release-notes-6.0.5.rst
 create mode 100644 documentation/migration-guides/release-notes-6.1.1.rst
