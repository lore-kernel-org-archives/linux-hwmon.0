Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532483;
	b=dKrqDCUIjqU1Bt3hbeG9663WuerEuK4PgNfKXtGOhzCEjYqhGLBUJ/7cGlna1DAnwLMA
	 /wKUEVhGquq/Z6SK0cd+80NjZaYlU254g8ZG2rh/dw2NQSYInA+2y4UPhZ3jfXom9yBWE
	 +7n6+OKIyoGStP8LxFtjyEnufmVIHSBx5YhuT+HxLrSIKW3CG4krP3GAnuIAt8R0UMH03
	 CjCqu8/BZhLEeKkW2QJ9QR8NGYgFDr2e4ESfrr8nORO0lmNwYD/oYoS6PZH0gGrnVbuew
	 UAnDlMVlgE/0HMLj07FnwPd/pxZjymtjRXgKA8nWfzsZkqKvTQTmHCxKxhP7tnAessw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TYGnATW2+5xHtQzlH0XFXxUVwXaLTHgAbCvMSZaPSt8=;
	b=TOl/iaplQ4czmdEUiO3uGVrUYoGULVVW8Md4ZlF42LBNKlqNf/w+D3YAa7uD+uCYZTax
	 WUZar7CcoS9qF9aqBMVWSHPa086cKH0ye4lTDRdvmD8oOp8FKQewhhnHL0VaRQM2VOTQG
	 ke+sLsV2z9kLJCl3GQyIcl3bO4v4YjPn4YBrjm7fF9LSUkIntlUeNGnrrVV77W9pvAeKB
	 kn6+q882+D88zeQU9v8BYTRZoXQq5yEO/eEwE9irO2tO8eiUVidc7yEjbhkCGeMYyrqff
	 UpLiEOdt52oJfzVOEV7HmBHSmlLkdcppROdYx6kL1oz53ONFqgDfU2ziqY1jhxFIiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN9lsTlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4224A606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 18:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PN9lsTlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCB31F000DA;
	Thu, 17 Dec 2026 18:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532483;
	bh=TYGnATW2+5xHtQzlH0XFXxUVwXaLTHgAbCvMSZaPSt8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PN9lsTlX+3bG4rvsqVnfWzzc+VD50pJkaL8JYWmuPChGEPHk7CWm5I2yOXO2oVD6x
	 CT73T8ZI1fggkeS0OJsH56cZeWGX8Rjlp7DhSUTQsRVu6OX9eIY/b3mVIOVzQK+20+
	 3/1/2pC6xvzkK1S1DYcb6pGAPzpEqKjpnOZvQ3sJuANTnNBF6A0vHz3M8O/HlxJwIJ
	 NV6iY9cYHlh35vY75RQZXQXDdvwunvWO3KLg9CONSkHPH6bRbOSONfv/tUgUQYOfvY
	 GIbP0DrgJ6vQ0TVR4b5AoyeloFDxMhJFXHPOjKY9gm4VeX8N5/wVlir2LbYltOrxp5
	 Pu7JBGyRLpSRQ==
Message-ID: <sashiko-outbox-275926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (aquacomputer_d5next) Add support for D5 Next
 flow sensor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Richard Ahlquist" <rahlquist@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261217182759.304303-1-rahlquist@gmail.com>
References: <20261217182759.304303-1-rahlquist@gmail.com>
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
Date: Thu, 17 Dec 2026 18:34:42 +0000

> From: Sergiusz Michalik <indivisus@gmail.com>
>=20
> The D5 Next pump can have a flow sensor connected to its fan header.
> Expose its flow speed reading as a fan input, in dL/h, consistent with
> the other Aquacomputer flow sensors supported by this driver.
>=20
> Signed-off-by: Sergiusz Michalik <indivisus@gmail.com>
> Signed-off-by: Richard Ahlquist <rahlquist@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217182759.3043=
03-1-rahlquist@gmail.com?part=3D1
