Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385354;
	b=OrD2YCWWG89ZmP9rc6mc78DpCzrHqTKQe2YOLEFjbq8iSiBGjJoylBk6VoTG+tawmngl
	 oBelKudlYLEVl4vhqin0Uc2Lor7E/DCy5CdVmmWYLESrXCheyFlFdp1LeWPsnHIsmo3NX
	 21rjOb2DsVUhmpp4VfZ6lzr1STecYS43SbrvDypUiRUb7UdQGx0inzvDuwKz48kLlb6ph
	 UhoSzE1L44bO0dBd5ADGAdrFvQW59T8zh+QTqXILfqtweR04qGASju1+5oMlixaRypid8
	 Jer+gFEP5n5sK9SJMQMO9yKPQARday2g2J5hltwIe0kwmRj4MInnfaW8A1oqR/pFv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385354;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Iw9bfwc1jmPQ9DcXAFiG03z5fDeQmTeBJWhDv2QTzdw=;
	b=PKNxk9UCUuiyS675yEhBjv7fmlJQm8jIT+x/PInrAqis1DjIPLYAwBA1IKKXFGZhg7B2
	 OKdbsv/iYmVH7OiAhkgSqw0+fS9AAeCAwKlwz0KfkQ00hmjO4D6NfPtLTldmXJNI0nLwp
	 jQUHZkgv5eOsUz54coyvka6txGCfokYDLYedpT+sn8l1//o6tT7ehTHjik3L6rFx7w5zv
	 8Cc6SYPyjojHiN4PI2MCZVGOy+FzK4U98DgDYapBol7poMeBYU9U6k7P4UD/vxWtv6W9+
	 xv8vUOkI2MUbh1n4ZcnX9AFnXAD7rHL1rIpZfkptKbZYbA4+6Y77jFz3dSObZhYAFVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l65TbHAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14399606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l65TbHAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78FBC1F000D9;
	Sun, 27 Dec 2026 15:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385353;
	bh=Iw9bfwc1jmPQ9DcXAFiG03z5fDeQmTeBJWhDv2QTzdw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l65TbHAcG7MrxOJzqfI0YrbVRu2T9XSDvmTNg1fr5iUY7qZElI6lNF197lxFRsrf9
	 K9irjYd2HNIU5pNyOeboUfX/387IjdPoGA88MaWZhQ3UyzebHvDssCpzE9DfjcrT9K
	 JHvHCDp9UH9MIeW7gYAQtMnfIJV3KwU+cXOxplzdxwX73fMT7o04RFPTUFSeUO1enk
	 TW6eO7RYflTT3cgQU/imvf/DNU5mHuwvXNnNvaMBoyn1gpHXurH6l4O4SxHJiTuCyY
	 t4A7346u/xUiUxmOfLsUulvSP338UxiMIpQBJdvnKuBJgvfNrdXZ08aq6dhJw65t3y
	 UE4/tPiVVL6TQ==
Message-ID: <sashiko-outbox-289642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out
 of drivers/platform/x86
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 15:29:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] platform/lenovo: broken relative include in thinkpad_acpi.c
- [High] platform/lenovo: broken relative include in
  yoga-tab2-pro-1380-fastcharger.c
- [Medium] platform/lenovo: SERIO_I8042 dependency blocks IDEAPAD_LAPTOP
  on arm64
--

commit 4a584dc6a4db4f3e4f884778a75f1062f1867d7e
Author: Peter Favrholdt <linux@how.dk>

platform/lenovo: Move Lenovo platform drivers out of drivers/platform/x86

This commit moves the Lenovo platform drivers from
drivers/platform/x86/lenovo/ to drivers/platform/lenovo/ so the
architecture-independent ACPI and WMI drivers can be built on arm64,
while gating x86-specific drivers under X86_PLATFORM_DEVICES.

[ ... ]

> diff --git a/drivers/platform/x86/lenovo/Kconfig b/drivers/platform/lenov=
o/Kconfig
> similarity index 99%
> rename from drivers/platform/x86/lenovo/Kconfig
> rename to drivers/platform/lenovo/Kconfig
> index d0bfa6673bcd1..c30559e066aa7 100644
> --- a/drivers/platform/x86/lenovo/Kconfig
> +++ b/drivers/platform/lenovo/Kconfig
> @@ -1,6 +1,6 @@
>  # SPDX-License-Identifier: GPL-2.0-only
>  #
> -# Lenovo X86 Platform Specific Drivers
> +# Lenovo Platform Specific Drivers
>  #
> =20
>  config IDEAPAD_LAPTOP

[Severity: Medium]
Can IDEAPAD_LAPTOP actually be enabled on arm64 while it still depends on
SERIO_I8042?

SERIO_I8042 depends on ARCH_MIGHT_HAVE_PC_SERIO, which arm64 does not
select, so both IDEAPAD_LAPTOP and LENOVO_YMC remain unselectable on
arm64.  ideapad-laptop.c does not call any i8042 functions (it only has
an unused include of linux/i8042.h and uses BUS_I8042 from linux/input.h),
so the SERIO_I8042 dependency can be dropped.

[ ... ]

> diff --git a/drivers/platform/x86/lenovo/thinkpad_acpi.c b/drivers/platfo=
rm/lenovo/thinkpad_acpi.c
> similarity index 100%
> rename from drivers/platform/x86/lenovo/thinkpad_acpi.c
> rename to drivers/platform/lenovo/thinkpad_acpi.c

[Severity: High]
Does moving thinkpad_acpi.c break its #include "../dual_accel_detect.h"?

dual_accel_detect.h remains in drivers/platform/x86/, so from
drivers/platform/lenovo/ that relative include now resolves to a
nonexistent drivers/platform/dual_accel_detect.h and breaks builds with
CONFIG_THINKPAD_ACPI enabled.  Updating the include to
"../x86/dual_accel_detect.h" (or relocating the header) should fix it.

[ ... ]

> diff --git a/drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c=
 b/drivers/platform/lenovo/yoga-tab2-pro-1380-fastcharger.c
> similarity index 100%
> rename from drivers/platform/x86/lenovo/yoga-tab2-pro-1380-fastcharger.c
> rename to drivers/platform/lenovo/yoga-tab2-pro-1380-fastcharger.c

[Severity: High]
Will yoga-tab2-pro-1380-fastcharger.c still find "../serdev_helpers.h"
after the move?

serdev_helpers.h remains in drivers/platform/x86/, so from
drivers/platform/lenovo/ this relative path now resolves to a nonexistent
drivers/platform/serdev_helpers.h and breaks builds with CONFIG_YT2_1380
enabled.  Updating it to "../x86/serdev_helpers.h" (or relocating the
header) should fix it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk?part=3D1
