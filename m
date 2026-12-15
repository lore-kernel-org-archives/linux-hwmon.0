Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351731;
	b=pNkDIx39CoZ1f/P0ov9PGj6O5pjaCBqK1GuHlK4iRzmZRd5tPR3y8xisJz9I4sz5Wbwv
	 /TlH95z9j138fRfQMBs6GXg266fYkP9Tn25m1WUPgB4+apHhZZE30QuG22w2UaFvzFpmB
	 k0nvUwZeS8vb0BerrCDfsQhKwWLWifws1vTC4mjmbArw5W0LRFZm48Ee6bbnkFvHT9sxG
	 /LLOnsa5XWy7lpFNFivdYBmZBv9ksrYMasE2ZlqZxcEiCjZVkoNXJXEZ035eqgemGo7BR
	 TY65/2UXmU20d7JSs1KtDixdjx+LHD3W78jarXBnzCszesNHWYEWGYPmPTMT3p6dyLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351731;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=XM0z+5kKT191ncSL+9pbONo67GVKktsb0S2c/1ixT4A=;
	b=mvYeHTSNIzg0vhyntSxwg9shKbfCSjCwsyMRFtylAVHlrxl+jqUxdWTYMyHpYRCrHLMW
	 1zUXK0VcQbzVrk7t77alCLjAw73mcjSATittGGRgqAfPwCtb2UebzuUhuql07ISyEY+/w
	 ZZ5mRAAL1l4uPuL9Tm9axSi62+4skjYXtgT6tS9mFTArdEBQ2fMlF72GxXpcIiXtK5ppA
	 bQkfL8FefIlLYa4ECWj+1Vt/nL/5HSIhj8Qe9dR4/pLu00Oq4BkoHc637NXkJBYpdYo3+
	 8IADYusymbJAIaPsR9izkBMlxiONCS9rOZYnMtxTDd43OA6qpveXF/BBHY5yIQqgBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nop3IfJK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 450DD606A31D;
	Tue, 15 Dec 2026 16:22:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nop3IfJK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0078B1F00936;
	Tue, 15 Dec 2026 16:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351730;
	bh=XM0z+5kKT191ncSL+9pbONo67GVKktsb0S2c/1ixT4A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nop3IfJKtJ3T1bj4sftisbxukwI3ZqnnJXJZfbmeTdBOR1bcmOYjsonDbNv0vvK3V
	 0kCYIF/p7HS6K4FDa8qSWQEyXd2k5f0UMiDduEnKHbarZ527j+t3/sUEv/epj4Iui/
	 8ENe6eHUix40QL2Fm4ne36EnzSYsRcAk+vfbP8Dn3NFDw+6gMpTvOLcNicLk5QiHgW
	 K7qcNaOZ+A5J7/keDbHIw8Q8KVsY2CxrfUbbeAbZ0dI5rR246oS2HsdPNhG2Z0KwQE
	 rHfVnLDHjSOWD0cWW2hvUOP4ZsaMZCAQVKDGFMfApRYFwfDO3AAp9le/TuoXXx2+7U
	 JT5TDvliN9Ktw==
Date: Tue, 15 Dec 2026 16:22:05 +0000
From: Mark Brown <broonie@kernel.org>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org, Andreas Kemnade <andreas@kemnade.info>,
	Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
Message-ID: <173ea4ed-5c81-464a-857b-cc5017c01dac@sirena.org.uk>
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com>
 <179685379814.65207.2456386783788588697.b4-review@b4>
 <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="MMGqZqUVXbaZzrCq"
Content-Disposition: inline
In-Reply-To: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
X-Cookie: Slow day.  Practice crawling.


--MMGqZqUVXbaZzrCq
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sat, Dec 12, 2026 at 04:06:10PM +0100, Michiel van Beers wrote:
> On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:

> > > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > > + return -EINVAL;

> > Should be -ENODATA (see set_machine_constraints()).

> I suggest dropping the calibration check altogether in v3. I reviewed
> how tps65185, fp9931 and sy7636a handle VCOM enable: none of them

> Is that acceptable?

That's fine.

--MMGqZqUVXbaZzrCq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshaSwACgkQJNaLcl1U
h9CwDgf+LyYA6khi5E0w7tG+3DmxKyk/IQH40vOgeHnMhj/7r25lBZbEbzORCIfF
3Ix+FYgqR/Kwssj0QdXMeX9kNgggDw+M9qR6I1wEjziRfb5ReAOy/w6sEkWMMWn7
mkTlv3yg8nJsAtM4HMacA/qiiB6/dIfmw5aRTbVcvuCBN9n+a9rKs3+XQWQcm03z
slZmVFLQ7zdr7pE+3ZMZaMHxPXcQk9S0Ppd2v11K/NHzYB8yhbjM/jrzGXe6rIhv
p2Tuqh+dNWDVe31hBsyzJIlG7Evw3TMZ9St1pCId3Jqx9VB2Hkcf4CVA3ozjaAQV
9TWxaR0XWl88Xmal55vOfNlknyH9PA==
=6HYZ
-----END PGP SIGNATURE-----

--MMGqZqUVXbaZzrCq--
