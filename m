Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929210;
	b=sYbsPiZ+7uqteDFz4yIrJCBmQkn4jtqeOQ09yVSMlqMCyro84VQbXt7MAG8vNhqJ/qRP
	 BvmmiPBwHGcQsPb46izjHnV0/ofBKHsJAka2CQJmg5Nt4HOiWyJdwnBrFxdQds/8H78tl
	 fpoXgdHZFiCDBP/UgigUBV3Ef2eYJueHDyV9E97QTbyrD305QjfESYi12oW2mRqErzgR7
	 j1IRvMkOYjCRQZG32GPei+i2vu70IzLFK971CEOe3CmQedVJXyPufPFoFeCoAM4iNDGxF
	 vNG+Iz4heXxp8xOOx+9Qb7yamFEkdWXU8pP7jfopfMhXmBZnc+HpC6mUiyodOt/SsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929210;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n4Z3uPqY6AipnEEMMh4kilpgiegKd7pommK0tGC5CE4=;
	b=yoDsW64vwMHkHSxdbt9M6FAr73dbiBfOaFqNEC8H3ynyU/YIaU0YIje24R+7/81jZ1kE
	 UaDBT5ckG2hFxN+f6UJqemkDT1aj4pqTnty5JQpxD//Kv3W6VtLMJ6GgvDXpfVvfLvWqn
	 Ji/l/onPkkJwlEbuyIGI1Z6K2vMXKTWqDWhrKhmfRVYpHZ/RjxORTrysyoeAiGHZuExyn
	 XCY4RFxOfwhB9NH8VnA3igKTaAx9t29WK3nGiQf9xm1anhPCYLq6RGFmUPA6HLNfzFJrf
	 Zbnfzp3lD4CTZSRUE/radOMgkr7cUgIP1loJit4+Ru0V+COZiIa5FRmIM7mniPV7ULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWSLXxvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6678606A31A;
	Thu, 10 Dec 2026 19:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWSLXxvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7C5B1F0092B;
	Thu, 10 Dec 2026 19:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929210;
	bh=n4Z3uPqY6AipnEEMMh4kilpgiegKd7pommK0tGC5CE4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nWSLXxvw+wpfIzchkf7FLRjgvzKk97t0EdvkFD3ZzjdfEpnIa2r+rMZhslPoIPx+6
	 7yMCPx3JrLQf4hecl6AwYiLpJ3Kh/Xoq9s4+I3u7gie7ZDd4bXOlXKi28DODKAjFbp
	 GwFmIWaMh7bNRL8CzfRw+5mnWh/tlKaynzHnX2UcIHKn1sD+wPrZbxwKDacDsOcmlU
	 YFfH85HOvhDS6tZu00664MrH9xIiNqdsyRA5eKqeQZM6ZZXUI7oEh2H/U9sEiiXp61
	 Fr0wYwSXlbuTlOrj7W/Rk6uOS24OHmAgDELmV53iFhMZqmb8W0CXgXiUz269+tvGdZ
	 /na9V1h/h9xCg==
Date: Thu, 10 Dec 2026 19:00:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Debjit Ghosh <dghosh@juniper.net>
Cc: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Charles Hsu <ythsu0511@gmail.com>, linux-hwmon@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-doc@vger.kernel.org,
	devicetree@vger.kernel.org, Debjit Ghosh <debjit.ghosh@hpe.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: hwmon: Add mps,mpq8645p compatible
Message-ID: <20261210-sliver-pager-7b4bfb8d8d76@spud>
References: <20261210004134.3463111-1-dghosh@juniper.net>
 <20261210004134.3463111-2-dghosh@juniper.net>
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
	protocol="application/pgp-signature"; boundary="/VYOULMlkylwTuPo"
Content-Disposition: inline
In-Reply-To: <20261210004134.3463111-2-dghosh@juniper.net>

--/VYOULMlkylwTuPo
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 04:41:33PM -0800, Debjit Ghosh wrote:
> From: Debjit Ghosh <debjit.ghosh@hpe.com>
>=20
> Add mps,mpq8645p compatible to documentation.

Please either note why a fallback cannot be used or use one.
pw-bot: changes-requested

Thanks,
Conor.

>=20
> Signed-off-by: Debjit Ghosh <debjit.ghosh@hpe.com>
> ---
> Changes in v2:
> - no change
>=20
>  Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.ya=
ml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> index 6257a8030e53..e592d556ada0 100644
> --- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> @@ -18,6 +18,7 @@ properties:
>        - mps,mpm3695
>        - mps,mpm3695-25
>        - mps,mpm82504
> +      - mps,mpq8645p
>        - mps,mpq8646
>        - mps,mpq8785
> =20
> @@ -48,6 +49,7 @@ allOf:
>            enum:
>              - mps,mpm3695
>              - mps,mpm82504
> +            - mps,mpq8645p
>      then:
>        properties:
>          mps,vout-fb-divider-ratio-permille:
> --=20
> 2.25.1
>=20

--/VYOULMlkylwTuPo
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2tQAKCRB4tDGHoIJi
0o9SAPwLMPj0LYBZsSVZ8zi3tmtulkhLdwk9/+CkoTo2V3q7jQD/QMUs378+xShm
dgv/97tjzN7fIK5k/LQZ23EWu9BpWg0=
=6J3S
-----END PGP SIGNATURE-----

--/VYOULMlkylwTuPo--
