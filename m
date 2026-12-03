Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14769.1796306720022791627
 for <docs@lists.yoctoproject.org>;
 Thu, 03 Dec 2026 06:05:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=xi1ytwxe;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id CA6FB1A191C;
	Thu,  3 Dec 2026 14:05:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 96F34604ED;
	Thu,  3 Dec 2026 14:05:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4743811EA093B;
	Thu, 03 Dec 2026 15:05:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796306713; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=mLD7qznsmaqmg60UXUgUEKyyaZRDLMOztVkN0lWXnX0=;
	b=xi1ytwxe7pe5jn4+RF4WPwi8etfEqgPD3qZTlppaDzLJGOoiO00p3JFogAf+N+UmXOEgOp
	xL7jAE2eHe2U9T37hS6ns2cGXDOYF3/6FMgmosUosOc8uSi5j7l5C0Mg0SJSsPTi2c6y0h
	ZuHMJ6VXWSUPrMnLkYyHpaxBWRzBUX5McKf6yBZKIzokNk+QhJT0p5bRvXGzvNPSSU+ciM
	KSCS1DSgaxrhFt1/cTUF5vw5bZWc3HjrWUUSCV1AlV/dvD/0MXmjqIY3Xr/yb/pBWi8PK2
	uSle256g+r8nOTZunGo144DCpHgp/khfJnMVE1RBop7Jv0yska8Z3XVTYp//1Q==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 15:05:11 +0100
Message-Id: <DNB5L2VSJ8Y1.27T1VHAJLC1EF@bootlin.com>
Subject: Re: [docs] [PATCH 1/2] migration-guide: add release notes for 6.0.5
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <chee.yang.lee@intel.com>, <docs@lists.yoctoproject.org>
References: <20261203062331.1046241-1-chee.yang.lee@intel.com>
In-Reply-To: <20261203062331.1046241-1-chee.yang.lee@intel.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <docs.lists.yoctoproject.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <docs@lists.yoctoproject.org>; Thu, 03 Dec 2026 14:05:24 -0000
X-Groupsio-URL: https://lists.yoctoproject.org/g/docs/message/10917

On Thu Dec 3, 2026 at 7:23 AM CET, Lee Chee Yang via docs wrote:
> From: Lee Chee Yang <chee.yang.lee@intel.com>
>
> Signed-off-by: Lee Chee Yang <chee.yang.lee@intel.com>
> ---
>  .../migration-guides/release-6.0.rst          |   1 +
>  .../migration-guides/release-notes-6.0.5.rst  | 299 ++++++++++++++++++
>  2 files changed, 300 insertions(+)
>  create mode 100644 documentation/migration-guides/release-notes-6.0.5.rs=
t
>
> diff --git a/documentation/migration-guides/release-6.0.rst b/documentati=
on/migration-guides/release-6.0.rst
> index 676f2fb2c8..8c0c58671c 100644
> --- a/documentation/migration-guides/release-6.0.rst
> +++ b/documentation/migration-guides/release-6.0.rst
> @@ -12,3 +12,4 @@ Release 6.0 (wrynose)
>     release-notes-6.0.2
>     release-notes-6.0.3
>     release-notes-6.0.4
> +   release-notes-6.0.5
> diff --git a/documentation/migration-guides/release-notes-6.0.5.rst b/doc=
umentation/migration-guides/release-notes-6.0.5.rst
> new file mode 100644
> index 0000000000..20f3d0dcee
> --- /dev/null
> +++ b/documentation/migration-guides/release-notes-6.0.5.rst
> @@ -0,0 +1,299 @@
> +.. SPDX-License-Identifier: CC-BY-SA-2.0-UK
> +
> +Release notes for Yocto-6.0.5 (Wrynose)
> +---------------------------------------
> +
> +dropbear added follow-up patches for :cve_nist:`2019-6111` now change=20
> +"`scp -r host:dir <existing dir>`" to errors instead of doing something =
that could be exploited.
> +
> +python3-urllib3 patches for :cve_nist:`2026-97687` may throw a new warni=
ng in a configuration that
> +will be unsupported in futur release. User code will keep working but ch=
ange might be needed to
> +avoid the warning.
> +
> +rsync has been updated to 3.5.1 to fix CVEs for which were too difficult=
 to patch.
> +
> +
> +Security Fixes in Yocto-6.0.5
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +-  alsa-lib: Fix :cve_nist:`2026-90781`
> +-  bind: Fix :cve_nist:`2026-19033`, :cve_nist:`2026-19630`, :cve_nist:`=
2026-19662`,
> +   :cve_nist:`2026-19666`, :cve_nist:`2026-19667`, :cve_nist:`2026-19668=
`, :cve_nist:`2026-19941`,
> +   :cve_nist:`2026-75029`, :cve_nist:`2026-76163`, :cve_nist:`2026-77119=
`, :cve_nist:`2026-77692`,
> +   :cve_nist:`2026-78301`, :cve_nist:`2026-80274`, :cve_nist:`2026-81563=
`, :cve_nist:`2026-81736`,
> +   :cve_nist:`2026-94300`, :cve_nist:`2026-96888` and :cve_nist:`2026-97=
313`
> +-  bluez5: fix :cve_nist:`2026-19774`
> +-  boost: patch :cve_nist:`2023-34399`
> +-  curl: Fix :cve_nist:`2026-18924`, :cve_nist:`2026-80230`, :cve_nist:`=
2026-82208`,
> +   :cve_nist:`2026-86409`, :cve_nist:`2026-87864`, :cve_nist:`2026-92388=
` and :cve_nist:`2026-92389`
> +-  curl: Ignore :cve_nist:`2026-19931` if krb5 negotiate-auth not enable=
d
> +-  dropbear: Fix :cve_nist:`2019-6111` (follow-up fixes)
> +-  dropbear: Fix :cve_nist:`2026-35385`
> +-  expat: Fix :cve_nist:`2026-66046`, :cve_nist:`2026-76641`, :cve_nist:=
`2026-76956`,
> +   :cve_nist:`2026-76957`, :cve_nist:`2026-77214`, :cve_nist:`2026-93990=
` and
> +   :cve_nist:`2026-102633`
> +-  ffmpeg: Fix :cve_nist:`2026-66036` and :cve_nist:`2026-66041`
> +-  gcc: Fix :cve_nist:`2026-102010`
> +-  glib-2.0: Fix :cve_nist:`2026-16118`
> +-  glibc: Ignore :cve_nist:`2011-0536` and :cve_nist:`2025-0577`
> +-  glibc: Fix :cve_nist:`2026-86805` and :cve_nist:`2026-95818`
> +-  gnupg: Fix :cve_nist:`2026-105712`
> +-  gnutls: Fix :cve_nist:`2026-5260`, :cve_nist:`2026-42012`, :cve_nist:=
`2026-42013`,
> +   :cve_nist:`2026-42014` and :cve_nist:`2026-42015`
> +-  gnutls: Ignore :cve_nist:`2023-0361`
> +-  go: Fix :cve_nist:`2026-56857`, :cve_nist:`2026-56866`, :cve_nist:`20=
26-78659`,
> +   :cve_nist:`2026-78660`, :cve_nist:`2026-78663`, :cve_nist:`2026-78667=
`, :cve_nist:`2026-78669`,
> +   :cve_nist:`2026-94439`, :cve_nist:`2026-94440`, :cve_nist:`2026-94444=
`, :cve_nist:`2026-94447`,
> +   :cve_nist:`2026-94448`, :cve_nist:`2026-97030`, :cve_nist:`2026-97031=
`, :cve_nist:`2026-97032`
> +   and :cve_nist:`2026-111943`
> +-  graphene: Ignore :cve_nist:`2026-81281`
> +-  libarchive: Fix :cve_nist:`2026-15028`
> +-  libarchive: Ignore :cve_nist:`2026-4424`
> +-  libgcrypt: Fix :cve_nist:`2026-41989` and :cve_nist:`2026-41990`
> +-  libpcre2: Fix :cve_nist:`2026-86145`, :cve_nist:`2026-89156`, :cve_ni=
st:`2026-89157`,
> +   :cve_nist:`2026-89158`, :cve_nist:`2026-89160`, :cve_nist:`2026-89161=
`, :cve_nist:`2026-89162`
> +   and :cve_nist:`2026-103111`
> +-  libpng: Fix :cve_nist:`2026-33416`, :cve_nist:`2026-34757` and :cve_n=
ist:`2026-46675`
> +-  libsolv: Fix :cve_nist:`2026-48863`
> +-  nasm: Fix :cve_nist:`2026-6067` and :cve_nist:`2026-6068`
> +-  nfs-utils: Ignore :cve_nist:`2025-12801`
> +-  openssh: Fix :cve_nist:`2026-73281`, :cve_nist:`2026-73282`, :cve_nis=
t:`2026-73283` and
> +   :cve_nist:`2026-123158`
> +-  openssh: Ignore :cve_nist:`2026-55654` and :cve_nist:`2026-55655`
> +-  openssl: Ignore :cve_nist:`2015-3216`
> +-  openssl: Fix :cve_nist:`2026-35189`, :cve_nist:`2026-35191`, :cve_nis=
t:`2026-42772`,
> +   :cve_nist:`2026-54872`, :cve_nist:`2026-54873`, :cve_nist:`2026-54875=
`, :cve_nist:`2026-72897`,
> +   :cve_nist:`2026-75804`, :cve_nist:`2026-75805`, :cve_nist:`2026-75806=
`, :cve_nist:`2026-77696`,
> +   :cve_nist:`2026-84782` and :cve_nist:`2026-84784`
> +-  ovmf: Ignore :cve_nist:`2017-5731` and :cve_nist:`2019-14584`
> +-  perl: Fix :cve_nist:`2026-8376`, :cve_nist:`2026-13221`, :cve_nist:`2=
026-42496`,
> +   :cve_nist:`2026-57432` and :cve_nist:`2026-57433`
> +-  popt: Fix :cve_nist:`2026-18739` and :cve_nist:`2026-18743`
> +-  ppp: Ignore :cve_nist:`2020-15704`
> +-  pulseaudio: Ignore :cve_nist:`2020-15710` and :cve_nist:`2020-16123`
> +-  python3-cryptography: fix :cve_nist:`2026-69247`
> +-  python3-urllib3: Fix :cve_nist:`2026-44432`, :cve_nist:`2026-97687`, =
:cve_nist:`2026-97688` and
> +   :cve_nist:`2026-97689`
> +-  python3: Fix :cve_nist:`2026-114583` and :cve_nist:`2026-115557`
> +-  rsync: Fix :cve_nist:`2026-53783`, :cve_nist:`2026-53784`, :cve_nist:=
`2026-53785`,
> +   :cve_nist:`2026-53786`, :cve_nist:`2026-53788`, :cve_nist:`2026-53789=
`, :cve_nist:`2026-53790`,
> +   :cve_nist:`2026-53791`, :cve_nist:`2026-53792`, :cve_nist:`2026-53793=
`, :cve_nist:`2026-53794`,
> +   :cve_nist:`2026-53795`, :cve_nist:`2026-53796`, :cve_nist:`2026-53797=
`, :cve_nist:`2026-53798`,
> +   :cve_nist:`2026-53799`, :cve_nist:`2026-53800`, :cve_nist:`2026-53801=
`, :cve_nist:`2026-53802`,
> +   :cve_nist:`2026-53803`, :cve_nist:`2026-70452`, :cve_nist:`2026-70453=
`, :cve_nist:`2026-70454`,
> +   :cve_nist:`2026-70455`, :cve_nist:`2026-70456`, :cve_nist:`2026-70457=
`, :cve_nist:`2026-70458`,
> +   :cve_nist:`2026-70459`, :cve_nist:`2026-70460`, :cve_nist:`2026-70461=
`, :cve_nist:`2026-70462`,
> +   :cve_nist:`2026-70463` and :cve_nist:`2026-70464`
> +-  u-boot: fix :cve_nist:`2026-29009`
> +-  util-linux(-uuid): Fix :cve_nist:`2026-76642`, :cve_nist:`2026-78408`=
 and :cve_nist:`2026-78410`
> +-  vim: Fix :cve_nist:`2026-51400` and :cve_nist:`2026-51401`
> +-  wget: Fix :cve_nist:`2026-15146`
> +-  xserver-xorg: Ignore :cve_nist:`2026-55999` and :cve_nist:`2026-56000=
`
> +-  xz: Fix :cve_nist:`2026-34743`
> +
> +Fixes in Yocto-6.0.5
> +~~~~~~~~~~~~~~~~~~~~
> +
> +bitbake
> +-----------

There's too many dashes here in case you want to fix it (I'm guessing this =
is
partly automated).

> +-  ast: Make PyLibNode support submodules in BBIMPORTS
> +
> +oecore
> +-----------

Here too, and on the other titles.

I will fix it locally when merging.

It would also be nice to rename this title to "openembedded-core", to match=
 the
repository name.

Antonin
