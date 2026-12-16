Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10896.1797429276926939072
 for <docs@lists.yoctoproject.org>;
 Wed, 16 Dec 2026 05:54:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=FWh9wSCV;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8BB2B4E419E1;
	Wed, 16 Dec 2026 13:54:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 589E260887;
	Wed, 16 Dec 2026 13:54:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA9A0103C104E;
	Wed, 16 Dec 2026 14:54:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429269; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HVD7KA2hIc/INmLJ+rYGsohTAJPYY0eMch8ugUaSYFI=;
	b=FWh9wSCVGv+icRfyalOiw5RYYt9zzNsNBnc93hVBXCOQblcl4cLD1/80vuzHeezv3YOXHz
	PqqnQMtq9108Xbb+ana/vb5HmvWsfUMLwalLZ8r6KZWcXlBG2iQs+3+yx5wE2JI6eKFLms
	9pyJjLsf35Tw8YdbUgfOdkSqc51PQ6dEVStFY9RYLcowoLKeDl7nTdIUQJPnjiJjXWPOxu
	dCdl5kN2htzzQ/ahhKjsHO/0I3yEkcE7dTLea1PT9to/8MSRMBiV0Oc231b1iEJJEBsweF
	1ZCp46NYaJo2vaydI4yXMOln7kyMXQqvkkWqkKcMdQSxIuLuhCha/eyxs4Ngaw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:54:28 +0100
Message-Id: <DNM7HYHZ9NMV.H1214LDPFVZN@bootlin.com>
To: <daniel.turull@ericsson.com>, <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH v3] contributor-guide/submit-changes.rst:
 document sending patches via B4 Relay
Cc: <paul@pbarker.dev>
From: "Antonin Godard" <antonin.godard@bootlin.com>
References: <20261211-b4-send-v3-1-324103733d2a@ericsson.com>
In-Reply-To: <20261211-b4-send-v3-1-324103733d2a@ericsson.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Wed, 16 Dec 2026 13:54:40 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10969

On Fri Dec 11, 2026 at 11:19 AM CET, Daniel Turull via docs wrote:
> From: Daniel Turull <daniel.turull@ericsson.com>
>
> Contributors who cannot use git send-email, for example because their
> corporate SMTP server is unavailable or alters messages, have no document=
ed
> alternative. Add a section pointing to the b4 documentation and to Paul
[...]

Applied to master, thanks!

Antonin
