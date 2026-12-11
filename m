Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021316;
	b=p9v3qK6k9qo9UjCf/8MWy8QHuwugtFyMTlvQH+A10B1zoaAHFdNwuquLsqKiTk5JyaEL
	 ugtr/vHu7LLHetzSYZKdyrdsy+NJfbT9ZNXEE5oZ5nPeGbwNvjRJ6yQxUlxsnaIo3PzOs
	 2AfTNPfpqKx7MRlVVIEihFqy7kDpMDAR19oOY+v0hSVMdLV5qsxRIWFhzlrmzVcq1UgPe
	 giVrXWRYLJg3ix4mDLhTLEG/gDCsDLzJFyaY5M6CXJoHphJWOlVuNUlErC/ttN+jrruN5
	 os/2RM5sYWvT3LKwfXqmY9FcGX+Tdg0kFToANtp3CKZYwarmBwGsgOqBDf0Yp3rRDaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021316;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PeG3PbnFuh0zYdf5M9AAudzU4wbFdCbU1iRtI3kmTSA=;
	b=li9ETcy3A21Zn9OWxyxcsaJLg+BvO+oE43+d6JBAVrijVhSV/sNY0SXLpsyQolhjsx1E
	 ZrO5j7wc7IyP5Azk01uSi67Ug58u6X61qisHkpum4PwHgyk7XMqw0eAjEzitNhMhtYm0d
	 MMBrVc+LSHaIhBqoMdbESvcBySPAxgDM3fSVSrvpYwjHtKNdYIwaq2yI/2py7zVBuo6Sm
	 sWxLkmrCRZ8qxgbdUoPdk8Dwu0ZegcvE+o7pxqDiFyvcvLgOeAj6igmnThqoA8eFK0bEL
	 yy8z/BnEQbfWMHDRoKsvD/vAmM93Bv6FcxgfG/ZhNkxegm/tTNEaWrcPubFmxMBQ+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+eHQH7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9968606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 20:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V+eHQH7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1D51F01562;
	Fri, 11 Dec 2026 20:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021316;
	bh=PeG3PbnFuh0zYdf5M9AAudzU4wbFdCbU1iRtI3kmTSA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V+eHQH7z1Y8s09WAbDBjM8/Ihrr2IRtdDDAVjhHY8GSSHkL2xjE2zG8F90oBhAP6T
	 UC2bxWmL+hyaQEwRF/QVkwUEQtIZOROQx9dhoFOV5pZ3QJN0L2Nds7BEWCrRQHG3xL
	 gYvqUqPeNi2O8ozoxrmXnS//S+icY0nlH1Xe6ybdfbge66VagSBSwPfRibZkV4+tuR
	 gqVeCdRRoDR6Jww9gZ8JZ77xI8Ren4SS+86pN1dXHoC3271i8G/ht+bGzMmSVJ8Y5s
	 Fl8naAnuUeKmuKS2ciTNnra7docrdT+ku2j8Xk46htbJ/d5OzZ8r+VuIizoPFbmTy5
	 4RutEXSTXzMOg==
Message-ID: <sashiko-outbox-264555@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (adm1029) fix out-of-bounds read of fan_div in
 fan_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ayush Kumar" <ayushkumar2.0ds@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
References: <20261211202751.72157-1-ayushkumar2.0ds@gmail.com>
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
Date: Fri, 11 Dec 2026 20:35:15 +0000

> fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
> which fan_show() uses for data->fan[], a 4-entry array, and also for
> data->fan_div[], which has 2 entries and is the last member of
> struct adm1029_data. Every read of fan1_min or fan2_min with a fan
> reading other than 0 or 255 reads past the end of the driver's data:
>=20
>   UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
>   index 2 is out of range for type 'u8 [2]'
>=20
> and computes the minimum with whatever follows the struct as its
> divisor.
>=20
> The minimums use the divisor of their fan: take fan_div[] modulo its
> size.
>=20
> Found by running the driver against random register contents with
> UBSAN enabled.
>=20
> Tested with the same change on Linux 6.8 against a simulated chip, with
> and without it: UBSAN stays quiet and both minimums are read back. Not
> tested on hardware.
>=20
> The patch was written with the help of an AI coding assistant (Claude),
> which also found the bug with a test harness that runs the driver's
> own source against simulated chips.
>=20
> Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
> Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211202751.7215=
7-1-ayushkumar2.0ds@gmail.com?part=3D1
