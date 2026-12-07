Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675095;
	b=oLDc0Q+KDFo3p1qQTvUT/v2f4XAPYsBkp8qR3uDKjD6oDkbw5zNN1IqdI8cuxm8/a3ty
	 YMAuLglzMuu2wZG85ZsQn0MOVUbbjHyeqDALIbQhJ49NHO3idNsKzCJd6YcwAMBVLJ7QK
	 lGikmfxZTqWM+xPE7Se0dJN4ym37pg8glNUaPd+3A8J+WkyzqzJgfH/NCLDNZWvKjd1EX
	 bnEtmbKy6kOD7uRoDnMFdc8YY8gXdXqs5YdaMGKfj4gWMcliV3AdYMpSstYempmTh154z
	 XECdunuQ1Qm9SJy9EeWuoPGpEdLPphVE+Thew+nO1aT0jqftqkQlMKDGiFDcD/72zGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
	b=nkpccp+jCYBhjn9i1wmDAdaNtgR5mphvVfuY6zhpGHepJD8kHUxk1BUHcGLG2ic77Soj
	 KkTf1LqsnuQXct45kJ2OS9zT73LoJw2Y0Jl8QixIn/2iPXqGbSLYfLnORqor3/47SKNCa
	 SDkVcuQbunteMoFHGf5lRmPayDurjTmTVP63f9tY37AuBreUHTXu7BprO0VBYVKgYxeur
	 sbTevHlvCvfrSHqwRvLn0nFmwEhP6Ryppz7F00uqxAIl/QStX8AUArg0K7N/Rm92iOW+v
	 UownoejlRa55jQ3MdU1ihLhGUeVPgMWy12d6LxmM6mAhBF7bqDg15rcBCggFOjP/zrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zovw+8J6;
	arc=none smtp.remote-ip=209.85.208.198
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com [209.85.208.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653F2606A330
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653F2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Zovw+8J6
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3b0257265eeso5679341fa.0
        for <linux-hwmon@vger.kernel.org>; Mon, 07 Dec 2026 12:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675093; x=1797279893; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=Zovw+8J6DOMeXKQ97RtIbGP17DIbqSFctMKn0nscYrzSHHOuN4WOkF8TGe/twHvjIC
         OrH7wqd1COCcUq4BGIH9Y6Fydm1Y83aDwzcbaQnvFTK+JLX35pl40Wgy7x+VwxWbEQ1o
         NweGnv9rhWpM8nQHIT/ApPVpfZ0KUsgEGqYfUcpXa8c6pU6wQNqdUaDlLKdwpUMy8DW8
         ltT0zFntHw1qLXi2dZuGYm81l8rgomLMEZUWNTTRuGmP0ZHF831VgVxVU1nD+UPw4eof
         WyaSn3Ji05jX5VQlgOSgXLPVC5yFXSC9lkFqT9Sswz6Dmsg5r/gCvAQsbsugg02HhKnH
         KMwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675093; x=1797279893;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G163AoQHGfs/gQ1x4cG/X782+TLqNOvZcho2REtU08o=;
        b=pHLHOiK01LkgI1GidNLcxB9jnfLEf2Fn2TxhqcYg0ZDkQUWOpKHuNCzNwUb62MF4RE
         doU9aY73E0emB4IDJ0P8e9ZoNPMcscH1MkrNCbcDL/94MQUDgo7b9V9PqcoRYJDgL8Lo
         zO1RE64cUQ0kwXmyn1fqGaNVNEzF7+E3iEXx5H5E2U4MN2I7MtCv8CfT9OnR7Du72uyO
         hdOFzPhPbG3p/L6dWPJVZC4Y6mY7h/zi3PtCuexVlg3G01v0vngrYpvDhny8foNlGnBO
         AP3CJaqq5lPlYeLcJ3CeuVhN/gCeC2A3VxMretdaznCiblus4AdVbZdddgY5HOsIJk24
         eSYA==
X-Forwarded-Encrypted: i=1; AL+hErEXNdjhpBzenXJf9prFZ/n1PH5Rd6/UPKojSfLCwXWDncHIKPg8gnSLS5lRb5dkyq11jF8xtmEey9xBKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUqq07Oo/n/JecwnqY21+kWzeftpsmsfhqsWoqXnwqr4T9ksq7
	pgQYjFCHOY0NkSPzB3TmW+alxQMORGdws5L/lrmBmRDMBBS/2sRUskBFTh5JMsxsxO76dR3eF4G
	wIF3R50ALRA==
X-Received: from lfru12.prod.google.com ([2002:a05:6512:20cc:b0:5c3:a740:a9dc])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3c95:b0:5c3:a4ef:df16
 with SMTP id 2adb3069b0e04-5c3a4efe64amr758089e87.11.1796675093526; Mon, 07
 Dec 2026 12:24:53 -0800 (PST)
Date: Mon,  7 Dec 2026 20:24:48 +0000
In-Reply-To: <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com> <20261130201635.3600292-2-dbalint@google.com>
 <axbGs0ZZAqMAOyba@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207202448.2750422-1-dbalint@google.com>
Subject: Re: [PATCH v3 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 07, 2026 at 10:46:11PM +0800, Tzung-Bi Shih wrote:
> More of an architectural question: why does this have to rely on MKBP
> events to retrieve the data?  Couldn't the EC gather the data and return
> it in a synchronous host command response?

Hi Tzung-Bi,

Thanks for the review!

Asynchronous delivery via MKBP is mandated by the existing EC power
monitoring interface (synced in commit b57af7f8d194 ("platform/chrome:
cros_ec: Sync host command header with EC")). During the architectural
review of the EC power monitoring subsystem, it was a specific
requirement from EC firmware owners that the EC has to avoid returning
all rails synchronously from the host command handler for latency
reasons: after EC_PWRMON_LATCH refreshes the power accumulators,
reading back up to 64 channels across multiple ADCs over I2C takes
non-trivial time and would block the EC host-command task, risking
host-command timeouts and stalling unrelated EC requests. Returning
immediately from EC_PWRMON_LATCH lets the EC sample/read the latched
rails asynchronously and emit each channel via MKBP.

Since this protocol is already fixed on the EC side, the driver collects
the async MKBP events triggered by EC_PWRMON_LATCH.

> `accumulated_energy` is never reset to 0.  Is it intended?

It is intentional. It exposes a free-running cumulative energy counter
in microjoules since probe, matching standard IIO_ENERGY accumulator
semantics. This is what userspace expects as it computes deltas between
consecutive timestamped buffer frames. I can add a brief comment in v4
about this.

> Consider using `mul_u64_u64_div_u64()` to avoid any potential overflow in
> the multiplication.

Switching to mul_u64_u64_div_u64() in v4.

> `st->lock` looks redundant:
> - This handler runs in a threaded IRQ, so it won't be called concurrently.
> - `cros_ec_pwrmon_stop()` is called via devm after IIO resources have been
>   cleaned up (LIFO), so it cannot race with this handler either.

Good catch. Dropping redundant st->lock in v4.

Thanks,
Daniel
