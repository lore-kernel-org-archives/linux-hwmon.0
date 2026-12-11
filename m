Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002391;
	b=bsRhNifqRXcc1Gm+B93Nr02X3vM9pBEU0hGkGVXth4oKFlcUQlBhxbADmJNJ4+bI1SD+
	 nEkAWvLHxTvU3XpkhecqOw2ec6uQptJ8QmGjBF8XMjnn/lS7bGm78SGko8Ch5Q4PJc3S3
	 FWap+5FRM3CTYMf9CyllhB7ISM4QEOviLmWkcsx7B+b7uJVBotMB6L5wMD6L81mxqqTzd
	 AmaV5BICgg9/dRY/MgtKlvzJXnH5WlipXsMrRenO53ewGr9h40MQ7tuPK6HZd3F+eyjAI
	 dWXRyI0IQYO1IcL4+z5U8bb2LvpNyZ00RYTZpfGnbd+le/zTajm2WzSJIV0xD8clK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
	b=JRQ1wriHf4VRz5+XBGHD3xXIlOqvHKn3m+LOryQB4HI/sRBxX6tIpP8YvX3gWPT9DFT2
	 Qzrg467g2CsFFeMEUZP7OQla08qxk2rcyhKurFQgpKYp8lfFr3TwA4WsUeYF14qmv1A0O
	 aXvi/UqKFeEOs+LH7rGl70w6QlFMMhXKxkViylKbBKOzz+PUbdKuaA3NRmTj2Y+m4+xQR
	 MVnoM4TW5ttcEU7JDnjNossEIlnhsWCmncqGMasG804neVZ1ezhiggyBAfOiVH5RhNQNc
	 V0kthN/B24hvdX/O1eEHMPYt/uw3aKZbsR+rq/gtC/xTl1JH19MSarrs0om/hTgNvRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C80606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 15:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2C80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fHyGe56z
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso7873385e9.1
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 07:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797002389; x=1797607189; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=fHyGe56z3X6M/fT/hngjb8v6scI9LV1+dETbGYjQz2BOlSB5d59tWqIOBS1YV2vjYi
         ciC98GplfT1TAEruIuR2ES+noZ4guupV4DDpJgry509CVW+8vKfC9xR50XUFujQ04Cqc
         od0U8nPld7LaeXkhFbwMNFbzsJonIgMRg8JkDNbe3EutGVAxRj/y9sxv9E5POW4hnFbH
         IeA6RoYMow4xWgpPRIBecG3wqIRscGeYghDc69T3dfZq0rDendJRRrfog4g9iFI9H6Bm
         LFJjbtT97p0WGh7AbJG02FXkEjCvQxL7UvzvLXU20I0z9P/loVuZhLXslWAZEAra18aI
         lqkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002389; x=1797607189;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qo+dGi2RUjmgAadymSbWV9dIee4zv1s7q/cahennMWQ=;
        b=dxfu5W3jqxCBMBqxD+WuG5mgf6dSsOIlthZ+nnzbDU6RlWyIV4eJUTmc/mCVskCqh4
         Gh/i5adanKyMXK8JW8Bcc0mKERXKHpXzzEVljXTcnymIQ0xwLqgb2zLJdJar3TmIyhLj
         16MgqvcgIXjdDmOb+2bGm9XaCT/JNDTB6ZUAmLQkgpOE4ZhmLcdmat/mel2RLdIKd264
         Ev2zWIE4jab3ULYgQltcQOD+Hvs3qjLEEda3P1ucxAipkkuekIfFstQicO9ErlaHhd0l
         uHbCi3GVBW96tnXfeShzAWRKrmi9tQUJzJMnv1B+Cl7p+v4u26rUJmSt3QoYn3lYRKXp
         GW4Q==
X-Forwarded-Encrypted: i=1; AL+hErF29lMekweC07G/wyP38Jhmpou5Xi+aE2Qk/sWQODlXr5zrDF69/3qR0+lTIHnm4sRP879jmMsac88Amw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/poEFzEIzpAXBthRbzRkn9ajaNO0bv6F3oYCf1/DEHUz8lT1F1
	/p982xR4CYS9Zgnv7GDNtbg1RGUzq7AINtJFfVzSB15n7Zgt4Si7hvtTyPNRV3AxVxw=
X-Gm-Gg: AZFdTZcI6M0maBj43cfdmNiNHdZ8b385u+mpAsJbCUnXF+sIkDMUKsbxH58rsjhW/LU
	KtTyCGhuRpNFPCg2vzhP6Rvv49X4SQzwLVjM1WBcQcAfSHlulyt1iuyHwGoJ0PBQ5YPbWNewGKV
	HnBh5kpkAiiDDPCtR4uTYbKFXe/ylpZ8i2BOJ7gVRfRyzvIp+nwSgiZbpA9dcMqU0Ji4VeFMpk+
	7n8XsA9sAvHNGUM/CA6Bw2Oh7HzFYsZ6TAHlsJ2ocf6c2QUFovsmi5kzjRLE3KB07qsmxwCphfS
	MamdL82uFrFu8c7BZdTCgNWf/fIZoyurGyms7iVIYvyOBL6BKuGE0r7vMlVbYCIY0S7nBjqaoXq
	I1fE834/2DI+iDDDSD9mSvJq7YXlukJUNhLs0ZYMHX/gq54USgYyJ9apxApTBA90bJhDWupaBBs
	wXItRtuuUSgljHxoR9EuEcc7PCwS5wDg/Hb9BcQgD4WYUtee/1ReLVNNKuXucSBMw1sm9K1oipD
	A3F6mtkYkt0XZQU9uS4XszbLhX7A2yMf2E/MHC7WJtDkBuuvBC2UY9XlMIGy/f1pY8A1RjFo/RT
	u93cBx8YvoNfGzUABPsmvvol/WVH5/vj8U1Rnuek+zj8lWM3pZpTKFwqJDNApEqO3d9Bmbecw4S
	IG4iTGhn5y/XQ2lgd7A4dkSgFWS9Yv/HXtvuFhcyErAvKT8tlIjXZAdRy+w==
X-Received: by 2002:a05:600c:1d06:b0:4bb:5f95:c014 with SMTP id 5b1f17b1804b1-4bc27b66887mr60062775e9.19.1797002389269;
        Fri, 11 Dec 2026 07:19:49 -0800 (PST)
Received: from localhost (p200300f65f125a08f20b099b6d8c11bb.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:f20b:99b:6d8c:11bb])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm67297845e9.2.2026.12.11.07.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:19:48 -0800 (PST)
Date: Fri, 11 Dec 2026 16:19:45 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Guenter Roeck <linux@roeck-us.net>, Miao Tianzhong <3514767322@qq.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Aurelien Jarno <aurelien@aurel32.net>, 
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <axwUDVkSVeEq5LAk@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="rxz7rizhol7gh62y"
Content-Disposition: inline
In-Reply-To: <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>


--rxz7rizhol7gh62y
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> Actually, just for fun, I asked Gemini (using neon-high) to convert
> the driver to an iio driver. A few minutes later I had the code below.
> Feel free to use it (or not) as starting point.
> [...]
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

<linux/mod_devicetable.h> is not supposed to be included here. So if you
pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
already provides you with both of_device_id and i2c_device_id.

Best regards
Uwe

--rxz7rizhol7gh62y
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmscFI4ACgkQj4D7WH0S
/k51IAgAsxCtaGfgXNt3ZpdG44lhCX+gtqbk1dRUTDcYUtELwZctY/OLrB1U2sOu
0NcsbIIJeM08/q6kwtnvh3Y4Rx2xXC/tQFR9/AyquRwmTgZl6OFfll/ZEPBIBya1
Nnp5XWowDFXoPGlZ0qulOIGK+jF8M8VD4xHrOublZE2qXcnkndA0Xd5113yjtPj2
fcYY3Wo1cZXF7LeXj+PGIUyip/5geASlfwH8mJIQY86oQvG7S3y0Pwn69YkCfrxT
A2uM1Y7XQM69BMQbtthKDRyvXzFcPrcIFTClXoNo5DvjsmYhCy31HN+Jb/Xp5dFi
SFKMUeYg6TSi/8vNxfOeuFJHU2In0w==
=qC4F
-----END PGP SIGNATURE-----

--rxz7rizhol7gh62y--
