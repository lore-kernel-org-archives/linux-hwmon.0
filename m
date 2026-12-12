Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797087985;
	b=DOhog8ZIq4QMh6FnZdMqMI/SftQXOrR5H78gy3pw/87meAl8uxFFMissgdQeps3zTQCZ
	 ZH+jRmuIUks5fcoaAHDandbLIp66wKxT/pI+XT3kRc5+3zx7AFkzRrklwIyD6GCjwfF0v
	 igcl+qIK0j5Kp2XWrObbeRyciK+2f31VAF4uJeDXIuiFv3eIjetTTvqYlxtcma9WwfgbA
	 LNLAQZJDZDuB6qHn/GaeH+02b4XuSzjqIOKI7QG5lmDtSKw32xTDBzeC75LOpi6asbpl7
	 UwmnRZ99Liyrrzu5OzcN7KfNE8xq67GAs8grQ7dp4rJTWYazw5f7tBbiDezyisHWCxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
	b=jlAal6LipFdO31WEHd7CpUsUdtQmLEiTHVNbV5G02hHAdPPOOtxFW7Pe4yRvOpqB8c4i
	 12l04PSFJJO8XXgL28iDg5VaHnMS2kcbip65WfDPegV0GFtoCl9Smwz7ODTav0g3gwevr
	 pbS59DUv1xToX9yDtAMDfl1FNO+2FiYmWYe2mhECG+xtPT/12nxjBxEjbl7oOEuXkvRIx
	 QuYlILuUujqcskQjNtir12gVHRWsfkk0EsF73tSdnHjj7eBGH3jgAWY6oKMRS4dOn1JTd
	 XTzDk3XzVw6Mp8rEfEPtTh0pXW4IewYxpKVOdWqSLad6+/2JGvuPkigErnXGF9dXMSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEF0E606A327
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEF0E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1681431d50.3
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 07:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087984; cv=none;
        d=google.com; s=arc-20260327;
        b=ffEpk1qAzOM9sIHaM+bgOEsNRh6RcV4w0ZNkJq3AgbeQPBr8lhF1+2d7sryCak8cbj
         PHjExh2mhQC4b/hUZwNnHYjYfksfYO2Ybs8qe+oGDpro5plY2VQI9P/hYk1c0LyHUBfB
         BAIrFCjxfpCgIrICJWFFJapHRjepwRHdD1tm/IYTONiTM4t4X4/qVUnoK9j+gWFlKOtj
         HBs62Po9Dj+lzwtaxt3Bv3YhDl8I9Yh0Ty8u6ynBq/Y7bnEMgb4RfyS6HljXVW9rRJ1a
         NhjZrtGGOIEF7x7fAebdvCgftleDKs1xY0VmaTrEqruWiOc+CI8u3FYVSzjon3/M53LN
         B8Sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        fh=lciMz7NND9VKDLkZW3OA5MSD28j8qbRM4MDNpypBBNg=;
        b=EI5GQdmtU1CtHyG+o5LfTOGIcwUj0rVpDoFMSnqBcor9JuUt5qTPeWmeNNYjbFVUCv
         J/OSepLVqVPzLD6/fvt6ib04n28xw4v2PI0youk8Ok1efXV4TZjT569MeR2elxWYsjoL
         zuxdD2k2SmAzLFLB9SrTydx087swZDQy6spJ/YVpkB5sS/Zfs6IXF+MlGmKVh7EUo7C9
         yc2+wrVTj8WE9um7Ki9WSqsERi2duxhoCDoWKttnfrRyYK3o+wGHhRGyTO+LHEhCZENE
         wGX6MF9A2Ov6a/l/1OfcvjfS9d3POAy+TZkryyVFifu8Nffc43fiRXxgwFNX0Aw7N0DI
         v45A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087984; x=1797692784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=Ds7mRzF1rvBQXiJt9IkV0s8BHvZVIKoGgbqSFoFTHJ+347wuK0wqt1xp+bDXjeBLfN
         D64qP7cjXWCKLJqBJi6dIJ4c5OW6GkKrX5rTZBd8XetCsyUwOTiBIZBkbzCp6t49W+CJ
         eOhLOYESxmFOW7XMqpPI0y3DPawJdkFgFoSJ6UtPT+QU8XeWAtiw5J6TrK3Loew7POLn
         ctbRpaeTdskwQN6tMVC52gtjaqSHZhqZlWDAXw8GYGW1VsE57HsYCQU+W3pMC312J3Hy
         oGU7Ac/GoMtbKf6Ipwd1H896vEl1lUM/dkfaoHM5DFbH9Pfcx6krgHXo77o7HG7jThKU
         FgBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087984; x=1797692784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=weeeMaYcI4fPS5JEqcDdc+GM7Sd3N/C3SHkXSyJ14dSP5HlCAjzCk0gDy7wJ8bndgZ
         vL0fZhe4n8z0SeSXOl1u/XoQaOuU5l1vzlpYSt0zQxcjEzMbwRrLBKGSzK6a5Q2FKvRN
         Nlpnp3GYgjYBMadM4QGILXzi3IZsCrfEbUYl7o8rwt0NtquTKNGKc08bZm4z+8+5gulf
         swktFRwSqJE3fkjv4oAtyPwUZZ226dLqkMP9a9Uz7BrO26dOVlTdnaZAa1u9KqBrwkjC
         HC6rinRWm+vypQca6HO0BTErGC2vofl48Z/w3P7Txtwp0nkcRofcf6TF1RavKbyZWw/0
         bo7Q==
X-Forwarded-Encrypted: i=1; AL+hErGOpCs814mDzoUXSN3tpTQedxRi6WQE/mikBCbOknZqegs4fMmMBntAk2O1q8SdpTEaQfv0z3flyWw6Zw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHq0jTf+X+JxDwQMvHfY6DjkaZ3etwjHOBCyyHtZDtJOdj51Uga
	hGtm72dD51VaigL0/c45+srJXhaX7jsGifam9cmLTD8hvAHZIdLt+wA08VW7i4HIV6UVXwjW0da
	Yi7hShHv3miPSeJs+x2DKf9d8ilB3hgFAZA50s7I=
X-Gm-Gg: AZFdTZdJVBBFsF0fzL2M4t0w96PsWoV/RrzRt26RF/8ZJR68hMHryhCaj3gcBBKdf4R
	g4lIfNsI1hq0T/QQ9cHB/02x87h4Qu5x07trA2arSsACYocWX5WJ8GPw2hpV7EjoO4M/9hae08V
	ykRTP9F7ZPjd42tQzpQAiiXWpp4yDt+eFeYLYT5ZOkCmhzNF0FwgLre7nGZMqkskbD6YyQlpCOU
	YFB7/9NrUJVoPe6myjdURzbybqa/LKe56NvVdXQMij5NIBHpzDGNZM31XG27V0Bs2fs/mkHA4qv
	wJDYRn0vj+XynsL24QuKS0s+ch9fbqpTwvZbU6SbGPU4LaiZlHOi68dkPLjhzb9jsLeV7brlRUB
	BaZ2CY1J4kcA9OXnQ78xrHL3TE0InMHHs+1M7VOmTR7f2ZLtddfgsPHmm2GcfIrk0rQCa
X-Received: by 2002:a05:690e:140e:b0:67e:ce69:ad7b with SMTP id
 956f58d0204a3-680644a553cmr461193d50.77.1797087983629; Sat, 12 Dec 2026
 07:06:23 -0800 (PST)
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
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
In-Reply-To: <179685379814.65207.2456386783788588697.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:06:10 +0100
X-Gm-Features: Aa3M54qH8NoJNrXEtRaE9wuovBZKc3avK5-3Dqf6rGw3vIj-bFabgGLqsEcF9iE
Message-ID: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:
> Please keep the entire comment block C++ so it looks consistent.

Will do, in both drivers.

> > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > + return -EINVAL;
>
> Should be -ENODATA (see set_machine_constraints()).

I suggest dropping the calibration check altogether in v3. I reviewed
how tps65185, fp9931 and sy7636a handle VCOM enable: none of them
checks, they enable VCOM with the value the chip holds. The MAX17135
datasheet also describes the factory value as an ordinary preset. The
driver would only warn at probe when DVR holds a default value.

VCOM can then be enabled at a value that the core moved into a
devicetree range, which sashiko flagged on v1. That is the same
behaviour as the other three drivers.

Is that acceptable?

If you prefer to keep the check, I will return -ENODATA.

> This suggests that there should be a dependency on GPIOLIB (with an ||
> COMPILE_TEST for coverage).

Will add.

> The regulator API rule is to leave the hardware untouched unless given
> explicit permission to change it by machine constraints, why are we
> deviating here?

I missed that the core already disables unused regulators. I'll fix
that: v3 drops the write and requests the EN and CEN GPIOs with
GPIOD_ASIS.

> I see that we do not have a register cache or otherwise restore most of
> the state (eg, enable).  This will go badly if the device lost power
> over suspend, we'll have software state out of sync with hardware state.

My proposal for v3:

- Add a register cache.
- Suspend sets the SHUTDOWN bit, as now. Resume reads it back. The chip
  resets the bit to 0 at power-up, so a 0 means the chip lost power.
- After a power loss, resume syncs the cache and enables the rails and
  VCOM again through the normal enable path, with the fault check and
  the wait for POK.
- Without a power loss, resume only clears the SHUTDOWN bit.

Does that cover what you have in mind?

Warm regards,

Michiel
