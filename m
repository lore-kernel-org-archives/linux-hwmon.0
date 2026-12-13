Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204274;
	b=qiV6LJYj+lSfk+GKvoRIk96ARoYJ1YWumyMTHlHKU0X26L/6oNiY2BSpAdxxUp+W3iBC
	 mcrsOd963pJWqPmyLsmxgaSGTX/zjbacJVcVTBXdnLMLbo881V/HF3dtzfTE8Tgh987ko
	 U/CTqit1MBap6M1GXPXtg0fklAPjHwqjrCOw+ozGpDks2dnl60FVFyFnqd57EA6bL20j5
	 2SFDEIsHA/FCDd7kFqo5sbgvcXOgiFo2A/EjVU668hU+EQQxRgLPPmRBL7183OO6nPsUC
	 fcUntV45CDpuctvzEeGKkAlmT9xZevpHhoTl2JjOvw3qFnoqHFMzcLndUMmjchyU6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N5xgC7pzmVpBuR4j8KBVuv1Ta+xGa20JuHl7wKgzKDQ=;
	b=3zJLoAUE6KYlFaxphmwSvj4tKjlnM27CYtcDHBuBAk69Uop1dkcq5bzf+a36ZB142Bpj
	 doDsTVaUWnuBskFxvi5RhBlrSySL/PYl4LTFRRHRu4cUXXr1iTbfnqZ8EUwCHGLBaJOcn
	 5KZdjrjhBFpyN4IbU2Kfy63e9X4AJ+zIOQbtfB/g8LYv6uLHmwqmcPgjAceubmz3PKcze
	 isXzS4L2Qe97NBEhw/zaUErXySJ4itXY7K2Z+iRp89E4Gow9/5LOxKwXvWpabi7BmMXgW
	 OV9nFdk06OMMRXZ9fgim7IyF1wo3Shy+h3LwMZnF/7uOyQAP1BfSfK6VKtKAvWxRukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iB9vc/6Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03770606A334
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iB9vc/6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1C41F01562;
	Sun, 13 Dec 2026 23:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204273;
	bh=N5xgC7pzmVpBuR4j8KBVuv1Ta+xGa20JuHl7wKgzKDQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iB9vc/6ZTlbNHhZWPAAr52ttUbYNqQ4EhTtFI16AK1Ldy57If2so+ptbl29paZsVH
	 EVu8vdpO+v4+IaUv6dP7A62tSr2zUajy5fQR0xa4wEffMnNbxU+FBAf+GhDdYMTl5l
	 aJJb/zk4KjN0wg4VCxUbtOQvKBXqQUBDsgS5m9ifkHiYqmaOsi3JzmltAaW5/bO3cl
	 GcZOp0945Ws4wa7FDLHAVsMDkgtCjXmJ/Xt6TP8buxAC3JimPdnYLmU5Zn7hrEVIDd
	 /E2RB9JXlPrPykB+LwaxGk6O3IJbnTdctR55vSeW+AmyFnsfb7u6GcQDQFDCkf2SOw
	 BIK9dbXv4Lkng==
Message-ID: <sashiko-outbox-267439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] hwmon: (corsair-psu) Serialize resume against
 probe, remove, and hwmon/debugfs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261213231049.672514-3-linux@roeck-us.net>
References: <20261213231049.672514-1-linux@roeck-us.net>
 <20261213231049.672514-3-linux@roeck-us.net>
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
Date: Sun, 13 Dec 2026 23:24:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: corsair-psu: module unload UAF and rebind race with
  corsairpsu_pm_lock
- [Low] hwmon: corsair-psu: corsairpsu_resume() skips reinit during
  corsairpsu_probe()
--

commit 0f64d8b769e1ccd60be0ab9e82366f462840b23d
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (corsair-psu) Serialize resume against probe, remove, and hwmon/debu=
gfs

This commit adds a static corsairpsu_pm_lock mutex to serialize
corsairpsu_resume() and drvdata updates against probe and remove, delays
publishing priv->hwmon_dev until after hwmon registration, and takes
hwmon_lock() in corsairpsu_resume().

> diff --git a/drivers/hwmon/corsair-psu.c b/drivers/hwmon/corsair-psu.c
> index 7258d0e4ce16d..9712649e75520 100644
> --- a/drivers/hwmon/corsair-psu.c
> +++ b/drivers/hwmon/corsair-psu.c

[ ... ]

> @@ -771,9 +773,17 @@ static void corsairpsu_debugfs_init(struct corsairps=
u_data *priv)
> =20
>  #endif
> =20
> +/*
> + * Serializes hid_get/set_drvdata() and corsairpsu_resume() against
> + * corsairpsu_probe() and corsairpsu_remove(), since hid_driver_resume()=
 and
> + * hid_driver_reset_resume() do not hold hdev's device or input locks.
> + */
> +static DEFINE_MUTEX(corsairpsu_pm_lock);

[ ... ]

> @@ -839,7 +854,12 @@ static int corsairpsu_probe(struct hid_device *hdev,=
 const struct hid_device_id
> =20
>  static void corsairpsu_remove(struct hid_device *hdev)
>  {
> -	struct corsairpsu_data *priv =3D hid_get_drvdata(hdev);
> +	struct corsairpsu_data *priv;
> +
> +	scoped_guard(mutex, &corsairpsu_pm_lock) {
> +		priv =3D hid_get_drvdata(hdev);
> +		hid_set_drvdata(hdev, NULL);
> +	}
> =20
>  	debugfs_remove_recursive(priv->debugfs);
>  	hwmon_device_unregister(priv->hwmon_dev);
> @@ -864,7 +884,15 @@ static int corsairpsu_raw_event(struct hid_device *h=
dev, struct hid_report *repo
>  #ifdef CONFIG_PM
>  static int corsairpsu_resume(struct hid_device *hdev)
>  {
> -	struct corsairpsu_data *priv =3D hid_get_drvdata(hdev);
> +	struct corsairpsu_data *priv;
> +
> +	guard(mutex)(&corsairpsu_pm_lock);
> +
> +	priv =3D hid_get_drvdata(hdev);

[Severity: Medium]
Can module unload still free corsairpsu_pm_lock and module text while
corsairpsu_resume() is running?

hid_driver_resume() and hid_driver_reset_resume() call into the driver
without holding device_lock(&hdev->dev), driver_input_lock, or a module
reference.  Because corsairpsu_remove() drops corsairpsu_pm_lock and
returns, rmmod can unload the module while an already-entered
corsairpsu_resume() is waiting on or exiting the mutex:

CPU0                              CPU1
hid_driver_resume()
  corsairpsu_resume()
                                  rmmod -> hid_unregister_driver()
                                    ... -> corsairpsu_remove()
                                      lock/unlock(&corsairpsu_pm_lock)
                                    delete_module()
                                      frees module text and mutex
    mutex_lock(&corsairpsu_pm_lock)  <-- use-after-free

Similarly, if the device is unbound and rebound to another HID driver
before CPU0 acquires corsairpsu_pm_lock, hid_get_drvdata(hdev) returns
the other driver's private pointer without checking hdev->driver,
causing type confusion when hwmon_lock(priv->hwmon_dev) is called.

Closing the resume-vs-remove lifetime race requires synchronizing resume
against driver removal in HID core rather than with a static mutex in
the leaf driver.

> +	if (!priv || !priv->hwmon_dev)
> +		return 0;
> +
> +	guard(hwmon_lock)(priv->hwmon_dev);
> =20
>  	/* some PSUs turn off the microcontroller during standby, so a reinit i=
s required */
>  	return corsairpsu_init(priv);

[Severity: Low]
Can returning early when !priv->hwmon_dev leave the PSU microcontroller
uninitialized if a suspend/resume occurs during corsairpsu_probe()?

hid_hw_open() calls usbhid_open(), which drops its runtime PM reference
via usb_autopm_put_interface() before returning.  When probe runs outside
usbhid_probe() (such as on module load or sysfs bind), USB autosuspend
and resume can happen between corsairpsu_init() and setting hwmon_dev.

In that window corsairpsu_resume() skips corsairpsu_init() and probe
never re-runs it, so probe can still return 0 while critical limits and
in_curr_cmd_support are misdetected as unsupported and later commands
time out with -ETIMEDOUT until another suspend/resume or rebind.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231049.6725=
14-1-linux@roeck-us.net?part=3D2
