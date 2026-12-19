Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700282;
	b=HB5YWivnLBflkFr9zX6Ty5zUoSkWQhaisIIEwmABGZTW8mwMAbTq2JNIl2f/RAcBkTGm
	 T6JWveHqPAs49Kk/+5x+DlO95FBCGJBE+tKrPirQHmqv5xAycp+JP/FzQ+lnOnaK6i1Xr
	 HT0p/EHR43rrNzmBn660AEBStSsqF7/RaIrAoXwwwg+V+2A2tGgD6D5vLnBntJ5AMj1jH
	 seNOY8Yz2xLPmzTtrE+g6XfanoqEpdSTH6Tgoe4etxOrSFW/ZPa0BLACLoxGH+ej+8gkw
	 GXKwf0U0yAVEhtpDMjuTzoDAc1Mi9dPQ8WWqsX8vxn34F59domTRjZEHTsVUgXkP7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700282;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kzwuRYogR1Hnr7bpsrFVtmjWWmlaoJuVrA/+/6q9PKI=;
	b=x4ZUwle5pgJsf8sXMriFhdu/u7gw+bSmRhcoo5+IIP3G2ua2aK+lcx7B8ToBm9ajcDy0
	 +y1G/84wRCNl3kR/sUC0omCTvGWwfhX8qmd/azYns5RnVqGPcVTatRSA2WO3o6Ilv/s7u
	 jYEOZvoz4pB17mcqsJAn74JT3u0creNkxjpB3z+oafIndU8oUY5C0SwJm6n8rOoGHTiQf
	 m2l1NgF3h2H/IhSVyD2GQcExrEzy3zqn9ZCzUnHn458NosHLK51MWyqMar4QUE/9Mcr2a
	 Y64CEQ8f0ZV1fkQaTFmbyDNp0+8qfe43dKzHvorVPwOviRzW/NMKiT9KEm6tt4DgYBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkrUm4e8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D883606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 17:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkrUm4e8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8131F000D9
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 17:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700282;
	bh=kzwuRYogR1Hnr7bpsrFVtmjWWmlaoJuVrA/+/6q9PKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jkrUm4e8io79hdaffEs8NBcOWP2tQbwLYcbo0/oes0SlgK51mdJko4JYokGlfwsvy
	 kfun/nGiqPL0D05l4qLlOgSlHNRoir48oQ7yJkBGnamvBBbnTxZ8l0iuBpMulB/erH
	 aBp6yHKBOkc8VY2mM9nKqSRbM1JU3urZj2qDYxHlh1YN7cxyitxgNlrtvG0hLSWvS9
	 HXCxQaYO64he/CgtAToLgVsWR9SXLAZ0CXspGVTSYh88XMsohXkiyq40GsvaPwxe04
	 ZR0N8XbPwJ6EmferivuJqu5zvE/hKDgwLiKysWNRwT8E4XqKfMHOKWzmasNcu88g1a
	 /5+Im85cE3plg==
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so2022896e87.1
        for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 09:11:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAUstYGGyR4r7QJWt7KbI/YvL/k24dakQ+0Puzkju/no48AFbA5WxL/PqT+WSudhm6m0Kc0ZC2rsdQrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3HM9V8Pa+nOihcyv2s2NVfhxtL6aQAvXjaVKm+7jVm91ZqGxu
	TCR/YWAZ5pYKuiqBvfuXSgkcR1AUKHS5g/VyE0HbRN3mRNyZxSYSedtRYfCsLOKTD7HG5EaR4jL
	v8hAqtwgc+p91s5o6Sc2cPKTqIX64GjY=
X-Received: by 2002:a05:6512:33ca:b0:5c5:2f3c:11c8 with SMTP id
 2adb3069b0e04-5c580a76d46mr387163e87.65.1797700280948; Sat, 19 Dec 2026
 09:11:20 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218062003.2728167-1-li.richking@gmail.com> <20261218062003.2728167-2-li.richking@gmail.com>
In-Reply-To: <20261218062003.2728167-2-li.richking@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 19 Dec 2026 18:11:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLkdaaf3oZwROyt83tkDH5szpktDCV_wJwT9TSZuuQvivA@mail.gmail.com>
X-Gm-Features: Aa3M54qzoqOQZ3xdaceHCP4r20ATbzcVsog1_uHTMLFE65RCKAtwNko_Vq6i67w
Message-ID: <CAD++jLkdaaf3oZwROyt83tkDH5szpktDCV_wJwT9TSZuuQvivA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] fixp-arith: Avoid overflow in fixp_linear_interpolate()
To: Li Ruijian <li.richking@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, linux-pm@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 7:20=E2=80=AFAM Li Ruijian <li.richking@gmail.com> =
wrote:

> In fixp_linear_interpolate(), (y1 - y0) * (x - x0) is evaluated in
> 32-bit int before dividing by (x1 - x0). Callers passing microvolts,
> microohms, ohms or millicentigrades can overflow int even when all
> endpoints and the interpolated result fit well within 32 bits:
>
> - drivers/power/supply/power_supply_core.c: power_supply_vbat2ri()
>   overflows across 31 intervals in the 12 Samsung SDI battery resistance
>   tables (up to 2.19e10). At 3.775 V on the EB535151VU discharge table,
>   100000 * 25000 wraps and returns 169101 uOhm between endpoints of
>   205000 and 305000 uOhm.
> - drivers/hwmon/ntc_thermistor.c: get_temp_mc() overflows across 14
>   cold-temperature intervals in four NTC tables (ncpXXwb473, ncpXXwl333,
>   ncpXXwf104 and ncpXXwm474, up to 6.54e9). At 1715500 Ohm on
>   ncpXXwb473, (-35000 - -40000) * (1715500 - 2228000) wraps and returns
>   -36253 mC instead of -39677 mC.
>
> Widen the product to s64 and divide with div_s64(), which is already
> included via <linux/math64.h> and used by fixp_sin32_rad() in the same
> header.
>
> LLM tooling assisted with the treewide caller range audit, KUnit test
> sweep and patch drafting.
>
> Suggested-by: Linus Walleij <linusw@kernel.org>
> Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Ruijian <li.richking@gmail.com>

Excellent work Li, exactly like this! :)

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
