Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557455;
	b=VzOTjTzPEUGedjkF5fO1uG00vyMfEkdjx1IwwKLtsrwxWQ6ZyV+9K9OvVb2d8h6jeMrK
	 V1cItFe77ECqwJWF3XURYrI6Wx9bLqssntUZ931IgQxvwudIhjSqUgfaweRFG2S9gYJxh
	 NGN/V2Ld5XVOiDiO/HaKMWflbSv2mO10ltIFaSrOsxQJvtUUeYrKIpwoRznuhwcWOxr7V
	 aAgNgIZFJUjZ31u2UKlpkEaeKdF/bZk3zV4aXR3/HkCOxPzhIql4gCqrAhdC1ZXZyJfpu
	 prNLL4p0YAzmHLBwUeMnfOWAptrdXWxx31sIrcRXNiVizy+LKvYT/yJrE/E/0SY2Caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557455;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ferZm5M+ca6/eBbmttSz9VtkvdlmZ14qqEZ2dlwc9A0=;
	b=dSVb+/PO084Qvvc1ojEflYLaZyCxyTjY5vEpDAxqcGzGeDd4MOB+ynWTOuO82kzzgfck
	 t/alNDt5o3ghlbPXSMvT/dQTzCwHd2rVIXrv9a0HbmPYz4wpU0NfhnqgYej5ay8rsM9FM
	 K33ef6FKgPMbG1IkheiYAopeqBNX3bv3QKRrll5zOPHnqcentTuuJLF3V/LKb4HlxvTBW
	 xAwqGRxr+WdfBcHM+UN8PuO8EOtbuikImwPfd5GZFzv31yVXjpQ1Gup52yqA1kYA3hz+f
	 qVunFTwKGHy25sNRQ8VKiKZE+LQYjTEjJIweMKjf+zik2eMgE2HXa2WeP0gQrYg1AYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9iv8de9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF36606A682
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 15:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9iv8de9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A581F000DA;
	Tue, 29 Dec 2026 15:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557454;
	bh=ferZm5M+ca6/eBbmttSz9VtkvdlmZ14qqEZ2dlwc9A0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P9iv8de9juFNCLQNZ1h0iMXxPxfP/SP/zSEBpXLPovNfk1D38p9LzD0G0mGk/erBk
	 uOiS9mna6wo8l95shFm6Fv9j2rwKUbO/bk8uhIGmGTw7P/lj37i+APBcgDp/s2g7jz
	 AF+D1NBH56rUjSEJXGu5o6QvsiwyRG1iWXSCxQS4PcnaLJhi+whCzaY+QXWTFTVrTL
	 sN6f6dIwBum0Mrl1hZ1C1rz2J7GULvHbEfQOO442qtseggDTh7YDTpq5yxvqCacLz1
	 h8vpnqqkuWp7e1Z1WiL0XBCPNrsrwiXPE82BNbeNixYQFqio2vvjRMieXPpj4q+F8q
	 61cPs/nnlIYrQ==
Message-ID: <sashiko-outbox-291704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v3 1/2] platform/x86: hp-wmi: Rework event handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229150337.21311-2-W_Armin@gmx.de>
References: <20261229150337.21311-1-W_Armin@gmx.de>
 <20261229150337.21311-2-W_Armin@gmx.de>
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
Date: Tue, 29 Dec 2026 15:17:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] MAINTAINERS: HP WMI EVENT MULTIPLEXER omits Kconfig and Makefile
- [Low] hwmon: (hp-wmi-sensors) state->lock stalls unrelated hp-wmi
  events
--

commit a223a6c640b61e9a24b7c15cec40e9ec6fad2ffa
Author: Armin Wolf <W_Armin@gmx.de>

platform/x86: hp-wmi: Rework event handling

This commit introduces an hp-wmi-event multiplexer driver so that hp-wmi
and hp-wmi-sensors can both receive notifications for the shared HP WMI
event GUID.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 89e33ec33fda7..dc16188deb1a3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -12455,6 +12455,13 @@ L:	platform-driver-x86@vger.kernel.org
>  S:	Orphan
>  F:	drivers/platform/x86/hp/tc1100-wmi.c
> =20
> +HP WMI EVENT MULTIPLEXER
> +M:	Armin Wolf <W_Armin@gmx.de>
> +L:	platform-driver-x86@vger.kernel.org
> +S:	Odd fixes
> +F:	drivers/platform/hp/hp-wmi-event.c
> +F:	include/linux/platform_data/hp-wmi-event.h
> +
>  HP WMI HARDWARE MONITOR DRIVER
>  M:	James Seo <james@equiv.tech>
>  L:	linux-hwmon@vger.kernel.org

[Severity: Low]
Should this entry cover drivers/platform/hp/ instead of just
hp-wmi-event.c?  This commit also adds drivers/platform/hp/Kconfig and
drivers/platform/hp/Makefile, and no other MAINTAINERS entry matches
them, so scripts/get_maintainer.pl will not route patches for them.

[ ... ]

> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensor=
s.c
> index 54550b2ae9c6d..3a97b054994fe 100644
> --- a/drivers/hwmon/hp-wmi-sensors.c
> +++ b/drivers/hwmon/hp-wmi-sensors.c

[ ... ]

> @@ -1609,54 +1612,25 @@ static u8 match_temp_events(struct hp_wmi_sensors=
 *state,
>  	return count;
>  }
> =20
> -/* hp_wmi_devm_debugfs_remove - devm callback for WMI event handler remo=
val */
> -static void hp_wmi_devm_notify_remove(void *ignored)
> -{
> -	wmi_remove_notify_handler(HP_WMI_EVENT_GUID);
> -}
> -
> -/* hp_wmi_notify - WMI event notification handler */
> -static void hp_wmi_notify(union acpi_object *wobj, void *context)
> +/* hp_wmi_sensors_notify - WMI event notification handler */
> +static int hp_wmi_sensors_notify(struct notifier_block *nb, unsigned lon=
g action, void *data)
>  {
> +	struct hp_wmi_sensors *state =3D container_of_const(nb, struct hp_wmi_s=
ensors, nb);
>  	struct hp_wmi_info *temp_info[HP_WMI_MAX_INSTANCES] =3D {};
> -	struct hp_wmi_sensors *state =3D context;
>  	struct device *dev =3D &state->wdev->dev;
>  	struct hp_wmi_event event =3D {};
> +	union acpi_object *wobj =3D data;
>  	struct hp_wmi_info *fan_info;
> +	int ret =3D NOTIFY_DONE;
>  	acpi_status err;
>  	int event_type;
>  	u8 count;

[ ... ]

>  	mutex_lock(&state->lock);
> =20
>  	err =3D populate_event_from_wobj(dev, &event, wobj);
> -	if (err) {
> -		dev_warn(dev, "Bad event data (ACPI type %d)\n", wobj->type);
> +	if (err)
>  		goto out_free;
> -	}

[Severity: Low]
Can hp_wmi_sensors_notify() reject non-package events before taking
state->lock?

Now that hp-wmi and hp-wmi-sensors share hp_wmi_event_chain_head, this
callback runs on every hp-wmi ACPI_TYPE_BUFFER event such as hotkeys.
During hwmon polling, hp_wmi_update_info() holds state->lock across
wmidev_block_query(), stalling those unrelated events on the chain.

Returning NOTIFY_DONE when wobj->type !=3D ACPI_TYPE_PACKAGE before
locking state->lock avoids blocking unrelated events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229150337.2131=
1-1-W_Armin@gmx.de?part=3D1
