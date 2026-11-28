Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904702;
	b=ayuaa11oPGyk/Yl4dNEYdkVYwV5osJtQ2RfiT4qQ3Y5VDGyZxwOLiYHtW1p/fGkdusho
	 KmNheblfQd2wbUn0eqYCRDFu4uZxhaHXeUE5nO2s+Pg1gMbPlc7QAOZK0BBji3HG7TsYA
	 GYie6mH0N7OnrLSlxC+xH6RdZ5yUBY5/Sai7xYS66hEzQ/2hHTK4PtnSIl9Kq+J+FQ56q
	 lQfvZWp0CTlExPcOLiS4xWLvHc+p2fLTsNIi4FTH5X1bLEgxF32cLtrPNstaH7mUWwaCB
	 CSvIAgxfWUBN88tibGcay808Htkm366JtUxMvNumQDUstKo8IugD13fFDlTWIaIHCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Lmz8A8Ly0653hpfgff1noF6lfipSKLOmUqtRuIEFZU4=;
	b=c4xLKZJUhhSLw5/9Bgq15tMZfKzxu6x8wGtcnrtGRmWtzDkE5zWB2UcEg6vtVp1cvI1s
	 EzCb96TAsIRgRfZ+/7ZsvzGvtvNclD3jxh8uLdHCEBXNfouXpXWD+TOPblJVuILCe0/uW
	 FyesH8+rWP+fTDTozQ8wisOMWY8yDvOkcbqTyHKokHUCPv1XYYtVNc56yeA/+WTn0TLpI
	 JkcNMUaZv5Q05nmNaHMDxd+yrmdJGBIYMfnUtHT6zIifNkyNyJ+vOTmtTIo4UF5bqJhM2
	 gaK7U/kYCIkSYbNFqRda5U3BWr9o+fbuPDt+AH62ar+jIMo6nFWDKacr9yIaoOWS7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jlAovNoF;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C2A606A321
	for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 22:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C2A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jlAovNoF
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so94196645e9.2
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 14:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1795904700; x=1796509500; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lmz8A8Ly0653hpfgff1noF6lfipSKLOmUqtRuIEFZU4=;
        b=jlAovNoFQqjIiuOVzwmDeLW+d5ZRy0GhW+JxuZjJX2QZpUvyGozuFyUenX04tqMRu8
         qsO/3w1S3Y0zpKiUseiit000BdiwHzv6QL22UadDtk01hw3pZHFV1t93TvPqBucQZFas
         f9V8zOjaXztyXzaK6CF8Lmg+7Fn/uLyA2YlGym7bbbZ4rR6MrwHvel8FCj1O723fNfJL
         sM9LPTXQ/4PJcHHdgwZe4ykbVLzIKAYM3jriIPr42tflUVdhMUfJrR9Byppxg8xaMxkP
         Ol8cHKMnUqdyVG1IZg6IrrGsUEzAuSi5Od8zhI6jb/tsgf2xO+pr2TF3ZLou6qOlVDuk
         b4Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795904700; x=1796509500;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lmz8A8Ly0653hpfgff1noF6lfipSKLOmUqtRuIEFZU4=;
        b=v6o2ls0AgfpJU5z7LoC48qWjffX4h/V0BXCOxlvl0fHlJU7sWxOeDjX+J2TdOlLF6g
         YXVP6WeCjAkQGl3GmbFBMx4a8wWPFE9kIK4NXsrH1Yg3tuJjH9Q3cc2A7gOaIIRxdc5M
         VmlxUdFMZmJGzDqZ4bV7DOCoxoz79WFScqIPdySos6n6qhzLzL89SIdriwV7QnewuFCz
         2JCZDrqmw0ezIECRX0/nabafhDGif02u+ZwgwT9ZPCcDu6vYz2QCiMvjnustI+isKpGC
         b7ojpNfayEf+f2m1KhbHsvJPMzwujQAXytlS0DfGBoTRiD3MkpgdrD/wQckykZ/Zytp0
         CdwA==
X-Forwarded-Encrypted: i=1; AL+hErFfYwiqzdClsjpb+rX/vsYzmMCb999AjVwsIOvkD84phS0xSJ0AQMgfJkFIiRtNC0yHbPoRcTMnbqHcDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9v54AIaxKxsqRqVurV4+rJIcoy1rCbrNAbzhozstX2LfCvzLY7
	3Ttqem+bE1OECmce5+Ban3a0uGoQBbQu9kPAzhkHzMN1UKdVdE/iFw89E7Rjy3jzZww=
X-Gm-Gg: AZFdTZeFqckz3PKapwSILJoAK3FZZ4sFeGIsJY9sxURFXg3/OkF9oNVRBLBFxuK1txV
	01uFbP2foU4fuX7ajfM8eO4gnYEqPuA83A0faAGt7AdqZgMvBmcUjqhqLDT+A6yvCEKmRN+7OKM
	W0qGdTkHbMoFXtV4k0xT7FANRHOmjZrp5nLvjLmyGtcqG2K/dlOEl/Gdz/OIvx4xlq3lkWkLw/3
	p0XWHGWGkKc0u9VaZjY+SRk44sHMHs9AgnbHDheY23JYRWzf3m6iDHvYXpl06KXkx6JnVqHlBDY
	kfqBvVa6defAI3nTitJogHN7xaV8vBZbqJ+wvy+GqEs4n9YN8HHqorS5b9TS9kCrq6/5Z23CIrZ
	r+hXIn9mwLO7zrECYeLzh3Wio3xf97N3nhVO/bn709XBN7UyandcE6P2xNxbuMFlRhdkTabDRsq
	NJd40bx9q1KrsXTrea0GoUesHLXpWa3iJd22wPM266Ytbc30wku/FYlkqT5cDRrXqLMRSIHp2N0
	5SK7ckNo5520pgW3tZWPj2Mg2KLWXfLaNvdHQHmP3NVYcqJIj9xS3VPb9k0/bDz7pkWPSz2zyqJ
	/Ab8ZEUbR81NSo8aUHE3YnKuJxvkojFTFw==
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr175042105e9.33.1795904699525;
        Sat, 28 Nov 2026 14:24:59 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb906635c7sm527689265e9.2.2026.11.28.14.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 14:24:57 -0800 (PST)
Date: Sat, 28 Nov 2026 23:24:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	linux-input@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Takashi Sakamoto <o-takashi@sakamocchi.jp>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Aleksa Savic <savicaleksa83@gmail.com>, 
	linux-kernel@vger.kernel.org, Ping Cheng <ping.cheng@wacom.com>, 
	Jason Gerecke <jason.gerecke@wacom.com>, linux-hwmon@vger.kernel.org, 
	"Christian A. Ehrhardt" <lk@c--e.de>
Subject: Re: [PATCH v1 0/9] HID: Make driver_data in hid_device_id a union
Message-ID: <awtTtfZyz_QjM1bN@monoceros>
References: <cover.1795589119.git.u.kleine-koenig@baylibre.com>
 <CAA6zWZLp998F363tRSwJ1VuS6djfnGqPDDWjXC3o=JvYkCuOAQ@mail.gmail.com>
 <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="z7uvitqvwbnm5fku"
Content-Disposition: inline
In-Reply-To: <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>


--z7uvitqvwbnm5fku
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 0/9] HID: Make driver_data in hid_device_id a union
MIME-Version: 1.0

Hello Guenter,

On Sat, Nov 28, 2026 at 10:50:45AM -0800, Guenter Roeck wrote:
> On 11/25/26 06:23, Pawel Zalewski wrote:
> > For the record I did attempt this in the past [1], this approach was
> > rejected and a series which changes driver_data to be always an
> > integer was created instead [2]. However, I personally much prefer the
> > anonymous union approach, given that it will already be the case in
> > other subsystems. The HID subsystem doesn't need to go its own way and
> > the alternative is slightly uglier in practice (as you end up looking
> > up from tables via an index).

I think pointers for HID devices are a tad uglier compared to other
devices because you can set driver_data using the new_id mechanism. But
I think that's the fault of new_id and I'd consider throwing that out.
(Though Pawel's patch idea to only accept driver data values that
already exist decreases the danger by a big margin. And then pointers
are not worse than enums/integers.)

> > [1] https://lore.kernel.org/linux-input/20260518-mod-devicetable-hid_de=
vice_id-v1-0-a08e3989c283@thegoodpenguin.co.uk/
> > [2] https://lore.kernel.org/linux-input/20260727-mod-devicetable-hid_de=
vice_id-v3-0-980896ca283e@thegoodpenguin.co.uk/
> >=20
> > Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
>=20
> I don't know what happened with that series, but it does miss
> at least the hwmon driver which also uses driver_data as pointer
> (patch 5/9 of this series). Personally I don't really care which
> approach is used, though I do content the notion that using
> driver_data as pointer would be an "offender" (unless one declares
> that the Linux kernel would have more than 500 such "offenders".
>=20
> On as side note, unless I am missing something, it seems to me that
> both series above might miss drivers/hid/hid-steelseries-arctis.c,
> though possibly I misunderstand the code.

I didn't check Pawel's series, but mine has

 drivers/hid/hid-steelseries-arctis.c     |  39 ++-

in the diffstat.

Best regards
Uwe

--z7uvitqvwbnm5fku
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsLVLUACgkQj4D7WH0S
/k7Yhwf/bRF6SfVUPUdv5IDyg5Bvb6/Ge69OBPO7mgBwuzosxAj6t1bpH+KZcG7j
/DPiMUJorGar3/Xg4w7tVAw4Zhr/2sFQilx/eO5bUHYJRNsbGfC7BJTWDUyhg9a6
eifRsOSYNv7HszCKdsMJ9bBpO7X4sqGzIlZqQeE+3Yuv4Zp5aHG67bR5BTMcjtzs
6AkUElI/KGejn1wFID+E7C7pfozFR6NL7MxmLac8nfyTaIBNzUUwDRKz6tYrYgRj
vZnoeM7pvnMo0+jBjc4ww1tqYOgv55CMY4Zs4w9AbS4AX7NLZ/Pm42QfqfQcjIfV
bJovqtgQiqCC3cFmx5Y+6nIuSsvJ4w==
=Opjx
-----END PGP SIGNATURE-----

--z7uvitqvwbnm5fku--
