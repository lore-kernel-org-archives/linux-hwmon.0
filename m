Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514970;
	b=jHKAfeHymHuceStaNIJsWtd/gOloiVubv7Eidek55fkzaB76g4BILm2CNTnoZMsWaDGc
	 4S823dMIq11BPcHCpYS/5/CuS1s7/Gp1aedxnM0L3OLOz2LPuyZv6rwU4a1vu1zi/URfi
	 bibownoVin7DUujvvw3tKS0LTIJMO+NdXEdQRkzHeSiPdhI7dU3tDKpvGaLM8P+XZ74gG
	 nw/zcyw6k4rWQF+8/kEvoNZ+yCkXPObO7mjo2tlMbXVJFvFTx9n9zmOI995O0QmaiqyuE
	 Uy5jbTCxkWrkmBWxQEIYKJCNdleV6BK4C6WZbN1JCmlnehJREOgYqeOg1IugfhO9u0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514970;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wsg772TVbUtzT6d7zvYssPrekTQIHgPQ8n7DkVlntCs=;
	b=R47PJS2w1+63O/QQ7U6j+5pinSog/VoVBNqH/EBAg7s/guVdUETupG/nFGhJdQXxjTT5
	 fdSh0Sc+XIl248qVaHIGrAY7Exgk7EKUq8JIXo4kHYAL5OiAJz8ie8X0hKsHDhEFgzRer
	 LTX/h8C9kdLOC0PvQzpK+UcvPrByDVszujyGhoucy/sejxOgQ3CgmEKgmjblE4vc4zq2h
	 keeMzfxXqgV+Y253nZ3qJNr775kN2xggwHhkkPBS1Jx+2Mz2ER5/ZDm+ST+jAbei23L8W
	 EcuDhKwRv/IqHmUF/7xnz4pAWnUujgijs+9JtdHJgiRl1WQKhWqOqGPB75PZ4motmUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQUpPJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE34C606A338
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 23:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UdQUpPJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B26B1F00A07
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 23:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514970;
	bh=wsg772TVbUtzT6d7zvYssPrekTQIHgPQ8n7DkVlntCs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UdQUpPJ61UqaDUqkC6fjFPfmwdfrcDeAnfJpp1Qv2r7qdrn1eUNrkMoz4maUTOkDZ
	 Oh9+xilTn/rXl9umnBIoejSXe5ocxD1y3SnXYD8SXFQa5Y/yB4dRtB2Iorjrj1ycr8
	 crJ/izx36E6pT0MYQe4t63tpLhkB4ofCFZ/wtwP6vaVyjf9oTBUmz+8SbV8OjSIpIA
	 aXpQD19DBjSsJKtK6Y4XlC4e2Jy4wGCVLmHnpyaV8eZOviNQyvYsbu2L5zmt6kdQta
	 DgKMBPpNo0WcHYrd8btDLLlPgEN0Q9H8knVE9CkuWBzkOnUXfaIQNqh9NyYxrXQrnD
	 iNHGP5di6t8vA==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ace304021eso22375831fa.2
        for <linux-hwmon@vger.kernel.org>; Sat, 05 Dec 2026 15:56:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE2uvNDU8ujLS21eC4Xj+a38Pw1VUX+qlvIyEBGM0KtyduIQNmndqGOEE6KjX/F03eTJ8zlretI4NB8cA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKodhFEQ1fDXc9mpNuW1pU1OMQAEH6qnD0qTn6BY54VQwFsC3s
	8iMi+wcqJc9jVXU69Pl+wnTzWFo4mGkop0Ye2tUqizi04FdrV2EfOxlPA4Yhe3c7BVORZ+7FOiE
	soeW0Z9Zsva2BpNny8qzoLSdZtVfSlSA=
X-Received: by 2002:a05:6512:3994:b0:5c1:ac34:5c26 with SMTP id
 2adb3069b0e04-5c3861ca3b8mr1322706e87.59.1796514969090; Sat, 05 Dec 2026
 15:56:09 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com> <20261204131619.5059-6-atharvatiwarilinuxdev@gmail.com>
In-Reply-To: <20261204131619.5059-6-atharvatiwarilinuxdev@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sun, 6 Dec 2026 00:55:57 +0100
X-Gmail-Original-Message-ID: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
X-Gm-Features: Aa3M54qWmivBgNExZjF3NDLo0fjC9JANZaNwsUTX2iRYdaxzhlpEB3EG5XM2TYk
Message-ID: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>, 
	Antoniu Miclaus <antoniu.miclaus@analog.com>, Nuno Sa <nuno.sa@analog.com>
Cc: Ihor Odainyi <pv4k@odayny.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Sven Peter <sven@kernel.org>, Janne Grunau <j@jannau.net>, 
	Neal Gompa <neal@gompa.dev>, Guenter Roeck <linux@roeck-us.net>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>, linux-gpio@vger.kernel.org, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-iio@vger.kernel.org, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, linux-rtc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atharva,

thanks for your patch!

On Fri, Dec 4, 2026 at 2:20=E2=80=AFPM Atharva Tiwari
<atharvatiwarilinuxdev@gmail.com> wrote:

> Add a driver for the Sudden Motion Sensor accelerometer,
> exposed through IIO. It reports the three axes and also
> drop, orientation and shock events.
>
> This replaces the motion sensor support in applesmc.
>
> Tested-by: Ihor Odainyi <pv4k@odayny.com>
> Signed-off-by: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

(...)
> +static int macsmc_accel_event(struct notifier_block *nb, unsigned long e=
vent, void *data)
> +{
> +       struct macsmc_accel *drv =3D container_of(nb, struct macsmc_accel=
, nb);
> +       u64 code;
> +
> +       switch (event) {
> +       case SMC_INT_SMS_DROP:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_AND_Y=
_AND_Z,
> +                                         IIO_EV_TYPE_THRESH, IIO_EV_DIR_=
FALLING);
> +               break;
> +       case SMC_INT_SMS_ORIENTATION:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_=
OR_Z,
> +                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_=
NONE);
> +               break;
> +       case SMC_INT_SMS_SHOCK:
> +               code =3D IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_=
OR_Z,
> +                                         IIO_EV_TYPE_THRESH, IIO_EV_DIR_=
RISING);
> +               break;
> +       default:
> +               return NOTIFY_DONE;
> +       }

I see there is a precedent for free-fall and shock detection being reported
like this in the ADXL372 driver.

Still I'm a bit confused: is it *crystal clear* to a userspace consumer wha=
t is
going on here?

Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
IIO_MOD_X_OR_Y_OR_Z?

(Really a Jonathan question but I wanna raise it, perhaps existing
drivers like ADXL372 would need to be changed because two wrongs
don't make one right.)

The orientation thingy I don't fully understand, we usually deduce orientat=
ion
from gravity and a mount matrix translating it such that you can see what
way is "down".

Yours,
Linus Walleij
