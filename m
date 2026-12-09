Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829269;
	b=nZgwwZOhGoOCLbj7TV5Giu+Yl+jv2OLwQEYtAnaUKmP3FTFLlBv05NxA3rPsoufpwqha
	 7YSyogY1f0FH+yOqZ6IZBygmfkLvJbRBhDeW9c/2beTUCW9BDHaoZNLbsGHwKvsVBmgH3
	 ypE1Cl6MzH4UY8k+4M22vK5lFhZeZ9NXZ24gpMWWYvCXKZxFQj5ykVXgbv8KRSl9tEg5w
	 OTCitbYhCyndsBbUrPBIAqJ+XDpbQhYs1aSY3lIh4lyjLJKLQh9wHCWNodfXIpy+eHEhD
	 YwXVcETn4Y1L8HCwj3kYKUgqDGkjZ5qTlwnYCygAYIewp5eK4BBMuYun+0dwTHW3+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829269;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Tbr62+ReKnG+Zn+EkceM/3nM2EbgtilEdgcG7bBh0UU=;
	b=Q1nASA+AQQhX4jGinuhWZOnhyU6nD1YgXwbPxcCYD7v/IJVlv3nDR8+aHEeI1oL6P8bo
	 I9eoz/92e2aj072qhcaJdc33oXtwalryyPPJeYnbnXAN43Acl5IddIMfMcvErCOzQ9DO8
	 wzw9CzQ9ua9BUzBam0uNS8BmLBM6u2uhfCMrQvFe4pORHDIzy+4FoPMMOlhwpxRujPFrb
	 tXPuXDN6VaV1UOvNduiepw4VhaDsxdxICl6ts0WbCVMi9pAGol8FVunlWAUou6CALBH3u
	 gAsh5rRsJmwj/q7ffF55yL9UyQvTVtus4QeCsVeUpdG/pjTc02pNcUY/D12opgcMlSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdXsQYiF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C0CE606A32F
	for <linux-hwmon@vger.kernel.org>; Wed,  9 Dec 2026 15:14:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdXsQYiF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB7B1F0092B;
	Wed,  9 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829268;
	bh=Tbr62+ReKnG+Zn+EkceM/3nM2EbgtilEdgcG7bBh0UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VdXsQYiFV1Elt/CKJiEg8WVtzh8EDMsKcV+RLyWWArpGh0iCQ6xREfyuBsxNu4j7H
	 c4vq9ts1hUU3xc7l/ykvhMgacxZw3trUajNBmGH69Xsm7xOEA3Ix0JvpL5ERHFmrCR
	 BRid0nEakNA8Ay+ACFreb+7KW3XZKaY3oYE5vrdCH7FnIOcWP2TZOlV0A208Q6rGxX
	 L4Y8muzDc13XHm2nWVtXN+zzxo+q9/QkzvpkpyBukiShZzaYdAs6+LFn7ruwEg9sa0
	 XRIdS6D0E5B8eSZE92kMITU/y7z6oRiADgdzR+Fa5X8eMTM8nghraAmwh++zBB/c/w
	 MqIyDCS1raQIA==
Message-ID: <sashiko-outbox-259015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528AFCFA9CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AFCFA9CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Wed, 09 Dec 2026 15:14:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: razer_pwm_remove() drops PM_HINT_FULLON before
  hid_hw_stop()
--

commit d340303289c75876f8816f412b930fd28f743b54
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
Controller, exposing fan RPM readings and PWM duty cycle controls along with
debugfs attributes for firmware version and serial number.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..eb070ece24346
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c
> @@ -0,0 +1,555 @@

[ ... ]

> +static void razer_pwm_remove(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	hwmon_device_unregister(d->hwmon_dev);
> +	debugfs_remove_recursive(d->debugfs);
> +	hid_hw_power(hdev, PM_HINT_NORMAL);
> +	hid_hw_stop(hdev);
> +}

[Severity: Medium]
Can dropping PM_HINT_FULLON before hid_hw_stop() cause a use-after-free on
usbhid's URBs?

During HID driver unbind or module unload with USB runtime autosuspend
enabled, __device_release_driver() does not hold a runtime PM reference on
the parent USB interface.  Calling hid_hw_power(hdev, PM_HINT_NORMAL) drops
the interface usage count to zero and queues usb_runtime_suspend() on pm_wq.

CPU0                              kworker (pm_wq)
razer_pwm_remove()
  hid_hw_power(..., PM_HINT_NORMAL)
    usb_autopm_put_interface()
                                  usb_runtime_suspend()
                                    ...
                                    hid_suspend()
  hid_hw_stop()
    usbhid_stop()
      usb_free_urb(usbhid->urbin)
                                      hid_cease_io()
                                        usb_kill_urb(usbhid->urbin)
                                          <-- use-after-free
      usbhid->urbin =3D NULL

hid_suspend() calls hid_cease_io() without taking usbhid->mutex or checking
HID_STARTED, so usb_kill_urb() can access a struct urb that usbhid_stop() h=
as
already freed before clearing the pointer, risking memory corruption or a
crash.

Calling hid_hw_stop(hdev) before hid_hw_power(hdev, PM_HINT_NORMAL) keeps t=
he
USB interface active until usbhid_stop() has freed and cleared the URB
pointers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528AFCFA9=
CF8CFDF73DECE2A5552@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
