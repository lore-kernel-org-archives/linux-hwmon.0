Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853667;
	b=S4QLOItsfQMqaAXMSwFLWUpwipVScUZPuZcFPMsvAzor4eV2D5yg/nHjdTrhCjViDfr1
	 ymua4KMBDKgkh4V3ie8zTNyaGkOdsfNrI8+AjUXDoFVWJgJ5UgE7eGX5FD3dtrfIypAxo
	 rjfkR18BIjMLxhMkdZQc+eiyHq3furjXQLhys75f5wN2tOmgD8bfJoo0eU/0oNnKrrn/6
	 pcqrwLHdtTqDohXQd9dXfcqd88cUJXHjVrfUYK2cyNPUGQCiC7wVXmy19ge0tGDh0CK6M
	 cRp71DEqtkJzUfQD/kR1Xupo7aZ5MIBTTu+45TaXZ6TjlMLnhL0sGipy/2e9F1Ngn3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853667;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RRf0IbRv9BmsJfpQTAKvMorrxKQe7XMgDV151PRtfvA=;
	b=lGRu/9htiOaic3zny8zix+ePlhOnJRPYv5eH9PlNhsTaHFy1tKOv+Onhe2I68KM7z1VA
	 SzMyWlh6dgTx6X//D0SIkeWFow03CtS/tGwG6Yrqtncmk+JjUb0zlsfnBcJknI7WlyrF+
	 E5EyG+6wwO93AQTPQQ/ybZWZQzJB+X0QKq9ZE2z6Mk6r0sZ1yd13ZHgW4Qul7yPl0qMfk
	 3FUBGaH6FHhSbasw2eZQ1gEV6nDF+71tbMmrFbWpqKWoC1f2ij6q36BQfPK7xTv84ZZdl
	 5TxJGsGJjvgMUaxYJUDI2ui2rkbnVAQUFnN7Wokw+AMWXtoYoQjK2T5rdPWjIIFOReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7aqmFi0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 374F7606A31A;
	Mon, 21 Dec 2026 11:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R7aqmFi0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4EE1F000D9;
	Mon, 21 Dec 2026 11:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797853666;
	bh=RRf0IbRv9BmsJfpQTAKvMorrxKQe7XMgDV151PRtfvA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=R7aqmFi0vl9uz+cn+k6bz8A1SxLrhYi8gV0hjXpCeUakN1eRBEnsDg2z0Zn9UcU2L
	 uwFh7DMb2sKJB8sTypiVzNBIAzSbqHyrOzB6qw/ccP0qenVNqtcLw3NfLXJ1yJ/pTN
	 SGpRVbhwU9iumPnWsO6v015HKQcTwi54mVLE1y5GrrcmFKCaGstUkObypkTM2ywhtB
	 1wDt3j4P1f+gZohQAJbCQ8togrrWLDe+t2oEvclAGzsyJpByZXvpZqsCjUeny4QjQ/
	 gwen22Ny2hemm2cUF6oWJwAdDJbdaZVEc6i6qzirMx7QFFt+32rvZo4/hojIOsGTKk
	 FefeKQOgsb8nA==
Date: Mon, 21 Dec 2026 12:47:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Michiel van Beers <michielvanbeers@gmail.com>
Cc: Andreas Kemnade <andreas@kemnade.info>, 
	Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Pablo Mazzini <pmazzini@gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
Message-ID: <20261221-determined-elusive-smilodon-b91bcb@quoll>
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com>
 <20261218162238.765007e8@kemnade.info>
 <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com>

On Fri, Dec 18, 2026 at 08:12:50PM +0100, Michiel van Beers wrote:
> On Fri, Dec 18, 2026 at 4:22=E2=80=AFPM Andreas Kemnade <andreas@kemnade.=
info> wrote:
> > it is hardwired internally, what about just adding .desc.supply_name
> > to the driver?
>=20
> max17135_vcom_desc in patch 2 has .supply_name =3D "vposneg". My board
> names the rails "epd_vposneg" and "epd_vcom", so the lookup by name
> fails and vcom gets the dummy regulator as its supply, without an
> error.

I still don't get why do you need to express internal supply
dependencies. I don't see DTS, so tricky to judge overall usage of it.

Best regards,
Krzysztof

