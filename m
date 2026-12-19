Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687431;
	b=Svx677AgJy9WHtJv7uiPFJOxhrKk8MR+XPB3l7zLFRW16YXxjxON96qPjId6qQeaFNQ+
	 RbzvWgegVnNOhoDmKiOtsVP4F4mnyyg4tllHsezfm1+Rd+6nnYUM6w/tVwYB0BnKxIFOg
	 nj1u0STpGZzHZIFPvVcE8L4QY1jIMrEDPbYqTQCfibLOwCM2jhfuVcU11wWFvPbd4JeBB
	 LbatRV+reW81Zq3Rub2QETZyVMjqT5sTkGw/5QXghuAMnf4ohxojamALA+2YNImzwom0u
	 pdcR0dmwcM3dSkrq/oW5At5zeTwf90F0buw4YmC8fBOO+fYLV4W9xg+KGGF87dEHKlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
	b=V1p/KyZOzCwjbld9eOargc2ZOGwiAobBI2dMFGMf+PZ568QdSG8LqZI0GkCJu18zkC5F
	 L1pjDj/pnIKpErd9vz1yrRlJzW/idMWYK55KKvhop25uxdvTPu+JkHw7iUk5JbJKWO8NW
	 ohM4V1aKEW3rTENxnsKPx69VmLt9Q5LzCGls2sVJAfB1wgF/v71AgRhVJH46GKjXwu5yZ
	 EbJY4VKrh5bbEE3mx1B1s4yRFaX13YlbEMQsMyGYUzJarhOM+KKGKScsneP+o/zK1bTYF
	 ZIdmgwb+UxXTS8NtGHPRW0wVz/pEgnNJth0dyNkq/v03nyoLcMHoH95aDOlbFoFvb4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg0s0g8Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E881A606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 13:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E881A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sg0s0g8Y
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4f4095a7aso27139437b3.0
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 05:37:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687430; cv=none;
        d=google.com; s=arc-20260327;
        b=SRUQEbjm4BcrtihLIAwy0s9ZaI6BvLOkYvDsWLb5ExWa6QcPe55oRF9eIrjdFRFobc
         VedZbPnvfwd2YQG5IJfzh4+k8bkXSoF7EmNsVgaiB873qLlqSwy3mH2jhcQ8S725Ak6I
         hEVZ+R97DAiF4Sd2HI6FJIqoB1xXfncsf2yiA0YGniHYTnBZOrDu5xoqh+J56prvmOqy
         5Y3nUV9WOdHibwM1RAcB1y/PDdoS8W+LsUTqOXzT/nPh25eBPKg3GZiXQGyr26OBZEni
         7QaNdc9NncAzqDnERm4fn89WSnHHPza0AhQ3McGSKnNCaragDfOH6q2h9vCWAHgyP5oC
         emQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        fh=Nw9QNxHhwsT9Uenu9s7JQphbrhIIWl0mKylKe/waCr4=;
        b=o+yd9HnuDAMXwY1aMJ7g39zw8MaGu60/cf31+9gtxXCXxgUkpDMgER7ebDJDo1Y7fl
         4oui8p4GZbAcE/lhFbveSTVNNXT3gr21H6nqbVO5fA91SFZlnmuplguqnd5o6fFCcqW4
         oHBhQlPdVJ6X1NbeOetV2Ok7+1vfW2Ovjhw3cygvqzFPsQv61cNdT8uqpVUdIml7D0DU
         s8jy2aV14Vh8I/kpToEMuyiMMkeX/MNVjpvSyVhzDiw+VXnKH7s8zwLVQK75kYCZmIwk
         /tSX9zipU442jblCb+9/03nedV8lZncGXyCBrtFcbRrBaHImY/mFtA0GP1yP5adABPuP
         g8Dw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687430; x=1798292230; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        b=sg0s0g8Y4VVRJEWBqh4R/F6WNwa6xNLBlU+ZfjBKXVSIfDeTXEt9IOd+QLkUns3lfZ
         afPoBgQpzT2RiI0JXtnzbFmCvrB7vtNxA2SCOe8X1+9blfATZ5oCPSKroKdDOgC8z+nO
         sjnKKClvQwCLS/U1PUNZC+nUqDtsaBRfAd3ZSsOvG1CEw1AdWQPebW9l0/eSBmpQkVFc
         N7FrWF3XJDrKzhbPhcWVBthMDejqqCtfqxV4lSaJKAAj0Ma11goKBVBTqqyZhGpVaACu
         UoFHK8jnkvrIRT1sUp6piHjnuzDzPrEmxd6L/XhzJTnn6NHAqY1RPg+n1qb8gktrnlrV
         KSlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687430; x=1798292230;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jZPSuYAJZ3l8W4XCjI/owubCnxqLVY1ETg8nb6QVRk=;
        b=rjuM+bOkFGlev4SMJscvhy/+g3o5aYHeeLdL5cKMsKjRS4Hl9j4ysFHwGS7bhWiK03
         bsxhPwwWj+MDvlZDB+aPxbAkbEU0gfDRjP/iK/61mTI3hjxeL6/dy+w/uQJv8cWXG4U2
         CeS6kuW4S903FP9McT8jcbDHiBcEmmhGSTrLWGoOK+r+amQspM4CNdryDI6DoU0Pxs0a
         6EX2s956tzOpK/nC8l2E57yJTBN5OV+aSoFMawhNpvp6U4hlWEZhaY3/7CICsORk6Ssr
         CJ/EqlR2cOIauu9vzvjjfj0952yOdHKhyxs4Ks/m8LKU5r6lxBouyotWJ0WwxUg9H3TA
         yoMQ==
X-Forwarded-Encrypted: i=1; AL+hErE6+lv7cQn94IfaW2f25upzlOrCxvQJGZnyfyQ8UeGu540dMwMf4QpvRJgy7YcsES/TOLN0V20Q0eLuIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+q9PzpbRjJlUFQZHwfyI3Yvq0fGK8uwu+tlDz5lkX6GemwvSK
	5AyfZU+2bfIje5DBXkr01PQ4jARZ8rIr2k1Pt1qADNr57mPU+zN1tO0yim9zz/K6H78dcXq0EEd
	lodg87IeYp+zYT4VWSjl6CA9GpeJ8rdA=
X-Gm-Gg: AZFdTZdtG1K5Ut89e7yMhFStm/aYa0q9KrIA7Iwa3CcI/N/kwTmCJJpuISrnHngGIpW
	SEl0WxH/2+v69+rwGaRV0Aavs7/LjQUNnH/GCfZgp0h+vPi0YpaiytGgqPKBFRCOO/dxwk5C3ye
	tiYstQjMQPHdF3p0ZCPVdTprKpE4pAesYh3OL7JWhOgAZ9s7zqOKRC9vSa9mabXj+axPvhPJISZ
	OhCjW2kKUfjD862EVJrfwM21UmMm06lT6auPsOWypGsO/LRmFp9A3p/UOhyOEUbu4bU6HLffaHJ
	49cqTDM82p1XPYvga8j0BAzr3fTjKZE1h+eTRc0BD5z5rs0tG+tIQlj6re/+cZlQUEYg/SK83JS
	XrU3WL+1wKCFuh83VJ4/gMAmWWHPuTGq5dWcNDI0uE6pOoidukb2rcLQCns+p0VBRnmDzrl6ZKa
	xaaQiQgsJnL5y9q62XdYApuhoMnB+6DkEcIjmroYWI9o7YonU8ujXRe99QKTyrug+i1frF
X-Received: by 2002:a05:690e:d55:b0:680:95b2:887a with SMTP id
 956f58d0204a3-681d9ed4720mr462404d50.53.1797687429896; Sat, 19 Dec 2026
 05:37:09 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179757393008.187073.10858116710642468145@outlook.com>
 <70f23ffbe516d84d07449f289428ba60fc4f915e.camel@rong.moe> <179761362567.524388.7867011146823368110@outlook.com>
 <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
In-Reply-To: <d4fc64eefbd820d20b16b7bdf0d537ec3ad2c8a4.camel@rong.moe>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Sat, 19 Dec 2026 19:06:58 +0530
X-Gm-Features: Aa3M54r_xFvbB2u_v2PtCZMzJbLTr8x5-MSoJTIDmLE29ErVsbojhwpeNX874jY
Message-ID: <CANw-i3mEg8V62-M0Has5BA3c4qLY1Pbc1KYcv7=++xs-ncx0Dw@mail.gmail.com>
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
To: Rong Zhang <i@rong.moe>
Cc: Jia Ston <ston.jia@outlook.com>, 
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>, Aditya Dash <mradityadash@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"platform-driver-x86@vger.kernel.org" <platform-driver-x86@vger.kernel.org>, 
	"linux-hwmon@vger.kernel.org" <linux-hwmon@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Rong,

On Sat, 2026-12-19 at 05:38 +0800, Rong Zhang wrote:
> Hmm, IIUC this implies that such devices do not provide per-fan control.
>
> In this case we should only expose pwm1_auto_point* and use it to control
> all fans, like Vladyslav's fan full speed patch does.
>
> We can calculate the mean of all fans' RPMs per-level and expose it to
> pwm1_auto_pointX_pwm.

OK, Sounds good. In the 35 ACPI dumps I collected, Fan_Get_Table never uses
the fan or sensor ID, so I'll always send zeros for both: {0, 0}

I still have some questions, and I think it is better to ask you:

1. The fans don't share one RPM range. e.g., On SMCN19WW, the
   custom ladder of the 3rd fan goes up to 6500 RPM and that of fan 1
   to 5200. Should the mean RPM of a level map onto the mean of the
   fans minimum and maximum, or onto pwm1's own range?
   In the two-fan tables I have, the ranges are equal,
   so both yield the same values there.

2. Which fans should be counted in the mean? I'd leave out a fan that has no
   pwmX because its limits are missing or bogus. Also, there are some
ladders that
   are not sorted. On NXCN19WW, the custom ladder of fan 3 is 0, 3000,
   2500, 2900, 0, 3600, 3800, 4100, 5200, 9000, so the speed drops at
   levels 3 and 5. Should such a fan be left out, or should the whole
   curve be hidden? If fan 1 has no pwm1, the curve stays hidden in any
   case.

3. In extreme mode, many firmware families return a fixed 1..10 table
   from Fan_Get_Table instead of the stored one. So that this isn't shown
   as the curve, I'd return -ENODATA from the auto points unless the
   current thermal mode is custom. lenovo-wmi-other already gets the
   thermal mode from lenovo-wmi-gamezone for its firmware attributes. Is
   that OK?

Thanks,
Punnay
