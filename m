Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842717;
	b=cWX92mK2f9YCuf0+lH5P6lj5A81jQdTdPbmcA93Cysg76kjzW6fEVVd+dUGVZYVvcIQj
	 9znQBsqHYzsokdl9A6ppk6vrtBCWKWFbySQqfS1DVNhyqOC9ihYXZHK/DPUpMBcD59wVr
	 QZ3SbkqVLiHWmLYWXqZok6E6sPT9j8WxYzgJP13ly/o3N4kmdQJzIoTQwhLuYKbS+EGcz
	 YSBT8sTguEoGaY9FZQlfSJW44/qL410TKByto8UyS1MUIksC9pcb+wDkWfg9NZdbqnxQp
	 ChpRupnelzcvWSdfLeAhvnUGPvQp81l2vbtoyAfKFQua5issj4907r3kKRULwz1JP5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842717;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QuU28tTXovFMMx6/t/pp7QftPD975jGGWlddwsgXD5U=;
	b=mZVZ8NYHfwGZT3yflT1FvuNk5L5bUQtjo+eeqlhOA6Z3yuH0W3epxPhNcO5BuHJCqcxW
	 QlwfAJmkMRLQnyTpkOTwYsvOqsd6c07DCoOLRCcEYai8Plxz+T8kMw1UyvRxqJwZW/8MY
	 Br2pWyd3/RzcxfeVEqLaXiSI1tmvqeUzVvm+mVUKZv20CtRvPms/EGAKSUqjE+saqD4bZ
	 oJ44nqaQtlo7YkmmpVHx7vDfNGXfSqe2Qx2x5NeAbqwYXOR2rGQpusUGhOMRLkw5xh+o6
	 eKMffrWaj5Hopia/cuZNvw6KAjtouhXqyDDTU8nXHAOWG3TmxZZy3+lzXvakRuKP79g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6jwGjaJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA43606A685
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6jwGjaJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75AC71F000D4
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 22:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842717;
	bh=QuU28tTXovFMMx6/t/pp7QftPD975jGGWlddwsgXD5U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f6jwGjaJuEskqIzN9hOyqXYaYpD4uC+MTVEfZa13pgTwTs//mMyv5lWHu/Ytux2jG
	 wK1leepIQig0j3nuvUaOGqgKK9w6RXsBxrB1nx0Ou/eQQFejHzGYIB5EDMGIWt6Pqd
	 bZLYp7cWzimlZ58Siewv/FImVOv3MmqyeApz6CXlo3O05MahKVaLBa7A1kgB6B/hbD
	 4AdYndIQfcPqGf+POkmFR6KEPUrKgwTFR6vcMZJfEObGrQ9FCwQ4whJLUSjP0B8Nyw
	 rJzLb02XtBWoBkfe9YIunbIECj8VJ+/L/YNGXuJSo77go5SA/8JN+DFe2Z4/V95GtT
	 SG8+g701gKNrQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c5c1897e69so5617539e87.1
        for <linux-hwmon@vger.kernel.org>; Fri, 01 Jan 2027 14:31:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRn844eNdtWb24mSohZggeXVHo8+Xj4LvFSwf6OER7go9iIT/jl48+84Bsc1Ngv7VLPN7gEbULi+MECA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGyl45Ll8BwheAl57sBR9Tmo4jM8UGWgwVSIp1NvsMdB8RT6wpm
	qumq0yx3MIGbthBnCokEIOxmZ0C3+l5N/kyz3tNmT1/uaPKvawXj7jwEgfo1d7rtvX+Zch1JG+V
	JMGK485C+npw+Xr5jeoRe+g62kSkjdws=
X-Received: by 2002:a05:6512:4017:b0:5c5:c0d2:6853 with SMTP id
 2adb3069b0e04-5c5c0d26a5emr7028199e87.50.1798842716143; Fri, 01 Jan 2027
 14:31:56 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com> <20270101-ntc-wm474-v1-1-fee10c8b1ae1@gmail.com>
In-Reply-To: <20270101-ntc-wm474-v1-1-fee10c8b1ae1@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 1 Jan 2027 23:31:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLnOBVLQ0Z_3QVOU4gD2qNY75=KRhG2uZbL8KqyrrSnCpw@mail.gmail.com>
X-Gm-Features: Aa3M54pf1_vPVH-b6LSQSIqpBN1BAFqAbEUQd8DfiF7f5tdo5frqkdAk4iLxgQg
Message-ID: <CAD++jLnOBVLQ0Z_3QVOU4gD2qNY75=KRhG2uZbL8KqyrrSnCpw@mail.gmail.com>
Subject: Re: [PATCH 1/2] fixp-arith: Fix overflow in fixp_linear_interpolate()
To: mikhail.nezhinsky@gmail.com
Cc: Guenter Roeck <linux@roeck-us.net>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Sebastian Reichel <sre@kernel.org>, Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 1:18=E2=80=AFAM Mikhail Nezhinsky via B4 Relay
<devnull+mikhail.nezhinsky.gmail.com@kernel.org> wrote:

> From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
>
> fixp_linear_interpolate() multiplies the two differences in 32 bits.
> Two callers have tables with larger products, so they get a wrong value
> between some neighbouring entries:
>
> - ntc_thermistor multiplies millidegrees by ohms. With entries 5 degrees
>   apart this overflows when they differ by more than 429 kOhm. That
>   happens with ncpXXwb473, ncpXXwl333, ncpXXwf104 and ncpXXwm474 in
>   parts of the range below -4 degrees C, depending on the sensor. The
>   temperature is then wrong by up to 10 degrees. For example, an
>   NCP03WF104 at -29 degrees C is reported as -21.9.
>
> - power_supply_vbat2ri() multiplies microvolts by microohms. All
>   voltage-to-resistance tables in samsung-sdi-battery.c overflow in a
>   part of their voltage range. For example, eb585157lu at 3.43 V while
>   discharging gives 388 mOhm instead of 203. ab8500_fg uses this
>   resistance to estimate the charge.
>
> Do the multiplication in 64 bits. Values that did not overflow stay the
> same.
>
> In ntc_thermistor the same product was open-coded before it moved to
> this helper in commit bd56c1e9603a ("hwmon: (ntc_thermistor) Use
> library interpolation").
>
> AI agents found the problem and prepared the change and this text.
> I have read both changes and take responsibility for them.
> The old and the new function were run outside the kernel with the tables
> of both drivers. ntc_thermistor and power_supply_core were compiled for
> x86_64 and 32-bit arm. Not tested on hardware.
>
> Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
> Fixes: c8aee3f41cb8 ("power: supply: Static data for Samsung batteries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>

This checks out to me:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
