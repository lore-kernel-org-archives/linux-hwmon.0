Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798289798;
	b=mGnoJFMiq/KZYS/qwUERU6J0Ecy40xLu7wEvS+DLkX97rFXaaQ2nLIWka8Gn/VonzFTU
	 gweTzc9AfkwZHingqul7Hcbky4/Fy1UDpeEo/Fb9rKRePBCGMmYhHFPSDw9KlqaT0oEkX
	 zoH3pF4sUAH9Hp1JQE2Ly/PYKJdmE3H6e57M+i5so6ZoH77u+XIPTEatjEWisCCQXyg9S
	 OX2+G5Z/sh0FJNphvXsv7H5mH9oXuEeZUWcREYkf21pFQRohhSrj3NIY+uDAInZ+YboyS
	 XcqX6A9CzIEbyJFdOD8Cn3ks1yZjlEn+wxEkGWNbw8QrzcJ2Bb+R5gGNlXPBzhr4Tbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798289798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XWS3f4FX4a8p3fAwNDnsclDr8q4ceGo370zwvEiMpIQ=;
	b=1Lu8rV90Wy11/lMRqds5zG2kmB9XF1eDciaEoHZRx+FnsmV0nSGd+B/4Udgorac3Kd2V
	 A/UNrEBG6PtpJ9ypCuD2qyP+W0z+W8V5nF/LUxQvb7XKBlHHegXVaqSh1oJ2l7GdVBTCa
	 AY9YDm73Om/40cfQLSGPcexaF+hn7tzw038RRh8gyMak6CGKl7LnZvGA+/mafK2rzncc4
	 SzYKewUtMuASwj+PIWosAbmSerdX0OZwsYTfu+Hyjf7DDZ8s4E/6QfGwpFuCUDKeX2Tn2
	 8/SqdsQ/giDLrrse2mHfRFAqcF028Sn/DX+k6E/sw7vfsU/Xs33v9mfHj22NPfP5eGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJWnj5dE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334FB606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 26 Dec 2026 12:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GJWnj5dE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DF61F000D9;
	Sat, 26 Dec 2026 12:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798289797;
	bh=XWS3f4FX4a8p3fAwNDnsclDr8q4ceGo370zwvEiMpIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GJWnj5dEeS806OgD7LBixrWaHrP5tJwRyyo29vVw/yKsAVwdXOl1aFt+/zKG1yFWR
	 ID6csxe8dC45VUpv0aR6s7/WVAPFTU4+c6WoIo+rVMh7OpG7rdE+iBkpPEoKbrry8f
	 HEuBpo6RgsLlnaNfTX90f256JAMvAmQBrJjKVd0ecfe2XeKKn/m8mXFWK/kS5hUc+c
	 bkyf/naW8GvVn1zfb4qd5Zvvw+6HO1m5XREtf7Bp7A4F7sixnT0QzKWj3Yb9UXZuxB
	 RroklQI9k23eQYYZUut37l7+p431EPdZsxIl1GhStNXo+KS7yOiRk1dmFpY4QPhwa1
	 5dfCwzQM4rarg==
Message-ID: <sashiko-outbox-288946@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: Add Corsair iCUE LINK System Hub driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofia Schneider" <sofia@schn.dev>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261226-corsair-icue-link-v1-1-c79d274f3424@schn.dev>
References: <20261226-corsair-icue-link-v1-1-c79d274f3424@schn.dev>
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
Date: Sat, 26 Dec 2026 12:56:37 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] hwmon: corsair-icue-link: keepalive_work stays stopped after
  failed resume
- [Medium] hwmon: corsair-icue-link: partial reset_speed() failure
  desyncs PWM state
- [Medium] hwmon: corsair-icue-link: unratelimited runtime hid_err() on
  read errors
- [Medium] hwmon: corsair-icue-link: pm_lock order stall in
  icue_link_remove()
- [Low] hwmon: corsair-icue-link: use hwmon_lock() instead of private
  drvdata->mutex
- [Low] hwmon: corsair-icue-link: 512-byte stack buffers in speed/temp
  parsers
--

commit 5044249f02020af7c4f339f6fdce10d4daf71046
Author: Sofia Schneider <sofia@schn.dev>

hwmon: Add Corsair iCUE LINK System Hub driver

This commit adds a USB HID hwmon driver for the Corsair iCUE LINK System
Hub, exposing dynamically probed temperature, fan speed, and PWM control
channels with periodic software-mode keepalive and system suspend/resume
support.

> diff --git a/drivers/hwmon/corsair-icue-link.c b/drivers/hwmon/corsair-ic=
ue-link.c
> new file mode 100644
> index 0000000000000..e934edde43e41
> --- /dev/null
> +++ b/drivers/hwmon/corsair-icue-link.c
> @@ -0,0 +1,1232 @@

[ ... ]

> +struct icue_link_device {
> +	struct hid_device *hdev;
> +	struct device *hwmon_dev;
> +
> +	struct completion wait_input;
> +	/* Protects wait_input, in_buffer, and expected_cmd */
> +	spinlock_t wait_input_lock;
> +
> +	/* Serializes USB HID command transactions and subdevice state */
> +	struct mutex mutex;

[Severity: Low]
Can this driver use hwmon_lock() and hwmon_unlock() instead of a private
drvdata->mutex?

The hwmon core already holds hwdev->lock around read(), read_string(),
write(), and thermal zone reads, so drvdata->mutex nests inside
hwdev->lock on every sysfs access and is also taken unnecessarily during
single-threaded probe in icue_link_parse_subdevices().  Ordering
disable_delayed_work_sync(&drvdata->keepalive_work) before
hwmon_device_unregister() in icue_link_remove() would let the keepalive
worker and PM callbacks serialize directly with hwmon_lock().

[ ... ]

> +static int icue_link_parse_speed(struct icue_link_device *drvdata)
> +{
> +	u8 buf[IN_BUFFER_SIZE] =3D { 0 };

[Severity: Low]
Could these 512-byte stack buffers in icue_link_parse_speed() and
icue_link_parse_temperature() trigger -Wframe-larger-than warnings?

Both static helpers are called from icue_link_parse_subdevices() and
icue_link_get_data().  When inlined (particularly with
CONFIG_KASAN_STACK), the combined stack frame exceeds 1024 bytes and can
hit the 1280-byte default limit on 32-bit builds.  Since callers are
already serialized, a reusable heap buffer in struct icue_link_device
would avoid the stack allocation.

> +	u8 count;
> +	int ret;
> +
> +	ret =3D icue_link_read_endpoint(drvdata, buf, IN_BUFFER_SIZE, ENDPOINT_=
ID_GET_SPEED, false);
> +	if (ret) {
> +		hid_err(drvdata->hdev, "Failed to read subdevice speed.\n");
> +		return ret;
> +	}

[Severity: Medium]
Should icue_link_parse_speed() and icue_link_parse_temperature() drop
these hid_err() calls?

Because last_read_speed and last_read_temperature are not updated on
error, the 1-second cache does not throttle retries across the 24 fan
and 24 temperature channels (which are world-readable and polled via
thermal zones).  Concurrent hidraw traffic or a USB transport error will
flood the kernel log, and Documentation/hwmon/submitting-patches.rst
asks drivers not to log errors on runtime failures and instead return
the error code to userspace.

[ ... ]

> +static int icue_link_reset_speed(struct icue_link_device *drvdata, u8 sk=
ip_channel)
> +{
> +	int ret;
> +
> +	/*
> +	 * The hub protocol has no per-channel "return to auto" command. Enteri=
ng
> +	 * hardware mode resets all channels to their onboard curves; re-enteri=
ng
> +	 * software mode (via write_endpoint) and re-applying only the remaining
> +	 * manual channels leaves untouched channels on their hardware curves.
> +	 */
> +	ret =3D icue_link_enter_hw_mode(drvdata);
> +	if (ret)
> +		return ret;
> +
> +	return icue_link_apply_manual_speeds(drvdata, skip_channel);
> +}

[Severity: Medium]
What happens to the other manual channels if icue_link_enter_hw_mode()
succeeds here but icue_link_apply_manual_speeds() fails?

The hub has already reset every channel to its hardware curve, while
icue_link_write() leaves pwm_enable unchanged at 0 or 1.  Because
icue_link_keepalive_work() only sends CMD_ENTER_SW_MODE without
re-sending speeds, all manual channels stay stuck on hardware curves
indefinitely while sysfs still reports manual or full-speed mode.

Also, icue_link_write() does not short-circuit when val equals
subdev->pwm_enable, so writing 2 to an already-automatic channel
needlessly bounces all active manual channels through hardware mode.

[ ... ]

> +static int icue_link_resume(struct hid_device *hdev)
> +{
> +	struct icue_link_device *drvdata;
> +	int ret =3D 0;
> +
> +	mutex_lock(&icue_link_pm_lock);
> +
> +	drvdata =3D hid_get_drvdata(hdev);
> +	if (!drvdata || !drvdata->hwmon_dev)
> +		goto unlock_pm;
> +
> +	mutex_lock(&drvdata->mutex);
> +	drvdata->suspended =3D false;
> +	drvdata->last_read_speed =3D get_jiffies_64() - HZ - 1;
> +	drvdata->last_read_temperature =3D get_jiffies_64() - HZ - 1;
> +	ret =3D icue_link_apply_manual_speeds(drvdata, -1);
> +	if (!ret && icue_link_has_manual_pwm(drvdata))
> +		schedule_delayed_work(&drvdata->keepalive_work,
> +				      msecs_to_jiffies(KEEPALIVE_INTERVAL_MS));
> +	mutex_unlock(&drvdata->mutex);

[Severity: Medium]
Does a transient error from icue_link_apply_manual_speeds() leave
keepalive_work permanently stopped after resume?

usbhid's hid_resume() ignores the return value from hid_resume_common()
and returns 0, so the device remains bound with drvdata->suspended
cleared and manual pwm_enable state intact.  Later writes to
hwmon_pwm_input in icue_link_write() call icue_link_set_data() without
scheduling keepalive_work, so manual speeds silently drop back to
hardware curves after ~40 seconds until pwm*_enable is rewritten.

Scheduling keepalive_work whenever icue_link_has_manual_pwm(drvdata) is
true in icue_link_resume(), and also on successful hwmon_pwm_input
writes, would prevent it from staying disabled.

[ ... ]

> +static void icue_link_remove(struct hid_device *hdev)
> +{
> +	struct icue_link_device *drvdata;
> +	struct device *hwmon_dev =3D NULL;
> +
> +	/*
> +	 * Clear hwmon_dev first to fence off PM callbacks while keeping
> +	 * hdev's drvdata intact so raw_event() still receives the reply
> +	 * to icue_link_enter_hw_mode() below.
> +	 */
> +	mutex_lock(&icue_link_pm_lock);
> +	drvdata =3D hid_get_drvdata(hdev);
> +	if (drvdata) {
> +		hwmon_dev =3D drvdata->hwmon_dev;
> +		drvdata->hwmon_dev =3D NULL;
> +	}
> +	mutex_unlock(&icue_link_pm_lock);
> +
> +	/*
> +	 * Re-enable HID input before teardown so any in-flight sysfs read or
> +	 * keepalive command finishes cleanly instead of stalling until timeout.
> +	 */
> +	if (drvdata)
> +		hid_device_io_start(hdev);

[Severity: Medium]
Can acquiring icue_link_pm_lock before hid_device_io_start() stall
concurrent PM callbacks until their HID commands time out?

hid_device_remove() holds hdev->driver_input_lock on entry to
icue_link_remove(), which causes __hid_input_report() to drop incoming
reports with -EBUSY.  If a PM callback already holds icue_link_pm_lock
while waiting for a reply in icue_link_raw_event():

CPU0                                CPU1
icue_link_resume()                  hid_device_remove()
  mutex_lock(&icue_link_pm_lock)      down(&hdev->driver_input_lock)
  icue_link_apply_manual_speeds()     icue_link_remove()
    wait_for_completion_timeout()       mutex_lock(&icue_link_pm_lock)
                                          <-- blocks; raw_event() starved

Every pending command in the PM callback (and any in-flight sysfs or
keepalive command it waits on) will hit its 1000 ms timeout before
icue_link_pm_lock is released.  Calling hid_device_io_start(hdev)
before acquiring icue_link_pm_lock avoids the lock-order inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-corsair-ic=
ue-link-v1-1-c79d274f3424@schn.dev?part=3D1
