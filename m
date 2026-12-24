Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072248;
	b=cHRYgnwC1+KYJ+xHT5MhvpRvyJBLUc35cKh3BGnXPhWZqiX6OC0z6WdyFlmVItV93CH2
	 fJT8CSQHn48Apbqe2fMaT9yDvpCtq6IDIBIIC5ZCJA1tz+ouDSq667pEpbfKPx4xxsIU/
	 oSlAh7pwdYCCHrCQpFTsJyQrYzuPXMtWEejOc2NnRDcLe6Cbf6vDqMKTkw8vmSEP1y4Qp
	 EeaQBdg2MxcCL6KRd6zbabx2DFLENPND8CKZ+nQGBl0CyRFJqYObgqjc1QABJiADqW1f2
	 AdIGOqYnEShQkts7b7bEDbS10y+t4+cPKlMe9gQeZcPidUPvH3OM3bherv0b74cFi8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
	b=oZRZVv2RWam9mRV1Yw5uuxD4q2ytUsK07l+bgiCJpqKIPtiRVNmjBblQQIDwon+sI22c
	 CZrqugvE4ns3ie8lokVpij7Kf+aykMm5jCdxMz24ZAgz+7PHFkuoaxa+rH0GI2FtbYrAB
	 WD9MrJdRvOiCxp6/kD9B7G8MOicVtyg41aAF70kPPCbVaeYOX1IVfBnHw9ebh9l3unQKD
	 cryv3QmeAOCl2BSUY9AwvbSAm8l6/Adw0EeGmXuYulkeGzfvfvQpkqdYiMEPFxr8TwEZM
	 6CiLgbnzU/24DN52xNKkY4YtoPMRmdI1pbravABdPvzxdE5TcuJj9dmTmuvvykBf/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E397606A336
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 00:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E397606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lltDBE0R
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1350706f8f.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 16:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798072246; x=1798677046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=lltDBE0RCdaWUvvVHNHzDs7+eCfik2A3pc9YjaTlWgleHR27nD69RYD/nzwn9icfTC
         fIAI20UqIa20QM/fq90ImIbPmda1I/lP+4vND3v9ZjeqGf1NEv+elOUGvQH8zs0Rx9Fe
         HdT+0DGlF9mjT0WBlQmiBUke8Ly0S7n8FWe8typPZjO48PGl6lobwaMUS1GoQitNbxhL
         PsnUHbGxKojYkIiUXeCpTLtau73Pz7DYGJl5xEEe1Y1YEGyRVi8uB5M0cAsYmpc9MTTb
         7txzTQP2Qib5nyC1WWOZWqxfqLiECbNWdsdw4u/QDT6vIqjPYS2WqbTEA2ea+wns95f0
         nJqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798072246; x=1798677046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3prlSS+Ey8KfBdTZrPjhpKoaIz5uFvcg8p+4I+SXBaw=;
        b=UzboMMAXdnMfMYqfg3w936oejKRo53ZuPrMNYCEWk4GivrsAY9vDwQUxnVZ5kAm7kX
         gH8XdYa/wIUDzsUIb+pvqRmidUv4K0NYdLx8q/I2B4aSji0RGP2X8iQsj8rw4wGtA+A7
         rg9cj+oB+KWmQplw4nWkMCptgNmGCtlQjtIiCBI6sK53MkQpl6J3huE1cvT6JWe70mYU
         SuDRPHU8Vr9+Zexy6DVH5ZV5luTnuRaWiPz0parGHnhJJAKBKeu0a+531KKlI3/16oBf
         lqySO0FkkeKq0z10nEjLg5//qL3BYAfXLGGg1NjkfMwy/YVskEnlQoHTe0leBQMk9U1r
         2ymw==
X-Forwarded-Encrypted: i=1; AL+hErGrRNRuaYVkwnm3yIHcESaIc7LniU1d6k7IRbmZu1Z4OqpFmeneyAhWM5HqLaPBFN/0MRHjwDqCweJWCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEtP3GXSt3ZaJcZJsyBNHcjAKdrdEoYWiW0FwEdMywQUHCwXqfE
	PJsum+XlIvkDyrQJEeC18nwtwwrezXrUBop/2XlXMd7WZ53U8+0eyc+z
X-Gm-Gg: AZFdTZfQvLlUfogNJvfhBKmnZMnQCKqzgiimnS7x6ki112rxGxfuUZpTyHiL6WlFD1s
	MoUOGoo2h4QRrlgRlk0HBgdsTc06MfmIw0Nr2HzzAS2iLAKpyxo7n6Tp2VO2R7RI64TkyuH2Ar8
	S4utegFYpHinOqKNYtFnD7z/hXZklt+wZCwqwP+tKIYFwitHRxh/FsAZnEIROZ74naP1w/o8NTN
	vNjLPyd11UgdrnPovJ9D41eIFpPOpeMqcb/dmjCKa+OI3ktXa9lMHfps52cTud5Tn3ITTTkklla
	/bGUX1D7DT0gvEEdi1KQOeb1O5CfRzzh+qTZU8/v0PevvePpKkLC+jgZwq1H5ZZt6XtPekau0Sn
	WyF9+SG4b6742emdHeFglkLyQjwlWVi5HiyRhFAaU47lN1J0imuMNXjRKzG7M3xK2RZ8l1teo09
	uFErDSHj4M4Imq2Djr9ZhXzel6iNDpmPiYIftG5K1/0Su7wQGaw0PwyscKtccIE8XFr2Je9g6xo
	y/VVD69IjDONVoPbgIs2Nb81yHOzIbG9j/N0ctZgT2+RcOiJeaggcRQltqvE64foheI+KwkfzW+
	FEpNOjOZcpthNOtmd8l6eDP0DAAo6lFPlFriUCJBz8ar0DFfGhZXdfME4K/zXdRz0GbclRCTHMm
	svBI3S7Ef1TQuyDi6Vjc9W2a4E3VJSqDaGD957jQGnrqD1aVaENF+c4zRTQR4T4kpasb5DLtewI
	aHtp9kYTw=
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id 5b1f17b1804b1-4bdd50c4597mr87964075e9.28.1798072246101;
        Wed, 23 Dec 2026 16:30:46 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm34172706f8f.57.2026.12.23.16.30.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 16:30:44 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Punnay Sharma <punnaysharma805@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	Ilpo =?ISO-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Antheas Kapenekakis <lkml@antheas.dev>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
Date: Thu, 24 Dec 2026 01:30:42 +0100
Message-ID: <20261224003042.1493155-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224000739.19686-1-punnaysharma805@gmail.com>
References: <20261218-feat-lenovo-wmi-other-fullspeed-v2-1-63d0446ed3f1@gmail.com> <20261224000739.19686-1-punnaysharma805@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Punnay,

On Thu, 2026-12-24 at 05:37 +0530, Punnay Sharma wrote:
> Your own test is a better reason: you wrote 0 in balanced, and it worked
> after switching to custom, without another write. So something like this
> would work:
>
>   Do not gate writes on the thermal mode: the EC retains the switch
>   across profile changes, so a value written in another profile takes
>   effect once custom is active on AC power.

Agreed, I will use that in v3 and drop both old reasons. I will keep it
scoped to the sequence we both tested (0 written in balanced, then a
switch to custom on AC), since I have not tested writing on battery and
then plugging in AC.

> I tested your v2 with Rong's 2 changes on my LOQ 15IRX10, in custom and
> balanced on AC power.

Thanks for confirming the same behavior on your LOQ 15IRX10. May I add
your Tested-by to v3, noting that Fan Test Data was ignored for the
test?

> 1. If a fan is tunable, the switch is hidden without reading it. When it
>    is still on, for example from another tool, pwm1_enable reads 2 and
>    the driver never turns it off. Did you leave this out on purpose? I
>    think a dev_warn() at bind would be enough.

Giving per-channel control precedence and leaving firmware state
untouched were deliberate, as another tool may have enabled the switch.
I had not considered a bind-time warning. Adding a dev_warn() at
registration when per-channel control hides the switch and it reads as
on (without clearing it, and ignoring read failures) makes sense, and I
will update the documentation to note it.

> 2. On the Legion Go S (QCCN17WW), writing 2 also sets an EC bit called
>    CMFT, no matter which thermal mode is active. In the DSDT, only 2
>    other places set it: Fan_Set_Table, and _Q27 when it changes the mode
>    to custom. So maybe the EC starts using the custom table in another
>    mode after that. Derek, do you know what this bit does?

I will leave this one to Derek. For comparison, LZCN45WW has no field
named CMFT in its tables, and its Full Speed setter only writes the
switch bit.

> Could you also upload the DSDT and SSDT tables of your LZCN45WW? I only
> have LZCN32WW, which is older.

Yes, I will send you the LZCN45WW DSDT and SSDT tables off-list,
without the MSDM table.

I will wait a day or two for feedback on the warning and CMFT, test the
warning on the 82XW, and send v3.

Note: AI assistants helped review the code and ACPI tables and draft
this reply; I reviewed it before sending.

Thanks,
Vladyslav
