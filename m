Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612671;
	b=er22DPeyXLPxz/nn4y5rnoFUB2iWtiSiA7VgHhZRp8o+TMy9QigFePRjKxMC5KqR4FgQ
	 nBnZvQAiuRYJyCjJFr56tUiX8yfuJCp9c7gmFZtVwjRm0CZsGiHzwa4GYOuzHXjy3oRD8
	 9Q2PKbamwF0+tTDV3Z+MgM9jsLtBAHs6oT+8/hEeDV5LRlXG3SizI1aXgf2C10Ms/OBLR
	 fmx3g7nW7nZ+fgSeQluut9zbzIbPcALgqX2XQW2cLOhT1WpSThQxGGb7oCcuGJMMd2KGF
	 ziPiGl+ikO55QHbiDpjz+QoqptYX9cBqSpJvd4sWm8t0gDrOTE/94iJqFVkxBXoJpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gmVDuNyDKM+QkoyS4ilWlgBlVMIcge9LzqLDrwI8zRk=;
	b=KM/NUgO5Jx+2YwUXZ4OcRjttzq3+hkmRp55sQKP23RIco1W/l/3JuTwfhCF6064sNWS6
	 buiJED+c8L7Cc4FJZD0QeY9eBKJrGVqy8HFuhHMxxyGrXbfpxQzpQs22khH2dRsj1OGka
	 yf6AflngYIz/YMt0aYy483A+FWv5vT+DoVr93EJq0r5LDcMuy3JZcSpWioO+4aBARdiYt
	 6le4pEFNfLw9PLK6zZhEl3jeLuf182sky5zuOZDbONxjen5Dxu5DqjF94lK3jeC9bv+Wu
	 B5MV6NZNWx/fYePp1JHEDlJE6ZvwhNPS26cgBlvzFgL7W/DU2NFPqTM0VZb7Z9Urw+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jqGjvgDS;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A8B606A682
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 16:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A8B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jqGjvgDS
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so21719875e9.3
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 08:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797612669; x=1798217469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gmVDuNyDKM+QkoyS4ilWlgBlVMIcge9LzqLDrwI8zRk=;
        b=jqGjvgDSXO4szvsW5UUkZrxjbpyopZ4VdHWSPWV707B0uFMTOi5czXb+UtXssFopW7
         pK3xDJz8nt4jgn0IDagQKeeydTSiBCX04bWQKJ8vwX2B0bQtUmbqgtJ0LfY/n4bY4108
         vQtHLLgCuNSqym0jmnnkellkPsFEj8GvjuAQAfHxDSf2FekdRhqTgi126deBjQMqzGL6
         PYbCiEt8HMbgy+ue6O/1eXdSvuTllfXtKiXmbA4z7yw7vKtwQdcUzXKcTRpOu7swUyfr
         SJPPBW4ASTJ1SZqTYl9joP82VUS77sHDue/O5TS6OFwzyDLGdr9qS8ngyUTkflsCrgOe
         zJPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612669; x=1798217469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gmVDuNyDKM+QkoyS4ilWlgBlVMIcge9LzqLDrwI8zRk=;
        b=v6y0UdbQIyQQDNMT8Jrwco9qBRB5kBFdsX6ayW6NrNcfR7qmbX5Rbt4mW++icOYMxR
         07+EKnDp0QDuQauUA5oeyfqbkPwuAQ2g8LUJSumYSNOn2WF5BZ8nXBtkhSg9EDDg0yb4
         OFn0J7JJpq6QkKClq2iNu3pFBBH7a1oVTLu6sv0jOs3JybXZhE4nMTBu5u3z8oK9wzyO
         wtI2BPve6t7rKyVYH5A5oi3/Hp0HBafL852234kU/HCfFH7L4rEtEND4+6Rk7+6T9eWX
         bJ8UC1EC2jixAHLUIKSuh8rbJxKUKg0cvmrCEIl3blCV3b91nCuul/p9NFqo8EUMu6kc
         coOg==
X-Gm-Message-State: AB4q+uH39Z4atshutFcEI37hQ6JdkmI9ykYGJHX25BJL8+4yDflZSwID
	puago39zeLCtrHXtnA5Q+kiAz5Zz9tJwS6fo0DCXDXarNy8JXPp1jtsA/c+yKx9Ptmo=
X-Gm-Gg: AZFdTZeKvcE/HQ+3NN4GX88s2jSaVxT3Tng8fPzLjsyWT+7MVQniCcfU2NTDQwFxKCL
	BbKQtI0mB8jXXawz3ijTncdxQlnJJzqP9iBS66Ykl1SEI3WKjSF7LFZaEeZ8PWqxaaeGjPn5FN0
	P93eAI1Ps4wvM4t9ymegJjiOBYzilgKi5N6U5anCroi1M3Te9MRbKXUrO5yfUfNFkOH4vABzjDl
	r1W26hbD/hFmrmpvCFGsRwZVTladFCpOkOdkZ0+kIxtPC5LrZZTptLK2E1RRP9CG4UnDA/H5HzW
	X6nAnKl3mb2bCDoNoVCwE0kSzHsRxMPghHIcGS2a5GAhH7Ev+9iJwukEwjElIjqqlCA7Gi+Z5R2
	fYXZEYek/Ye8NaIypCNrmrr3c1458rDk8aon+rp0oEU+jJIKhrJWReEhSa2T3npp0ZOULC9fsK+
	ICDiYPuOyHvsVfRom3qzyiwbbKP6fUDnJw+TNnCTrjNQLmhLU8hJcA9O9EAaHgmc9DclSarT7fF
	1bC0cB2j/GpaYGQiZpSO9WhQWchohYfBQz9Fr9an3WAlGtIL6Su5RSYA1lNJ9vWjGbPedarV7Ul
	7ANDlRELJ4n9Fq6Z9OTRSqOLbsDp7yYBV/5xjlPPv1TOBVjKudo9wmdbwExgOF+3L4paLNNdZ2Z
	/LA/s7HDTrFYFRVTpvwgmiFZzaRITVyz/f+TTGA==
X-Received: by 2002:a05:600c:4e09:b0:4bd:9efd:c3c0 with SMTP id 5b1f17b1804b1-4bd9efdc563mr108624565e9.0.1797612669490;
        Fri, 18 Dec 2026 08:51:09 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a0c3dsm7027235e9.3.2026.12.18.08.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:51:08 -0800 (PST)
Date: Fri, 18 Dec 2026 17:51:05 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 04/20] hwmon: (isl28022) Reference of device table in
 driver struct
Message-ID: <ayVjtwFpFEMKE51h@monoceros>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
 <7b2395dc225c4c37bf8c268560322b404299e5be.1797606280.git.u.kleine-koenig@baylibre.com>
 <sashiko-outbox-278043@kernel.org>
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
	protocol="application/pgp-signature"; boundary="4o6ze7kmekwdyff3"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-278043@kernel.org>


--4o6ze7kmekwdyff3
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 04/20] hwmon: (isl28022) Reference of device table in
 driver struct
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 03:34:26PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] hwmon: (isl28022) missing Fixes trailer for commit 39671a14df4f
> --
>=20
> commit b942b2d48250d79eabd820f4ff44116ae7951824
> Author: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> > hwmon: (isl28022) Reference of device table in driver struct
> >
> > If a driver is loaded due to a given device's compatible, the driver
> > should also match that device. So link the of_device_id table in the
> > driver's driver struct.
> >
> > Signed-off-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>
>=20
> [Severity: Low]
> This fixes an omission from when isl28022_of_match was first added
> without setting .of_match_table on isl28022_driver.  Should this
> include:
>=20
>   Fixes: 39671a14df4f ("hwmon: (isl28022) new driver for ISL28022 power m=
onitor")

I considered that but was unsure about it because i2c drivers (also?)
match via the i2c_device_id table. So I'm not sure how critical that is
and if backporting to stable is sensible.

The reference to 39671a14df4f is the right one if a Fixes: trailer is
deemed sensible. I'd ask Guenter to do the judgement here.

Best regards
Uwe

--4o6ze7kmekwdyff3
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmslZHYACgkQj4D7WH0S
/k6b5Af9FtAsp0rCoVRTuZz8NowPIrOUwRs0uyWiR97qfUXy2bhpj3iKAKn/i1Gz
JAp2F2ypeiNuU6x6Nf3/ovQrcs6litihc2KDFZ0OVeL+PsX2CxVq70HlpuwNMxj3
26pnWP9KCsGpLgaHPrF5Zbzl+OOmplhN6Y8GNA457TTPpWB620DutwGDq7OPZnao
uFSvGNIPuiYiJ42zR8Rq/XRVfbxur8bf89k/xXJFawVgbURhHSo3oTtuDoRd6lXw
Y7mUm2mX+BOYsqj58GzgGzLS+uHBOV0zjRdnLeijSb6sRLvl383UkGlZsA/8Ibf/
wE27uLj/9D0ZIjvUO7KczIoHa97e7g==
=Jgi1
-----END PGP SIGNATURE-----

--4o6ze7kmekwdyff3--
