Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.96598.1797327889146806084
 for <docs@lists.yoctoproject.org>;
 Tue, 15 Dec 2026 01:44:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Ova9oKBT;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DBF5E1A1AC7
	for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:44:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE0D960895;
	Tue, 15 Dec 2026 09:44:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B64BB103C1CB0;
	Tue, 15 Dec 2026 10:44:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797327885; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=W47wFsRQ8fqOWFSAZ89vY9UOTSkArDjJcdQwQ4OQGLQ=;
	b=Ova9oKBT4ObsHZWFddJoQCJomebtR7d4QEbZ8Zf8aTKpSOTAnWPmdVkeF1MBxbGz2mzuFP
	5tLZZnnUSTPouB4IMqtz2wfe/ywGQQAOcQX232o/h4DEM/IopakMYhg5rojzq0JRYOKyfK
	amYWMT4pFbM1HxppML2aBgOHW2wSj5zRalFZKJY3Miiudz8Lw2A9VwEzmEv2hiHxhiSwYr
	+G3wgWdnrvP7CVvT2k8bJCTa+Q6440gfWLKUkmjUO0kjRyGDPmabBuLAaOIs05SBpDO1lQ
	AknNyyeoez73gHQjME2My6JwFCBsZmdpVO4gANZZemXsPG6XiZRrPAwg+PR0wQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 10:44:42 +0100
Message-Id: <DNL7K6OP96XI.2UJJZP2HKZNKT@bootlin.com>
Subject: [scarthgap] Pull request
Cc: <docs@lists.yoctoproject.org>, "Yoann Congal" <yoann.congal@smile.fr>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Paul Barker" <paul@pbarker.dev>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Tue, 15 Dec 2026 09:44:59 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10962

The following changes since commit fbefb1b1018cec911ebd026c5e3c16134e4e5335=
:

  migration-guides/release-notes-5.0.17.rst: fix the oecore download URL (2=
026-11-20 13:19:07 +0100)

are available in the Git repository at:

  git@push.yoctoproject.org:yocto-docs scarthgap-next

for you to fetch changes up to 27ff9612266e4329d8d378de9f3be1a635557406:

  ref-manual/variables.rst: SRC_URI: fix intro phrases to bullet points (20=
26-12-15 10:10:39 +0100)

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
