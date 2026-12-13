Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188854;
	b=H62PPVrwHx+/ui1JagZsiGuNxDqK3RyWT5ye4BlVxsiaCZHJqDOTw4O73yqiZWstUKdN
	 +X+7A6w3cmg3kEHp1EvmPintW+gBtk9Tb4LDL0pXUUDya8ss+Zs7iTuEcEOMTRM7xODge
	 79h28j9Pzhz1RzcDq1WrIFn4Hdvk+LGl06eBJH8Y7SzaVbPJe9d02x1YOCx69L3M4tJR6
	 f3tdj8Mts15UFbFQJZEamBmwzbobvXfNHeYzdmtlPisZKjuI+39CXsBFYrU10HcPSAzhO
	 1vCK1wub8Y0XG6OBFwjma61966Rq9AnhXueudxMXapmVpD59nnW6vEIU+1x7+lohR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EPd+p4sZZEzhL7EfZfRjv5Aimz8ZYojQAOzzFo1itEs=;
	b=ICgCN+pdiiAq5agi1/Q1rocFElbejI6lM8DwQVN4buYLEyR9FKH3ewVM1yl2vNOHoTiA
	 jHhPMDxhYgatWOIPtfqOusOzApOMCbRSP0J8iW/ck9Z/trlEl2T2gbNAv7MTDzqIBKMhQ
	 /mkO2b/BCngKzm+g4qJinrh2UfqrRx2nUDtXV6k9nVqifvySLoi1wiJ/+WXOicwgxik4A
	 49RWs2gwOtS1ABuZq73Y6fBCsMYTqkXsmEu9KQd83tYdWNBn8I7WdlY+beRhnz4XgqNvj
	 9h/e92X9pJ9msl5PU2acRQu4031Z02KOhfEUNtwRepOdn7OaXyxh+xhHK+MnI8ErqLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="geq/4lCR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AA2606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 19:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=geq/4lCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC951F00936;
	Sun, 13 Dec 2026 19:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797188854;
	bh=EPd+p4sZZEzhL7EfZfRjv5Aimz8ZYojQAOzzFo1itEs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=geq/4lCRVS7u7MqKGBFeReefmU7ROinTctGJCLFCMUDKOs/UPh0UyfONA+89xO+rf
	 vMu2t8WcK/5MPbxYG48c/e7G68bSHEHApsiwCKhBFt/Y/Eh2vkZ+HM7njta3mDcgBH
	 6kIKpG+2mQ6mgUpWprfaEIywiD5r9vf+SCyxYJMBG/RiWyd+Q6arSABOirYDSdPSlM
	 /Gn/WJDNnOvPjpQ02ERrWTjZkMMbOcwA0RC5PvCXzTy1MDhY760z4iq4eNar0OvuAC
	 TyEyerLCDzh38T57IXZCdw//ViaBsOnDBUicMPb/SSjICTNq//jCQnRmDZKYNq8SgT
	 09xWJ1H+JmDDg==
Message-ID: <sashiko-outbox-267163@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB25287F16F9BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25287F16F9BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Sun, 13 Dec 2026 19:07:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: use-after-free in razer_pwm_resume() racing with
  razer_pwm_remove()
--

commit a84b6a867784dcc0ef193f6d6a10218b8c13faa7
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
Controller, exposing RPM readings and PWM duty cycle controls along with
debugfs entries for firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..8e2aab6663f03
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c

[ ... ]

> +static int razer_pwm_resume(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	/*
> +	 * hid_hw_power() can trigger a resume before probe finishes
> +	 * registering hwmon_dev or while remove is tearing down the device.
> +	 */
> +	if (!d)
> +		return 0;
> +
> +	guard(hwmon_lock)(d->hwmon_dev);
> +
> +	__razer_pwm_resume(d);
> +
> +	return 0;
> +}

[ ... ]

> +static void razer_pwm_remove(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	hid_set_drvdata(hdev, NULL);
> +	hwmon_device_unregister(d->hwmon_dev);
> +	debugfs_remove_recursive(d->debugfs);
> +	hid_hw_stop(hdev);
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +}

[Severity: Medium]
Can razer_pwm_resume() race with razer_pwm_remove() and trigger a
use-after-free on d and d->hwmon_dev?

Clearing drvdata in razer_pwm_remove() does not wait for an in-flight
razer_pwm_resume(), and the two paths share no lock.  System resume holds
device_lock(&udev->dev), while hid_device_remove() skips parent locking
(hdev->dev.type is NULL) and only holds hdev's device and input locks.

Even with CONFIG_SUSPEND_FREEZER enabled, releasing a pinned HID-BPF link
runs on the unfreezable system_wq via hid_bpf_reconnect() ->
device_reprobe(&hdev->dev) -> hid_device_remove() concurrently with
dpm_resume():

CPU0 (dpm_resume)                  CPU1 (system_wq)
usb_resume_both()
  hid_driver_resume()
    razer_pwm_resume()
      d =3D hid_get_drvdata(hdev)
      hwmon_lock(d->hwmon_dev)
      __razer_pwm_resume(d)
        /* sleeps in fsleep() */
                                   hid_bpf_reconnect()
                                     device_reprobe(&hdev->dev)
                                       hid_device_remove()
                                         razer_pwm_remove()
                                           hid_set_drvdata(hdev, NULL)
                                           hwmon_device_unregister(...)
                                           /* frees hwmon_dev */
                                         devres_release_group(...)
                                         /* frees d */
      d->cached_pwm[...]           <-- use-after-free
      hwmon_unlock(d->hwmon_dev)   <-- use-after-free

Because hwmon_lock() takes no reference on d->hwmon_dev,
hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
held, and devres_release_group() frees d while __razer_pwm_resume() is still
using it and issuing HID requests after hid_hw_stop().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB25287F16F9=
BC5823598BFB05A5512@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
