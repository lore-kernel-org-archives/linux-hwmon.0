Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624997;
	b=c0PO5iyEQnZrYtzlRdmpUSmpDKadgQfMP153822UBQChtWgsUHAAkovvTMdl/mOzP6Zo
	 JWaVArXdvrezrQ9BPPF+n/LPor3pWqzSpGfiFJnQpWTXYre4SvaYhQZ80LO5neBdx66r2
	 d1Dw/uIS6W2dTZvIWvpVOHoh7y/RgyTpWgUcZXok+ey5BLdoJhGlyQtKDv2lmJFDQBq8o
	 5VwF0slQuQ7TGEtgVbihdcWumPhhvgguLjLJqqvv6paLRGqdRBDCXEroNSakJc4E0NQtv
	 8Uzwr/AtVSWMFqotMrnw7H4eaMILWfvJ5Dll10t1SSgVAsH4jGuJlqs8IobnhSJuoag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624997;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2osZkJeTn/25Lh7mSv6ceIUQZQlAL+XdGOW++2kKHcY=;
	b=TcdJUawdYaPN59g+duEy73GsrjahMEqA63Ubek9JX7pCI9IUZykxIdF3gapt9xta0VCo
	 YsnTn1UXoaxsYaApuUTfm0Vlu450smSt60LloU8t2tifW9UBE8jnO4E5KtwjqYtIq2ajv
	 pTBAlKY+fWihSj1a8vt8berMX1MKANlOiPyI03+WC22xQrCe9hXWqMicb2YBRG58orv6V
	 7kBw9KN9FVhrlp81mez5aK2hejwvyaVlmYk2+0FlwP5B+WpBU0PLHRmaFup7I3AS/92p2
	 i+XgMRphmkNoroZifOFhPtvQW7MGb5wlYjtft63ctyWC8/pfNPPEUrvhp5JrrDVld+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTi46uHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3314606A31D
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTi46uHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC151F0093B;
	Mon,  7 Dec 2026 06:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624997;
	bh=2osZkJeTn/25Lh7mSv6ceIUQZQlAL+XdGOW++2kKHcY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XTi46uHyiReAML1HL2UAu3yGjGE0+OuYROVbI/sivbvylswoksRx0s+fkULwKnwKa
	 Xsr4+u21O1PYczaLujdAjAtGdJbFZtRQgYU/juG0sF0aF+1gbyepeA0gh2BMmUSByq
	 cvJrMr3A08tQa8Mcaunc8PQ4LLbf4XIBXm59EDEvf8ph6CgNa/topdCLIQZxIpBbOy
	 jZMJU/nSS3GiNsiYLizDeGuYWg1H5eiJqSj8rXEPA70KCgjFUyePCk/Wdkpvk2UBFZ
	 fqidPHD2ZLrW6grHlcFWqKW/rWTMBHzxF1T70A/BOjUxu824eTG/EysxQhwiZNfpYk
	 UiBFVrzjdHiuw==
Message-ID: <sashiko-outbox-253404@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
Reply-To: sashiko-reviews@lists.linux.dev
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
References: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:29:56 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> Core temp_data pointers are kept in pdata->core_data[], and each core
> takes a slot from an IDA bounded by the array size. The number of cores
> isn't known when the array is allocated, so its size has to be a safe
> upper bound.
>=20
> The array is only used to find a core's temp_data when a CPU goes
> offline. Put core temp_data on a list in platform_data instead, and
> drop the array, the IDA and nr_cores. With index gone, add is_pkg_data
> to mark the package temp_data.
>=20
> No functional change intended.
>=20
> Suggested-by: Guenter Roeck <linux@roeck-us.net>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-coretemp-c=
ore-list-v1-1-f8a8a5cf1dea@gmail.com?part=3D1
