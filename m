Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.96867.1797327889097556487
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 01:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=vWjaMKaB;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4CE9CC08CA8;
	Tue, 15 Dec 2026 09:45:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6178D60080;
	Tue, 15 Dec 2026 09:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AACA4103C1438;
	Tue, 15 Dec 2026 10:44:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=AprBpYHxPpuebs5dyXF+tNndm5cc5n3DAWtoN4ae0I0=;
	b=vWjaMKaBElI7gnBfWOhuilMn7sEaFZaZ3Wdq4dv7lU18GbG1/3xx7NsEPOmM2CxRhnBPQg
	J6tDhzNKUGU4MnmFK4c/jamHp6wodiNt6cXEehTUe35DDnkAexZb2tE0vAV4ZzFONPx1UQ
	+EyZQYhTno9mbJSQcM7XP5luaSauBaL8HZ60bFucAIXN0dZ/e1yjkl9gbJ3LvTWbTH3gwH
	YmV9RDsehxyDE4cWS4qUG/AWeLPw27zEJgkj97p7hrtGT1alMTeB7NPIlNWvqRIdwOjYaK
	D539ySkrmo491EpVins/Y01C76cCEdEtic2InbGLLDZfdQWcK7eEjirXrunW4g==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:44:43 +0100
Message-Id: <DNL7K6XBPICV.20RIPAFIGLCX3@bootlin.com>
Subject: [wrynose] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:44:58 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10960

The following changes since commit b7543428e9c5f445d5c169ded1faefa0591e5378=
:

  migration-guide: add release notes for 6.0.5 (2026-12-03 15:34:34 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs wrynose-next

for you to fetch changes up to 471a9cfe8607bb97bd4fc96555d371f07ba7c04b:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:35 +0100)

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
