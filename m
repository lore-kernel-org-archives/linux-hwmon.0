Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204636;
	b=HhclDIrFnuRJ1327uaBf4Egx6VMeUKQ5nyB/2VatQDYGB1PO3EQfGzlojFJQp17JYjDj
	 0elfWUNEftrcxbzPtgM+DNusKEZ+DRqF4FM432Migqd3ivnc47fjXMgWj/rVm8XIbP4mY
	 vaDeKMlv2SRgdoB9VcUZOcTa6/7wxOhjFbsYphApNGVaYry2lw2XguxOJppDElkuilukP
	 He4MgbJPK1flZupT3a4gjKTH1oMPXEAhcGwxYXiKsrNdZfsrMIUYCBSWqW2sWV60c2VMO
	 EUfIXZv6Xdtb9VBTPqz7gv0fsBb7Vi62WNyYAw+HAnfmOTswTyk8Jyy0Wk1AVLuAk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KwA353tbSy4/DE8C1JI/tCE8Q2Tlh+dsx0BiBJnQBMc=;
	b=gbusMl8xYgP8z/Py5Lanj5UiMX/sbrf/bfjRg9Z1lwyvY2t2/CXJgZS31ZgsZX8uRMPQ
	 8rZdVOhBi2crRCFaWbnJUe4nvhHJkoAS6zWY4a6j+WQ7UAp+++W3QYYha8rfQ55L4Ex7q
	 6FoLHDWT77PuNah0ucVp1ZvAXvYwlFBlm1/sHRXW4+Cd2VuefrpGhHnzAPCmPUUH89WJA
	 twYKgwINzLhn82Vm6Y1yao93MLsZpIsCnVusR7Wgl921tggSNcC7REzqvDKgOyRqfqokd
	 1qldkNk6pDDNr2GlYXJa6e016/bn2pxqK3bPis2YE7A/op8BuVPm00eGFCrELsm46ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fVJx3G/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FF0606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVJx3G/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1219D1F01562;
	Sun, 13 Dec 2026 23:30:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204636;
	bh=KwA353tbSy4/DE8C1JI/tCE8Q2Tlh+dsx0BiBJnQBMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fVJx3G/dW4PVaOQHi9UsuPvyoeL8YpQF8rC+MwkMVWdJnjuFTTrtwwflSYsWGXWZC
	 O42OJcvLpiOS61JK4+EwL9BX3MTTR8HT6NgdQ4XFlk9G5v1A2R5+0D1Yc63fKYxZ80
	 Ctns9LKMlvDdvI5JRflSMNnSccUOxQ/MjvYIl4La9exqSnlWT0v9Onb5SWJ325TEeV
	 haOvDYiE+7aDjMFnWkJqY6VpPtqqgm1jMdpuOj+S9pbVTas1ehRbJmaX+0AR2c6/S1
	 eRaxLSmmC9S1eCj7gpjaTfsOyEosErYEsh7OlHQ/sUEJ4sUMEtSwQazf7bqICGX5WC
	 8+ls3dHPEtcAg==
Message-ID: <sashiko-outbox-267451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB252815A80EE59C4D8E73065BA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB252815A80EE59C4D8E73065BA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Sun, 13 Dec 2026 23:30:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] hwmon: razer_pwm_probe() mixes goto unwinding with
  scoped_guard()
--

commit 9a92c143377e17b8d615e5332b723ec5c9e474c1
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC
Fan Controller, exposing fan RPM readings and PWM duty cycle controls
along with debugfs entries for firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..673d722e3019f
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c

[ ... ]

> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_dev=
ice_id *id)
> +{

[ ... ]

> +	d->hwmon_dev =3D hwmon_device_register_with_info(&hdev->dev,
> +						       "razer_pwm_pc_fan_controller",
> +						       d,
> +						       &razer_pwm_chip_info,
> +						       NULL);
> +	if (IS_ERR(d->hwmon_dev)) {
> +		ret =3D PTR_ERR(d->hwmon_dev);
> +		goto err_remove_debugfs;
> +	}
> +
> +	scoped_guard(mutex, &razer_pwm_pm_lock)
> +		hid_set_drvdata(hdev, d);
> +
> +	return 0;
> +
> +err_remove_debugfs:
> +	debugfs_remove_recursive(d->debugfs);
> +err_hid_hw_stop:
> +	hid_hw_stop(hdev);
> +err_hid_hw_power:
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but razer_pwm_probe() mixes goto-based error unwinding
with scoped_guard(mutex, &razer_pwm_pm_lock).  Kernel cleanup API
conventions advise against mixing the two styles in the same function;
using plain mutex_lock()/mutex_unlock() here (or converting the probe
cleanup to devm/scope-based helpers) would keep it consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB252815A80E=
E59C4D8E73065BA5512@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
