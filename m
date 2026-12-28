Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492254;
	b=Q8cX3Dwb72u2aiKpbe2LjDvavjtfCHWs2wAUwm6jpGaGnIjzr1cfs5b3pSgE5WjICTXl
	 4haOKvlXYPJzk8eqUv3e+W0WR25Nw8sPTcT2TK2lGnrVkj7df8d5HiuMWFdIfmJ8X7xmr
	 G7vQ3GLv5jcAVLIHI3xlTy4KY7/gUUUOnJaea+wmB6YIHzzYctLKpbCLqU5BC2IkCul/z
	 /7kJfo5k81GQngcNTDecbLMNnd7YlUHDKs1UA4htmamBjDdtWumQs08EJIZ8xWk0I4v6z
	 JZNRB5tD6zqvgdawPR0KOXbqr/JyqO9Iu37b3rQtYZ8XzgSYA9dTtuCcHJ8ZxDoP4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wmp7xltyJkNdnlwo8pMgz76EoB0VyPf+r/H5WBOZ4tY=;
	b=ez3LVH+aE06jHqe0wSMCQ7vxNdVv1GimGD0Xkqb2RKD0vz4aM9ak8eGL47bYv/enfCau
	 X8VJeiHwCIjhVYCSR060nLudAuzDWXesJg5J/TLMoH4GTSk3Inzn3hRYPa8WEzUXBcsKo
	 8SJXLXj5W2Wr99oYb7e96TWNAOKtOQ95v2X2LIHq0Pk+rqKM4pTAZGojau29GzG6a8rZJ
	 BHRGv2igB7XmhPPsDBvYXbmn1ssJ5VJvjMsFdsQmIM/ZsrJuNZkZ0On+BK+B2q+1I7mxx
	 wCLb9AnUXzaaUlwVqhbjZqTq9dz3iChM13TyRXNi+UZK/Cr80iDpA8v51qhJ3rskSpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oei6yZIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48025606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 21:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oei6yZIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBB281F000DA;
	Mon, 28 Dec 2026 21:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798492253;
	bh=Wmp7xltyJkNdnlwo8pMgz76EoB0VyPf+r/H5WBOZ4tY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oei6yZIBNPv3+A/ovqCYInwydwL3/d7dgF7JjoYs/fCB7OwtqGkcq+M8mFZx0R6Lz
	 LJ1hH7xogiZByMDBc4kXyUBqbP8DIBGvmHKwVNH/zGknvJ8NSVmUyK+KMdTYKxSqc3
	 9rxBakNpOlDgXy0YbDxkLnNnPJH/Z+RY61FDNuqaWaPvQWA17buZH0HgmzNf0GBRbR
	 B+5Y4yQN1/XmchvIgmSklWy5eVDuB6bkajNkl7oBUGKqw8pwBAyr+c10eTDjuBoniQ
	 Bnu38DixPHj2f7GJuCEMUJv2PcjkAq8pxvQDqMq3j7T5Dsd0SF52Fj91AaU+FP45m4
	 eXlz4gqHR9wuw==
Message-ID: <sashiko-outbox-290885@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] platform/x86: hp-wmi: Rework event handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228205418.10433-2-W_Armin@gmx.de>
References: <20261228205418.10433-1-W_Armin@gmx.de>
 <20261228205418.10433-2-W_Armin@gmx.de>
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
Date: Mon, 28 Dec 2026 21:10:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] hwmon: (hp-wmi-sensors) inverted bool return in
  add_event_handler()
- [High] platform/x86: hp-wmi: dangling notifier UAF in hp_wmi_exit()
  after WMI unbind
- [Medium] hwmon: SENSORS_HP_WMI selects HP_WMI_EVENT across unmet X86
  dependency
- [Medium] hwmon: (hp-wmi-sensors) missing HP_WMI_EVENT_GUID check in
  add_event_handler()
--

commit 7581dbfc993be2a5abe154ef3f631d9a1f702483
Author: Armin Wolf <W_Armin@gmx.de>

platform/x86: hp-wmi: Rework event handling

This commit introduces an hp-wmi-event multiplexer driver for the shared HP
WMI event GUID and converts hp-wmi and hp-wmi-sensors to subscribe to it via
a blocking notifier chain.

> diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
> index 58b42b8794c0b..9d4ce3beb7b88 100644
> --- a/drivers/hwmon/Kconfig
> +++ b/drivers/hwmon/Kconfig
> @@ -3003,6 +3003,7 @@ config SENSORS_HONOR_FMI
>  config SENSORS_HP_WMI
>  	tristate "HP WMI Sensors"
>  	depends on ACPI_WMI
> +	select HP_WMI_EVENT
>  	help
>  	  If you say yes here you get support for the ACPI hardware monitoring
>  	  interface found in HP (and some HP Compaq) business-class computers.

[Severity: Medium]
Does selecting HP_WMI_EVENT here break builds when X86_PLATFORM_DRIVERS_HP =
is
disabled or on non-x86 ACPI architectures?

SENSORS_HP_WMI depends only on ACPI_WMI, whereas HP_WMI_EVENT is nested und=
er
X86_PLATFORM_DRIVERS_HP and built from drivers/platform/x86/hp/.  Kbuild
never compiles hp-wmi-event.o in those configs, causing unmet dependency
warnings and an undefined reference to devm_hp_wmi_event_register_notifier(=
).

Since hp-wmi-event.c has no x86-specific code, moving it out from under
X86_PLATFORM_DRIVERS_HP and X86 (for example under drivers/platform/wmi/)
would fix this without restricting SENSORS_HP_WMI.

> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensor=
s.c
> index 54550b2ae9c6d..7e0fe4e52ed44 100644
> --- a/drivers/hwmon/hp-wmi-sensors.c
> +++ b/drivers/hwmon/hp-wmi-sensors.c

[ ... ]

> @@ -1997,21 +1975,9 @@ static int make_chip_info(struct hp_wmi_sensors *s=
tate, bool has_events)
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
> -		return false;
> -	}
> -
> -	err =3D devm_add_action_or_reset(dev, hp_wmi_devm_notify_remove, NULL);
> -	if (err)
> -		return false;
> +	state->nb.notifier_call =3D hp_wmi_sensors_notify;
> =20
> -	return true;
> +	return devm_hp_wmi_event_register_notifier(&state->wdev->dev, &state->n=
b);
>  }

[Severity: High]
Is the return value of add_event_handler() inverted?

devm_hp_wmi_event_register_notifier() returns 0 on success and a negative
errno on error, which converts to false and true as a bool.  Because
hp_wmi_sensors_init() checks !add_event_handler(state), successful probes
drop all alarm and intrusion attributes, while failures expose dead ones.

[Severity: Medium]
Should add_event_handler() still check wmi_has_guid(HP_WMI_EVENT_GUID) befo=
re
registering the notifier?

Previously wmi_install_notify_handler() failed if HP_WMI_EVENT_GUID was
absent, suppressing alarm attributes.  devm_hp_wmi_event_register_notifier()
always registers on the global chain, so once the bool inversion is fixed,
systems without HP_WMI_EVENT_GUID will expose dead alarm attributes.

[ ... ]

> diff --git a/drivers/platform/x86/hp/hp-wmi.c b/drivers/platform/x86/hp/h=
p-wmi.c
> index 2c242b121036e..e94a935740944 100644
> --- a/drivers/platform/x86/hp/hp-wmi.c
> +++ b/drivers/platform/x86/hp/hp-wmi.c

[ ... ]

> @@ -3458,7 +3459,7 @@ static void __exit hp_wmi_exit(void)
>  	if (is_victus_s_thermal_profile())
>  		victus_s_unregister_powersource_event_handler();
> =20
> -	if (wmi_has_guid(HPWMI_EVENT_GUID))
> +	if (wmi_has_guid(HP_WMI_EVENT_GUID))
>  		hp_wmi_input_destroy();
> =20
>  	if (camera_shutter_input_dev)

[Severity: High]
Can re-querying wmi_has_guid(HP_WMI_EVENT_GUID) here leave hp_wmi_notifier
dangling on hp_wmi_event_chain_head?

Unbinding acpi-wmi via sysfs removes its child WMI devices, making
wmi_has_guid(HP_WMI_EVENT_GUID) return false before hp-wmi is unloaded.
hp_wmi_exit() then skips hp_wmi_input_destroy(), leaving the module-static
hp_wmi_notifier linked in hp-wmi-event's persistent notifier chain.

Any later notifier operation or WMI event then triggers a use-after-free in
freed hp-wmi module memory, and hp_wmi_input_dev is leaked.  Conversely, if
HP_WMI_EVENT_GUID appears after init, hp_wmi_input_destroy() calls
input_unregister_device(NULL).

Checking hp_wmi_input_dev instead (as done for camera_shutter_input_dev
below) would keep teardown symmetric with hp_wmi_init().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205418.1043=
3-1-W_Armin@gmx.de?part=3D1
