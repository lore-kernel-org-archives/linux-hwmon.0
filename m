Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280719;
	b=iYWaOG4G+hVZL1gpDfxCpV9dPa4EsRQvCKB/onuyNTDljp0thMYAZ7TaGtpLCQucmcPv
	 S0j1feeg0eoWGkSuBUX7hgjd6+AuJvgyLVHbBAlUUTEzdtmX9O/z3w+VrhCmGiV8wB5M3
	 P7mpXW99lf0YZU7Mh/N6+TfUVnnZpdO01/01U5hW0kZHUVO0Z4i7tGLKAA/UFr2QQzZ8R
	 yZN10ZcEKOjobVsU0RTDKHA3MpTXZHZef3aHgmTUcYT9OQw8FdppOwpWMObOYxKM2UoSQ
	 OpjlzmLVvQzVd3uLmVyV784CCnocuwDiBXlqQkWicJMViaRZzrCb/YJ/9u1B9yohpkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
	b=WNsCOXtSyGofaNIfNgM+B6OEQp8kqk2b1o3dlKOa9Gn05BBtNB91UkpM5H14xfvacSWV
	 Ek5bjwhaZ7bc0HGExTbdSXkRNuEk7mZeEMRw05d+voix1VP06jKtKCkuECxPc4WhXaSeW
	 iokZreKbCQYVRvR4vW4aNjd0rHW5KIUxbFgmYwUp6aQ3c6Q2H3cqJEE/qtrXUejLtGj3k
	 f5ZgzpGw6xVrTTOBwgJ6l8b0iziB461NYm5eSUDymmdixM263Tt0bvu4xmEM0MsJ82EsE
	 MLOyAAyHWQdX+KsaVXKlxezgZ+2+Zqynzqq/FNuRdoLwfyp34ieROXSzsWOe0pSSDeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10850606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 20:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eP9hFpcD
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so530075e9.1
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 12:38:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280717; x=1797885517; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=eP9hFpcD31NcAlJSTorEVIvOOZslNLt3Koc08Vtuycld8yjp7ih1taKzjWa8oMNLH6
         Aydpgd0YSEDAT9PUnmXYkbXHbhmJkA72bTpG6ULN5jwrm+YMEpknS0w5Wm9dIg0/a9b7
         xVaVHG/ZvzcZj8iQyZaD7ANzePbkesW+jV8wEDAzmyVbvXPKekhN8d9cikkJiWmVC8Kz
         gPRzGN0f1iFy0oogGVLs38Z+Xdip69p1h4BkEStMYlrtke3/wAnad2YbVf43VK6MdY1q
         lOMOPBywoW4LtG1mIceY2bS10Z6UEwidf9/5Xay1FrqFAiipnyBRxBRJex8NRAhi/bCX
         Ma5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280717; x=1797885517;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW/njZVu46DIxKTwbHlvj2nfQ6I/QD2NkZMkikLuUVs=;
        b=o5SwvnXvu+F5yt1dqj5ce6rPoY4kIsgaVjkvWccIx8bkYH+0h/Att4nTJhKMb+js7c
         sXZlWXaVECIaKJGqNjB+jcMWASZAvZphv+OKCZNfo/OcJLYUw4TLGb1GrmnlPoKVT81u
         O/ntjVJGchZjbK55QOBobE3W9l5oCfaL2b3+3w2dD05U1Lxq4zNc9GBnHk/F3Mghh2HV
         WzeiGRhOXfn7sqOn3YCRmDXjpQ26xqNym1nGLst8K0bPTvzQeSMXeT9QrDDgeOmC8U9t
         nquB88NmZlFgXfpjuexEJaFzNBLxT8HYQGQPZwm+IusuGLoOW/wLiC7g3OhWn1ZhJWar
         ddWQ==
X-Forwarded-Encrypted: i=1; AL+hErEOJk+p86tiHqo+26iUKAt3aNBvKA9KnpnhPoh+N1cMtvHsk1hqS6aMnjqL829iFZ2sNxNXPaZ8KwBHlg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/R9ZMlVVPv1rZeMsVlghMyWTBuVgF0WVxMyOcKsmS8MIEyTCk/
	XyOSBf0QVVcrjc3UiMufYqDZsQWUdxKWI01HmJ4PPMrjvcvLW+D/T8EJXe/a9ow9EYM=
X-Gm-Gg: AZFdTZcc/VGE+V86GikGRP4BiW+q43jQaHUAZweZeX4xhi3r/qTQHysMdktrKNwsynW
	GqGydWLN412e9rrOLQtsKwEqKvWoQS3M+++Mcf/SXEKm+VydoNimD3kKknFuqIHqngD6RXO2uEd
	3maa7FvbS3Kds3otF2nE6XgKuBxrwXw30ZHsMGiOrI4DmDUj9K8gqRhZmqQVWqJzJtG5kWrLXMF
	CG4QOyVm+yFO4gCXphRZ8d39sXwL6cGpiHLY7B0dAgEMPczJTlYU8D1qPtyDT7wVoLmY/cIX/Sl
	OemZpMbl3kSSmgi2A1zCihzVazHjo7cuI1dUcml6Pu6I7KKWlc0FSIvk3LVVFhqs347qK8qC6LM
	XXOmym99dd1JJUg8o8a+JNuJ+MZ7CoYT8EXZ5LPTWwn2LQ940hi7uV9zb0zAjgQas5OsOn2S1sT
	vW66oG/eM0L0KTG879YKdXLLbflm/X6vV13OVbOnIljd/10mEQTzjDYr8HbGxJtzd0lkqYjzGXI
	cLMUm3Y5al3L25SuH6YGQUAaE1AKSwPH+HzU5c74KyrgsAxRfshNlEr6TDVQ7vmn1lNGDM4I868
	MigjTV9Fu5+YID990yVTWuGfqjqbELdNNlWyJbDG9GaXwGcSiaRb9PE=
X-Received: by 2002:a05:600c:620a:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bc36878633mr129091945e9.11.1797280717468;
        Mon, 14 Dec 2026 12:38:37 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc393c6576sm100244185e9.0.2026.12.14.12.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:38:35 -0800 (PST)
Date: Mon, 14 Dec 2026 21:38:32 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Luis Felipe =?utf-8?Q?Dom=C3=ADnguez?= Vega <ldominguezvega@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>, 
	Ilpo =?utf-8?B?SsOkcnZpbmVu?= <ilpo.jarvinen@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
Message-ID: <ayBTBmvj9kaD476z@monoceros>
References: <20261213145730.1770845-1-ldominguezvega@gmail.com>
 <cover.1797215076.git.ldominguezvega@gmail.com>
 <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="2mgnnbza62ay37vn"
Content-Disposition: inline
In-Reply-To: <148ea82940cfbdbedb064eb32b60956c75c26bcb.1797215076.git.ldominguezvega@gmail.com>


--2mgnnbza62ay37vn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v4 2/2] hwmon: Add Bitland EC fan driver for Lenovo
 ThinkBook 16p Gen 2
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 11:25:21PM -0300, Luis Felipe Dom=EDnguez Vega wrot=
e:
> +#include <linux/array_size.h>
> +#include <linux/auxiliary_bus.h>
> +#include <linux/cleanup.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/errno.h>
> +#include <linux/hwmon.h>
> +#include <linux/minmax.h>
> +#include <linux/mod_devicetable.h>

auxiliary_device_id is already provided by <linux/auxiliary_bus.h> and
<linux/mod_devicetable.h> adds several *_device_id more that result in
unneeded build dependencies. So please drop <linux/mod_devicetable.h>.

Best regards
Uwe

--2mgnnbza62ay37vn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgU8UACgkQj4D7WH0S
/k73VQgAlhoOpoOxIqythogyGI+KhmXRypkBHXvZQZcOb/sm0nKhiCZeNP3nkDou
KhZrDp3mEs+95hlMgYLC2w8KQLlr+RvYzInZDBvCkzJD2FUUujLTQlJcJFlhlOVV
QBBjr6asvojz3qhXTdbaN6PgLm6K2yU4Z2UchMUtCSskBWPsYztMo6Piabrn1Ffb
0zN8dZTPbJTZCcjlbgriOM2LTsK/8/x8cHXF63QLALTcradTo3UBfRAJY0Y9eg63
rbkUwOLPf/AL9td5H7YwLu0dXNqTAIa/RKfapzJ8qkCz0NR3xdDcGNP0MmCuvG81
cMuPzrYDeLOEo48yvL2HotzAIckjWA==
=ZCBN
-----END PGP SIGNATURE-----

--2mgnnbza62ay37vn--
