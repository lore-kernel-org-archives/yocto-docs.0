Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12817.1798040170585871979
 for <docs@lists.yoctoproject.org>;
 Wed, 23 Dec 2026 07:36:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=INVPyCaw;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C7CCD4E41A87
	for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 94C746088F;
	Wed, 23 Dec 2026 15:36:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 74FAD103C1421;
	Wed, 23 Dec 2026 16:36:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798040163; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=f7911hNoBQC1XJnFhRg/MTBXcCdPcjZOFh6yBimFvbI=;
	b=INVPyCawGgxWnbvjl0ahxE8c74jSMsydZMP6AH5+9+h2Ukt9vO/acNbLHVtiZiAm32E8DS
	CkY7U/5afrHS2pH+lGt3wLnEPUzuO7pOKM0eo7HKYEp76jtXqDi2hT2IwlpMhK9+hrzA2h
	/ECJKo+6Ptjot4R44xnekRxyQqzG0m1E72b3rDelas5mw4mrgdnZExjoMitmuOFPqGqfKU
	ITzunlXBIrTnB8UQKhwwVE2BBAfYVDDxR/kPaOYJGpyj1B2Y/yoPhZQtP/HS/lCvYXgzK8
	LwLulbi4xgaFcf8kyi0kQW35XRrL5Gbe0AM18ldBvwDQchOxYNquLup1hZSP+Q==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 16:36:02 +0100
Message-Id: <DNS81JAP2U0B.2M4N8454TYI4Y@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
Subject: [wrynose] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 23 Dec 2026 15:36:15 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10994

The following changes since commit 471a9cfe8607bb97bd4fc96555d371f07ba7c04b=
:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:35 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs wrynose-next

for you to fetch changes up to 28f6d9aa45f2a287d2181b9970602035d0b1adba:

  ref-manual: classes: remove sdl bbclass (2026-12-23 15:39:37 +0100)

----------------------------------------------------------------
Lee Chee Yang (1):
      migration-guide: add release notes for 5.0.22

Maxin B. John (4):
      release-notes-5.1: refer to the PR service instead of prserv
      ref-manual: classes: remove prserv bbclass
      ref-manual: classes: remove gzipnative bbclass
      ref-manual: classes: remove sdl bbclass

 documentation/migration-guides/release-5.0.rst     |    1 +
 .../migration-guides/release-notes-5.0.22.rst      | 1257 ++++++++++++++++=
++++
 .../migration-guides/release-notes-5.1.rst         |    5 +-
 documentation/ref-manual/classes.rst               |   32 -
 4 files changed, 1261 insertions(+), 34 deletions(-)
 create mode 100644 documentation/migration-guides/release-notes-5.0.22.rst
