Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930159;
	b=DVgQS6OeA7uQj2eydLfWHZoTBwpSCfZiqdPFJY893nQC1rrNjeBsSmv3wttc1IAW6Gck
	 TPmZTK3QVSRdqb7GYEuCUfHk8fuJYR0tU3TiaG+dFwpR7HInh+ua4l4O/im+XPZBJKSH/
	 fgN3D2mpCDDg2LC/KfIHCFAi/acFeFhkDVW9TijcWecoeHNJpslAabD+mPdgZmVrToZXL
	 8nbt/XcjRRg5AUPMcSa3yqfJpZP8NyoE5Cl1NIRLodfov6+tWJz/UNDORHKk9rbchTKAk
	 4VRkdcDbSgJRWyYbqamzKs1jCQWVSp4mavg1LQyL7MZI6TD0OE9RRrA2s4ZA2chtMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930159;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bnHcG9oQ77pbUq7C0/btu8rhbN7LgfwYR/sukJejbv0=;
	b=tbxzbJHrHozkPHEN0JRkT4GFJX4wgKEIhYP4Pcs4hIUAXwQ0OwiEVAwL4eEz3KQptHwi
	 wsXOswsJ2OzmfFnbia5uS4viTWyPLMX1hyp13zt25cN5Q7ZlLbaHccD5EDkhrVm7v5D7M
	 b8qtZ6IyRkENEQ75QBwqMM1JQ3IxHyPsG4/2ar/d8getmOJc8sMTo91dZJK0z+V62lylH
	 l/DiMU0nihow86TVj5Lo1SXNl8pThd0E4rUBQA2R6hThkAkK+3mMpS9grMjo6NtRkGiWL
	 q5QXHkLOa2YQauS38JVRQ3c9JmkWYib7hXY8PgGIp6FT0brAd/SS31ND/Opx9VeUsvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcryIt77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BD0606A31A
	for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 19:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RcryIt77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5661F00936;
	Thu, 10 Dec 2026 19:15:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930158;
	bh=bnHcG9oQ77pbUq7C0/btu8rhbN7LgfwYR/sukJejbv0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RcryIt77NQEx36/DTSOOKXi+kOufwRK/Mu4rdeEljqe9W2bXrzB67sQv5aO37bEkz
	 x9tGO7EaVrD7XVnm4HIDEx3EDsU0lC8yeDHe4J5uajhMr75kP7BFlwFDq9iueFB6eN
	 XAZ9H4K1Hb/N1N98llwLvo05gCmycWRGD7T8XVvJ6NB2H0aRnMoeJ0X9AXW2gzOMZY
	 yWNc8CknduJhn2pFx+6rHVvMOwaDP2fyLKboW1Rg/328tqHUd6uoqnXOKGHCjLb5bf
	 vla1VvWRmguz0T70InnYjDlSTpGoCvymSrl39TRrt4fBTbqBUDPVl1usoZS6XMXgG+
	 OkIJbyWg5gvtg==
Message-ID: <sashiko-outbox-261903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] platform/x86: huawei-wmi: add hwmon fan speed
 sensors
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <mfthesun@vivaldi.net>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261210185741.22939-2-mfthesun@vivaldi.net>
References: <20261210184549.20798-1-mfthesun@vivaldi.net>
 <20261210185741.22939-1-mfthesun@vivaldi.net>
 <20261210185741.22939-2-mfthesun@vivaldi.net>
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
Date: Thu, 10 Dec 2026 19:15:58 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: hwmon registration duplicates
  honor-fmi driver
- [Medium] platform/x86: huawei-wmi: huawei_wmi_hwmon_setup() skips WMI
  channel probing
--

commit 0279cf5d84b2780aa91976b650f0e15c197714e7
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add hwmon fan speed sensors

This commit adds read-only fan1_input and fan2_input hwmon sensors to
huawei-wmi using HWMI command 0x0802 when the ACPI \GFNS method is
present.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 48db6e19b8626..20a3b8d1e3340 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -1093,6 +1095,88 @@ static void huawei_wmi_input_exit(struct device *d=
ev, const char *guid)

[ ... ]

> +static umode_t huawei_wmi_hwmon_is_visible(const void *drvdata,
> +					   enum hwmon_sensor_types type,
> +					   u32 attr, int channel)
> +{
> +	if (type =3D=3D hwmon_fan && attr =3D=3D hwmon_fan_input)
> +		return 0444;
> +
> +	return 0;
> +}

[ ... ]

> +static void huawei_wmi_hwmon_setup(struct device *dev)
> +{
> +	struct device *hwmon;
> +
> +	if (!IS_REACHABLE(CONFIG_HWMON))
> +		return;
> +
> +	if (!acpi_has_method(NULL, "\\GFNS"))
> +		return;

[Severity: Medium]
Should huawei_wmi_hwmon_setup() probe FAN_SPEED_GET per channel before
registering the hwmon device?

Checking only acpi_has_method(NULL, "\\GFNS") assumes HWMI_METHOD_GUID
dispatches command 0x0802 and that both fans exist.  On laptops where
\GFNS is not wired to WMI 0x0802, or on single-fan models, reads of
fan1_input or fan2_input will fail with -ENODEV or return bogus data.

Other optional features here (like huawei_wmi_kbd_led_setup() and
huawei_wmi_battery_setup()) probe the WMI command first.  Probing
channels 0 and 1, masking visibility in huawei_wmi_hwmon_is_visible(),
and skipping registration if neither responds would avoid broken sensors.

> +
> +	hwmon =3D devm_hwmon_device_register_with_info(dev, "huawei_wmi",
> +						     huawei_wmi,
> +						     &huawei_wmi_hwmon_chip_info,
> +						     NULL);

[Severity: Medium]
Does registering a new hwmon device here duplicate
drivers/hwmon/honor-fmi.c?

Commit 9d5443e2cdaa ("hwmon: Add fan monitoring support for HONOR
FMI-XX") already implements read-only fan1_input and fan2_input
monitoring over ACPI \GFNS in drivers/hwmon/honor-fmi.c, and new hwmon
support for platform drivers belongs in drivers/hwmon/.

When both CONFIG_HUAWEI_WMI and CONFIG_SENSORS_HONOR_FMI bind on a
system with HWMI_METHOD_GUID and \GFNS, both drivers register separate
hwmon devices for the same fans and query \GFNS without shared locking.
Extending honor-fmi.c or using an auxiliary driver would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210184549.2079=
8-1-mfthesun@vivaldi.net?part=3D4
