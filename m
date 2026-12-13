Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198961;
	b=3UQpg8FPsnuOwJNdihJvsqsgtXGIwn8s72YYH/5KCg+CipvO+0hQNBrBWSxUrujMNbqZ
	 znMb05Gs/c5Qf+dfIF3lwAJ2tmlMEt2du+38WNUusy9LR0sQde41LGXIqUEhmomyqzDio
	 zdir/Y6cVdxRAK4QGtn0LPiXjGpQJyypCTc1/NfzfQqJRQlcn8Up/97EmE1SB6b/zwhFB
	 Z3kfAdnLALJBYriVFXHIplPxKWx3ThFynQDVMlqqELufCPruFDF4aeYgp4gXouJDpkXpl
	 mfO7EJR8VtZlbJVLjEPwrvN8NC1nn+o6deGQdR9Uobg+ybJmNph9KaLG1vOGgfCesRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198961;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=Xsvj38Wzby2drcP37OHBovhBD+biYQtrIklyvbp9nvo=;
	b=xFBGdXU5gsRAZeDYcIE1iZZHigeDdg0Zuz2kfp/UOh8r9YmJqZu5Z9DI+Aq7tqJN6dGj
	 iTFGkrRnz60yw3UjTVzNLE0t7ZLZfRl7gYw6zq7qDApYOIIwMsin9Vkau4WvRsjNauIR9
	 ryS2lLXXm2UnWiIcYO+VofvZIHLrzZ1Ka2+LZLffgkGgaSmIY5rmWRaj5+xLfn4scKc5Z
	 j2960u40wd3YSYQd4dudYh7NyxyTCIm2tzDtiwy3avKVPD0jhOMdKuBNUp9aJxYuz7sPh
	 GcqteJZOpJozBWouhBtL8b1qKb5KUL/CLdPgMFRPfFiTC4d5Aq444RtgOuF1Qstvj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=oMq5gI4L;
	arc=none smtp.remote-ip=35.89.44.33
Received: from omta34.uswest2.a.cloudfilter.net (omta34.uswest2.a.cloudfilter.net [35.89.44.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34B8606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 21:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E34B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=oMq5gI4L
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id cor1x0X03AR1icrY0xIWVQ; Sun, 13 Dec 2026 21:56:00 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id crXzx805PqJ31crY0xgcTS; Sun, 13 Dec 2026 21:56:00 +0000
X-Authority-Analysis: v=2.4 cv=X5VSKHTe c=1 sm=1 tr=0 ts=6b1f1470
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=UqCG9HQmAAAA:8 a=gZCujUcTPZP28Z5tEDkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=Xsvj38Wzby2drcP37OHBovhBD+biYQtrIklyvbp9nvo=; b=oMq5gI4LE4bU
	tU4Opp0GMom9E4q8hyUT91rDxrxwddmEbwKu4c9ifLw1TMP1Uuwb/QlGD/86Ws556JFK6ndSXV5eB
	/g5+W8Yb94wRjwWm8mn6WDok2XCO60Hq1OUvpKJHngkQBEH0eLo8vqFhon+BlLIsJSGpwon6fU4x3
	1GIVJD5NSKQImzCfLLDUcGjYFXZPnQbKckCQQxuPWUbyZKa/kHCm3tyC16eneAY4a98Vcqh7hH9es
	D05KN4ridjnMQCdXVUtQBglv7DbEnQdL7TEg5WxPgKpv2hvufTZAJgp3ckvZ7U9Cy0xeISvB1LkRX
	htC1qNVMOkOXXZ4xciMYoQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:49212 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xcrXz-00000001xKN-1mYd;
	Mon, 14 Dec 2026 03:25:59 +0530
Date: Sun, 13 Dec 2026 13:55:58 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Victor Chernyakin <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org, sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v8] hwmon: Add Razer PWM PC Fan Controller driver
Message-ID: <efd8e41c-634a-409a-92e9-4a70e2f1f23e@roeck-us.net>
References: <fbc79a9b-3542-40ff-b47d-e00a04fa6cfc@roeck-us.net>
 <SN1PR12MB2528E72DBFFEBF49A74B57BCA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <SN1PR12MB2528E72DBFFEBF49A74B57BCA5512@SN1PR12MB2528.namprd12.prod.outlook.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xcrXz-00000001xKN-1mYd
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:49212
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfGWnCzjM84SsgLJuHfv3il7U7gx2/sQuoqCC2U9InrB5IYxMqxYZiauGxuVFVDKzt/IOdVHKONE9r4WP01ReeCHnCaQwLmBsXoPOdRmEKxPpj0Qf+o+2
 j6YQBTI1PjmEusdoCh7xbqZfawES/5xQRhI0a/5eXxKgUHSRqyDh/m4LxsN9KinbPLAUXMysHiuNjXJHRbAlDyZ9GxNgufh4UxPmx+XiftJUJJ6lvIDWbVK7

Victor,

On Sun, Dec 13, 2026 at 02:49:09PM -0600, Victor Chernyakin wrote:
> > > > Because hwmon_lock() takes no reference on d->hwmon_dev,
> > > > hwmon_device_unregister() frees the hwmon_device while hwdev->lock is still
> > > > held, and devres_release_group() frees d while __razer_pwm_resume() is still
> > > > using it and issuing HID requests after hid_hw_stop().
> > > 
> > > This is a repeat of a problem reported on v5, see my response there [1].
> > > I don't think this is something a driver should be responsible for handling.
> > > 
> > > [1] https://lore.kernel.org/linux-hwmon/SN1PR12MB25288BFD12739FAAAB874D24A5512@SN1PR12MB2528.namprd12.prod.outlook.com/
> > 
> > Possibly, but it is what it is. Gemini suggests that we'll need another
> > lock to protect against the problem. Here is what it said:
> 
> I want to elaborate my argument a bit:
> 
> Even if we can, at great pain, handle this problem on the driver side,
> I don't think we should. If we genuinely care about it, we should fix it
> on the HID side, once and for all, for all the existing drivers and all
> the future ones.
> 
> In hwmon alone, it seems to be a problem with corsair-psu.c,
> arctic_fan_controller.c, nzxt-kraken3.c, and nzxt-smart2.c. I also see
> several drivers under hid/ with it. Even if we handle it in *this* driver,
> what about all of those existing ones? Surely we don't want to go and add
> this complicated "static mutex + hid_drvdata" dance to all of them?
> If everyone is using the interface wrong, it's a problem with the interface,
> not with the users.
> 
> It may feel like we're knowingly merging buggy code, but I think that's the
> wrong way to think about it. The bug is in the HID core, it's already there.
> We're not adding any problems.
> 
> I'm open to changing my mind about any of this, but that's my current stance.
> 

While Gemini agrees with you (see below; this was with the razer fix
applied, so it counts that as fixed), I have no control over the hid
subsystem. At the same time, I don't want to introduce additional problems
into hwmon subsystem drivers if it can be avoided. If handling the problem
locally works, we should address it locally. The problem may or may not be
fixed at some point in the future in the HID subsystem. However, who knows
if the maintainers would even agree that there is a subsystem problem in
the first place.

Some background: I experienced and tried to fix a similar situation in
another subsystem many years ago. The maintainers did not agree how to
solve the problem, so it went unresolved for a long time until someone
else in my company picked it up and spent several years (!) to modify the
necessary patches to the point where the maintainers accepted it.
I really don't want to repeat that situation.

Anyway, in general I do not accept "other drivers have the same problem,
so it should be ok in this driver as well", or "This problem should be fixed
in this other subsystem" as reason to introducing new bugs in my scope of
responsibility if it can be avoided.

I see two options: Either modify the driver to follow the implementation
of unaffected drivers (if that is possible), or implement the fix as
suggested.

Thanks,
Guenter

---
# Treewide Audit: HID PM vs. Probe/Remove/Unload Races

## Executive Summary

A treewide audit of all **148 `struct hid_driver` definitions** in the Linux
kernel (`138` in `drivers/hid/`, `10` in `drivers/hwmon/`, `0` in any other
subsystem) shows that **every HID driver implementing PM callbacks is affected**
by the lack of synchronization between HID PM dispatch (`hid_driver_suspend()`,
`hid_driver_resume()`, `hid_driver_reset_resume()`) and HID driver lifecycle
transitions (`hid_device_probe()`, `hid_device_remove()`,
`hid_unregister_driver()`):

- **`drivers/hid/`:** **17 of 17** HID drivers with PM callbacks are affected
  (0 fixed).
- **`drivers/hwmon/`:** **5** HID drivers have PM callbacks — **4 affected**,
  **1 locally mitigated** (`razer_pwm_pc_fan_controller.c`, commit
  `9b40b1f7e615`, though still exposed to the HID-core `hdev->driver` /
  module-unload / driver-rebind races that cannot be solved inside a driver).
- **Indirectly affected downstream subsystems:**
  - **`drivers/input/rmi4/`** (via `drivers/hid/hid-rmi.c`)
  - **`drivers/iio/` and `drivers/rtc/`** (architectural exposure via
    `drivers/hid/hid-sensor-hub.c`; no current client populates
    `hid_sensor_hub_callbacks.{suspend,resume}`, so the UAF today is inside
    `hid-sensor-hub.c` itself)
- **Remaining 126 `struct hid_driver`s without PM callbacks** (`121` in
  `drivers/hid/`, `5` in `drivers/hwmon/`): not exposed to driver-callback
  UAFs, but **still exposed** to a lockless read / module-unload UAF on
  `hdev->driver` inside `drivers/hid/hid-core.c:2623-2648`.

This is **fundamentally a HID core bug**, not an individual driver bug:
individual drivers *cannot* completely fix it (module `.text`/`.data` unload
races, `hdev->driver` data races, driver-rebind `drvdata` type confusion, and
stateless `hid_close_report()` races in `hid-generic` are all outside a
driver's control). Individual drivers are only responsible for serializing
their PM callbacks against their *own* internal concurrency (sysfs/hwmon,
debugfs, timers, workqueues, `raw_event`).

---

## Root Cause in HID Core

In `drivers/hid/hid-core.c:2623-2648`:

```c
int hid_driver_suspend(struct hid_device *hdev, pm_message_t state)
{
	if (hdev->driver && hdev->driver->suspend)
		return hdev->driver->suspend(hdev, state);

	return 0;
}

int hid_driver_reset_resume(struct hid_device *hdev)
{
	if (hdev->driver && hdev->driver->reset_resume)
		return hdev->driver->reset_resume(hdev);

	return 0;
}

int hid_driver_resume(struct hid_device *hdev)
{
	if (hdev->driver && hdev->driver->resume)
		return hdev->driver->resume(hdev);

	return 0;
}
```

These helpers are invoked directly by three HID transport drivers:

- `drivers/hid/usbhid/hid-core.c` (L1601, L1625, L1637, L1679) — system sleep
  and **USB runtime PM** (`usb_runtime_suspend()` / `usb_runtime_resume()`),
  holding `device_lock(&udev->dev)`.
- `drivers/hid/i2c-hid/i2c-hid-core.c` (L986, L1041) — system sleep, holding
  `device_lock(&client->dev)`.
- `drivers/hid/surface-hid/surface_hid_core.c` (L243, L250, L257, L264, L271)
  — system sleep, holding `device_lock(&sdev->dev)`.

None of these paths acquire `device_lock(&hdev->dev)`,
`hdev->driver_input_lock`, or any other lock on `hdev`. Conversely:

- `hid_bus_type` (`drivers/hid/hid-core.c:3010`) defines **no `.pm` ops**, so
  the driver PM core (`dpm_suspend()` / `dpm_resume()`) never locks
  `&hdev->dev` around HID driver PM callbacks.
- `hdev->dev.type` is `NULL`, so `__device_driver_lock()`
  (`drivers/base/dd.c:1042`) and sysfs `bind`/`unbind`
  (`drivers/base/bus.c:637`) do **not** lock `hdev->dev.parent` (unlike USB
  interfaces, which set `usb_if_device_type.need_parent_lock = true`).
- `hid_device_probe()` (`drivers/hid/hid-core.c:2867`) and
  `hid_device_remove()` (`drivers/hid/hid-core.c:2888`) hold only
  `device_lock(&hdev->dev)` and `hdev->driver_input_lock`.
- `__hid_device_probe()` assigns `hdev->driver = hdrv` (L2838) **before**
  calling `hdrv->probe(hdev, id)` (L2841).
- `hid_device_remove()` runs `hdrv->remove(hdev)` (L2899), then
  `devres_release_group()` (L2904, freeing `devm_*` allocations), then
  `hid_close_report()` (L2906, freeing parsed `hid_report`/`hid_field`
  structures), and only **then** sets `hdev->driver = NULL` (L2907).

### Concurrent Triggers

Because transport PM locks the *parent* while HID probe/remove locks only the
*child* `hdev`, PM callbacks can race with probe, remove, and module unload
through multiple paths:

1. **HID-BPF reprobe during system sleep/resume:** `hid_bpf_reconnect()`
   (`drivers/hid/bpf/hid_bpf_dispatch.c:278`) calls `device_reprobe(&hdev->dev)`
   on the unfreezable `system_wq`, which runs concurrently with system suspend
   and resume.
2. **USB runtime PM during normal operation (userspace unfrozen):**
   `usb_runtime_suspend()` / `usb_runtime_resume()` (`drivers/usb/core/driver.c:1993, 2022`)
   can run concurrently with:
   - sysfs `unbind` / `bind` (`drivers/base/bus.c`) and `new_id`
     (`drivers/hid/hid-core.c:2657`),
   - loading a more specific HID driver (`__hid_register_driver()` ->
     `__hid_bus_reprobe_drivers()` -> `device_reprobe()`,
     `drivers/hid/hid-core.c:3164`),
   - unloading a HID driver module (`rmmod` -> `hid_unregister_driver()` ->
     `driver_unregister()`, `drivers/hid/hid-core.c:3211`).
3. **Synchronous runtime resume during `.probe()`:** Calling
   `hid_hw_power(hdev, PM_HINT_FULLON)`, `hid_hw_open(hdev)`
   (`usbhid_open()` L703), or `hid_hw_start()` with `HID_QUIRK_ALWAYS_POLL`
   (`usbhid_start()` L1195) invokes `usb_autopm_get_interface()`, which can
   synchronously call `hid_driver_resume()` / `hid_driver_reset_resume()`
   **before `.probe()` finishes**.

---

## Affected Drivers by Subsystem

### 1. `drivers/hwmon` (5 of 10 HID drivers implement PM callbacks: 4 affected, 1 locally mitigated)

#### Affected (4)

1. **`drivers/hwmon/corsair-psu.c`**
   - Callbacks: `.resume = corsairpsu_resume`,
     `.reset_resume = corsairpsu_resume` (L865-L871, L901-L902);
     remove: `corsairpsu_remove()` (L840-L848).
   - **Resume vs. remove UAF:** `corsairpsu_remove()` does not synchronize
     against `corsairpsu_resume()`. `corsairpsu_resume()` calls
     `corsairpsu_init()` -> `corsairpsu_usb_cmd()` (L162-L195), issuing
     `hid_hw_output_report()` and sleeping in
     `wait_for_completion_timeout()`. Concurrent `hid_device_remove()` stops
     HID and runs `devres_release_group()`, freeing `priv` and
     `priv->cmd_buffer` while resume is in flight.
   - **Probe vs. resume race:** No `if (!priv)` check; `hid_set_drvdata()`
     (L800) runs before `init_completion(&priv->wait_completion)` (L801) and
     `hid_device_io_start()` (L803).
   - **Driver-internal locking bug:** `corsairpsu_resume()` calls
     `corsairpsu_init(priv)` without holding `hwmon_lock(priv->hwmon_dev)`
     (unlike debugfs callbacks at L672, L733), racing with hwmon/debugfs
     accesses on `priv->cmd_buffer` and `priv->wait_completion`.

2. **`drivers/hwmon/nzxt-kraken3.c`**
   - Callback: `.reset_resume = kraken3_reset_resume` (L839-L848, L1016);
     remove: `kraken3_remove()` (L985-L994).
   - **Reset-resume vs. remove UAF:** `kraken3_reset_resume()` ->
     `kraken3_init_device()` (L802-L818) -> `kraken3_write_expanded()`
     (L187-L198) locks `priv->buffer_lock` and calls `hid_hw_output_report()`
     with no synchronization against `kraken3_remove()` +
     `devres_release_group()` freeing `priv` and `priv->buffer`.
   - **Probe vs. reset-resume race:** `hid_set_drvdata()` (L886) runs before
     allocating `priv->buffer` (L941) and before `mutex_init(&priv->buffer_lock)`
     (L947); no `if (!priv)` check.

3. **`drivers/hwmon/nzxt-smart2.c`**
   - Callback: `.reset_resume = nzxt_smart2_hid_reset_resume` (L707-L722, L811);
     remove: `nzxt_smart2_hid_remove()` (L781-L789).
   - **Reset-resume vs. remove UAF:** Acquires `drvdata->wq.lock` and calls
     `init_device()` (L583-L597) -> `send_output_report()` (L445-L462)
     (`hid_hw_output_report()`) with no synchronization against
     `nzxt_smart2_hid_remove()` + `devres_release_group()` freeing `drvdata`.
   - **Probe vs. reset-resume race:** `hid_set_drvdata()` (L735) runs before
     `init_waitqueue_head(&drvdata->wq)` (L737) and `hid_hw_start()` (L747);
     no `if (!drvdata)` check.
   - **Driver-internal locking bug:** `init_device()` writes to the shared
     `drvdata->output_buffer` without holding `drvdata->mutex`, assuming
     userspace is frozen.

4. **`drivers/hwmon/arctic_fan_controller.c`**
   - Callback: `.reset_resume = arctic_fan_reset_resume` (L255-L271, L371);
     remove: `arctic_fan_remove()` (L339-L357).
   - **Reset-resume vs. remove UAF (narrower window):** Does not sleep or issue
     HID I/O, but reads `priv = hid_get_drvdata(hdev)` without a `NULL` check
     and acquires `priv->in_report_lock` with no synchronization against
     `arctic_fan_remove()` + `devres_release_group()` freeing `priv`.
   - **Probe vs. reset-resume race:** NULL pointer dereference if called before
     `hid_set_drvdata()` (L295).

#### Locally Mitigated (1)

5. **`drivers/hwmon/razer_pwm_pc_fan_controller.c`**
   - Callbacks: `.resume = pm_ptr(razer_pwm_resume)`,
     `.reset_resume = pm_ptr(razer_pwm_resume)` (L563-L564).
   - Mitigated locally in commit `9b40b1f7e615` via a static
     `razer_pwm_pm_lock` mutex serializing drvdata access and resume against
     probe/remove. As detailed in the architectural rationale below, this
     mitigates the `drvdata` UAF within the driver, but **cannot** close the
     HID-core `hdev->driver` torn read, module-unload `.text`/`.data` UAF, or
     cross-driver rebind races.

#### Without PM Callbacks (5)

These drivers register only `.probe`, `.remove`, and `.raw_event` (serialized
with `hid_device_remove()` via `hdev->driver_input_lock`) and unregister hwmon
before `hid_hw_close()`/`hid_hw_stop()`:

- `drivers/hwmon/aquacomputer_d5next.c` (L1904-L1939)
- `drivers/hwmon/asus_rog_ryujin.c` (L669-L701)
- `drivers/hwmon/corsair-cpro.c` (L664-L686)
- `drivers/hwmon/gigabyte_waterforce.c` (L395-L419)
- `drivers/hwmon/nzxt-kraken2.c` (L184-L207)

---

### 2. `drivers/hid` (17 of 138 HID drivers implement PM callbacks: all 17 affected)

1. **`drivers/hid/hid-alps.c`**
   - Callbacks: `.resume = pm_ptr(alps_post_resume)` (L497, L866),
     `.reset_resume = pm_ptr(alps_post_reset)` (L456, L867);
     remove: `alps_remove()` (L828).
   - Dereferences `data = hid_get_drvdata(hdev)` (no NULL check) and performs
     blocking HID register writes (`t4_read_write_register()` /
     `u1_read_write_register()`) with no synchronization against
     `alps_remove()` calling `hid_hw_stop()` + `devres_release_group()`
     freeing `data`.

2. **`drivers/hid/hid-appletb-kbd.c`**
   - Callbacks: `.suspend = pm_ptr(appletb_kbd_suspend)` (L533, L567),
     `.resume = pm_ptr(appletb_kbd_resume)` (L546, L568),
     `.reset_resume = pm_ptr(appletb_kbd_resume)` (L546, L569);
     remove: `appletb_kbd_remove()` (L516).
   - Dereferences `kbd = hid_get_drvdata(hdev)` (no NULL check) and calls
     `appletb_kbd_set_mode_active()` (`hid_hw_request()` using
     `kbd->mode_field->report->device`) while `appletb_kbd_remove()` stops HID,
     `devres_release_group()` frees `kbd`, and `hid_close_report()` frees
     `kbd->mode_field` / `report`. Note also that `appletb_kbd_probe()` calls
     `hid_hw_open()` (L460) and `appletb_kbd_remove()` calls
     `appletb_kbd_set_mode()` -> `hid_hw_power(PM_HINT_FULLON)` (L520 -> L120).

3. **`drivers/hid/hid-asus.c`**
   - Callbacks: `.resume = pm_ptr(asus_resume)` (L1490, L1891),
     `.reset_resume = pm_ptr(asus_reset_resume)` (L1505, L1890);
     remove: `asus_remove()` (L1684).
   - Dereferences `drvdata = hid_get_drvdata(hdev)` (no NULL check).
     `asus_resume()` calls `asus_kbd_backlight_set()`, locking
     `drvdata->worker->lock` and queuing work while `asus_remove()` calls
     `asus_worker_stop(drvdata->worker)`, `hid_hw_stop()`, and devres frees
     `drvdata`. `asus_reset_resume()` issues HID I/O via
     `asus_initialize_reports()` / `asus_start_multitouch()`. Also calls
     `hid_hw_power(PM_HINT_FULLON)` (L593) from `asus_probe()` via
     `asus_kbd_init()` -> `asus_kbd_set_report()`.

4. **`drivers/hid/hid-generic.c`**
   - Callback: `.reset_resume = hid_generic_reset_resume` (L73, L92);
     remove: default `hid_hw_stop()` (`hid_device_remove()` L2901) +
     `hid_close_report()` (L2906).
   - **Stateless driver (no `drvdata`), still vulnerable:** Checks
     `hdev->claimed & HID_CLAIMED_INPUT` and calls `hidinput_reset_resume()` ->
     `hidinput_change_resolution_multipliers()` (`drivers/hid/hid-input.c:2009`)
     -> `hid_setup_resolution_multiplier()` (`drivers/hid/hid-core.c:1229`),
     walking `hdev->report_enum[HID_FEATURE_REPORT].report_list` and issuing
     `__hid_request()` / `hid_hw_request()` / `hid_hw_wait()` while concurrent
     `hid_device_remove()` tears down the transport (`usbhid_stop()` freeing
     URBs/DMA buffers) and frees all `struct hid_report` / `struct hid_field`
     objects in `hid_close_report()`.

5. **`drivers/hid/hid-lenovo-go-s.c`**
   - Callbacks: `.suspend = pm_ptr(hid_gos_suspend)` (L1801 ->
     `hid_gos_cfg_suspend` L1789, L1834),
     `.reset_resume = pm_ptr(hid_gos_reset_resume)` (L1775 ->
     `hid_gos_cfg_reset_resume` L1676, L1833);
     remove: `hid_gos_remove()` (L1759 -> `hid_gos_cfg_remove` L1662).
   - Checks `if (!drvdata)` and clears `hid_set_drvdata(hdev, NULL)` (L1673),
     but **without any lock**. `hid_gos_cfg_reset_resume()` can race past the
     check, call `schedule_delayed_work(&drvdata->gos_cfg_setup, ...)` (L1692)
     after `disable_delayed_work_sync()` (L1669), send HID reports via
     `mcu_property_out()` after `hid_hw_stop()`, and UAF `drvdata` after
     `devres_release_group()`.

6. **`drivers/hid/hid-lenovo.c`**
   - Callback: `.reset_resume = pm_ptr(lenovo_reset_resume)` (L1461 ->
     `lenovo_features_set_cptkbd` L572, L1617);
     remove: `lenovo_remove()` (L1515).
   - `lenovo_features_set_cptkbd()` dereferences
     `cptkbd_data = hid_get_drvdata(hdev)` (no NULL check) and sends HID
     commands (`lenovo_send_cmd_cptkbd()`) while `lenovo_remove()` calls
     `hid_hw_stop()` and devres frees `cptkbd_data`.

7. **`drivers/hid/hid-logitech-dj.c`**
   - Callback: `.reset_resume = pm_ptr(logi_dj_reset_resume)` (L2005, L2178);
     remove: `logi_dj_remove()` (L2016).
   - Locklessly reads `djrcv_dev = hid_get_drvdata(hdev)` and calls
     `logi_dj_recv_switch_to_dj_mode(djrcv_dev, 0)` while `logi_dj_remove()`
     calls `hid_hw_close()`, `hid_hw_stop()`, destroys paired devices, and
     releases `djrcv_dev` via `dj_put_receiver_dev(hdev)` (L2059, freeing
     `djrcv_dev`).

8. **`drivers/hid/hid-magicmouse.c`**
   - Callback: `.reset_resume = magicmouse_reset_resume` (L1045, L1124);
     remove: `magicmouse_remove()` (L1030).
   - Locklessly reads `msc = hid_get_drvdata(hdev)` and calls
     `schedule_delayed_work(&msc->work, ...)` (L1054) while
     `magicmouse_remove()` calls `disable_delayed_work_sync(&msc->work)`
     (L1035), `hid_hw_stop()`, and `devres_release_group()` frees `msc` (UAF
     inside `schedule_delayed_work()`).

9. **`drivers/hid/hid-msi.c`**
   - Callbacks: `.suspend = pm_ptr(msi_suspend)` (L2022 -> `claw_suspend`
     L2008, L2055), `.resume = pm_ptr(msi_resume)` (L1991 -> `claw_resume`
     L1979, L2054);
     remove: `msi_remove()` (L1961 -> `claw_remove` L1926).
   - Lockless `if (!drvdata)` check; `claw_resume()` calls
     `schedule_delayed_work(&drvdata->cfg_resume, ...)` (L1987) with no lock
     against `claw_remove()` calling
     `cancel_delayed_work_sync(&drvdata->cfg_resume)` (L1935), `hid_hw_close()`,
     `hid_hw_stop()`, and devres freeing `drvdata` — work can be re-armed after
     cancellation and UAF freed `drvdata`.

10. **`drivers/hid/hid-multitouch.c`**
    - Callbacks: `.suspend = pm_ptr(mt_suspend)` (L2213, L2771),
      `.reset_resume = pm_ptr(mt_reset_resume)` (L2227, L2772),
      `.resume = pm_ptr(mt_resume)` (L2234, L2773);
      remove: `mt_remove()` (L2247).
    - Dereferences `td = hid_get_drvdata(hdev)` (no NULL check) and calls
      `hid_hw_idle()`, `mt_set_modes()`, and `mt_release_contacts()` while
      `mt_remove()` shuts down `td->release_timer`, calls `hid_hw_stop()`
      (disconnecting input devices), and devres frees `td`.

11. **`drivers/hid/hid-nintendo.c`**
    - Callbacks: `.suspend = pm_ptr(nintendo_hid_suspend)` (L4539 ->
      `joycon_suspend` L2871, L4555), `.resume = pm_ptr(nintendo_hid_resume)`
      (L4531 -> `joycon_resume` L2848, L4554);
      remove: `nintendo_hid_remove()` (L4490 -> `joycon_remove` L2829).
    - Dereferences `ctlr = hid_get_drvdata(hdev)` (no NULL check).
      `joycon_resume()` runs blocking `joycon_init(hdev)` and sets
      `ctlr->ctlr_state = JOYCON_CTLR_STATE_READ` (clobbering
      `JOYCON_CTLR_STATE_REMOVED` set at L2838) while `joycon_remove()`
      destroys `ctlr->rumble_queue`, calls `hid_hw_close()`/`hid_hw_stop()`,
      and devres frees `ctlr`.

12. **`drivers/hid/hid-picolcd_core.c`**
    - Callbacks: `.suspend = pm_ptr(picolcd_suspend)` (L367, L650),
      `.resume = pm_ptr(picolcd_resume)` (L377, L651),
      `.reset_resume = pm_ptr(picolcd_reset_resume)` (L386, L652);
      remove: `picolcd_remove()` (L600).
    - Dereferences `hid_get_drvdata(hdev)` (no NULL check) and calls
      `picolcd_reset()`, `picolcd_fb_reset()`, `picolcd_resume_lcd()`,
      `picolcd_suspend/resume_backlight()`, and `picolcd_leds_set()` while
      `picolcd_remove()` tears down all sub-devices, destroys `data->mutex`,
      and explicitly calls `kfree(data)` (L634).

13. **`drivers/hid/hid-rmi.c`**
    - Callbacks: `.suspend = pm_ptr(rmi_suspend)` (L460, L815),
      `.resume = pm_ptr(rmi_post_resume)` (L478, L816),
      `.reset_resume = pm_ptr(rmi_post_resume)` (L478, L817);
      remove: `rmi_remove()` (L779).
    - Dereferences `data = hid_get_drvdata(hdev)` (no NULL check) and
      `data->xport.rmi_dev`; `rmi_post_resume()` calls `hid_hw_open()`,
      `rmi_reset_attn_mode()`, `rmi_driver_resume(rmi_dev, false)`, and
      `hid_hw_close()`, and `rmi_suspend()` calls
      `rmi_driver_suspend(rmi_dev, false)`, while `rmi_remove()` calls
      `rmi_unregister_transport_device(&hdata->xport)` (L787, destroying and
      freeing `rmi_dev`), `hid_hw_stop()`, and devres frees `hdata`.

14. **`drivers/hid/hid-sensor-hub.c`**
    - Callbacks: `.suspend = pm_ptr(sensor_hub_suspend)` (L485, L860),
      `.resume = pm_ptr(sensor_hub_resume)` (L503, L861),
      `.reset_resume = pm_ptr(sensor_hub_reset_resume)` (L521, no-op, L862);
      remove: `sensor_hub_remove()` (L822).
    - `sensor_hub_suspend()` and `sensor_hub_resume()` dereference
      `pdata = hid_get_drvdata(hdev)` (no NULL check), acquire
      `pdata->dyn_callback_lock`, and iterate `pdata->dyn_callback_list` while
      `sensor_hub_remove()` calls `mfd_remove_devices()`, closes/stops HID,
      destroys `data->mutex`, and devres frees `data`.

15. **`drivers/hid/hid-sony.c`**
    - Callbacks: `.suspend = pm_ptr(sony_suspend)` (L2454, L2619),
      `.resume = pm_ptr(sony_resume)` (L2469, L2620),
      `.reset_resume = pm_ptr(sony_resume)` (L2469, L2621);
      remove: `sony_remove()` (L2437).
    - Dereferences `sc = hid_get_drvdata(hdev)` (no NULL check) and sends HID
      reports (`sony_send_output_report()`, `sixaxis_set_operational_usb()`)
      while `sony_remove()` closes/stops HID, runs `sony_cleanup(sc)`, and
      devres frees `sc`.

16. **`drivers/hid/hid-uclogic-core.c`**
    - Callbacks: `.resume = pm_ptr(uclogic_resume)` (L273, L649),
      `.reset_resume = pm_ptr(uclogic_resume)` (L273, L650);
      remove: `uclogic_remove()` (L547).
    - `uclogic_resume()` calls `uclogic_params_init(&params, hdev)`, which
      issues USB/HID control transfers and dereferences `hid_get_drvdata(hdev)`
      without a NULL check (`drivers/hid/hid-uclogic-params.c:1259, 1424`),
      racing with `uclogic_remove()` calling `hid_hw_stop()`, freeing
      `drvdata->desc_ptr` and `drvdata->params`, and devres freeing `drvdata`.

17. **`drivers/hid/wacom_sys.c`**
    - Callbacks: `.resume = pm_ptr(wacom_resume)` (L3026, L3052),
      `.reset_resume = pm_ptr(wacom_reset_resume)` (L3041, L3053);
      remove: `wacom_remove()` (L2998).
    - Dereferences `wacom = hid_get_drvdata(hdev)` (no NULL check), acquires
      `wacom->lock`, and calls `_wacom_query_tablet_data(wacom)` +
      `wacom_led_control(wacom)` while `wacom_remove()` calls `hid_hw_stop()`,
      `wacom_led_groups_release(wacom)`, `wacom_release_resources(wacom)`, and
      devres frees `wacom`.

*(Note: `drivers/hid/hid-hyperv.c` sets `.suspend`/`.resume` on its
`struct hv_driver` at L615-L616, not on its `struct hid_driver` at L487, so it
is not dispatched via `hid_driver_*()`. Likewise,
`drivers/hid/intel-ish-hid/ishtp/bus.c` uses `ishtp_bus_type.pm` via the
driver PM core, which properly holds `device_lock(dev)`.)*

---

### 3. Indirectly Affected Downstream Subsystems

No subsystem outside `drivers/hid/` and `drivers/hwmon/` defines a
`struct hid_driver`. However, two HID bridge/MFD drivers propagate the race
into other subsystems:

- **`drivers/input/rmi4/` (via `drivers/hid/hid-rmi.c`):**
  `rmi_suspend()` and `rmi_post_resume()` call `rmi_driver_suspend(rmi_dev, false)`
  and `rmi_driver_resume(rmi_dev, false)` (`drivers/input/rmi4/rmi_driver.c:989, 1012`)
  directly on `data->xport.rmi_dev`, while concurrent `rmi_remove()` calls
  `rmi_unregister_transport_device(&hdata->xport)` (`drivers/hid/hid-rmi.c:787`),
  unregistering and freeing `rmi_dev` underneath `rmi_driver_suspend()` /
  `rmi_driver_resume()`.
- **`drivers/iio/` and `drivers/rtc/` (via `drivers/hid/hid-sensor-hub.c`):**
  `hid-sensor-hub` serves as the MFD parent for 11 IIO drivers
  (`drivers/iio/*/hid-sensor-*.c`), `drivers/rtc/rtc-hid-sensor-time.c`, and
  `drivers/hid/hid-sensor-custom.c`. None of these 13 clients currently
  populate `struct hid_sensor_hub_callbacks.{suspend,resume}` (they use
  platform `dev_pm_ops` via `hid_sensor_pm_ops` instead), so today's UAF is
  confined to `sensor_hub_suspend()`/`sensor_hub_resume()` dereferencing
  `pdata` and `pdata->dyn_callback_list`. However, any client that registers
  hub PM callbacks would be invoked unsynchronized during teardown.

---

### 4. All Remaining HID Drivers Without PM Callbacks (126 drivers)

Even the `121` drivers in `drivers/hid/` and `5` drivers in `drivers/hwmon/`
that define **no** `.suspend`, `.resume`, or `.reset_resume` callbacks are
still exposed to a narrow race inside `drivers/hid/hid-core.c:2623-2648`:
`hid_driver_suspend()`, `hid_driver_resume()`, and `hid_driver_reset_resume()`
read `hdev->driver` and `hdev->driver-><op>` with neither a lock nor
`READ_ONCE()` while `hid_device_remove()` clears `hdev->driver = NULL` and
`rmmod` frees the driver module's `.data` section.

---

## Is This a HID Core Problem or a Driver Problem?

### Conclusion: Fundamentally a HID Core Problem

One **cannot** credibly argue that this should be solved in individual HID
drivers. Even if every HID driver added a local synchronization mechanism like
the static mutex workaround in `razer_pwm_pc_fan_controller.c`, **critical
classes of UAF and memory corruption remain impossible for an individual driver
to fix**:

1. **Lockless read / torn access of `hdev->driver` inside `hid-core.c`:**
   `hid_driver_suspend()`, `hid_driver_resume()`, and
   `hid_driver_reset_resume()` evaluate:
   ```c
   if (hdev->driver && hdev->driver->resume)
       return hdev->driver->resume(hdev);
   ```
   With no lock and no `READ_ONCE()`, the compiler is free to reload
   `hdev->driver` between the non-NULL check and the member dereference (or
   call), causing a NULL-pointer dereference inside `hid-core.c` itself when
   `hid_device_remove()` executes `hdev->driver = NULL` — **before any driver
   code is even entered**. This affects even drivers with no PM callbacks.

2. **Module unload UAF on `.text` and `.data` (unfixable in any modular driver):**
   `hid_unregister_driver()` (`drivers/hid/hid-core.c:3209`) calls
   `driver_unregister(&hdrv->driver)` -> `hid_device_remove()`, which returns
   without waiting for in-flight `hid_driver_*()` calls. `delete_module()` can
   then immediately free the module's `.text` and `.data` (including
   `struct hid_driver` and any driver-local static mutex) while:
   - `hid_driver_resume()` has already loaded `hdev->driver->resume` and is
     about to jump into unmapped `.text`, **or**
   - `drv->resume()` has just released its static mutex and is still executing
     its epilogue (`mutex_unlock()` + `return`) inside freed `.text` after
     `drv->remove()` returned.
   Only the bus/core — holding synchronization across the entire
   `hid_driver_*()` invocation and draining it before `hid_device_remove()`
   returns to `driver_unregister()` — can keep the module alive.

3. **Driver rebind / `drvdata` type confusion:**
   Suppose `hid_driver_resume()` reads `driver_A->resume`, and before
   `driver_A_resume()` acquires its private mutex, `device_reprobe()` (or
   sysfs `unbind` + `bind`) unbinds `driver_A` and binds `driver_B` to `hdev`.
   `driver_B`'s `.probe()` stores `driver_B`'s private structure via
   `hid_set_drvdata(hdev, priv_B)`. When `driver_A_resume()` then acquires its
   own static mutex and checks `priv = hid_get_drvdata(hdev); if (!priv) ...`,
   it sees a **non-NULL pointer belonging to `driver_B`** and dereferences it
   with the wrong type. A driver-local lock around `drvdata` cannot prevent
   another driver from taking ownership of `hdev` and overwriting `drvdata`.

4. **Stateless drivers and HID-core-owned teardown (`hid-generic`):**
   `hid-generic.c` allocates **no private `drvdata` at all**, yet
   `hid_generic_reset_resume()` -> `hidinput_reset_resume()` ->
   `hidinput_change_resolution_multipliers()` walks
   `hdev->report_enum[HID_FEATURE_REPORT].report_list` and submits HID
   requests while `hid_device_remove()` calls `hid_hw_stop()` (freeing
   `usbhid` URBs and DMA buffers) and `hid_close_report()` (freeing every
   `struct hid_report` and `struct hid_field`). Because `hid_close_report()`
   and `devres_release_group()` run **inside `hid_device_remove()` after
   `hdrv->remove()` returns**, a driver literally cannot hold a driver-local
   lock across them.

5. **Violation of the Linux driver-model contract:**
   Across the rest of the kernel (PCI, USB, I2C, SPI, platform, and even
   `ishtp_bus_type` inside `drivers/hid/intel-ish-hid/ishtp/bus.c`), the
   driver core guarantees that `.suspend`/`.resume` callbacks are serialized
   against `.probe`/`.remove` via `device_lock(dev)` (in `dpm_suspend()` /
   `dpm_resume()` and `__device_driver_lock()`). HID breaks this contract
   because `hid_bus_type` has no `.pm` ops and `hdev->dev.type` sets no
   `need_parent_lock`, while transport drivers lock the parent device and
   invoke `hid_driver_*()` directly on the child `hdev`.

6. **100% failure rate across the kernel tree:**
   All 21 previously-existing HID drivers with PM callbacks (`17` in
   `drivers/hid/` + `4` in `drivers/hwmon/`) fail this race — including
   drivers whose authors explicitly tried to be defensive (null-checking
   `drvdata` in `hid-lenovo-go-s.c`, `hid-logitech-dj.c`, `hid-magicmouse.c`,
   `hid-msi.c`; clearing `drvdata` in `hid-lenovo-go-s.c`; setting a `REMOVED`
   state in `hid-nintendo.c` and `hid-picolcd_core.c`; using
   `disable_delayed_work_sync()` in `hid-lenovo-go-s.c` and
   `hid-magicmouse.c`). A 100% failure rate across independent subsystems and
   maintainers is textbook evidence of a broken bus-layer contract, not
   driver-author negligence.

### Where the Counter-Argument Has Merit (What *Is* a Driver Responsibility)

Even after HID core properly serializes PM callbacks against `.probe()`,
`.remove()`, and `hid_unregister_driver()`, individual drivers remain
responsible for **driver-internal concurrency**:

- **Locking against sysfs / hwmon / debugfs / LEDs / workqueues / `raw_event`:**
  HID core cannot protect driver-private buffers, completions, or state
  machines shared between `.resume`/`.reset_resume` and other driver entry
  points. Especially under USB runtime PM (where userspace is *not* frozen),
  drivers must take their own internal locks inside PM callbacks. For example:
  - `drivers/hwmon/corsair-psu.c`: `corsairpsu_resume()` calling
    `corsairpsu_init()` without `hwmon_lock()` is a genuine driver bug.
  - `drivers/hwmon/nzxt-smart2.c`: `nzxt_smart2_hid_reset_resume()` calling
    `init_device()` without `drvdata->mutex` is a genuine driver bug.
- **Synchronous runtime-resume re-entrancy inside `.probe()`:**
  Under the current HID core design, drivers that call
  `hid_hw_power(PM_HINT_FULLON)`, `hid_hw_open()`, or `hid_hw_start()` (with
  `HID_QUIRK_ALWAYS_POLL`) inside `.probe()` can synchronously trigger
  `hid_driver_resume()` / `hid_driver_reset_resume()` on the same thread
  before `.probe()` completes.

### Why Fixing HID Core Requires Care (Lock-Ordering Constraint)

The reason HID core cannot simply wrap `hid_driver_*()` in
`device_lock(&hdev->dev)` or `down(&hdev->driver_input_lock)` is re-entrancy
and lock ordering with `usbhid`:

- `hid_device_probe()` and `hid_device_remove()` run with
  `device_lock(&hdev->dev)` held (from driver core) and acquire
  `hdev->driver_input_lock`.
- Inside `.probe()` and `.remove()`, multiple HID drivers invoke
  `usb_autopm_get_interface()` via `hid_hw_power(PM_HINT_FULLON)` (e.g.,
  `razer_pwm_pc_fan_controller.c:490`, `hid-asus.c:593`,
  `hid-appletb-kbd.c:520`), `hid_hw_open()` (`usbhid_open()` L703), or
  `usbhid_start()` with `HID_QUIRK_ALWAYS_POLL` (L1195).
- Those calls either synchronously enter `hid_resume()` -> `hid_driver_resume()`
  on the **same thread** (instant self-deadlock if `hid_driver_resume()` waits
  on a lock held by `.probe()`/`.remove()`), or wait for a concurrent USB
  runtime-PM transition holding `udev`'s PM/device state (AB-BA deadlock
  against `udev->dev` lock if `hid_driver_resume()` waits on `hdev`'s device
  lock).

A proper HID core fix therefore needs lifecycle-aware PM serialization on
`hdev` (for example, tracking driver-bound/teardown state with an active-PM
counter or `rcu`/rwsem-style gate so `hid_driver_*()` skips invoking callbacks
while `.probe()` has not completed or `.remove()` has begun — avoiding
re-entrant self-deadlock — while `hid_device_remove()` marks teardown and
drains any already-in-flight `hid_driver_*()` call before invoking
`hdrv->remove()`, `devres_release_group()`, `hid_close_report()`, and
returning to `driver_unregister()`), or migrating HID PM cleanly onto
`hid_bus_type.pm` with proper USB runtime-PM and `reset_resume` integration.
Until HID core is fixed, driver-local mitigations like commit `9b40b1f7e615`
are best understood as **partial stopgaps** that narrow the practical UAF
window rather than complete fixes.
