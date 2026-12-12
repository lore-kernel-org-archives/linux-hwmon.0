Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088142;
	b=T7CxNV1Dnapw0HgYlvG9LDNHsq1eWSdodpsqGVzz/TFjLuqWig18it/IrWk9G39qMDVW
	 9hOzUCcntdOWS5+aREeensmQWBc2SXIlsL+JKTkPMxcxKssO81EXyCJkiVZelsAEwfqni
	 odYokSLYC6RjS/hGzaooOb7Ib8ZpEOvIjA0v2ezEMbz/TXN0vfXWYxkyuGPKnQqggYIt2
	 O57+6qK/EzgySpSjDAUQcaQCA+tKneAuNrBLVrl9ZGzCVDvB3y8Xg0qnIhrHibhhbX/r9
	 gMw4KZJbUVNajL8lyDV3JLOQ1gHQOG64dWPXZY95BIAS7Kzbph+yGAHTUfKHUT4EkwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
	b=CZhHHnbrdWIqawzr6Ue+F47nee0lCMweABgStiFqHFjgSi15J8Ev4EUFBccArfOTGnZK
	 +59tu8ShjHjeKpfJpOXKvKC7ZFgjw4tQr0I0HrQ1CONusZa3r+qVq7gcmJZXjuQadtqZH
	 iOOGg/MhCr97qH647ae44yaIbsEsfHD/Ijrmvq8MnuMKEyVWeWZuSFvTxg5J/P0m6tl+K
	 l+EC0RxOtyuCVxQBAOyqpG+0aG0jy2+EpoSodpVxrtx/uGou4otJDJhebCSw1QfFfMtye
	 0khCgVm4P6nrl9D9taJOcopiqPA+aGu3JzCfQwYgBlzpaPQ7vHf4QqnbQ1Hyttz+bWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYG4JfeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED413606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED413606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYG4JfeY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b0dba37a7fso15630447b3.0
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 07:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088141; cv=none;
        d=google.com; s=arc-20260327;
        b=eO+RnjxUKApcIut36Zy/twvqkCmm8yThfd12Bzro3RDatI1jv7F+rFWOG6Xp+QGR6F
         crsZ/99M1OZ+OgdW3QeG8vwHL2ocAnl9NgOkbrgWnLEOmvqk4O8bbABtxH5P8DYx0Xf8
         ANzm91GZCl4/DJfDEMwjFW9FqvQlrr4tL3gJoQBK+59eim9MJJOJ1wKCMc1NwElRL3pk
         RnC1Cx3YPy0Dr2xxr17h6yqSLfH8Sn1yr+bEzI1ArRqVcH0tIu8/o6urGMEi416Gq0Bb
         3k2yRLLuxxAHUBZNsYvQHAB6wJv+i/r3x1NnQvsIqvaE779onzSUbh+YwUNyPBHvfqLh
         kTFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        fh=zIUiy+9RanwuGlJawHfwQF3RzAi0FzXSo0m1FDcpBpc=;
        b=muC+G0KDJRuDmnV5rrkNEs/bR54TxDaGyMh4Y1Fhb1FeQnkCObdwHzfkC4kBuNSQ9l
         +1aRq+/5jcr0FrB/r4HVsz6R0wcVXpHthAa9pTTd+TR3+Nr0czh7s+2AdIL9uBHRfY2L
         e5Goz1xEoSGNYsCJE5cYt2T4ltN7+3rgQa7KftUlTN2ouQ5bYxPL6WkPc3rhzPXFaqS1
         +PA8qSyJn2oUJw3d3CRL2aotdZZl/xkQM4btdbEu9SzAtvzLErIgVvWV8iqyVPQp3L1P
         +ubMdVl0TRAOSPBBHy9Kq1EySEkIXjkQXy9pyEQ9p7bREIEmqBf+kndQOZo3Y5cYWEXw
         L4UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088141; x=1797692941; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=ZYG4JfeYm+K7739oqKbyrts03sUDWfZXkJtLvROsMfkwIQUXJQLEopO5KgL1GGDume
         ljcTlMNcI2ps/EkvSszunDnp9ul0DNmQMlSUnwDppmCcXQ7+7sZgsm74/511vdiPcPgg
         46PYrI1LfL2C2dZALsDi0t/PjWI/ET8vcuAE7Pp0U198MZXHQeWmGWR2OEGMDMxhtz0E
         jrD3uqZjGwItHKvvaL6r2p24gbw/PFYE4XSm+xz5CiCCFwXuK6wwVL8ChxoYqGsWE4AH
         XlywMqifQmemH2BInMyMvg25H2I3B9WSTiyEqQ7f4zKlpfXgJ8p84iZKJII+MWtfB+vV
         9+EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088141; x=1797692941;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wnfVGPX9pg+mAPxkopNN9qTzPfRgFcaCxhHm1BaK2nI=;
        b=kF4hrCBRm+qbBl8AnQZ7euw2Ko5WwovBEej9zCo2nDDKDnCXNuZELDJzvafUjADqpd
         Zg6vDSxJgERyBhbzUU0G8HI/j/ro1mC0ToAxDv5WUhYdHLkGL86gCb5wZtvPM2kvAvos
         x4W7DKL3n+JTanJY+vhl4wTl/fzizIRy3ni6K4YzA0mnW01ZkIq6SEOe40hO8ZQQrS8q
         y+Ilf3m+WE4y3G8123EV7vWqF6I50fQFFKVgQMaHNe2zCdRYOsnXMUVRComfNHSaPjkw
         keELIyNX/NtKaU6Y17SmFkRV311HhLzA70yLxG5bFUe+Og7dNcRw8xoy8zmZ5cL2nQEO
         FjSQ==
X-Forwarded-Encrypted: i=1; AL+hErEVHZlh+6CHJ3OSBkEmiFrAo0myy+ieaIPrlXnWobaWDu1t6lQCar8nQgEbKBM2QvM58r9d2PIbC4cSfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9ua1BsgJX1XYHh3VbugGIbLzQOwe0whOl6qt+Ei7PoaSzP06L
	KTrqNK9snR5CGRCogerPSc5tTIhNArk0QKF805lV0jAvpiZzeeHzxZV5yS8X7IWIcbi237HVNhs
	4APYHD7PYBVYNqNnajmTO89Xl+kIE4To=
X-Gm-Gg: AZFdTZdKlODZsuEt/BAm5puQH7t1UbLJtQTq5Bd1mcJtCVeokM2fPLKkDBL0eECfN/Y
	Sng2qaB7V/fHwGJYDoHQU0S+DUr4XS8S5bRCpeuB46Fvq5ItyRJgx02DnojsAzv0jg12kMZEdfG
	vN0Bu4USoMrqHOj4nPbjUdXFPwL0PxA/TcGNAgcFlViN0yX6x+MgFVPTPNIVSINyExxTNO5K0jh
	syo5E/TwKcSEJtfSdC2NhKPIfwBJIpASKPrfI0BlTr2bknXu14XD+yCfg97ws+elGqkVK9AEdlL
	2/zIAMaLywLjtKA0bsvIB8zvGyQQYm7GWIIYScE7GRQ+k777oNBzerUvXxWbaIaSCy/TnS3cgRo
	dn2qIm6X4xYRTsNSIrUHT+C+7eLkMtG0LQQJi9XH4CBy9UgBWgE4x8DmV9KDBOEJMH9cV
X-Received: by 2002:a05:690c:660f:b0:8b4:da4e:ef2f with SMTP id
 00721157ae682-8b7726fb81fmr5659617b3.30.1797088140957; Sat, 12 Dec 2026
 07:09:00 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <sashiko-outbox-259192@kernel.org>
In-Reply-To: <sashiko-outbox-259192@kernel.org>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:08:49 +0100
X-Gm-Features: Aa3M54oOx2DtyXAuHj0qYkPqAJxfsoTCApzuCedVd4y-riXynZ61PKWqdKrN6Rk
Message-ID: <CALcvxfFirsqW7AGMLiTR7t5ebtZyVER=oUXSL83fUMMUNx=4Gw@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 5:51 PM <sashiko-bot@kernel.org> wrote:
> Should maxim,power-up-delays-ms and maxim,power-down-delays-ms use a
> four-element items list with per-entry descriptions instead of listing the
> rail order in the top-level description?

Will implement in v3.

Warm regards,

Michiel
