Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090660;
	b=vydDCrh7WvkZAIHV4YkV3Z8KdSpub37o3ofzyX91bBS+KlH6m9wLWdFiGO+fTSLlX6ZA
	 qXVH3sobYLXodB/q0Ap6oSt2bM9VeTc3FPfA+elVfEfskPKTfHXjPhjG2fkz3CTDDHrXw
	 aYBMNmQ/FYZhIGNA8Ml/cM9dppCq9q+vm1CRfksc/ZoNDsqRtA5Y8jvBh26Vlb24CxGNZ
	 zNFz+L3lt7MsGghAktAjPtfW6wYPzSaW9m5Glq2hDpnzTZyYvRNmKhznhaZNL/7AtFbJ5
	 ym1xSMHheIAURHPsMrU3s9fO80M+Zs+SH9tRuTlA+W7wiXg8k9uk+TpLDgtZEskwG9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZlDLydwle9s2NBQQOrpZjRSUdr2I4K0FUja1hwuawbs=;
	b=GGdEMLvPVCnTXPsHxbzKXXXTuwpQsc3GiOeLV1xb08sNYkIqVAgmnbfTWwHXuis8Rxyv
	 tC6xJP7dzzZk7XE5rq/mgPWnjXIGAFf+0cLjbea+NeQq8ui16ilHV9yVvnJVwGO0GJ69h
	 MHhVPQEwI/BR1eA3ACQa1aq9utUUQAN+9SNbYp4Ew9HUHHibVbwRgQcAQ/n79axpj6N77
	 yLkUGh1O+0V024l7dYA/2CyGCGEdAoKqViv7MxhztUoMFj/9vqkXJ4JlIyDGohVevSf61
	 n7ZcoAdZB3KX2ds3T0Z6w7Y1m/Bzs1OfhKiFJhfU/QsD84Psh1mgc1pjqK2VkhCvEGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ielGZ0da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E82A606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ielGZ0da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFCA81F01564;
	Sat, 12 Dec 2026 15:50:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090659;
	bh=ZlDLydwle9s2NBQQOrpZjRSUdr2I4K0FUja1hwuawbs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ielGZ0daZwVDSQfi8o9yOQRsGSn0WVF8axc4Za+/I61+Q1CGFcdeTV7lKUOS/i1Ll
	 csHel/y/FA/CRPOq9BT3REjb8TcVeMXAPrI838TQl7k0Dmx7IaOg1zjoPjeURdWtN6
	 jV1k2803eG+Zcwk6I9tE1+Y1hPAufhXogktKGV/j4B84FPtlI926OkX5JfEZIhKmfR
	 ZWZJHQ3/YpbQ47haC+xfZeNGlO02Yx5fcdr5lJ86oXcfiJMdj+h/gDcvpkPCg9VsJe
	 9DVTr9uYKB/rWqZnB/rHHZwM7WS+Win5G6RT15UKt07w9kgdw+GgimH/EvE6QyJjhQ
	 LZyqfOgEbSuaA==
Message-ID: <sashiko-outbox-265757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/4] platform/x86: huawei-wmi: add keyboard backlight
 LED and timeout
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212152542.309865-3-denis@mfthesun.ru>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
 <20261212152542.309865-1-denis@mfthesun.ru>
 <20261212152542.309865-3-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 15:50:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] platform/x86: huawei-wmi: huawei_wmi_suspend() flush order
  drops updates
- [Medium] platform/x86: huawei-wmi: huawei_wmi_resume() flush clobbers
  saved mode
- [Low] platform/x86: huawei-wmi: direct access to private
  set_brightness_work
--

commit 3ffc1aa1a1e760fb6194896d86b4a96f4a97c1f7
Author: Denis Yakovlev <mfthesun@vivaldi.net>

platform/x86: huawei-wmi: add keyboard backlight LED and timeout

This commit adds keyboard backlight LED class device support and a
stop_timeout sysfs attribute for HONOR MagicBook laptops using HWMI
methods, along with PM callbacks to preserve raw EC backlight modes across
suspend and resume.

> diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/hua=
wei-wmi.c
> index 6671bdca1d0d3..19c3bcbf3bb85 100644
> --- a/drivers/platform/x86/huawei-wmi.c
> +++ b/drivers/platform/x86/huawei-wmi.c

[ ... ]

> @@ -944,9 +1225,52 @@ static void huawei_wmi_remove(struct platform_devic=
e *pdev)
>  	}
>  }
> =20
> +static int huawei_wmi_suspend(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +	int err;
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	mutex_lock(&huawei->kbd_lock);
> +	err =3D huawei_wmi_kbd_mode_get(&huawei->kbd_saved_mode);
> +	if (!err) {
> +		huawei->kbd_suspended =3D true;
> +		err =3D huawei_wmi_kbd_mode_set(HWMI_KBD_MODE_OFF);
> +		if (err)
> +			huawei->kbd_suspended =3D false;
> +	}
> +	mutex_unlock(&huawei->kbd_lock);
> +
> +	flush_work(&huawei->kbd_cdev.set_brightness_work);
> +	return err;
> +}

[Severity: Medium]
Can flushing set_brightness_work after saving kbd_saved_mode and setting
kbd_suspended drop pending brightness updates?

Because kbd_cdev uses brightness_set_blocking, writes to the brightness
sysfs attribute queue set_brightness_work onto leds_wq asynchronously via
led_set_brightness_nosleep() -> led_set_brightness_nopm().  If a write is
queued right before suspend, huawei_wmi_suspend() snapshots the stale EC
mode before the work item runs:

CPU0                              kworker (leds_wq)
brightness_store()
  led_set_brightness_nosleep()
    queue_work(leds_wq, ...)
huawei_wmi_suspend()
  mutex_lock(&kbd_lock)
  huawei_wmi_kbd_mode_get()
  kbd_suspended =3D true
  huawei_wmi_kbd_mode_set(OFF)
  mutex_unlock(&kbd_lock)
  flush_work(...)
                                  set_brightness_delayed()
                                    huawei_wmi_kbd_led_set()
                                      mutex_lock(&kbd_lock)
                                      if (kbd_suspended)
                                        err =3D 0;  <-- update dropped
                                      mutex_unlock(&kbd_lock)

When flush_work() runs huawei_wmi_kbd_led_set(), kbd_suspended is already
true so the update is silently discarded and resume restores the stale EC
mode.

In addition, huawei_wmi_suspend() never sets LED_SUSPENDED in
kbd_cdev.flags or stops blink_timer, so active LED triggers or software
blink timers can keep queueing set_brightness_work onto the non-freezable
leds_wq after flush_work() returns.

> +static int huawei_wmi_resume(struct device *dev)
> +{
> +	struct huawei_wmi *huawei =3D dev_get_drvdata(dev);
> +	int err;
> +
> +	if (!huawei->kbd_available)
> +		return 0;
> +
> +	mutex_lock(&huawei->kbd_lock);
> +	err =3D huawei_wmi_kbd_mode_set(huawei->kbd_saved_mode);
> +	huawei->kbd_suspended =3D false;
> +	mutex_unlock(&huawei->kbd_lock);
> +
> +	flush_work(&huawei->kbd_cdev.set_brightness_work);
> +	return err;
> +}

[Severity: Medium]
Can flush_work() after clearing kbd_suspended clobber the restored
kbd_saved_mode?

Because LED_SUSPENDED is never set on kbd_cdev.flags and leds_wq is not
freezable, an active LED trigger or software blink timer can queue
set_brightness_work while suspended.  If that work item is still pending
when huawei_wmi_resume() runs, it executes after kbd_suspended is cleared:

CPU0                              kworker (leds_wq)
huawei_wmi_resume()
  mutex_lock(&kbd_lock)
  huawei_wmi_kbd_mode_set(saved)
  kbd_suspended =3D false
  mutex_unlock(&kbd_lock)
  flush_work(...)
                                  set_brightness_delayed()
                                    huawei_wmi_kbd_led_set()
                                      mutex_lock(&kbd_lock)
                                      huawei_wmi_kbd_mode_set(...)
                                        <-- clobbers kbd_saved_mode
                                      mutex_unlock(&kbd_lock)

This overwrites the restored backlight mode, including raw EC modes such as
HWMI_KBD_MODE_AUTO that the PM callbacks are meant to preserve.

[Severity: Low]
Should huawei_wmi_suspend() and huawei_wmi_resume() access
kbd_cdev.set_brightness_work directly?

set_brightness_work is an internal field of struct led_classdev managed
exclusively inside drivers/leds/, and no other driver outside drivers/leds/
touches it.  Reaching into it directly couples huawei-wmi to LED-core
internals without coordinating companion state such as LED_SUSPENDED and
blink_timer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212152542.3098=
65-1-denis@mfthesun.ru?part=3D2
