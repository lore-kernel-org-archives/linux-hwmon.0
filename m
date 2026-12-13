Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204185;
	b=iBFvbnQ90yEyyRIRC0Ei8XKgOuM2WRGDzV9Urah4bgVE4kOi8oM/ntoXHCYqm3lzAXpw
	 eg/hZa/7jKhtu4E6PgQW/moZdTz3s4WkZgyiW0+XuNnTttZ+hoJNiFlzj0l6uMBJWx6L7
	 Mge2hRP95A2kqghObmDGH/LXOsZw+U+D25cr4DUezgrj7NVdKT+sYswFmOuGSfY+709LK
	 MIi/FS2OvlJWws0WJblVEfG78SEyH44bcgBfo9tuGmZk2l9UjjgMSgSBiTaY9sd7X10Th
	 3D0GNDTLIK05lYW0zzhoQu2EkLdwZStnV0kxhd4l8SXEmIBiIoqSjVOd1FtHI7ccJEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204185;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7EcJe5SmmqLQjvEz6SslluwI7t9qPTk4HYEl0MrVyt4=;
	b=Aiw6YwgSU0PbgFj77CcTkC7/G4OhTFOKQv9R3GKE99g3u2vaa2+ZoE8BY6SHehRo5E/p
	 ylkVoQH19i9gsgPXZ77OVOkv+J5i0Q+2RlFF0xV3wZy/Ch32N3o7UKT0nrztD7U8snbcs
	 f/+b6B74tA+uOnz8KL/QH2HzmkGcwth/gPZPo8ifX2OManRS+MztmECjDwD+2dfQDxSgV
	 TYUY4zo+SA8MkURLLehYRJAwWg/xJl/QBWd3omlUbxfMtwzEwNI5q4S9aeQIhnBEtcqaV
	 9HlvL9ht6AanrvVIZEU1vOTBoGfocltxUuhNl4xWyzXk3e64hWpbDWjndt2Bl5LPpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MW9/ci+o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335D7606A329
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MW9/ci+o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBCAE1F01565;
	Sun, 13 Dec 2026 23:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204185;
	bh=7EcJe5SmmqLQjvEz6SslluwI7t9qPTk4HYEl0MrVyt4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MW9/ci+oni/yuBK3i7RBEp7K2gQ5XfyAvDR6WGJYd1M3NbpCs/Bica45C688zvY1v
	 37ZHjO+/bMOhrJeIxS2Q8yHXzmdpVP+OnDdJ/ha6X1IDzrKvTE0kaCHyUBtBJx0fpF
	 zt21AjYqHfpbQXyHu8N80mtChl+3FTQKKEytOiIQLqgVPBPZUBdhgzUOoTQ+mLV1/0
	 3ZLG9Ck80aTOOZZ6LPf9f/V98tnTjHWHWEBGMxrJE+7vw8o8CW8etcIvIRRGL0QVXw
	 YIBT9En4NwbibT1FqnKjjgzVS2HuylTejPdAiCHR6BRo3zf4Jmcak+SC3uTrPUd7rN
	 m1gMyfjqPWhFg==
Message-ID: <sashiko-outbox-267438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] hwmon: (arctic_fan_controller) Serialize
 reset_resume against probe/remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261213231049.672514-2-linux@roeck-us.net>
References: <20261213231049.672514-1-linux@roeck-us.net>
 <20261213231049.672514-2-linux@roeck-us.net>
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
Date: Sun, 13 Dec 2026 23:23:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] hwmon: arctic_fan_pm_lock leaves rebind drvdata type
  confusion and driver TOCTOU
- [Medium] hwmon: arctic_fan_pm_lock and reset_resume() UAF on
  concurrent module unload
--

commit e3555bd168c852c9327d8ab810dbeff1aad61f42
Author: Guenter Roeck <linux@roeck-us.net>

hwmon: (arctic_fan_controller) Serialize reset_resume against probe/remove

This commit adds a static arctic_fan_pm_lock mutex to serialize
hid_get_drvdata() and hid_set_drvdata() in arctic_fan_reset_resume()
against arctic_fan_probe() and arctic_fan_remove(), returning early if
drvdata is NULL.

> diff --git a/drivers/hwmon/arctic_fan_controller.c b/drivers/hwmon/arctic=
_fan_controller.c
> index e2e0bb8f2a7fc..54ecb05b48cd0 100644
> --- a/drivers/hwmon/arctic_fan_controller.c
> +++ b/drivers/hwmon/arctic_fan_controller.c

[ ... ]

> @@ -252,11 +254,24 @@ static const struct hwmon_chip_info arctic_fan_chip=
_info =3D {
>  	.info =3D arctic_fan_info,
>  };
> =20
> +/*
> + * Serializes hid_get/set_drvdata() and arctic_fan_reset_resume() against
> + * arctic_fan_probe() and arctic_fan_remove(), since hid_driver_reset_re=
sume()
> + * does not hold hdev's device or input locks.
> + */
> +static DEFINE_MUTEX(arctic_fan_pm_lock);
> +
>  static int arctic_fan_reset_resume(struct hid_device *hdev)
>  {
> -	struct arctic_fan_data *priv =3D hid_get_drvdata(hdev);
> +	struct arctic_fan_data *priv;
>  	unsigned long flags;
> =20
> +	guard(mutex)(&arctic_fan_pm_lock);
> +
> +	priv =3D hid_get_drvdata(hdev);
> +	if (!priv)
> +		return 0;

[Severity: Medium]
Can arctic_fan_reset_resume() still dereference another HID driver's
drvdata as struct arctic_fan_data?

Because hid_driver_reset_resume() invokes hdev->driver->reset_resume()
without holding device_lock(&hdev->dev) or hdev->driver_input_lock (and
hid_bus_type does not set need_parent_lock), arctic_fan_pm_lock only
serializes arctic_fan_controller against itself:

CPU0                                CPU1
hid_driver_reset_resume()
  arctic_fan_reset_resume(hdev)
  (preempted before pm_lock)
                                    device_release_driver(&hdev->dev)
                                      arctic_fan_remove(hdev)
                                        hid_set_drvdata(hdev, NULL)
                                      hdev->driver =3D NULL
                                    other_hid_driver->probe(hdev)
                                      hid_set_drvdata(hdev, other_priv)
  mutex_lock(&arctic_fan_pm_lock)
  priv =3D hid_get_drvdata(hdev)
  spin_lock_irqsave(&priv->...)     <-- type confusion / corruption

If hdev is unbound (for example via sysfs unbind or hid_bpf_reconnect())
and rebound to another HID driver before CPU0 acquires arctic_fan_pm_lock,
hid_get_drvdata() returns the new driver's pointer and
arctic_fan_reset_resume() writes to it with spin_lock_irqsave() and
memset().

In addition, hid_driver_reset_resume() reads hdev->driver without locking
or READ_ONCE(), leaving a NULL pointer dereference if hid_device_remove()
clears hdev->driver between the check and the call.  Serializing HID PM
callbacks against probe and remove in HID core rather than in a
driver-private mutex would address both.

[ ... ]

> @@ -338,7 +357,12 @@ static int arctic_fan_probe(struct hid_device *hdev,
> =20
>  static void arctic_fan_remove(struct hid_device *hdev)
>  {
> -	struct arctic_fan_data *priv =3D hid_get_drvdata(hdev);
> +	struct arctic_fan_data *priv;
> +
> +	scoped_guard(mutex, &arctic_fan_pm_lock) {
> +		priv =3D hid_get_drvdata(hdev);
> +		hid_set_drvdata(hdev, NULL);
> +	}

[Severity: Medium]
Does releasing arctic_fan_pm_lock here leave a use-after-free on the mutex
and arctic_fan_reset_resume() during module unload?

hid_driver_reset_resume() does not hold device_lock(&hdev->dev),
hdev->driver_input_lock, or a module reference, and
hid_unregister_driver() does not wait for in-flight reset_resume calls
before free_module() unmaps the module:

CPU0                                CPU1
rmmod arctic_fan_controller
  hid_unregister_driver()
    arctic_fan_remove(hdev)
      mutex_lock(&arctic_fan_pm_lock)
                                    hid_driver_reset_resume()
                                      arctic_fan_reset_resume(hdev)
                                        mutex_lock(&arctic_fan_pm_lock)
      hid_set_drvdata(hdev, NULL)
      mutex_unlock(&arctic_fan_pm_lock)
    ...
  free_module()
                                        (wakes on freed pm_lock)
                                        <-- use-after-free

When the driver is built as a module, arctic_fan_pm_lock lives in module
.data and is freed along with arctic_fan_reset_resume()'s .text while CPU1
is still waking inside mutex_lock() or executing in the unloaded module.
Holding arctic_fan_pm_lock during remove also widens the race window by
parking a concurrent reset_resume() caller on the mutex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231049.6725=
14-1-linux@roeck-us.net?part=3D1
