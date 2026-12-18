Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619225;
	b=iWSFZmlqs7TbtTFCkMlXBg1YwGE6/kmymAH7/UlAmtNEwb5lCJ0+rIEE2zpU5aeGIhCY
	 MjspUOJjRykc1HFI+R0IgsHvw22YWswL3KQDMEP8WRYZpyd3nJToSNQhZNYt99A+Xw3dP
	 KK0P2fHA+zyBHU+1LtxNdXKhCahBOT/+XL3VFCKx2YxlQBaQayh/9K2aE2FPsV+RqSBTn
	 LzUcqfKphgBPtZV5CQQT6eFCNetkbQAOGeec8R3y/AjDMOKUDMulrJWueH2RGVJe+ERek
	 4kKLa+MRZuQwAFCYQCY1YfovrVIuJPdjz7mA1muCxwCMnWn6mJZiTN4wgjnnfGz8qAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619225;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EPXNVyN+4/9zkGABLTUwY/kbNtKRhADLX5tshegd+IE=;
	b=yLpCP9L7xZHsqfX/xJxAB5sTT2Jdb6utqcHfhJ4rWaUnZb29nG/I3fyMUpcUyMsaNmH7
	 3kSVYFjLdp2weWzdo1ED3dkeutDrbLV7cSGBlBv4zktBbyPy8/9lY84gVB6AYsCmqduWb
	 e2FgHeFBtcT8m6OoQt2CEdF2OvI4+3CEadq05Dt6kPHo+RyRDeA7nsKDcbxRxES2AjPC5
	 OkcEmR7LUR94hZSowY5KcrOW25XDMRPK3qP8aBDDM1zVq4Q1bdi5ULRXefEyv3B03zB8J
	 7tH4VvtAvW3sQHc1b+fKYhONxOLHKxNjIVi3UBR5PiwnvL/td1ttIwGTrcg5dz7SDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAqwvxnR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29BC606A32D;
	Fri, 18 Dec 2026 18:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RAqwvxnR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A7A1F000D9;
	Fri, 18 Dec 2026 18:40:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619225;
	bh=EPXNVyN+4/9zkGABLTUwY/kbNtKRhADLX5tshegd+IE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RAqwvxnRgJ0CpSoywwvbiu+8zXkVdE3rxlxWpflvfZaoCXkjKNQC7JM1RC9/dWZTc
	 fqLxDz6XLwKR0pm6omadItp6JEehw7Ua3nSbqK5hzSNDgVLUVE8uTD91tJiRhNns0P
	 tFBuFrCaR4UjYR0hjMqJB4oQyplqjUJZ3jriPO1fQs3sa/b5iOaxxVRq99RNmIMfvi
	 Xil89nLII3VfSxKrY1DJZFXolIVm4z7Wta6KXlG8rha0ZqPBGhKOmzIB//Bmi043Bk
	 zuYMU/egalwRskMDA9QmsjboZSp1DERS+teTxYO3UQL+J/06xGl0Aug8av2wkyvu6F
	 YgUcK9wl2DKvw==
Date: Fri, 18 Dec 2026 18:40:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>, devicetree@vger.kernel.org,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH 4/6] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton
 NCT7719W
Message-ID: <20261218-underrate-recolor-670719ed4418@spud>
References: <20261217200924.989903-1-linux@roeck-us.net>
 <20261217200924.989903-5-linux@roeck-us.net>
 <20261217-supernova-matron-2e1f66459910@spud>
 <dd683bff-193f-4a5b-9bba-3f48e5575d8f@roeck-us.net>
 <7e6bb33d-ea84-4c8c-b696-fc84f88c1479@roeck-us.net>
 <20261218-acronym-plenty-0315b3e3f8c8@spud>
 <876ceb94-05de-4e89-a5be-25dc317a1574@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="KbrCQ4H96B1O5qE/"
Content-Disposition: inline
In-Reply-To: <876ceb94-05de-4e89-a5be-25dc317a1574@roeck-us.net>

--KbrCQ4H96B1O5qE/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:38:40AM -0800, Guenter Roeck wrote:
> On 12/18/26 10:22, Conor Dooley wrote:
> > On Thu, Dec 17, 2026 at 02:38:58PM -0800, Guenter Roeck wrote:
> > > On 12/17/26 14:17, Guenter Roeck wrote:
> > > > On 12/17/26 12:31, Conor Dooley wrote:
> > > > > On Thu, Dec 17, 2026 at 12:09:22PM -0800, Guenter Roeck wrote:
> > > > > > Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W =
3-channel
> > > > > > (1 local, 2 remote) thermal sensor, which shares the EMC1403 re=
gister
> > > > > > layout for temperature monitoring, limits, status, and fault re=
porting.
> > > > >=20
> > > > > Please note in your commit message why a fallback compatible is n=
ot
> > > > > suitable, or use one.
> > > > >=20
> > > > > Perhaps this is obvious to you, as a hwmon expert, but not to me!
> > > > >=20
> > > >=20
> > > > Sure, will do.
> > > > Here is the updated (AI generated) commit description.
> > >=20
> > >      Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3=
-channel
> > >      (1 local, 2 remote) thermal sensor, which shares much of the EMC=
1403
> > >      register layout for temperature monitoring, limits, status, and =
fault
> > >      reporting.
> > >=20
> > >      A fallback compatible such as smsc,emc1403 is not suitable becau=
se the
> > >      NCT7719W has incompatible register access and data format differ=
ences:
> >=20
> > FWIW, you could just cut it here, the detail isn't required.
> >=20
>=20
> I just wanted to avoid the "what differences ? Please explain" feedback.
> But, sure, I'll drop the rest.

My (misguided?) policy is taking people at their word when they say it
is different :)
With the note (and with or without the added detail),
Acked-by: Conor Dooley <conor.dooley@microchip.com>

>=20
> Thanks,
> Guenter
>=20
> > Cheers,
> > Conor.
> >=20
> > >      registers 0x03..0x08 (configuration, conversion rate, and local/=
remote 1
> > >      limits) use separate write addresses at 0x09..0x0e (reg + 6), te=
mperature
> > >      and limit values use signed two's complement encoding rather tha=
n unsigned
> > >      format, local temperature is 8-bit only (no 0x29 LSB register), =
hysteresis
> > >      (0x21) is 5-bit (0..31 degrees C) and applies only to critical l=
imits, and
> > >      conversion rates are limited to 0x00..0x08 (up to 16 Hz).
> > >=20
> > > I'll add this in v2 (to be sent after the commit window closes).
> > >=20
> > > Thanks,
> > > Guenter
> > >=20
>=20

--KbrCQ4H96B1O5qE/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV+FQAKCRB4tDGHoIJi
0hyqAP4kRpanMIYxldWfqhLwEsS0pcGnjOvpKxnOZy6LMDp14QEA+OY/rU7/WdeL
X4mbNdQtmVvHQJYTrrI2bUQExnHfnwI=
=50rP
-----END PGP SIGNATURE-----

--KbrCQ4H96B1O5qE/--
