Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513907;
	b=ZWj14lDfd+ASVBiDxyZqe09/zprYNUI05gjlrAI1TLzpNuWkoSedYj+qz14nt0STC5do
	 uo4BZdHF49Y7NoZ4g0Fyd5xt8hAG13gXRDcnJd63/zajJ4tKj0b+bcCFjG0S7CLFBk2uV
	 fLDUgjBWnDJtT1lezligHcvwC4qY6wHhoC3rWlNFtdAvppk3dzqbLZf8oFyzgxLdLLgWr
	 VdNODrVJucDYnVEshLpZYork8M9ihlOeqeqMEroWRfqnYGpRxRrYhxM16Vj0Vyu+fqJrc
	 BS0T8Dkg0/eNYetwlgJms1YZjT5mF05dOlLcainYYkzYfnGvIyCOIOVJ/4W2mz8QVFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513907;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tSARZJBxoJ2bUrmXdzKt09MjHt1Lwin4FyrbbXedHhg=;
	b=dN4kAJ9OXnowZxPm5lKFECio5T3M6s8DhcS/SLaNeuGx2KAtQ639t+bxiU+vt0KF5wsz
	 ilR+jLYNYkGA2ITwCMoqFbnR7KaXqfgra4docJxFUMzGmo9dOYnMCLfbUf8H08xF+XkpG
	 OoYy83bGEne/lOaGf9624jwQ/gS9oW+74J7q3Bi3pa2M18lvXhNxzD/+rgEqTGXBi0jrQ
	 aT13WsZG80B/KmQCyo6KgXa+GTjR8i8kCQprYjY73+sySZE5DN6zoMRPARmzkZFkovcDk
	 6x9lUq5y2FJxOTtismbEJzg00ZWotI3HRLTPScMIxTY6P9heGTLelRFoPMi/9QZ+NYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c432Da7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDAE606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 03:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c432Da7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE2521F000D9;
	Tue, 29 Dec 2026 03:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798513906;
	bh=tSARZJBxoJ2bUrmXdzKt09MjHt1Lwin4FyrbbXedHhg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c432Da7uxEeSEkFkPz6SyBYUVz2PAN98vtcRUUbcjz9IIZSp2t7+//V0Ejv+iQOcP
	 Zjv0AfkkhLibA3WFEFeN0W6dNfQnFlGGuvtCa6naJrajRRra2xEgdyzrzO3w+RVynd
	 oe1++0qi8z9YZg2zokFrsL9RW0bC2API7nv0kazhT9VQKTlrpvjGfNgSxPFrX58mYO
	 pcVu7nLosU3z1t+H4xXeho/nOwgfi8npEHl8RLDwkYxqJHjFKBlt6VDHqLLbLqV6ht
	 3+ZfCcRFmpy9Ed6eFKi4G5fA2yd+sWnGPzI50nzaw/sScFLTuNyl7uSDnfXFMGDsXg
	 UuG5REIwEwNmQ==
Message-ID: <sashiko-outbox-291122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/2] platform/x86: hp-wmi: Rework event handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229025814.443870-2-W_Armin@gmx.de>
References: <20261229025814.443870-1-W_Armin@gmx.de>
 <20261229025814.443870-2-W_Armin@gmx.de>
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
Date: Tue, 29 Dec 2026 03:11:46 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] platform/x86: hp-wmi: removing event GUID MODULE_ALIAS breaks
  autoloading
- [Low] hwmon: hp-wmi-sensors: outdated event GUID conflict note in docs
- [Low] MAINTAINERS: HP WMI EVENT MULTIPLEXER out of order and missing
  files
- [Low] platform/hp: hp-wmi-event: missing kernel-doc for new exported
  API
- [Low] platform/hp: missing linux/types.h include in hp-wmi-event.h
--

commit b61bd51c74ea1382632c6d6d4c87ace1fcf0dc58
Author: Armin Wolf <W_Armin@gmx.de>

platform/x86: hp-wmi: Rework event handling

This commit introduces a new hp-wmi-event multiplexer driver for WMI event
GUID 95F24279-4D7B-4334-9387-ACCDC67EF61C and converts hp-wmi and
hp-wmi-sensors to subscribe to it via a blocking notifier chain so both
drivers can coexist.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 89e33ec33fda7..20398a277dd1b 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12462,6 +12462,13 @@ S:	Maintained
>  F:	Documentation/hwmon/hp-wmi-sensors.rst
>  F:	drivers/hwmon/hp-wmi-sensors.c
> =20
> +HP WMI EVENT MULTIPLEXER
> +M:	Armin Wolf <W_Armin@gmx.de>
> +L:	platform-driver-x86@vger.kernel.org
> +S:	Odd fixes
> +F:	drivers/platform/hp/hp-wmi-event.c
> +F:	include/linux/platform_data/hp-wmi-event.h
> +
>  HPET:	High Precision Event Timers driver
>  M:	Clemens Ladisch <clemens@ladisch.de>
>  S:	Maintained

[Severity: Low]
Should "HP WMI EVENT MULTIPLEXER" be placed before "HP WMI HARDWARE MONITOR
DRIVER" to preserve alphabetical ordering?

Also, listing only drivers/platform/hp/hp-wmi-event.c leaves the new
drivers/platform/hp/Kconfig and drivers/platform/hp/Makefile without a
maintainer entry; using F: drivers/platform/hp/ would cover the whole
directory.

[ ... ]

> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensor=
s.c
> index 54550b2ae9c6d..3a97b054994fe 100644
> --- a/drivers/hwmon/hp-wmi-sensors.c
> +++ b/drivers/hwmon/hp-wmi-sensors.c

[ ... ]

> @@ -1997,21 +1975,12 @@ static int make_chip_info(struct hp_wmi_sensors *=
state, bool has_events)
> =20
>  static bool add_event_handler(struct hp_wmi_sensors *state)
>  {
> -	struct device *dev =3D &state->wdev->dev;
> -	int err;
> -
> -	err =3D wmi_install_notify_handler(HP_WMI_EVENT_GUID,
> -					 hp_wmi_notify, state);
> -	if (err) {
> -		dev_info(dev, "Failed to subscribe to WMI event\n");
> +	if (!hp_wmi_event_device_exists())
>  		return false;
> -	}
> =20
> -	err =3D devm_add_action_or_reset(dev, hp_wmi_devm_notify_remove, NULL);
> -	if (err)
> -		return false;
> +	state->nb.notifier_call =3D hp_wmi_sensors_notify;
> =20
> -	return true;
> +	return devm_hp_wmi_event_register_notifier(&state->wdev->dev, &state->n=
b) >=3D 0;
>  }

[Severity: Low]
Should Documentation/hwmon/hp-wmi-sensors.rst be updated as well?  Its
"Known issues and limitations" section still states that alarm attributes
are unavailable if hp-wmi is already loaded because of the event GUID
conflict, which is no longer true after switching to hp-wmi-event.

[ ... ]

> diff --git a/drivers/platform/hp/hp-wmi-event.c b/drivers/platform/hp/hp-=
wmi-event.c
> new file mode 100644
> index 0000000000000..7c2ae0246d206
> --- /dev/null
> +++ b/drivers/platform/hp/hp-wmi-event.c

[ ... ]

> +bool hp_wmi_event_device_exists(void)
> +{
> +	guid_t guid;
> +
> +	if (WARN_ON(guid_parse(HP_WMI_EVENT_GUID, &guid)))
> +		return false;
> +
> +	return wmidev_exists(&guid);
> +}
> +EXPORT_SYMBOL_NS_GPL(hp_wmi_event_device_exists, "HP_WMI_EVENT");
> +
> +int hp_wmi_event_register_notifier(struct notifier_block *nb)
> +{
> +	return blocking_notifier_chain_register(&hp_wmi_event_chain_head, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(hp_wmi_event_register_notifier, "HP_WMI_EVENT");
> +
> +void hp_wmi_event_unregister_notifier(struct notifier_block *nb)
> +{
> +	blocking_notifier_chain_unregister(&hp_wmi_event_chain_head, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(hp_wmi_event_unregister_notifier, "HP_WMI_EVENT");
> +
> +int devm_hp_wmi_event_register_notifier(struct device *dev, struct notif=
ier_block *nb)
> +{
> +	return devm_blocking_notifier_chain_register(dev, &hp_wmi_event_chain_h=
ead, nb);
> +}
> +EXPORT_SYMBOL_NS_GPL(devm_hp_wmi_event_register_notifier, "HP_WMI_EVENT"=
);
> +
> +static void hp_wmi_event_notify(struct wmi_device *wdev, union acpi_obje=
ct *obj)
> +{
> +	blocking_notifier_call_chain(&hp_wmi_event_chain_head, 0, obj);
> +}

[Severity: Low]
Could these newly exported API functions get kernel-doc comments
documenting their callback contract, payload lifetime, and concurrency
rules?

Subscribers need to know that callbacks receive action 0 and a shared,
borrowed union acpi_object pointer that is freed after wmi_notify_driver()
returns (so it must not be freed, mutated, or retained), and that
hp_wmi_event_notify() runs in sleepable context under a read lock so
callbacks can execute concurrently across CPUs.

[ ... ]

> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/h=
p-wmi.c
> index 2c242b121036e..47b828514a7c0 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c

[ ... ]

> @@ -46,11 +48,10 @@
>  MODULE_AUTHOR("Matthew Garrett <mjg59@srcf.ucam.org>");
>  MODULE_DESCRIPTION("HP laptop WMI driver");
>  MODULE_LICENSE("GPL");
> +MODULE_IMPORT_NS("HP_WMI_EVENT");
> =20
> -MODULE_ALIAS("wmi:95F24279-4D7B-4334-9387-ACCDC67EF61C");
>  MODULE_ALIAS("wmi:5FB7F034-2C63-45E9-BE91-3D44E2C707E4");

[Severity: Medium]
Does removing MODULE_ALIAS("wmi:95F24279-4D7B-4334-9387-ACCDC67EF61C")
break autoloading of hp-wmi on systems that expose only the event GUID
without HPWMI_BIOS_GUID?

hp_wmi_init() still supports initializing with only event_capable set, and
hp_wmi_notify() handles events like HPWMI_CAMERA_TOGGLE and
HPWMI_FN_P_HOTKEY without HPWMI_BIOS_GUID.  Because hp-wmi depends on
hp-wmi-event rather than vice versa, udev will now only autoload
hp-wmi-event on those systems, leaving those events unhandled unless hp-wmi
is loaded manually.

If dropping autoloading on event-GUID-only systems is intentional, should
the commit message note that behavioral change?

[ ... ]

> diff --git a/include/linux/platform_data/hp-wmi-event.h b/include/linux/p=
latform_data/hp-wmi-event.h
> new file mode 100644
> index 0000000000000..c6c1857995ae2
> --- /dev/null
> +++ b/include/linux/platform_data/hp-wmi-event.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/*
> + * HP WMI event multiplexer.
> + *
> + * Copyright (C) 2026 Armin Wolf <W_Armin@gmx.de>
> + */
> +
> +#ifndef __HP_WMI_EVENT_H__
> +#define __HP_WMI_EVENT_H__
> +
> +struct device;
> +struct notifier_block;
> +
> +bool hp_wmi_event_device_exists(void);
> +int hp_wmi_event_register_notifier(struct notifier_block *nb);
> +void hp_wmi_event_unregister_notifier(struct notifier_block *nb);
> +int devm_hp_wmi_event_register_notifier(struct device *dev, struct notif=
ier_block *nb);
> +
> +#endif

[Severity: Low]
Should this header include <linux/types.h> for bool?  Under -std=3Dgnu11,
bool is not a built-in keyword, so any file or header compile test that
includes hp-wmi-event.h before <linux/types.h> will fail to build with an
unknown type name error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229025814.4438=
70-1-W_Armin@gmx.de?part=3D1
