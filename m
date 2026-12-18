Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618159;
	b=TCe+VXHO64nfPSal2E767Moxb7ftdMWKTaxJr3B7rEdmj3lnAOqu0IWTDtZXy2OPHtVl
	 gsV2s/jUgoG+vJPle+XUiSSSRJm4Y4UGjj9TfT7WLD7e8v2cB+/aKWLpWku2CMAo0e3KG
	 HUmN7NU8n5MCHncTiY5ZZWspzutKVR2OVUrsAwPfD6YBp3wJGYYn4OwmcndORuyQbgBuc
	 mkrXW/piyf17CT+B/0ahvHz6XPSJq2VMazFatNe4bPNxDzDKskTeWXm+J+miTBziWHEeV
	 2U2w1R3RXkDzaKPvIUfHOARUEtFD6kkifLrmV5SZ+btt4TtQRb5dP/oWqiuECVVs3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618159;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kypt0eXZoOjPXFqBrD9e0y9z8xr0JGOg4rQRCYHCoCM=;
	b=3af3zkpeZ0aFi2lIfNsMSmGGYMMiTfeo/W2/eSKUQj9hhC5jBRaoxJ/O/dHvt4plEXYt
	 DNi+GFPRRjs5o0P0eU3wofG075WWveJ3D2YA5sj43cHsNdpc4vVGMAj16O9dpM9hiixnf
	 cPM0WS/0uSY66dYBy93Dm5QX4/rVCrPJuafKEEqiCwIC6gEoAWnwGs8qx6RI6WmHHNzit
	 ZcsYtGwNOKg9IJNbmxS5oVDL0hfqT+6HIDW9n3t6XiarGjBm4FWv7eItyQ8QMWnMDxRE/
	 +nf7v2qvgpRDNT2wyvc6jwUJVvgXsR7L219jUSqbb8zrbcCSuRh3WLMzkRNyOUp9tTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JCBILvB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A06606A331;
	Fri, 18 Dec 2026 18:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCBILvB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06F001F000DB;
	Fri, 18 Dec 2026 18:22:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618159;
	bh=kypt0eXZoOjPXFqBrD9e0y9z8xr0JGOg4rQRCYHCoCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JCBILvB/1lOiXn10/IIrzFeNzq+UR4N+avfe9xh893gJQcEKEUXkdpHkPNWMS6f5U
	 lS90H1bIj7R/6Qgpiv8bbCsW8eDOiKr2Zqa1Ogy50ILWSoQ4f4lIsAxRIIsMwWfjbY
	 qfivD1u33FBZr06CVVPVy8Ig2cIdxy0TjUDzm3w4tbP6/pBEVjKdvF5WeCRFb/qcUN
	 IHxn0b+zQe5c92cSrwbwIg7Qq3X8E77vfGgzrsWWwzVRMkcr+pSNjuiQ/+XEoAp8ox
	 d+YGQrcQuyv5fVo9hHQakZZnRmdQGYez9dSHrNwdmQ3+6p4cs597cCHIKkWaqQteo2
	 D0B4yoTjtSrlg==
Date: Fri, 18 Dec 2026 18:22:35 +0000
From: Conor Dooley <conor@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton
 NCT7719W
Message-ID: <20261218-acronym-plenty-0315b3e3f8c8@spud>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-5-linux@roeck-us.net>
 <20261217-supernova-matron-2e1f66459910@spud>
 <dd683bff-193f-4a5b-9bba-3f48e5575d8f@roeck-us.net>
 <7e6bb33d-ea84-4c8c-b696-fc84f88c1479@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="8zXnUtWh96A5rhTs"
Content-Disposition: inline
In-Reply-To: <7e6bb33d-ea84-4c8c-b696-fc84f88c1479@roeck-us.net>

--8zXnUtWh96A5rhTs
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 02:38:58PM -0800, Guenter Roeck wrote:
> On 12/17/26 14:17, Guenter Roeck wrote:
> > On 12/17/26 12:31, Conor Dooley wrote:
> > > On Thu, Dec 17, 2026 at 12:09:22PM -0800, Guenter Roeck wrote:
> > > > Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-ch=
annel
> > > > (1 local, 2 remote) thermal sensor, which shares the EMC1403 regist=
er
> > > > layout for temperature monitoring, limits, status, and fault report=
ing.
> > >=20
> > > Please note in your commit message why a fallback compatible is not
> > > suitable, or use one.
> > >=20
> > > Perhaps this is obvious to you, as a hwmon expert, but not to me!
> > >=20
> >=20
> > Sure, will do.
> > Here is the updated (AI generated) commit description.
>=20
>     Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-chan=
nel
>     (1 local, 2 remote) thermal sensor, which shares much of the EMC1403
>     register layout for temperature monitoring, limits, status, and fault
>     reporting.
>=20
>     A fallback compatible such as smsc,emc1403 is not suitable because the
>     NCT7719W has incompatible register access and data format differences:

FWIW, you could just cut it here, the detail isn't required.

Cheers,
Conor.

>     registers 0x03..0x08 (configuration, conversion rate, and local/remot=
e 1
>     limits) use separate write addresses at 0x09..0x0e (reg + 6), tempera=
ture
>     and limit values use signed two's complement encoding rather than uns=
igned
>     format, local temperature is 8-bit only (no 0x29 LSB register), hyste=
resis
>     (0x21) is 5-bit (0..31 degrees C) and applies only to critical limits=
, and
>     conversion rates are limited to 0x00..0x08 (up to 16 Hz).
>=20
> I'll add this in v2 (to be sent after the commit window closes).
>=20
> Thanks,
> Guenter
>=20

--8zXnUtWh96A5rhTs
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV56wAKCRB4tDGHoIJi
0s77APwP1OpDvL6Fw66An6oKH8R21+OmGs6q5kjXAwMNGCMI5QEAj5LII1WfGPsW
y+ElcMfD7e5Zr2vuVpw6SyuHhAKoUwg=
=n+Wu
-----END PGP SIGNATURE-----

--8zXnUtWh96A5rhTs--
