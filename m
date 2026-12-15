Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304870;
	b=Dk8wpasPwywPuZFVfIgWElKJYJQZXVI4H6RLTQDqWeCUuhIJ124gSrdkxmK9dGar3fQk
	 9323wAgrlxu61qIcgL5NU4R8fR4EIwXivLkdHSyPSx+82jykLS+z9cqCXvOFtq6qZfIcE
	 +cVheCn4qYbkWBLE0dUTVIKC3FggDVW9ltuPXh9CVNjxsR0mmk0+0k+n3uVFZrl9HEWyl
	 6E1nBbXThQq9tYuNAEF1NKMdiGosfAf4/kocVUsWv3z+pSNgyI5LoUEiGFImPVO5JB5Wv
	 leIIjCUd9eBgtooIxsidNEGJ77ea7kH24n1Gk3GZ6tBnqHYIElaNXLHLNdyOSJ55eLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304870;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/mLYxQz3lbVsDm5b1jiZUErkIJZVPsHx8qJ/oSxpVT4=;
	b=LZyKfoC5G41XV7kozAyfDxuyln6z2tPNxQ6Z9amR1eXY/hxZopBhRoX5b27MPos1Ve0+
	 MKtLHodLCxwDfh/fWl5K/eHxoLYLWiXYB5MUMOcDpoXwnDXB/mdO+/8avl8MKqMVy+EIh
	 8bv7NIzS5RMtTeCsp/uIsQfahmzIX62VXC7TJPuM0J2Jy6d+qhpDU5TZo8DFNZIl81bvt
	 MSsYqzs4C4CS5RdNEM46FqscEXeJrNrUdvmb19piYqbDwT9z6NsZng0YxnbGcqGfiZdPV
	 8U2rS9VmlozeiziHMoHcq2kNJ1Xx65fIv/mnPwseDuvBBVlem+5TSKkvOd3XkMfcaJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqTye5QF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F14606A31D;
	Tue, 15 Dec 2026 03:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqTye5QF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0FF1F00936;
	Tue, 15 Dec 2026 03:21:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304870;
	bh=/mLYxQz3lbVsDm5b1jiZUErkIJZVPsHx8qJ/oSxpVT4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LqTye5QF239mZNZdHfnWzDNvDcYpjdUQjlp5YqGKNjxJYkAc7MmSt4c8ETfLJHefw
	 OOQlGw9rn2vQncCUocwn2LQ9oiTOg+3ebDaykMtGVr/lcg9Bb/qBoJe93dO/Y2MzqP
	 aXjI/Hlr9g0/UXRGQnuqp3ra/vPaEQloer01f/FMNSQekAHuBrf4EuEkchiJtqImxs
	 uV7mKSE84QGGztJ5F+g7AAtnL6wuCfzNcDjH6Hpa20Bf4H9A64kT/I01BxZr36glg/
	 5i6mvOGmxgxhnzfdfBCHS+mqtZY+EYzCE2XNmlWFzhPs4H529pvTHAE37pmhA+9XyP
	 4/48OOIAxWrBw==
Message-ID: <sashiko-outbox-269912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: hwmon: Add MPS mpq8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215031254.1532369-1-wenswang@yeah.net>
References: <20261215031056.1532069-1-wenswang@yeah.net>
 <20261215031254.1532369-1-wenswang@yeah.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 03:21:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: mpq8785: missing allOf limit for mps,mpq8746
--

commit f1f93c3c7c8c3c94f605b09314929eea6f67551c
Author: Wensheng Wang <wenswang@yeah.net>

dt-bindings: hwmon: Add MPS mpq8746

This commit adds the mps,mpq8746 compatible string to the MPS mpq8785
PMBus voltage regulator device tree binding.

> diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.ya=
ml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> index d7a32fb3b7af6..e4b46ba0a250e 100644
> --- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> @@ -19,6 +19,7 @@ properties:
>        - mps,mpm3695-25
>        - mps,mpm82504
>        - mps,mpq8646
> +      - mps,mpq8746
>        - mps,mpq8785
> =20
>    reg:

[Severity: Low]
Should mps,mpq8746 also be added to the allOf block that caps
mps,vout-fb-divider-ratio-permille at 2047 alongside mps,mpq8646 and
mps,mpq8785?

Without that entry, mps,mpq8746 falls through to the top-level maximum of
4095, while commit "hwmon: (pmbus/mpq8785) Add support for MPQ8746" sets
voltage_scale_loop_max_val[mpq8746] to GENMASK(10, 0) (2047).  As a
result, values from 2048 to 4095 pass schema validation and then fail
with -EINVAL during mpq8785_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215031056.1532=
069-1-wenswang@yeah.net?part=3D1
