Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6949.1796811182099250955
 for <docs@lists.yoctoproject.org>;
 Wed, 09 Dec 2026 02:13:02 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=MkHTBBZd;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7E94B1A19E4;
	Wed,  9 Dec 2026 10:13:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4CE5C601DE;
	Wed,  9 Dec 2026 10:13:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9EFD911ED098E;
	Wed, 09 Dec 2026 11:12:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796811179; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=j5V2mECNKWVHunn98yOEHtMc9ddy5soBAYn8k0WNd0o=;
	b=MkHTBBZd+SmsTqTc16PmAr3jS3UsrGHrXTxkahMhwlfRtKfykwcITmQ9uEcu65t8Obhejd
	9gO33hgEo0WJafBbT4wXppfCyaihWrxYesYqaa+TH8par3W8OylEv8C9FaYIFyuedcH4UX
	DtAUIx2AnfAiosC7nYJ8vkyyjMaazV+bMXYO4ZRj7+3exL9sBy7LF1zjmcznN5PVtiQD8N
	rr4swgUR75rDMFMj6DQsdd/OdosulpAEvoGnvt9dpP1jNUBJUnVmXhVXpNJNmg5ifcty2y
	01GkvzLvvxIvDtTuoT+yJi9Z+3PmCJKgJMBC8/A1NUXPneP75FgvNM409dIfLg==
From: Antonin Godard <antonin.godard@bootlin.com>
To: docs@lists.yoctoproject.org,
	Sean Nyekjaer <sean@geanix.com>
Cc: Antonin Godard <antonin.godard@bootlin.com>,
	alex.kanavin@gmail.com,
	joerg.vehlow@emlix.com,
	peter.kjellerstedt@axis.com
Subject: Re: [PATCH] ref-manual/variables.rst: INCOMPATIBLE_LICENSE: document SDK check opt-out
Date: Wed,  9 Dec 2026 11:11:25 +0100
Message-ID: <179681082434.72383.2407420886305562069.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261126131309.2581142-1-sean@geanix.com>
References: <20261126131309.2581142-1-sean@geanix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 09 Dec 2026 10:13:03 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10931

Applied to master, thanks!

[1/1] ref-manual/variables.rst: INCOMPATIBLE_LICENSE: document SDK check =
opt-out
      https://git.yoctoproject.org/yocto-docs/commit/?id=3Ddefc874f3d38
