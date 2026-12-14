Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280219;
	b=FjKAKzvborPYTkYbSuIxAhSo9h93SgW5da+Yl6/L9lZSqZtwQBl9YpcPGG40EidDb0A0
	 R7SQSQUk3eKQRs0vQqqdK4siASxHy5KBTIHd34/v6fxW/m+h3fd70aFdNNp5HRFQ8RzO9
	 0e9pXuY7zGpMjFlOEky0eJKI0tB0AhTnNAvDkT7dY+9CvpCJpCTzycRI/mYTS9R4bqHFC
	 R3VRM+yWrXKDBNPFwCISJUMtQw96p9v+z+NDCkAHKjHn/A3prWimrVNIvtbrGtGQQp8iP
	 D8AqWQn2oNcAX3iewGMx3xw8S0qfYSHYQOpeiCXhkqceKhxmUMXGeKlbr11iRVJSyfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
	b=nyJbV9wnBo/9ibwddvt5OwCVn8Urb4lNUj1QIohefLc5h71CBQeJ9j1BXSByk61tFPQH
	 7773sxjOwePxzRBuKtuXBlXAnCmXTMJ2uH0niQ4b93PS3cGgGIAO/qesFdnMiQDHUrz9+
	 rIRwRvubEszXO2hbzwg3smc0O/p4FFKETX/Jpjb3eFr+Jo3wfKASAjHU4QqahRhsxnncn
	 HalSRZ/PQ87d0fZhpjquLDeAALtfDj4kIjodm3WGiG9oLtgOKSOqnpV2hdpQgd56oYWWQ
	 j14rSIypL/SSs6bg6v5deFgeCavH1FZzP7Ud3s8C83tCTwS3Jxyl5EAxrdoXI4ZfA1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="e9scF/Nr";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5612606A33E
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 20:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5612606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=e9scF/Nr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so322805e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 12:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280217; x=1797885017; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=e9scF/NrzWxo8ackha/HFqsm921s4STbZJBk9eJfhc6sScw25YMClBPTbe203tIajX
         ZvVxRQUBzi94TXG/I1EOb0DgSyNKK3B1Uhnbd8H3iroQ+7zGqczMPhSpkdoCVCIh7jCO
         y13TTpcMY8gjhO4Q8UWOw1U315303QEYYvxVxaeoEWatQiNUtbAZizKJGiPPQ62O+mdS
         5VP7F6JL24UH9ZEqSEsnZs5dyO80endXxMeDkNn4t07KbZvklpJIgjNA6Feqs/DSFA9q
         HLWULgCSjatbbioEvBojXZRLmaPvnvMyt2aSRSeAL7fNY0ORTwNFiS27VfEY+zHDTSUI
         P8YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280217; x=1797885017;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=heCqDZGR1eBXnPmnGNMb9FfA1qE8LBz4/uoq3re5U4E=;
        b=tKlvoNfeabiVymWhWvUoIl/A9N8JeoIIsIiRR1+42eey//ZlHS338Q5wnFHXkDQG0U
         5u0pjI1Cswg0G9PKu40IqHQ6OY/LQbBbF+UA8UHQ7Vzi1Zsc9WjlJD6NzGF1PFmZfoY4
         g0gwYM67PUrLwgO/UNE+LUV3/AzXluVDCWkqeuwZjrE4q0aF+o0KJGLmw2IjuH5ConoM
         UY8e8LW4CmWcgo48+dvaS7iBz0rImnJSqwVekDiaMgxCEkqPBkhKmOVIarpPbiW59Zy6
         neCN+yjbQuGlmH3ExIBPBX9DZne1h9NYXGbzndn7T0dC5vZtSBG/P2XqgKN3Z3ulMmVn
         gNRg==
X-Forwarded-Encrypted: i=1; AL+hErEVHvRZ7RQrvpngB0E0OLeo5Jx/ZBFstokIKL3U+eu9tJAYe4jLvOTJOoD93pfkIFM0BWRMTWMIbsX/Fw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/WojwwrlsuO6UP1sVFHhe/i0K8nzBcQFzC2ziUzdNszluOGaN4
	JpFtqvIq2AR+6Rgs+1jhxXk0Po4OMLcVvD9rv76Bn3soikMNMArF0XQKyZ0vn0XiFHk=
X-Gm-Gg: AZFdTZenlqwiJd1sIudQdiXncZxHXk4xxj8N6lM/g2+p9BcNRclZzrX3VDAIe7vnmhn
	f+X5Y8HcceoPLjTgAbuGR2KjWWsL3tVZB4wDZZQo5CjJ4YNWVNccmYDO+gHrbtmamvojCydsKL5
	/xMsSlEglQd4zoFcx1ttN1mkAWHz8SsZ96v6MMHgNYEYD3++2rB6swXMZuAiRiGdgclyi9gwMG3
	YBt48jLUGvZ8yrYTyzpJ1FSjfHCMi/gMrThYoXSe6HP3eX9jLmoXOrkEnkG7vxQVD7KtN/cZo0p
	c+F5QzCpiAf/8UpuXH4DOdbG4wvlv3hx1a+96aJUMAJZ5+ZZ/XIt2gojFGGmkynm0MwnwNk9LWz
	O9el9ljag/BrDlz24soavUytvJPu454AkU9gFZcWdFPpkfKt0d1jr2Qxn6Dvu+JP3Avw8qDmZMb
	HtBrc3N3SnjvdXySZ3BsM5XQUP2EHXLhH1jVoeUpZy6qPvVKbE3Sn8InaDprOr3yrnfnfZnwrQ9
	H5E6C12yT2Bpjjm4Nr/1o9P4GIOVZVIC3q+C86BrF2MA9SRN5+FYDXRAE7TDHv1WPsLOGsFdpiI
	QCuroHgdkMgZtKsUt3CzoPupWNfSBdVu3z0oigC5jdOPlkLzuRyNYRlhaA==
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr170811615e9.19.1797280217185;
        Mon, 14 Dec 2026 12:30:17 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89716e35sm30557015e9.4.2026.12.14.12.30.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:30:16 -0800 (PST)
Date: Mon, 14 Dec 2026 21:30:14 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Stanimir Varbanov <svarbanov@suse.de>, 
	Andrea della Porta <andrea.porta@suse.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Phil Elwell <phil@raspberrypi.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com, 
	Jonathan Bell <jonathan@raspberrypi.com>
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
Message-ID: <ayBRnESegbOh8bm8@monoceros>
References: <20261214165301.24998-1-cheng-yang.chou@linux.dev>
 <20261214165301.24998-3-cheng-yang.chou@linux.dev>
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
	protocol="application/pgp-signature"; boundary="3xpt272gm57lsfcp"
Content-Disposition: inline
In-Reply-To: <20261214165301.24998-3-cheng-yang.chou@linux.dev>


--3xpt272gm57lsfcp
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 2/4] hwmon: Add Raspberry Pi RP1 ADC driver
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 12:52:53AM +0800, Cheng-Yang Chou wrote:
> +#include <linux/mod_devicetable.h>

Please drop <linux/mod_devicetable.h>. of_device_id is already provided
by <linux/platform_device.h> without pulling in all the *_device_id that
create unneeded build dependencies.

> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Best regards
Uwe

--3xpt272gm57lsfcp
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUdMACgkQj4D7WH0S
/k4FMgf+MHxGM2soKwhGLT+CP6ca8vNb/stmbN2xFK96raYgwLQaKMSj5Qu1rY0X
ZW3BlncYXiTwNB9rAKhNVUYp4e+cQoxAzzT6opCl6B9GJ4w0i3MeD8WRyzIYi/eR
eYsvVPSJICBrlR63ia9mqoyCafgHGz21IjL+UwFxpaMKcUpOhYLkbCceZALMI6Hy
b423LiqCI3tTsZnP1fCpdAg25BDAABL/GBlxUXO63Sd+ibZQCWspFgxf+UKakNYe
GrC8qh8qpBQgzIAZtzy4YanwlYoWpan6QjTy91jFsgGddjfMt8wJiCiaVThd1N5T
MFC2DFDVrFR9tkAaTZyrVBoFgTQHBA==
=Q4MH
-----END PGP SIGNATURE-----

--3xpt272gm57lsfcp--
