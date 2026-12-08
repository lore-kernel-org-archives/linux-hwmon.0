Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732598;
	b=CzLjDpfWB1OXQ9VzDazFRAQAjmQlR3JGJocLGIa7uBVa4xl0SIG8LpUehVoJ6m0Fq/yY
	 +k1sG6uc+M6bQ2nODyCSTFDpiZK73cskWtyaxNfTR0N2YoYYX2ehgsHNOhtJ/s7rtBJTi
	 4xO/lf/cInm8o8/BiCJaJnT3uOfM1ytKMwkA4Z5TDbxLHBXPZN+LiZvGDvyIrhXZGsUko
	 Oh8+y51bMGOIWZj5bJ8BN6Sad8wVoP4aey7vKE1eGtIf3EK5LiXT+Oa6Fp+oB8TUcT7Lg
	 LayBaywBcV9dtrogfCom5QvxxllDk6lbjRn/UTuLqi+LI3yDO3LI8hUiz2a7I7pHQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732598;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VUPV19ZQszShUYlQUzHAHVfOapY+ZI+brEfFpgZyK1U=;
	b=INy9KffJJPIG9KTVjDwdp0rmGgXw3ctoTmCLCyjQo61gdEEAWkAeVnEVwyuypBhoyvWH
	 /mWbY8qs11kmhgm/qEMXWoyIXBTD9jWJDYtifxS+MPu0iIRFI8rqW3W0k5rH3DGToyzWA
	 CXnyR4AzMQREt8CG+9jAFLSi8u/CNggWh8yF4Q7fjapkkGKmEJgXvWUHBeAQqOS030YIR
	 24kFLv2saOj7El7yLYFZASKLd77oJF8dHObU70EszNOY8ZUpapNn2gGkC4rYOBUmq40Lt
	 HMgt9D6tkpeI5Z8d58V4iwFKqFiQCS0rsYxqd9QgekrlAJE3VlHGAUYzcYJrDcqKSZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlJ8KDVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B41E606A31D;
	Tue,  8 Dec 2026 12:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QlJ8KDVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC431F0092B;
	Tue,  8 Dec 2026 12:23:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796732597;
	bh=VUPV19ZQszShUYlQUzHAHVfOapY+ZI+brEfFpgZyK1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QlJ8KDVbYpHC1e1LbfhCHdKgI96M7povwVLix5xaB3FZK9uQ3pmx2ngJOj72VzgiB
	 1IlZlVYGMd8MC91XMnnxwiLnrqgmADWo7YW0gRx0V9SWoeSZk1a6TAQ7hLAQi0HIhO
	 eLPMoAs2o/+xcGIZnloHoocsJ7cXwBxWChuju67AVCOZMwA22uJIBqYPxuc/W0Wony
	 NzEm35/LtWeFSe3Ggrjb/2w7/fMg4lXWKJG20RQjXhAOFAUf1ziQ42sc5/ahviAnR9
	 PiAyclnDh/LIYd+Iafx0W9g0jybDzg3pvHFHg859/lm9RepXjrzxaQjQpI5UUdcUHY
	 J8Cm/ukdAlE5Q==
Message-ID: <sashiko-outbox-256451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Balint" <dbalint@google.com>
Cc: mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, lee@kernel.org
In-Reply-To: <20261208115556.3427527-2-dbalint@google.com>
References: <20261208115556.3427527-1-dbalint@google.com>
 <20261208115556.3427527-2-dbalint@google.com>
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
Date: Tue, 08 Dec 2026 12:23:17 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] iio: adc: cros_ec_pwrmon: ABI layout/size mismatch in
  EC_CMD_PWRMON structs
- [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt
  subsequent latches
- [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
  wakeups
- [Medium] iio: adc: unchecked EC power in cros_ec_pwrmon_latch()
  mul_u64_u64_div_u64()
- [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
  EC suspend
- [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
  snapshot
--

commit 7e94a802d07c3634945beb9c033379a38e229980
Author: Daniel Balint <dbalint@google.com>

iio: adc: add cros_ec_pwrmon driver

This commit adds the ChromeOS EC On-Device Power Monitoring (ODPM) IIO
driver, which uses EC_CMD_PWRMON host commands and EC_MKBP_EVENT_PWRMON
events to expose cumulative per-rail energy through a triggered buffer.

> diff --git a/drivers/iio/adc/cros_ec_pwrmon.c b/drivers/iio/adc/cros_ec_p=
wrmon.c
> new file mode 100644
> index 0000000000000..7cf2561d75fdd
> --- /dev/null
> +++ b/drivers/iio/adc/cros_ec_pwrmon.c

[ ... ]

> +static int cros_ec_pwrmon_notify(struct notifier_block *nb,
> +				 unsigned long queued_during_suspend,
> +				 void *data)
> +{
> +	struct cros_ec_pwrmon_state *st =3D
> +		container_of(nb, struct cros_ec_pwrmon_state, notifier);
> +	struct cros_ec_device *cros_ec =3D st->ec_dev->ec_dev;
> +	s64 val;
> +	u8 ch;
> +
> +	if (cros_ec->event_data.event_type !=3D EC_MKBP_EVENT_PWRMON)
> +		return NOTIFY_DONE;
> +
> +	if (cros_ec->event_size < sizeof(cros_ec->event_data.data.pwrmon_data))
> +		return NOTIFY_OK;
> +
> +	ch =3D cros_ec->event_data.data.pwrmon_data.channel_id;
> +	val =3D get_unaligned_le64(&cros_ec->event_data.data.pwrmon_data.value);
> +
> +	guard(spinlock)(&st->event_lock);
> +
> +	if (!st->collecting)
> +		return NOTIFY_OK;
> +
> +	if (ch < st->num_channels && !st->chans[ch].valid) {
> +		st->chans[ch].latched_power =3D val;
> +		st->chans[ch].valid =3D true;
> +		st->results_received++;
> +		if (st->results_received =3D=3D st->num_channels)
> +			complete(&st->comp);
> +	}
> +
> +	return NOTIFY_OK;
> +}

[Severity: Medium]
Can stale EC_MKBP_EVENT_PWRMON events corrupt subsequent latches here?

If an earlier latch times out with leftover MKBP events still queued in the
EC or in flight, cros_ec_pwrmon_latch() clears valid and re-enables
st->collecting without draining them.  Because pwrmon_data has no generation
counter and cros_ec_pwrmon_notify() locks in the first event seen per
channel, those delayed events overwrite the current window with stale power
readings, cause the fresh events for those channels to be dropped, and
complete st->comp early -- leaving the remaining fresh events in flight to
desynchronize the next latch as well.

Separately, cros_ec_pwrmon_notify() ignores queued_during_suspend, so
suspend-queued events delivered by cros_ec_report_events_during_suspend()
during resume can also mix into an active latch.  Checking
queued_during_suspend (as cros_ec_sensorhub_ring.c does) would avoid the
resume case.

[ ... ]

> +	/* Latch all PACs -- this also triggers async MKBP delivery. */
> +	ret =3D cros_ec_cmd(cros_ec, 0, EC_CMD_PWRMON + ec_dev->cmd_offset,
> +			  &params, sizeof(params), NULL, 0);

[Severity: Medium]
Will every EC_PWRMON_LATCH trigger spurious PM wakeups?

In drivers/platform/chrome/cros_ec_proto.c, cros_ec_get_next_event()
defaults *wake_event to true and only clears it for
EC_MKBP_EVENT_SENSOR_FIFO (along with RTC and masked host events).  Because
EC_MKBP_EVENT_PWRMON is not excluded there, cros_ec_handle_event() calls
pm_wakeup_event(ec_dev->dev, 0) for each of the up to 64 telemetry events
per latch, incrementing /sys/power/wakeup_count and risking suspend aborts
whenever power monitoring is active.  Should cros_ec_get_next_event() also
clear *wake_event for EC_MKBP_EVENT_PWRMON?

[ ... ]

> +	/* Wait for all MKBP events to arrive from the EC */
> +	ret =3D wait_for_completion_timeout(&st->comp,
> +					  msecs_to_jiffies(PWRMON_MKBP_TIMEOUT_MS));
> +
> +	scoped_guard(spinlock, &st->event_lock) {
> +		st->collecting =3D false;
> +		received =3D st->results_received;
> +	}
> +
> +	duration_ms =3D current_time_ms - st->last_time_ms;
> +	st->last_time_ms =3D current_time_ms;
> +
> +	if (!ret) {
> +		dev_warn(st->dev,
> +			 "Timed out waiting for PWRMON MKBP data (received %u/%u)\n",
> +			 received, st->num_channels);
> +		return -ETIMEDOUT;
> +	}

[Severity: Low]
Can a timeout race discard a complete latch snapshot?

CPU0                              CPU1
cros_ec_pwrmon_latch()
  wait_for_completion_timeout()
    returns 0
                                  cros_ec_pwrmon_notify()
                                    spin_lock(&st->event_lock)
                                    st->collecting =3D=3D true
                                    record final channel
                                    st->results_received =3D=3D num_channels
                                    complete(&st->comp)
                                    spin_unlock(&st->event_lock)
  spin_lock(&st->event_lock)
  st->collecting =3D false
  received =3D st->results_received
  spin_unlock(&st->event_lock)
  st->last_time_ms =3D current_time_ms
  if (!ret)  <-- returns -ETIMEDOUT despite received =3D=3D num_channels

Because st->last_time_ms has already been advanced, that window's energy is
permanently lost and the warning logs received N/N.  Checking
received < st->num_channels instead of !ret would avoid dropping a complete
snapshot.

> +
> +	for (unsigned int i =3D 0; i < st->num_channels; i++) {
> +		/* The EC reports average power in microwatts over the latch window. */
> +		if (st->chans[i].latched_power <=3D 0)
> +			continue;
> +
> +		/* Cumulative energy in microjoules; intentionally never reset */
> +		st->chans[i].accumulated_energy +=3D
> +			mul_u64_u64_div_u64(st->chans[i].latched_power,
> +					    duration_ms, MSEC_PER_SEC);
> +	}

[Severity: Medium]
Can an unexpectedly large latched_power value from the EC trap with #DE in
mul_u64_u64_div_u64()?

cros_ec_pwrmon_notify() reads latched_power directly from the EC MKBP
payload as an unbounded s64, and cros_ec_pwrmon_latch() only filters out
values <=3D 0.  On x86_64, mul_u64_add_u64_div_u64() in
arch/x86/include/asm/div64.h uses raw mulq/divq instructions without
overflow protection, so if the EC ever reports a corrupted or sentinel
value such as S64_MAX with duration_ms >=3D 2001 ms, the quotient overflows
u64 and triggers a divide error oops in the trigger handler.  Should
latched_power be bounded or checked for quotient overflow before calling
mul_u64_u64_div_u64()?

[ ... ]

> +		params =3D (struct ec_params_pwrmon) {
> +			.cmd =3D EC_PWRMON_DUMP_INFO,
> +			.channel_id =3D i,
> +		};
> +		ret =3D cros_ec_cmd(cros_ec, 0,
> +				  EC_CMD_PWRMON + ec_dev->cmd_offset,
> +				  &params, sizeof(params), &resp, sizeof(resp));

[Severity: High]
Do struct ec_params_pwrmon and struct ec_response_pwrmon have an ABI layout
and size mismatch against ChromeOS EC firmware?

In include/linux/platform_data/cros_ec_commands.h, Linux defines both
__ec_align2 and __ec_align4 as __packed, whereas EC firmware aligns members
and rounds struct sizes up to 2- and 4-byte boundaries:

include/linux/platform_data/cros_ec_commands.h:
	struct ec_params_pwrmon {
		uint8_t cmd;
		union {
			uint16_t set_rate;
			uint8_t channel_id;
		} __ec_align2;
	} __ec_align4;

	struct pwrmon_dump_info {
		uint8_t channel_id;
		char channel_name[32];
	} __ec_align4;

Without explicit reserved padding, Linux puts channel_id at offset 1 with
sizeof(params) =3D=3D 3 instead of offset 2 and 4 bytes on the EC, and comp=
iles
sizeof(resp) to 33 bytes instead of 36 bytes.  As the first in-tree
consumer of these structs, this driver will send mislaid EC_CMD_PWRMON
requests and pass a 33-byte insize buffer that ChromeOS EC transports (such
as cros_ec_pkt_xfer_spi()) reject with -EMSGSIZE or -ENOSPC when the EC
returns a 36-byte aligned response.

[ ... ]

> +static struct platform_driver cros_ec_pwrmon_driver =3D {
> +	.driver =3D {
> +		.name =3D "cros-ec-pwrmon",
> +	},
> +	.probe =3D cros_ec_pwrmon_probe,
> +	.id_table =3D cros_ec_pwrmon_id,
> +};

[Severity: Medium]
Does cros_ec_pwrmon_driver need dev_pm_ops to quiesce trigger handling
before the parent cros_ec transport suspends?

Because this driver is buffer-only and relies on an external trigger such
as iio-trig-hrtimer, the non-freezable trigger handler keeps running until
suspend_device_irqs() in dpm_suspend_noirq().  However, parent cros_ec
transports call cros_ec_disable_irq() and set ec_dev->suspended =3D true
earlier in dpm_suspend() or dpm_suspend_late().

If cros_ec_pwrmon_trigger_handler() runs in that window,
cros_ec_pwrmon_latch() sends EC_PWRMON_LATCH and blocks for the full
1000 ms timeout waiting for MKBP events that cannot be delivered, stalling
suspend in synchronize_irq() and queuing stale MKBP events that can assert
the wakeup-enabled EC IRQ and abort suspend.  A symmetric window exists on
resume between resume_device_irqs() and cros_ec_enable_irq().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208115556.3427=
527-1-dbalint@google.com?part=3D1
