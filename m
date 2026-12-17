Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797539498;
	b=IVM9Ubun0uy5/9x/XhaVuPTex3v4HL8U8caXPMpxnHsBxRw9KuoOBlanROjfnLV8mhRc
	 Q7xokogioT3G4+/fJ/HQeXGPJbYcIi+hTO6gx5x2OtUBjsOq998iSyxxWWeGhSh+0amCh
	 ATV0RKkQEK+9Zym0CyW25yoTm1iBESxPH10Fx9TJ8WZAxtPt/s2gaR+DfBVzrD+Yk/mgo
	 Ua+vq3fnMu+twgCUjyvYoz16/qRVIQ3NvYAImQiqTFCr+mdjZ2lyFHRvS5bw8SkJn360y
	 ly9kuJ2JQ9bNARBwsvqWaQU6kYLP8zWFK98boM+Oqu/lzKHHfp8bnWtxrVUylBP61Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539498;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fc5tSIMJDbMpxeeLLwnp8SeFKaoEHjdUP+ZkUMKYAQA=;
	b=mExl9lZrZC5xhAERaS9tiGHSJ83E2tyPnnnfAs0Hzpuxh+gquCvLzfk82N58VsNsVqwn
	 KS8JEjaetROeZA/CfCSyWblVd95CUgwTuV53kO9gsBt/RHquYKX6e3spadqgsWAEFaBvq
	 ywsAfidNBq1t5jTDvjs0M/i+03MIy+y5Mv/DSHBwRUUOOb+G/BXiGHwhah+oMdOk/dlS4
	 0vnFKCptEgbNS5eQI/Mahv9u21mv/XzL/yK0pD0YwLxmqueB5V2Brie6oKi7zfLxDUAS0
	 DemO3OC5Ob/Atpa+Z2zQLM2JcWMp5FXPjoLWgvGGJ+7YzXXqJw16K/6T8LodFH6ipRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQZrxuyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 038CF606A323;
	Thu, 17 Dec 2026 20:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQZrxuyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF4D51F000D9;
	Thu, 17 Dec 2026 20:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539497;
	bh=fc5tSIMJDbMpxeeLLwnp8SeFKaoEHjdUP+ZkUMKYAQA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SQZrxuyfJwfsv/IyyqvdaWWgEp7yUcvhOPM03U2aeUkk2cWW8xXLg06G9p+Y8uIar
	 DpjkpJ9p2dtIp3vgosWRYJq1jWisdYLDxIccq9eyvkS0g9JcanfxeBDUJBih1AVR/7
	 nmPSmjz/hL8luJxBnvBZF1YC6jJ0xHwm5yKKwsa3mOqRtp+OpXmBAxPXaE+b82z2Rg
	 AtsfDkJI8BrMgzRIJkvl/iKHAmNbFq6BN1IvGqDbxoxFXFCIxQcdaGy1SYoCoKiWwX
	 CKPPnKxWAhjXnUlLJDG2zAKyUFzV6xcPIXwtaTwO0KktAupGADxWNTVBMP2bU6scnQ
	 cHzfWXzBlE41Q==
Date: Thu, 17 Dec 2026 20:31:33 +0000
From: Conor Dooley <conor@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton
 NCT7719W
Message-ID: <20261217-supernova-matron-2e1f66459910@spud>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-5-linux@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="hKvIOMoCaiSUTtR6"
Content-Disposition: inline
In-Reply-To: <20261217200924.989903-5-linux@roeck-us.net>

--hKvIOMoCaiSUTtR6
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:09:22PM -0800, Guenter Roeck wrote:
> Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
> (1 local, 2 remote) thermal sensor, which shares the EMC1403 register
> layout for temperature monitoring, limits, status, and fault reporting.

Please note in your commit message why a fallback compatible is not
suitable, or use one.

Perhaps this is obvious to you, as a hwmon expert, but not to me!

pw-bot: changes-requested

Thanks,
Conor.

>=20
> Cc: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> Signed-off-by: Guenter Roeck <linux@roeck-us.net>
> ---
>  Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml b/=
Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
> index d7873a37c329..124df07ec3b0 100644
> --- a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
> @@ -4,7 +4,7 @@
>  $id: http://devicetree.org/schemas/hwmon/smsc,emc1403.yaml#
>  $schema: http://devicetree.org/meta-schemas/core.yaml#
> =20
> -title: SMSC EMC1402/1403/1404/1428 thermal sensors
> +title: SMSC EMC1402/1403/1404/1428 and compatible thermal sensors
> =20
>  maintainers:
>    - Svyatoslav Ryhel <clamor95@gmail.com>
> @@ -13,6 +13,7 @@ properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - nuvoton,nct7719
>            - smsc,emc1402
>            - smsc,emc1403
>            - smsc,emc1404
> @@ -104,6 +105,7 @@ allOf:
>          compatible:
>            contains:
>              enum:
> +              - nuvoton,nct7719
>                - smsc,emc1403
>      then:
>        patternProperties:
> --=20
> 2.45.2
>=20
>=20

--hKvIOMoCaiSUTtR6
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRGpQAKCRB4tDGHoIJi
0l+PAQCPTvWfQGEtrCW8SOUinhHKTKirZ63ngx9P3lWhpxCgPgEAoRqKWyiXSLFX
QZuXFxdP3LGft1Y7pXFWH6SO6d06xw4=
=cN2q
-----END PGP SIGNATURE-----

--hKvIOMoCaiSUTtR6--
