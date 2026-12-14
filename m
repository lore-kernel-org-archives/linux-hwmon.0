Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258683;
	b=OBRcWK9Hx/SKNbrcDSPrwyZu0fiLOrHVKKd/34AW3zzNstLlm7YdRypJ4OkXhQYUII62
	 UGnLxlE0Xme71VavEV36qc7QkLSSqXlHh0B7DkqmMxUBWtBAxhBt4GACRAnfYJVa8k8nb
	 jvO6QRYKx518lBTIPWXDII0fNZxWRoQvOVhtQsv74EOc5J7MhNgHAyhofdUmd+/cB0waf
	 toxmldLnR87fihyWVWLtoQwGUFfQ6GJ04eESnrE6lV4EDCSMP4VoVqer+sVYlTHeI6GlL
	 wsqmLim2RBS4U1ona9p9CJDuFoxVg4JHKePgdwCm2rtoc+kmQvk53/fAsfW5JVutT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IV3cKfOTnB3dpMHN8Jxo8L3VxoHM9KgNuU/qepuJkxo=;
	b=ISaEDkmhEPjhKmzJBzvDFm94Rs42c9QEDSq3Y+GrLN71MSKHIy/pZKk6hoYZtPgbJ+4m
	 N++7e6xgczL4qHOvqGc7EXbDZ92fiz96x4XjqX0N5lLsjc82os5NJDoXn+mE5t/Yke5eI
	 H1nifrPthLiys5xUZ+fiEHxkhENbQuSYgnyXDIB9X8+xx02pmCDTKsRRJdgLhVoUO2LeN
	 mpAf+k6rfdpx2zEl9cYwlbbmZFgwwEHTc9LLRfdJhkQZVxdJJE6iZbzW4APAcJN5Mb0Sk
	 tIym5ldoey2JPLodzS1jFPnOlt04iZf36LpS+AU4EeKOj8KHgOqPemdBrUJvkAzw//g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fX/S8C/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC53606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX/S8C/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045021F00936;
	Mon, 14 Dec 2026 14:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258683;
	bh=IV3cKfOTnB3dpMHN8Jxo8L3VxoHM9KgNuU/qepuJkxo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fX/S8C/Ic+3XCtMZmOgnYHynJc4HWOSPkR7xvbBdZspLTlViCZ0gsgYt8sFAmuMHw
	 XRIxV6N3zCMnTpxmd7PHTRh/OKblvZyxc1kshosUs1KcMXuU0qMXTgYUNl62R9kpmp
	 Ov4TvNcK0XJfJwrQnFD3ZVs/Ec/dHEDR487e7r524+i+bM3tHQKbHP41V2gS6a8UE+
	 a7hH20MvFT6N6YDBUsJxdTEdZdaHtd/25ERSM2ovK523NrWs4BLOik/Ik/8JOYZVF8
	 lep5ej4ezsNwwPa5lwmORSfsLMnFQ6DQbBlQkpNRrLrMbS/hjGTmYZRt2k2vH8zOxk
	 dz2Vi2MT1s7Ng==
Message-ID: <sashiko-outbox-268697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: =?utf-8?b?77yIYWR0NzQ2Mik=?= Handle TOCTOU in
 fan_show()
Reply-To: sashiko-reviews@lists.linux.dev
To: Syh-Xiong <1850029304@qq.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <tencent_E2A7AEF30B13FDA29FA66EA8251472BEE308@qq.com>
References: <tencent_E2A7AEF30B13FDA29FA66EA8251472BEE308@qq.com>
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
Date: Mon, 14 Dec 2026 14:31:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: adt7462: plain local copy in fan_show() leaves TOCTOU
  race unfixed
--

commit 54ddfc64fddc5e2cccbb1d2df9500ecfdf785c37
Author: Syh-Xiong <1850029304@qq.com>

hwmon: =EF=BC=88adt7462) Handle TOCTOU in fan_show()

This commit copies data->fan[attr->index] into a local variable in
fan_show() so both FAN_DATA_VALID() and FAN_PERIOD_TO_RPM() use the
local variable.

> diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
> index 6b22b17b89ac0..6c4b8266a762a 100644
> --- a/drivers/hwmon/adt7462.c
> +++ b/drivers/hwmon/adt7462.c
> @@ -1040,13 +1040,15 @@ static ssize_t fan_show(struct device *dev, struc=
t device_attribute *devattr,
>  {
>  	struct sensor_device_attribute *attr =3D to_sensor_dev_attr(devattr);
>  	struct adt7462_data *data =3D adt7462_update_device(dev);
> +	u16 fan;
> =20
> +	fan =3D data->fan[attr->index];
>  	if (!fan_enabled(data, attr->index) ||
> -	    !FAN_DATA_VALID(data->fan[attr->index]))
> +	    !FAN_DATA_VALID(fan))
>  		return sprintf(buf, "0\n");
> =20
>  	return sprintf(buf, "%d\n",
> -		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
> +		       FAN_PERIOD_TO_RPM(fan));
>  }

[Severity: Medium]
Does a plain local copy of data->fan[attr->index] actually close this
TOCTOU race?

adt7462_update_device() updates data->fan[i] with a plain store under
data->lock and drops the lock before returning.  Without READ_ONCE() or
holding data->lock, the compiler can elide the local variable and reload
data->fan[attr->index] between FAN_DATA_VALID(fan) and
FAN_PERIOD_TO_RPM(fan), or tear the 16-bit access.

If a concurrent refresh writes 0 while an unprivileged user reads
fan*_input, reloading 0 for the division in FAN_PERIOD_TO_RPM() still
triggers a divide-by-zero oops.  This also leaves a KCSAN data race on
data->fan[attr->index] and on data->fan_enabled via fan_enabled().

Using READ_ONCE() in fan_show() paired with WRITE_ONCE() in
adt7462_update_device() (or holding data->lock across the update and
cached reads) prevents the compiler reload and data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_E2A7AEF30B1=
3FDA29FA66EA8251472BEE308@qq.com?part=3D1
