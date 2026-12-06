Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574012;
	b=Is0iB22huTv0WRJI76Lv5qhK+58JqKcksCoyC++81VTgS6SATxXkDjmdFhNWEu12upCJ
	 5RSqJsJvmhKWw8M+fPktrVYpG1UG+65OkcLzcb5bbfC54OR3ALcw3VosbX9LVpDXFNodM
	 wfWyp51tcbOjuWPWrBWdbjBsyHPs6G94upc6ctlepIDc/ZAI9b9wdxdVAOT27pLIL6crx
	 Wnojrp1LEKOx9nJuddlfLZS8pn8WZ9CK6wjXi7LuZrKLxDyq9QcCt5i0+7XKj/zkFTRqd
	 xEYl8S7AEhPFHK9NQc2qLbrXO3428ueCFigXZFfoQ6hTLKv1hsLGk3sgq8QtoUngkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eBVelJn2mKGm9YB9w//QUbkEQ5sLCx5F3OCz4ZCYWWs=;
	b=rKjxNHV+mokLR4PYJuJM50YOn6W3XrVmxRsd+2eyJQ8PEsqetg9Kk/j5PKx8DfHYdQrc
	 TKyR1xsy3npoMOaX95p+MD/w9KB5/nb6SXcnXyxnAoKJNFnxGiiAc3p9GAHPWCPpe6Mfs
	 xz+S9ZaZVESTnOvpvkvrzUUiUOWdqGQlxth9fpBEKJy3zoMlbPPAaFht0AKhXGcdPqViO
	 lWXyEKwbZ72c79z9b/3aGHFfv7aOGqCbbSME6yyS6z09CArCahX3oc4lSVIid4z6bXjbb
	 zRAFZd7nvzAZHDRlqEZbJAE7Gyw+tySbFJI2verN/NMdFB/gMCP0XihUWvyfho3glzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw9hxvB1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA16606A31F
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 16:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw9hxvB1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60DAE1F0092B;
	Sun,  6 Dec 2026 16:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574011;
	bh=eBVelJn2mKGm9YB9w//QUbkEQ5sLCx5F3OCz4ZCYWWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cw9hxvB14l8ImUJkwjgyCez5yCW1bwP/O6sj8lOmUMzVlpLYZbM3juUg9CsESFmIt
	 SJf9SDdCW2r1FxAWvugLHiB7GOliD8U/yr16lnP19bq1+h/1RPc4Fd3G1W2P4G658g
	 6DrF/rATlZH5npk72SSNR9EayBdJ6hH5zPFTLew+6zldOPFRCZusHA7MEeF493eSNy
	 9LMM9nZxALMOkPKnl7kDpgd6kE5+eW7Mmz/G/yB7I9zCMuT6VhpDX37qDeHxMvn1+7
	 MzaVGgNBtk+x8qHZY5zjWMh6EwOTqnU7wPkGCCP9TCtfzIyL66zFB2AShbgTpFk02e
	 w5VjISHaT1Umg==
Message-ID: <sashiko-outbox-252525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: Add Razer PWM PC Fan Controller driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB25289CFE2379FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB25289CFE2379FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 16:20:10 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] hwmon: razer_pwm_resume() races with sysfs I/O without
  hwmon_lock()
- [High] hwmon: missing USB runtime PM handling breaks Razer fan
  controller
- [Medium] hwmon: missing lock in razer_pwm_resume() races with hwmon
  sysfs callbacks
- [Low] hwmon: unnecessary hid_hw_open() in razer_pwm_probe()
--

commit bc8fa49033c42e2a23c26024dacf00ffbe85b610
Author: Victor Chernyakin <chernyakin.victor.j@outlook.com>

hwmon: Add Razer PWM PC Fan Controller driver

This commit adds a USB HID hwmon driver for the 8-channel Razer PWM PC Fan
Controller, exposing fan speed and PWM duty cycle attributes in sysfs along
with firmware version and serial number entries in debugfs.

> diff --git a/drivers/hwmon/razer_pwm_pc_fan_controller.c b/drivers/hwmon/=
razer_pwm_pc_fan_controller.c
> new file mode 100644
> index 0000000000000..5fd8a13faa834
> --- /dev/null
> +++ b/drivers/hwmon/razer_pwm_pc_fan_controller.c

[ ... ]

> +static int razer_pwm_send_report(struct razer_pwm_dev *d)
> +{
> +	unsigned long timeout;
> +	int ret;
> +
> +	++d->current_sequence_number;
> +	d->current_sequence_number %=3D 32;
> +
> +	d->report.sequence_number =3D d->current_sequence_number;
> +	d->report.checksum =3D razer_pwm_compute_checksum(&d->report);
> +
> +	ret =3D hid_hw_raw_request(d->hdev, 0, (u8 *)&d->report, sizeof(d->repo=
rt),
> +				 HID_FEATURE_REPORT, HID_REQ_SET_REPORT);

[Severity: High]
Can hid_hw_raw_request() fail with -EHOSTUNREACH once USB runtime
autosuspend suspends the device?

usbhid enables autosuspend via .supports_autosuspend =3D 1, razer_pwm_suspe=
nd()
unconditionally returns 0 for PMSG_AUTO_SUSPEND, and usbhid_raw_request()
submits control transfers via usb_control_msg() without waking the interface
or setting HID_CTRL_RUNNING.  Once usb_suspend_both() clears udev->can_subm=
it
and flushes endpoint 0 (which can also happen during the 10 ms fsleep()
loop), every subsequent fan[1-8]_input read and pwm[1-8] write is rejected
with -EHOSTUNREACH, and failed PWM writes leave cached_pwm_might_be_stale[]
set so later pwm[1-8] reads return -ENODATA.

Rejecting PMSG_IS_AUTO(message) with -EBUSY in razer_pwm_suspend() or
holding hid_hw_power(hdev, PM_HINT_FULLON) across probe to remove avoids
both -EHOSTUNREACH failures and lock-ordering deadlocks with hwmon_lock().

[ ... ]

> +static int razer_pwm_set_pwm(struct razer_pwm_dev *d, u8 channel, u8 val)
> +{
> +	int ret;
> +
> +	d->cached_pwm_might_be_stale[channel] =3D true;
> +
> +	d->report =3D (struct razer_pwm_report) {

[Severity: Medium]
Can razer_pwm_set_pwm() mutate d->report and d->cached_pwm[] concurrently
with hwmon sysfs callbacks?

During USB runtime resume, usb_resume_both() sets udev->can_submit =3D 1
before invoking usb_resume_interface() -> hid_resume() -> razer_pwm_resume()
while userspace is unfrozen.  Because razer_pwm_resume() does not hold
hwmon_lock(d->hwmon_dev), razer_pwm_set_pwm() can execute overlapping CPU
writes and USB control DMA transfers on the single shared d->report buffer,
violating DMA-API buffer ownership rules, clobbering newly written
d->cached_pwm[] values, or causing spurious -ENODATA on concurrent pwm[1-8]
reads.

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

[Severity: High]
Does razer_pwm_resume() race with hwmon sysfs I/O on d->report and
d->current_sequence_number?

hwmon_attr_show() and hwmon_attr_store() serialize sysfs callbacks with
hwdev->lock, but razer_pwm_resume() never acquires hwmon_lock(d->hwmon_dev).
When USB runtime autosuspend is enabled, runtime resume or a failed
autosuspend rollback can run razer_pwm_resume() while a monitoring daemon
polls fan[1-8]_input:

CPU0 (sysfs)                    CPU1 (runtime PM)
hwmon_attr_show()
  lock(&hwdev->lock)
  razer_pwm_hwmon_read()
    d->report =3D GET_RPM
    razer_pwm_send_report()
      hid_hw_raw_request(...)
                                hid_resume()
                                  razer_pwm_resume()
                                    razer_pwm_set_pwm()
                                      d->report =3D SET_CHANNEL_MODE
                                      razer_pwm_send_report()
                                        <-- corrupts in-flight DMA buffer

Interleaving SET_REPORT and GET_REPORT transfers across the 10 ms fsleep()
polling loop corrupts the shared DMA buffer and sequence numbers, resulting
in checksum errors, -ETIMEDOUT/-EIO, or parsing another command's reply as
fan RPM.

Factoring the channel restore loop into an unlocked helper for
razer_pwm_probe() (which calls it before d->hwmon_dev is registered) allows
razer_pwm_resume() to serialize with hwmon_lock(d->hwmon_dev) and
hwmon_unlock(d->hwmon_dev).

[ ... ]

> +	ret =3D hid_hw_open(hdev);
> +	if (ret)
> +		goto err_hid_hw_stop;

[Severity: Low]
Is hid_hw_open() needed here when the driver communicates only via
hid_hw_raw_request()?

razer_pwm_driver connects with HID_CONNECT_DRIVER and defines no .raw_event,
.event, or .report callback, while usbhid_raw_request() sends
usb_control_msg() directly on endpoint 0 without requiring HID_OPENED.  If
interface 0 declares any HID input report, usbhid_open() sets
needs_remote_wakeup, starts continuous interrupt IN URB polling whose
reports are silently discarded, and adds a 50 ms msleep() during probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB25289CFE23=
79FCE6727E8DCAA5482@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
