Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491779;
	b=YgeVUGLdXc6nhi0KteFo/A2DgGlWpBo1es2aux256vIc/v5lg9S9t7SkllAy95aChppN
	 ZG9rIFJ6pPyohUquVyQrCbfRIwuTIR7cN8N4kmofF1q9/uRpyZaYPoXubDVzjrtYXt8zQ
	 A8a8NTT34fwCUH3XRcMQyOwQfTy4WOBGQL4z8PJ8ZErT5OHLmC47B5eex905aUH/QkmA9
	 siUoWyB2vItumAVX1x4ctxiJw9e7wH7p60Ed5DnXQ5Wrb7WoT7JZ1PrFRMQfhjtRLv5dM
	 SypakRyzqg1UXC27Xv+I8G6vl2CcUI9U/jltpqBXaz8PK59L+hc0t4XAQFlKp6kuJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uhXlNb+/4c7W7/yjoBa59I2i6YPPFL4viC20OdmXCsg=;
	b=d7Eq5BDcX9mW2UEiEFIJjqDKEKADug0s39sYLWjBDaG49PDbmDfK484PaSspNKZ1CnC8
	 oJqYNwHXUUwghPh06quUkLz1Iiregh0rwGZz+weeqWHYF4llnJsKiytnXVuL5uRPnGx69
	 u/Jq+moYRyfD0x6dcji5I2M5Crf/HAthri8Tz3oWKbbgksV9KEJoDyikyXsOYyial7FEI
	 LDUr9qUUb4JKmC4s3P7CbGkTC87uaG2p+wyt8bWsmm+xE+i/EuPsJC06tEzfx5RkV8sA8
	 e7G9G37exhiJSdoejC7VLY0dpEci38HCMxWeauPIn73oPQKj3uWqdpkqGdTxQjAeJsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HknWkZBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FA4606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 21:02:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HknWkZBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A5EE1F000D9;
	Mon, 28 Dec 2026 21:02:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798491778;
	bh=uhXlNb+/4c7W7/yjoBa59I2i6YPPFL4viC20OdmXCsg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HknWkZBfclq/Yk6bMvm/UAt/YSb9PgwsoiZIRj7uZBlPiw3iJ45qZ1Ho3ePwtI820
	 7YHEceZrWRyx+8xtXq+lql/9gOG3Mq7sD17JOvXPBStTSJniQijPX++irpCYKeEj/F
	 zx+fc9jDsTF/EKkc8/59W4v9ODL/yJR5fEF8V9MVTIbjsgWaG6kILQtIL1sy+/FWEi
	 U0kgS/3ipgDBfFk0/vjQobkGwpYwIvaXUXND1ZRW6MbQwFDw9c6zUIwEy/AriC8FqY
	 9eChgJjcS1mtPa55REGRVyiie+DBTn7P0rCJpZdO+gUrGrM1zZxHg1MOLvvQFdux38
	 gS+Q8+TcYTH/w==
Message-ID: <sashiko-outbox-290870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] hwmon: (hp-wmi-sensors) Enable support for
 autoloading
Reply-To: sashiko-reviews@lists.linux.dev
To: "Armin Wolf" <W_Armin@gmx.de>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228205418.10433-3-W_Armin@gmx.de>
References: <20261228205418.10433-1-W_Armin@gmx.de>
 <20261228205418.10433-3-W_Armin@gmx.de>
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
Date: Mon, 28 Dec 2026 21:02:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: hp-wmi-sensors: inverted return check in
  add_event_handler()
- [Medium] hwmon: hp-wmi-sensors: unmet Kconfig dependencies selecting
  HP_WMI_EVENT
--

commit 1012aa6ef3b782a41b5379d6f10df9e226d25a99
Author: Armin Wolf <W_Armin@gmx.de>

hwmon: (hp-wmi-sensors) Enable support for autoloading

This commit registers hp_wmi_sensors_id_table with MODULE_DEVICE_TABLE() so
the hp-wmi-sensors driver can be autoloaded on supported devices.

> diff --git a/drivers/hwmon/hp-wmi-sensors.c b/drivers/hwmon/hp-wmi-sensor=
s.c
> index 7e0fe4e52ed44..082390e687b4e 100644
> --- a/drivers/hwmon/hp-wmi-sensors.c
> +++ b/drivers/hwmon/hp-wmi-sensors.c
> @@ -2047,6 +2047,7 @@ static const struct wmi_device_id hp_wmi_sensors_id=
_table[] =3D {
>  	{ HP_WMI_NUMERIC_SENSOR_GUID, NULL },
>  	{},
>  };
> +MODULE_DEVICE_TABLE(wmi, hp_wmi_sensors_id_table);
> =20
>  static struct wmi_driver hp_wmi_sensors_driver =3D {
>  	.driver   =3D { .name =3D "hp-wmi-sensors" },

[Severity: High]
In commit "platform/x86: hp-wmi: Rework event handling", is the return value
of add_event_handler() inverted?

drivers/hwmon/hp-wmi-sensors.c:add_event_handler() {
	state->nb.notifier_call =3D hp_wmi_sensors_notify;

	return devm_hp_wmi_event_register_notifier(&state->wdev->dev, &state->nb);
}

devm_hp_wmi_event_register_notifier() returns 0 on success and a negative
errno on failure, which converts to bool false on success and true on error.
In hp_wmi_sensors_init(), this clears has_events on every successful
registration so make_chip_info() omits the intrusion and temperature/fan
alarm attributes, and leaves has_events set when registration fails.

[Severity: Medium]
Does selecting HP_WMI_EVENT from SENSORS_HP_WMI in commit "platform/x86:
hp-wmi: Rework event handling" break builds when X86_PLATFORM_DRIVERS_HP is
disabled?

SENSORS_HP_WMI only depends on ACPI_WMI (which depends on ACPI), while
HP_WMI_EVENT lives under if X86_PLATFORM_DRIVERS_HP and depends on X86.
When CONFIG_SENSORS_HP_WMI is enabled without CONFIG_X86_PLATFORM_DRIVERS_H=
P,
Kconfig warns about unmet dependencies, hp-wmi-event.c is not compiled, and
the build fails with an undefined reference to
devm_hp_wmi_event_register_notifier.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228205418.1043=
3-1-W_Armin@gmx.de?part=3D2
