Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109803;
	b=OyVf0Tk/8kdP3t3X1mKmkPnVtoWiO/EtJB6Wojxnr5QMs+f6mpT8RXcswA/V0U5wWjtY
	 hCGYkA3kncpdF7DGRQ+wlIGvQxeH3TSCZoQzQ5yy3nFtAFgpFNGZIHWkPmaTxS6pmY6V/
	 /5WJeQVvGqW1Pjw3X7fHcMGbLY69kRHSbQPZm84wH8dykoD6M7c8FdWZ+PPPrcUI+pDWk
	 j14trov2yX/MruxJNlRuaIpL2my0Z9pwpByRxvr9dv4nUzSDQ6OqJDQ1wbfGcgogwztE5
	 aQoLtC2ITfKaLpRiCgUUnYoTcAai4YAaKcaobM4xCagX/lYj+5xovFVmsp5ME4LjlNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109803;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T3zNmwWXOUrpPdp2+hTo/DQVvKIZlIJckVm1pegb5fs=;
	b=SoiId6zhSdxTvzgqL2tjqMilN5YCIwTy6sfyBK/S3RjEbX6Qonmuoa2MzixanC+GBp2b
	 qt9ALXAPWpXPn2Fjr7njNE0DWx7iqdaadrUb+LdgMjmR1vU2dvrrIctxHeCyCU1xCNlQ2
	 etOoYpZkvx/wuZH2G5vD9S5/S+6ky3iK/DOOtOsOor6UlMebQSdI0MOikUnj8J42fS8xw
	 vqihf0Y2RJbaTEdnGY3VQlRn/hjL9WMt4s+V2CvrWUzudYo6Mghsc4KY1P9xsq4f453Q4
	 eamX70bvkT5gtaZV0YHD0DD0Z+GnX7cVSiTjYrM8/eROeqn/WTrVT8jSMA2E6rsyVrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TA2JAKQ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6927A606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 21:10:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TA2JAKQ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9CBA1F00936;
	Sat, 12 Dec 2026 21:10:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109803;
	bh=T3zNmwWXOUrpPdp2+hTo/DQVvKIZlIJckVm1pegb5fs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TA2JAKQ4g+lPpacvm2jFJVRlir5t6HVecXDcxgmzuAfiSbSxXGqUTuDfR75HgJAM8
	 cDPDsIG3k7JFP1OyrExyZpIsDS8kt33eqLY0oxAuewet+0FAkh8HG4zfBQDDF4dDhb
	 d5ercNJhnSiGoz7XdFh6REFuJQJHn3WSs/rOH3TYMgxWdZS9ZQwCL2XlwrP+iz+tKa
	 glvDNWCsnqxSpBws0Hha8yAtjpItQMUsHFxMwCkdJJjsPDDhhSBohYklBVRgaqfh7e
	 3WJ3BtOGiP5eHaB4rAYl22FqYyxbDPbwroLaMD8l5PZS9PleAoAR7ylRh1lFV4QsKn
	 xlwF9vqlkoKuw==
Message-ID: <sashiko-outbox-266020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528DA7C9D0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528DA7C9D0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Sat, 12 Dec 2026 21:10:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: NULL/ERR_PTR dereference in razer_pwm_resume() during
  probe
- [High] hwmon: use-after-free in razer_pwm_resume() during device
  removal
--

commit 24f77add989fc80a5a9bff84432eaca3679993b5
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
Controller, exposing fan speed and PWM duty cycle controls along with debug=
fs
entries for firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..3bfc58beea016
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> @@ -0,0 +1,562 @@

[ ... ]

> +static int razer_pwm_resume(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	guard(hwmon_lock)(d->hwmon_dev);
> +
> +	__razer_pwm_resume(d);
> +
> +	return 0;
> +}
> +
> +static int razer_pwm_probe(struct hid_device *hdev, const struct hid_dev=
ice_id *id)
> +{

[ ... ]

> +	ret =3D hid_hw_power(hdev, PM_HINT_FULLON);
> +	if (ret)
> +		return ret;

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

[Severity: High]
Can razer_pwm_resume() dereference a NULL or ERR_PTR d->hwmon_dev during
probe?

__hid_device_probe() assigns hdev->driver before calling razer_pwm_probe().
When hid_hw_power(hdev, PM_HINT_FULLON) runs before
hwmon_device_register_with_info(), it calls usbhid_power() ->
usb_autopm_get_interface().  If the USB interface is runtime-suspended at
probe time, that synchronously invokes hid_resume() -> hid_driver_resume() =
->
razer_pwm_resume(), which passes the still-NULL d->hwmon_dev to hwmon_lock()
and crashes in mutex_lock(&hwdev->lock).

Because hid_bus_type does not set .need_parent_lock and hid_driver_resume()
is not serialized against probe, a concurrent USB resume or reset_resume can
also call razer_pwm_resume() while d is NULL before hid_set_drvdata(), while
d->hwmon_dev is NULL, or while d->hwmon_dev holds an ERR_PTR on the probe
error path.

[ ... ]

> +static void razer_pwm_remove(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	hwmon_device_unregister(d->hwmon_dev);
> +	debugfs_remove_recursive(d->debugfs);
> +	hid_hw_stop(hdev);
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +}

[Severity: High]
Can razer_pwm_resume() access d->hwmon_dev and d after they are freed during
device removal?

hid_device_remove() keeps hdev->driver set across razer_pwm_remove() and
devres_release_group(), and hid_driver_resume() is not serialized with
removal because hid_bus_type does not set .need_parent_lock.  hwmon_lock()
also takes no reference on d->hwmon_dev:

CPU0                                CPU1
hid_driver_resume()
  razer_pwm_resume()
    hwmon_lock(d->hwmon_dev)
    razer_pwm_send_report()
                                    hid_device_remove()
                                      razer_pwm_remove()
                                        hwmon_device_unregister(...)
                                      devres_release_group() (frees d)
    d->report =3D ...  <-- use-after-free
    hwmon_unlock()   <-- use-after-free

This causes use-after-free accesses on both struct razer_pwm_dev and the
freed struct hwmon_device mutex.  Additionally, hid_hw_power(hdev,
PM_HINT_NORMAL) runs after hwmon_device_unregister(d->hwmon_dev); if the
resulting runtime suspend fails on another interface and usb_suspend_both()
rolls back, it synchronously calls hid_resume() -> razer_pwm_resume() with
the already-freed d->hwmon_dev.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528DA7C9D=
0B2771173955A6A5522@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
