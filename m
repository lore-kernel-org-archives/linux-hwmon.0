Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614314;
	b=xToSxIoDOGpjjtR5CJTiKRPhdbxkYvyUEJhjx6EoJx8JSxqHiFnl/ONjp6+VFXECXaQo
	 Li28zgyRPg93fytlP4Y5Z2tjZQyu4iAFNghO1x4Puo//aIYuhYeNP62kT2YuGRcKPTagG
	 VJKXX0A+F1OXS/cyAryAX30l7ubObsodKiSstZfnKCK1m70sHEcd0NqarzVFhmhx8NhaS
	 VLZqrmScYWFaZSSKhALREo5v/6Ubm2c80Hbev8gUwPRhzI9ouzesyY8USoc6PS1l/kdJG
	 CKjE/zoBMd0Z0pd55qpZLiqTXd8aDNtNwsToh9eKm0VvCS3fqnHMDp7Hg8HJBjaEVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
	b=NS6Hdk0/i5IPwDbqFyV8s4FEqJcLtxvWpiVH1A6pLAuyG0+llm6hBUHjzpIOA9ueP3OF
	 8QqJ7GNI26oGFZjMKTK35ILpu5BbB9C2L/RTUJV9Wm9RvqtFFoThHh/a/I6Kjwmp4q8/x
	 ppOBUp7ORs4k/NxCnptX6mpJW2SdCu+DE8GzAJJF/voLJuMaKF5d1fTZojsdw3Uj4NqK8
	 o666kQAsa/JW0FJAapHyNoZipVdn/pYRAoHq1LJYd/yCAI51r+56QwJYxlJzEHLp0hsFE
	 RviOpYhjSQsZHKjbFDUq1XQhZ6CX5GVdf7lALh2hmDu7Ph0hJ8xR5PTIB2vV0z14Dvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="b/w8mnUa";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3313F606A68A
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 17:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3313F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=b/w8mnUa
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso20753375e9.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 09:18:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797614312; x=1798219112; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=b/w8mnUaj9bbOhdg+xEsvd3W8mDV3pEwOUaewiqcHOUiQ3AhFv2YHxqzl3mVpbC0qj
         1xRRN7D8Tdv44ydgeaYq6wU5ft/raGrKEPTh53FsbCWauqthjE3YiTnkey0oWQqGd8ZL
         BxwBO6THCny7OXEzk5ZhZtD517+4k5uarpeq8zw1yI6X+a8cg58vXRNTtqFpqvIN34IT
         w1S3Rw0heOQB14NR+TzFPmwc88Re9GYm5R9qeBZKThDk83u7oQ3oVoNeua9kxFS8vUjJ
         uhNb2IzNBb1Nr9j0PjEFEDJGANbcLedogdPFvj9NYcRcbQUdbsVcpLleDoLirOwfaLjZ
         R7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614312; x=1798219112;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNY5wYQ2r1+1wMvqDSm2UzhKMIYC0dsQppZqwXjUbMc=;
        b=f13RDoAsIFliz4PCIuNGZX5RVLmoR7RcKYETYBtiBvZzd6Og6dLh8mBVOs7R8MFD4v
         69bcFOm2JnKkPf29pqu0dO3Dbw/FiKJYKeJ+/BovuHAzQPA8nDPWYHKZDhZ08Obv6Tyo
         ewHbwdbKMt35pNMDYVTNRsw+mfZUNRkKgI2eTN/VK0L7Lg7CdX79LdUu6b++tY06fBml
         K2duL5YzEuWiF8gBRVlvOgSXJfe3aVgLYuIzjoch+gqQiHYzZ9hOzpelzFvcOmzbsIva
         L1ka+odRMqX6DQVkEh/qonVXBtqXYQXXDMj55AzUH1Gl/XkLk7Zf5hj/7ZYVenkJjmvI
         XA0A==
X-Forwarded-Encrypted: i=1; AL+hErHSgHWiYbtv3rkFLgby3+sAlGkhOb+BcB7DHdTAT+o5Em/670h+kj2m7wRgRkXcR6ZFFjPcsvEqn5IDag==@vger.kernel.org
X-Gm-Message-State: AB4q+uFl1uce1wDxgVmi1uY2+wa94Bz6GdNX1LbAMJoN6W/hwJ7LLBMp
	rPbZrCbx6bBuTK5+mP4MNmMP5QrcBUeo1gcfLVhnUUvAecSlezy6RlvBabVI+Hg1e7s=
X-Gm-Gg: AZFdTZc+Ykfd6edrctQm1qgr5Z7KxIuKLZu5GxllircA9L4TAe0vzNm7xyqgL9RVKoJ
	X8OLB5wlxSTlLNT/5BCYBw8b0uZ1MhBnnfscauk5HJlCavkIB0DmtPY6yNPmBIB9rthb4Y+C8sH
	P7WU+SyFWbcG42vVlcdupN0PnYaxKXxiVQZJoBCFIx8ER4Ol9sCBjaZTna8ScKTZR6ZNeafW7qa
	QuFprle3Y8lj+OHQalmBKxc69t7XfoaAGC6nMUxjAgwhzXmbxdAoIsKA2ljKy5w1lenOtK7qyTN
	caaJDFI+0JTC2havAuMLOjSI+By1QkXjm2cX4EuJlFPu81i7mrwh9dk/F6sXXSN9Ec4SZgJRtst
	vSCKvyYmt1v6eiKBDLXbWnWn2EJ1gJNK5zU+mHfqMpoWnV/yMaMq809VkN9S01V7HT/8TLeK3Ty
	eJBgyuTL9YIjpVB8x4TXPIQLV+I5gEHp6BGZe+7VLc+9bSHbV9sjcICdDZmDfbNI0100r/Anc6W
	AXCzMdCo3rjJGhZF525LoSJX4wyUti1wm4L8v11pZdwy0xWnc+xG37A6mR1PA5oK8Jdn/zj1TeC
	K9DHSYV8qHc2/k/hVy1Dp3tR0l+zXNAGwNbA7yMaCfcX8cLyE54wmwLAAuOnmwVITorjSwFesGc
	7K8KNRBu4/NnVrd/YBFJE7iQ6q85wGwU3zifZ4Q==
X-Received: by 2002:a05:600c:1989:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bda5ee383bmr50399465e9.1.1797614312556;
        Fri, 18 Dec 2026 09:18:32 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm10541543f8f.6.2026.12.18.09.18.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:31 -0800 (PST)
Date: Fri, 18 Dec 2026 18:18:28 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: michielvanbeers@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <ayVpQGGG2SibpSlD@monoceros>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-2-812e15abee9d@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="5evzia5wwgdzzyt6"
Content-Disposition: inline
In-Reply-To: <20261218-max17135-v3-2-812e15abee9d@gmail.com>


--5evzia5wwgdzzyt6
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
MIME-Version: 1.0

Hello
On Fri, Dec 18, 2026 at 11:22:04AM +0100, Michiel van Beers via B4 Relay wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You only need
of_device_id in your driver and <linux/i2c.h> already gives you that.
So there is no need for a replacement.
I wonder what made you add that in v3, v2 was ok in that regard. I
didn't spot a reason in the cover letter and the review thread for v2.

Best regards
Uwe

--5evzia5wwgdzzyt6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslauAACgkQj4D7WH0S
/k4czQf/X13U6ff8XeCHJu/LYfUnLodRA2reBvWWK9YCTYFUeUUcUqYUsINGW7Au
RB7ilAbOEYu+F64uzVxUBkxs4+ZeOermGZVQOxcIBnrqXmOuQkcGL8iO5Y65gb1L
eWV6NYMvEkBf3M2IlZVOfefo+A3xGJ/TqKLntz8Xm923Xj5g0g55zl5ZqxBW1MnY
VVanhlsKxVoXbATNFLDZsdxY797oemxzIQbkKuhbvEU5h96Iuk5f5NEfCd5pe3iL
JHzri5W+H/5y30z2SlJ2TYAHOf+p8jQS9okF7wRq+H/gCvV+IVW7rv850dcu1RSO
BXrRZ/gXodwwACYe2gBLTBaBGosRJA==
=3JmL
-----END PGP SIGNATURE-----

--5evzia5wwgdzzyt6--
