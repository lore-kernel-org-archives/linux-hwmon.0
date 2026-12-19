Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690485;
	b=oajUVgCoDe/vlR3GSUisrLBEPdXFmsKqNW9f7U1ap4b4rtz28T9j0dWF+XbxCRoUKrI0
	 wRDA09i/SO/oLxwlUFgGms/Kq1Ch7bptJNejfVg/Tccrl+xK74Eh+m2K9LSHyf+l9Fbb4
	 PexGVMWg2dyxbuZGmjzyUodcdzzn3Bh++MWGoE/K3qHQo4hDxeih5b77iViiXkGBRx8Ac
	 2HbbBxJtWVBRcyVl2drVtFWXTbmoCEUbzey0dzeMRDuBv8GrH7slcGVpVR4aE3GCCvMih
	 U8eg5PmNDyRH9qQ+3ZcinNS9DU39FIXbAVN20qclmXM9V7LUUDHYrCrtDTqqqZ4pycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HHR4VhDmqEqzi5EKO3m30PepHMRpxhGIL7VdI06Bq6M=;
	b=P6Wd/yLaZarI1iBKXIhSZ6PiZ+VYmFUtX9ZiPh9JeavaCnyICCn1VU0QKOcrtB8Jgx8u
	 xyJ6p4FC3DwMvXsQTrOO03T0MnmApQdi3zFU7DRYZdXcfBGieWGEi2R3/F0R69MfRL2NZ
	 CIdhEELPT2/lX5xpX+bfKQoFacqdkjg2Ulj0HukWLIaTYtZgj9U3QacD6AFjz6mNn+YAt
	 OG0HfuCMvEElpGOYFiyWpLnaqQAjz53wJtgA0uD2tv6RsHKMEpEZW2k3hc+FaCV83RF0P
	 8iDRIB1zADePr1rV4flDH4xaTAcZ+xYOJPHLwf3zTvlCKfxPdF6ApYmA+FhWnaNK6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0jMU4Ut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 869E0606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 14:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0jMU4Ut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137651F000D9;
	Sat, 19 Dec 2026 14:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690485;
	bh=HHR4VhDmqEqzi5EKO3m30PepHMRpxhGIL7VdI06Bq6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A0jMU4UtiGZ+AJXR4CKqm1/ajAMx3/IHq6xNcqTnbl73b6+TVwoBQ/qLqpfsaLS6D
	 JV6YPPhvQR6EiehpcqnfW8G5rFIHLWBe7k7l4IagL0qxeC9HbjqkvHmYcZnsZ4CWa3
	 VA47Zhpp2e+GAnU+I1dL/2SD71MtRHU7gt9x9sqw4UdGjNm+n12mh20iIDJP5Iv4Ys
	 OjGzAQksGMu8RltOGo8JwArRT8m1yyQOwKxuUWVBDc3AgsA0dxgFAHLkkW3HESxjQd
	 Y8+UObM/yk1H7sefoN8UkRo5W0Mz8riwrjrazpvj5N/AUnpnPxHyi3F9AdYHe2ssXN
	 0rQUkz+0vLySg==
Message-ID: <sashiko-outbox-279521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (nct6775) Add ASUS ProArt B850-CREATOR WIFI NEO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jelle van der Waa" <jelle@vdwaa.nl>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261219142549.13871-1-jelle@vdwaa.nl>
References: <20261219142549.13871-1-jelle@vdwaa.nl>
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
Date: Sat, 19 Dec 2026 14:28:04 +0000

> The ASUS ProArt B850-CREATOR WIFI NEO has a NCT6799D compatible chip,
> which is also accessed via ACPI.
>=20
> Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219142549.1387=
1-1-jelle@vdwaa.nl?part=3D1
