Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135653;
	b=WBkc5EBgsntG3m7TUoV6NDcCzhddBGTsCUqbR6LXe1z1sjGdnWuAFvB8HExGMs84yTmb
	 D/CuyECbqwRB/96aPNk9PFTO04vk0I2MXrwnDXgJ57XqFAh6WKDfFsozCWQ+J5bYNPE+L
	 vDb6EGHoEmf+MtkvO22khr2ooepbkN+siKNEHnsP6YmUW2DVKFMYH+70yefku+f73b3tk
	 M/4OTbTaN0t0FewxL8xvgW1ZNQOTHR343CM7slxOUXQR0llzmDbSYwkkHHvLu57utZEeL
	 uHtAoXMHX4FC/lcQESbotG/0Q6Sa6gtllTLzlAEl9WCgVX+Z2XPgPaUbczNLhBXndiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135653;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1PR7Q2EcnK02Mx8ZrNAWpaEqQ1ujqF1dMqA/gYWmy9M=;
	b=MyP5kYtfmE1uaarMiiOhkd7MZJH48BvRWESAdGTs6+fczC6WbEufL35ss+h0w9aeH3G7
	 dFwTOSHMZsVV/0WRIeEfzEnPtsQCQKzn8Kz43f94yS2YOt/UXoT/sNFbJOGuZKb3o91RA
	 p3L/zM3Yqs0FAElyx4qZ2FT31jsT2PLx9lMQQINfuua9/nKc4NoM8VxCebZXvQfS3Kwrq
	 or8Axfl4gpmfUmGHoRsgwBmQk+dgz6ryW5/8iUz1GXe5vVlOWYsVyIjVyqS94BnNubvf+
	 4j8N8vhwV+q0V7PbNzJ+PSjQtqYO4cD0m88+mMB4/b5xalTC8TUlzY/69uBD+TVa9LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSQiDKML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238A5606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 04:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mSQiDKML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04101F00936;
	Sun, 13 Dec 2026 04:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797135653;
	bh=1PR7Q2EcnK02Mx8ZrNAWpaEqQ1ujqF1dMqA/gYWmy9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mSQiDKMLqF9Ux9h+k92DtWzRdFt9sKEsalbi0wygc4CYjHLtPaxPFJGsT7/VaHM8w
	 o9VEZGU47X5yi9N2ON0QNH5Qc4TH+zUmMfHzHySH89oB7TiuCzmTeGVycHo/h6jxkc
	 cmI3YmkjLATwOc+OU+EdLqIZI2b7BuRgNu7aStQ4jZBkZcEiX8v2vpuKMcbQCrREy0
	 F7IN46uGrtwZzlNU9Dr6HWNItFtgnwmaRErIci8aZCHHrcYp0upgFaUqbhxP3oBg21
	 aStAsc4m4yvNjSpADX5B+8H5gVqIrHqQxbeeVeZ5+oPJOvmZ1txIyPd7VEX5LFp+HY
	 TnW+Z5Yrucxpw==
Message-ID: <sashiko-outbox-266273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB25284B286818EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25284B286818EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Sun, 13 Dec 2026 04:20:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] hwmon: use-after-free in razer_pwm_resume() during
  razer_pwm_remove()
- [Medium] hwmon: razer_pwm_resume() uses d->hwmon_dev before
  registration in probe
--

commit 6cbda4802f47e6592fcefb5b6f78af6d4f230aa5
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
Controller, exposing fan RPM readings and PWM duty cycle controls along with
debugfs entries for the controller's firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..c4b019c3dfc4e
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c

[ ... ]

> +static int razer_pwm_suspend(struct hid_device *hdev, pm_message_t messa=
ge)
> +{
> +	return 0;
> +}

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

> +	/*
> +	 * We keep a PM reference on the controller's usb_device for as long as
> +	 * the driver is bound, because fans are important for system health and
> +	 * should not be suspended as long as the system is running.
> +	 */
> +	ret =3D pm_runtime_resume_and_get(hdev->dev.parent->parent);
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

[Severity: Medium]
Can pm_runtime_resume_and_get() invoke razer_pwm_resume() while d->hwmon_dev
is still NULL?

struct usb_interface disables its own runtime PM callbacks via
pm_runtime_no_callbacks(), so runtime PM callbacks live on struct usb_device
(hdev->dev.parent->parent).  When that usb_device is RPM_SUSPENDED, calling
pm_runtime_resume_and_get() runs usb_runtime_resume() -> usb_resume_both() =
->
usb_resume_interface() -> hid_resume() -> razer_pwm_resume().

Because __driver_probe_device() ignores the return value of
pm_runtime_get_sync(dev->parent), a transient resume failure leaves the
usb_device in RPM_SUSPENDED without setting runtime_error.  __hid_device_pr=
obe()
sets hdev->driver before calling razer_pwm_probe(), so when
pm_runtime_resume_and_get() retries and succeeds, razer_pwm_resume() calls
hwmon_lock(d->hwmon_dev) on NULL and crashes with a NULL pointer dereferenc=
e.

A concurrent runtime resume of the usb_device can also enter razer_pwm_resu=
me()
before hid_set_drvdata(), while d->hwmon_dev holds an ERR_PTR on probe
failure, or after devres_release_group() frees d.

[ ... ]

> +static void razer_pwm_remove(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	hwmon_device_unregister(d->hwmon_dev);
> +	debugfs_remove_recursive(d->debugfs);
> +	hid_hw_stop(hdev);
> +	pm_runtime_put_autosuspend(hdev->dev.parent->parent);
> +}

[Severity: High]
Can razer_pwm_resume() run after hwmon_device_unregister() and hid_hw_stop(=
),
causing a use-after-free on d->hwmon_dev and d?

hid_device_remove() keeps hdev->driver pointing to razer_pwm_driver until
after both razer_pwm_remove() and devres_release_group() (which frees d) ha=
ve
completed.  Dropping the usb_device runtime PM reference at the end of
razer_pwm_remove() allows usb_runtime_suspend() to run while hdev->driver is
still set:

CPU0                              CPU1
hid_device_remove()
  razer_pwm_remove()
    hwmon_device_unregister(...)
    hid_hw_stop(hdev)
    pm_runtime_put_autosuspend(...)
                                  usb_runtime_suspend()
                                    usb_suspend_both()
                                      ... -> razer_pwm_suspend() -> 0
                                      /* another intf fails suspend */
                                      usb_resume_interface()
                                        ... -> razer_pwm_resume()
                                          hwmon_lock(d->hwmon_dev)
                                            <-- use-after-free
  devres_release_group(...)
  hdev->driver =3D NULL

Because razer_pwm_suspend() unconditionally returns 0, hid_suspend() sets
driver_suspended and either an autosuspend rollback or a subsequent runtime
resume invokes razer_pwm_resume(), locking freed hwdev->lock and issuing
hid_hw_raw_request() after hid_hw_stop().

In addition, hid_driver_resume() and hid_driver_reset_resume() do not hold
device_lock(&hdev->dev) or hdev->driver_input_lock, and hwmon_lock() does n=
ot
take a device reference, so a concurrent USB resume or reset_resume sleeping
in razer_pwm_send_report() can have both d->hwmon_dev and d freed underneath
it during removal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB25284B2868=
18EC8F2C86779AA5512@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
