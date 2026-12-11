Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028325;
	b=IGsMh/n/f7/uzdJNzhiu+Y0mR0q3tWx4QHjWAYBMPrJkWUGMB+It1ObU0HodRGuSjKc1
	 9rBnkGiRgmpG+PRA7OIG75CIgXnxDICs38dNXApg5jliLdm15UNzFFeW3ZqwgVA5kSc7A
	 XhQeJXfw2u7+k+GVIfcGmAMcQdN3jfUIsH4XdWoWH9kdhNFqdAVDgnSjTX/43fjjd2ALc
	 xss20goY6PuDUFAIiuraoDKJ0kyGTRi+gRY2SrY/oHXpVPYCTD3o8oOOyHvebadtnGOw1
	 ChZd51B6kJ9JHNlPqIMT/zZY+Gor3xjIdSLGc8UOADYfCb4xTBk9Wkb0JHYLLctIgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iZsr2Z4Z9VUmfU4FXdv++rFJeVnmap8pwXAoFCbaiWg=;
	b=uDNkCNcNOJYu1Hv4K2+ViJHOMJGPgCppVe2NGrBBhCLqMStNlzTniExd1mrG6vKxPRvo
	 EEFkyfBPsei9PFahqJqAFUSfhoNp6XG2951EI7FM6GTMb1PZHfEms1Ps8U/Pi+GPF3Dv/
	 psG/zOL2gcDScghL5QemDWPb6CI4SZPD7wAdl6ZdwUr3iL4OL8bVZSr+6Hi/gmtC02VBT
	 hYv5UzUzJoBYFv7QFlAGnl+LLRTwXcIYKvLRFrRy9ajaMToA3gvsdk68ThJ/rDcqoNbTK
	 SpSS+X+zxFHMGHNXJyFeQsyrzHpvSn0n2lzzJG/CcDpur9rwo1I3NMCH0da9OPNB/eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LKQKrj/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFAFF606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 22:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKQKrj/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F821F01562;
	Fri, 11 Dec 2026 22:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028325;
	bh=iZsr2Z4Z9VUmfU4FXdv++rFJeVnmap8pwXAoFCbaiWg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKQKrj/tLPyCXeGrtZ602ZwCypNlg7jHbJdED8jiTPAvKTxgLLk2h6mJqDuLDBa9I
	 aX3x0PPmfMzgT1ebC5ggnkwaGDZsyuJlJZZH3ciAZ8fkpVgcoXivkbfkCKDmaeVB+C
	 iyakAEoD0u3yrQHTVv9/AGbd0fBk3l2rcAZd9l1Zuw+sveLv0bW/eZ9MxWIVRGHCTE
	 GbP9W7j0PVvWYnMD88Phb7L7tjhUc9KpXYK50RwYHeeP59V+EtpGrl/PEIYubvy9n2
	 OlyZqvOPPbul6FD1tbaD4xTpZfly2NLSxIKkfhh/6dc1+2EF4bDlvYiboG2M1D5J6w
	 MSkOpE5XYDyug==
Message-ID: <sashiko-outbox-264680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com>
References: <MW2PR12MB25233A60C1A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com>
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
Date: Fri, 11 Dec 2026 22:32:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: missing hwmon_lock() serialization in
  razer_pwm_resume()
--

commit 764848e2ced8c6e2c842d2f9cdfbfc893ae1c797
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a HID-based hwmon driver for the Razer PWM PC Fan
Controller, exposing fan RPM readings and PWM duty cycle controls over
sysfs along with firmware version and serial number attributes in debugfs.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..df74b18b1ca40
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c

[ ... ]

> +static int razer_pwm_resume(struct hid_device *hdev)
> +{
> +	struct razer_pwm_dev *d =3D hid_get_drvdata(hdev);
> +
> +	for (int channel =3D 0; channel < RAZER_PWM_CHANNEL_COUNT; channel++) {
> +		if (d->fan_type[channel] =3D=3D RAZER_PWM_FAN_TYPE_4WIRE)
> +			(void)razer_pwm_set_pwm(d, channel, d->cached_pwm[channel]);
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Can razer_pwm_resume() race with hwmon sysfs callbacks on d->report and
d->current_sequence_number?

hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks under
hwdev->lock, but razer_pwm_resume() calls razer_pwm_set_pwm() without
acquiring hwmon_lock(d->hwmon_dev).  When CONFIG_SUSPEND_FREEZER is
disabled, userspace tasks remain unfrozen during dpm_resume_end(), so a
fan[1-8]_input read can run concurrently with resume:

CPU0 (resume)                     CPU1 (sysfs read)
razer_pwm_resume()
  razer_pwm_set_pwm()
    razer_pwm_send_report()
      hid_hw_raw_request(...)
                                  hwmon_attr_show()
                                    mutex_lock(&hwdev->lock)
                                    razer_pwm_hwmon_read()
                                      d->report =3D ...  <-- DMA buffer race
                                      razer_pwm_send_report()

Because hid_hw_raw_request() passes &d->report directly to usb_control_msg()
without copying, concurrent writes mutate a buffer actively DMA-mapped by
the USB host controller, causing DMA data corruption or interleaved control
transfers with sequence-number mismatches and spurious -ETIMEDOUT errors.

Factoring out an unlocked helper for razer_pwm_probe() (which runs before
d->hwmon_dev is registered) and taking guard(hwmon_lock)(d->hwmon_dev) in
razer_pwm_resume() would serialize these accesses.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/MW2PR12MB25233A60C1=
A04F42E3663EF7A5532@MW2PR12MB2523.namprd12.prod.outlook.com?part=3D1
