Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700339;
	b=T+iyZ5Ff4znNGfE2kA9g27e9iCCcThWKT8ly4ebvqgH5h1vwcilhNG6ymT03eAg6O20o
	 H09CrZZBq2DsgCq6of3Mg2e/SImymQt++0yV56S354uIGGfwDtYsyj5OIIIlHTr04h9S+
	 RUo5IHvibbOfgZk+CavLmA1uqyqdbemkLUig5z5Ypg8FfaLdLCgFLTtSOQvLeoUrk1H0u
	 KCIPyh/zLfDd9dE5FYdrHBNsqXNlUInQ0hh6qwf/XC1nrkMZHwWCxOXpxmrQ8go/FwSYa
	 /6aG7x6Og5v4Ryv6foLprh/n7aJf5CZizQ9WD1Z3BV5k4WCicgp94xX+wIinNMj1VeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700339;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pZ3Pt9IJHoPJOZH7w1tXnb0aG9gBivrbvJtXRgithdk=;
	b=ClhroyYyrOSX4nOwe4WJGy9thYaWyNATob066PbvVZzp79txllvuLbfxT/d/o4KUUJ/F
	 w8pmFKbdiDu9AWwykg+4xVoN6FV716MqeiFJ53LOJGKR98z/yVe2AEoGMiIdz5xACmvxd
	 pmXLzDhWCVtCA4kmppJlpGBZzNvEy2g9tPGOrR4pndrLhtwplNH7ScNQgye45bhehRyis
	 xAH/vCXM43CSIj9/VoFKZ+oj+anJFqaag8/oWPHgF8+Fv1YC6IdSw7lXzV+6yfn5uUfvh
	 9EXr7muvJIO2lN3vyjefojYsJ9qKd8KyUnfmkjs3qwQv0vqw8auCbkTvZGXgRsP0+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imHYdAon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343AF606A333
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 17:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imHYdAon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA13D1F000DD
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 17:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700338;
	bh=pZ3Pt9IJHoPJOZH7w1tXnb0aG9gBivrbvJtXRgithdk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=imHYdAon5mXEiBP8RJSvi01lz1IRLLFZf8AF63Z7bBTbfQiClHrD+RTmx1HbsOnlv
	 e7aXPgII6EvgnGOCRoFC+De3Ges+kYBks74OXwqjekbke+26G9S6iujXsS/LaMpdW1
	 C0OrwRAdMhmaSBFhBbsbIIMlQkjqcRSb5sTKTq7s6M6eHxzodOidkwRdaZhReaYEVf
	 KVL5YcQ3SK5wIn+m7lRgX6VyC8JHw4FugZAtXtfuvHt9hmFB0loAof5jxdFjoB9ZHJ
	 a2si7xqMDPEhFJMAjyr6q9iUmmUHZ7yta+xpHymB9ctsdnu2mvQae6O5sGzXAY18k5
	 F2Ry/j8jrV1Jw==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so29010221fa.3
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 09:12:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFU3zns/R9hYLlMfxOV9wywUAjjuClS1sSgq6TcTq7tDH9hNmdMemzTKZxGzkxf7Q9d0pVyVahy9KBt/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzhho+NPS7CWfik0+QS6ZImQWVoTSi6nsGaJI9E/KbFyO4HgxX
	6bLQjhQ5KJnfcjNXo6sPGX+t2p9kiEj15LH21l7PAROx0l3UUAxmspkWmTi2OtwZEnzIVITLybS
	DJyQj5MpabKzrlav4HANloWpK+zhXnlg=
X-Received: by 2002:a2e:9a16:0:b0:3b0:2bbb:e7ee with SMTP id
 38308e7fff4ca-3be72d00153mr5109681fa.6.1797700337543; Sat, 19 Dec 2026
 09:12:17 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218062003.2728167-1-li.richking@gmail.com> <20261218062003.2728167-3-li.richking@gmail.com>
In-Reply-To: <20261218062003.2728167-3-li.richking@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:12:05 +0100
X-Gmail-Original-Message-ID: <CAD++jL=2ETp3Gmw25BHFGVqPJ-GZLCtFZhYN1L86Zic46k9A0g@mail.gmail.com>
X-Gm-Features: Aa3M54qm13U88NphXJXqNdEymtRsXJJZQgy9jmNuFFr-tG9rl0X8xPaOmv_C7ME
Message-ID: <CAD++jL=2ETp3Gmw25BHFGVqPJ-GZLCtFZhYN1L86Zic46k9A0g@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] power: supply: core: Interpolate the last interval
 in power_supply_vbat2ri()
To: Li Ruijian <li.richking@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, linux-pm@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:20=E2=80=AFAM Li Ruijian <li.richking@gmail.com> =
wrote:

> Commit 093d27bb6f2d ("power: supply: core: Fix boundary conditions in
> interpolation") fixed the descending lookup loop in
> power_supply_temp2resist_simple() and power_supply_ocv2cap_simple(),
> which stopped at table_len - 1 and clamped the entire final interval to
> the last row.
>
> power_supply_vbat2ri() still has the same loop bound. Any voltage in
> (vbat2ri[table_len - 1].vbat_uv, vbat2ri[table_len - 2].vbat_uv],
> including the upper endpoint of the last segment, terminates at
> i =3D table_len - 1, sets high =3D low =3D table_len - 1 and returns the =
last
> row without interpolating. On the Samsung EB585157LU charging table,
> 3.65 V returns 565000 uOhm instead of 534500 uOhm between 3.7 V
> (504000 uOhm) and 3.6 V (565000 uOhm).
>
> Search through table_len, clamp at both ends and keep using
> fixp_linear_interpolate().
>
> LLM tooling assisted with the table audit, KUnit test sweep and patch
> drafting.
>
> Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

LGTM, but honestly can not interpret that code in my head.
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
