Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18366.1797505362840827143
 for <docs@lists.yoctoproject.org>;
 Thu, 17 Dec 2026 03:02:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=0z2agYJ2;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12F55C072A0
	for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 11:02:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 889E2604ED;
	Thu, 17 Dec 2026 11:02:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id EA8A5103C1F6E;
	Thu, 17 Dec 2026 12:02:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797505356; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tK0MSLwI8HrZvFJLxXcN7oMEzTKHCcKAccqvS4mcYgs=;
	b=0z2agYJ2ePwpTHjRlF5qv9H0RS3wQ5+0Y277K7umD7axlf9i1L5Lc0wpXAsDgGs5UyDbQo
	ea1gkdjmb0oGlkZz6FUzcw5lD7QjoYFpeolK2zJZsp9Z33eDSF1eD97WHUwWBx6Uaz+S+a
	TwJxXFj8POhoqbATeRCPthbSGyRwgSNzfHKHn2+Ti6R5vkDWDEEXa45Pnp1/wZVoksAY3H
	AabCSXenImCypCnBQtzg8SVb1VCi0GZePoLdvMMIcg9qBVU3M7kFJEM26HYZ/VakoznXDT
	dbiY/A4+xSOjOBh8a1djwDQwG4bhzHqB8WlxsaOSuD9qUS+3Sx1EYJch5H3mSQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 12:02:33 +0100
Message-Id: <DNMYGVTXC2SX.1W09WGDVNJRL8@bootlin.com>
To: <tim.orling@konsulko.com>, <docs@lists.yoctoproject.org>
Subject: Re: [docs] [PATCH] ref-manual/qa-checks.rst: document perl-rdeps
From: "Antonin Godard" <antonin.godard@bootlin.com>
References: <20261130183439.2471243-1-tim.orling@konsulko.com>
In-Reply-To: <20261130183439.2471243-1-tim.orling@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 17 Dec 2026 11:02:54 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10971

On Mon Nov 30, 2026 at 7:34 PM CET, Tim Orling via docs wrote:
> Document the opt-in perl-rdeps QA check added by the oe-core series
> "perl: generate module dependencies with perl.req", which reports Perl
> modules a package uses but its RDEPENDS do not provide.
>
> Tested with "make html": no new warnings.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
> NOTE: Depends on series not yet merged to oe-core

I see this hasn't made it upstream yet, which is why I held off reviewing t=
his
yet. Don't mind reminding me to review this patch if I miss the merge on
OE-Core.

Thanks!
Antonin
