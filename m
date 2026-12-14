Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234719;
	b=xTAvl+o8DhZa6xfvyyWKeK96GgbtcuzICmOlb6j+UsiRTdlOe6XQFeNpVTQVgO7mDblv
	 xGJTzwSO+pQ7hyzsuNsoewx0u1vwadeDlNbbSJwASYHRpRsxEdHfeZ4hYAOEBOfeXHipw
	 7f3QYUrIcYZJq/X+rWEUQUyoMT5rczRvDtuuWWoEfA+BgI/pGauPvWpQyyn80NGrzKEBM
	 +TBRYUB5vSteP7CZDqKFgLdP5Z5I51Fmt4cqWpJ0toPbWEZQhtN1XM3mpt9ZiQQhKtZgm
	 aF4gy7nXSu9WxRwwXwR5Rd1VD9hQHqV1VCeosjNT6KOWPawLkndE591CgDgKYkBZXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
	b=xc7e8dPH27EASxqtXkQsQZAQcrLNx663DtTybBUZNlzqnN/roDuxJXipDmd+E+hFm3cC
	 jRC7uHrJtvCtvw9+Y/M+7ccJThsr8QsWC8elywE6VlOENfortXlrdY19Uo3z9oyIK99mh
	 UCOcyY3/ry+RmIsLnUKF3CQNk9TN1D6zA5odrszoMuZdS8bfzyHdZeXaTk+UhFhi58Ysf
	 cy83EWA70Z4r6MoarUYlMflMQWPcA6vvJkSU2NI1diZxvx5pSW8rQSNMvzGihmtN6FCM/
	 ni7xGtuTzRyaTVa8We4OuRSehl8QA2N9aTfhS6HlPf4XsUvFFTq9lfMZuDbCmfnaYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49038606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 07:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49038606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dzd2vuwW
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so17928065e9.2
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234718; x=1797839518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=dzd2vuwW+WCMQH4HXDqc+u8iEsfK6uTibDtzDiDoOhQLKZvt7zkoxBdknvluvkMnj7
         mdyb4Pe5Qr0XCQNd/QbHduZ4qtJbAzxG6VAwHXS93py/PsKjLXmkH04VGl6BZj0r+lHH
         7k8cj3SbPveHuqBH+6vbs+1tIMeIzXQKeLTEDO4Q3teH+XLSUTQFGWDWJu0OfV4yve1X
         X18cMUScTgMmptYaamG/bdUC3sfS2iyp/jQ2H7Ps/2pGnDaamC/+uWTNDhJqee8ffl/b
         +qgV4fMQMyN7SOzn5wTDLoMH5SsNqyDD1GnElknP1BXlLiQskPijhWdK5eheEY8PYSTN
         ceVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234718; x=1797839518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWoxPzH1e/aBplX/eIJPuS9FbsaAnMFjO4tussChxqQ=;
        b=0fMqGEfosn4hCH+OycwWM6/O9bvr2fWARnULo2ocCzcpEQ62oh7Mi6nz8BwUmHdBch
         JUAOXnhfciVuwbgmBxuhKMQgyfxHyp5saweHWq9it7QfSUPSu/WzV0NBWWYcXlVXmKv1
         oQuQeJZJh4X5b6telX3bVGeF/Yt2trOKQaBU9G1sYdLd0mOzbrnaF1r8lFZTNfsUugln
         /5EShDRXYA4mZCFKLvHKFc63JF6Z6bNwk120g3Hz59/ImyOu7LPS348SSVuVUxxSUiVW
         R7JMcqjfnxfxgfk7ZgwxpUZbBL+V0wklwBZ9PE6UhRd33tMjo5HecyhsZYIE9vh5dVPd
         Mdsg==
X-Forwarded-Encrypted: i=1; AL+hErHqotvFXKEypKk/skDmRjaNU3Cp318FVrtaXvHI6WoVZlnigG0vs+jvr3v+jH4kqPLd1iTmds2gHVyKnQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Uikn+UGiS3gQ/hZHDNjzZ7HdN4y+XRC4vtVqb0Wu5jJX7mnpK
	3un7db+RsNjeA9yPDFOom9/eDWtH49gMsRRlgFRmJlGPSdyaA6MkCBkPVL0kCYPFr5s=
X-Gm-Gg: AZFdTZd/NJjX2edV3qPYEkhEM3UBls+rrEUoWqB4L4xtE1Q+iK4aIgUjpqDJBMx69GC
	vgLyWr1YgbLDgPfbuwSI8waX86LYX3zeua3+wAz1K/3xu4o5VtX1Z6dqYJyMBgCrTtMFHSwGVkE
	31raToAOMyBqm0+djJO0jmtgxu764QWq2KTTx9dTLMIMrNnb4qqVrmvHqWr5Krky8e49WUXlRYP
	CUr2skXibVbY2rspt05K/F0k18N4fLLI0SrA5MRP87rjNX60t49T83IOoFw1r2Flewko40ENNNe
	exk4BSqWcInIZQmrH7z+Ydjb6v60j/pScMb7qfUhW2D/sUaeA9AzKWBgQJU3mSATYOTwbMVHTgT
	kXdbbpUX2KKL8Iz97jilOgMl0xii553LhcZCEKVgCmFQVJkQ/13KNmI0NpFqdSjw9yFz+q3rrQt
	HDXBhXNInw1JLglrOZhM8Th5zoUUU07vIgoK0Q4VoQ2n6VM2+lJgWK2pLtNhwgSOff2VLe7TZbJ
	mSgRH5c+KRrY+V8E82e1fTWgBPI+TixJTg0LhwvfVfMGUUsNacwxfhS9zvMeglNMIhSXFjz5oYL
	3G+ocBKnP8dFlf+SojthGadbxUNkMcFnX9p2SAlBGJ1Rt+PI5yoFfw/1LGVPgL+N421NioczCUZ
	LarD/cDTeabgBFtePbbaxdUW1+lmdvU6rR7qsEA==
X-Received: by 2002:a05:600c:4f84:b0:4bc:8888:bef6 with SMTP id 5b1f17b1804b1-4bc88d50b81mr59695925e9.18.1797234717691;
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd80859f15sm35175265e9.0.2026.12.13.23.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:51:57 -0800 (PST)
Date: Mon, 14 Dec 2026 08:51:55 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Maxwell Doose <maxwell@maxwelld.cc>, 
	Miao Tianzhong <3514767322@qq.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Aurelien Jarno <aurelien@aurel32.net>, linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
Message-ID: <ax-f1RXGv0M1tXHh@monoceros>
References: <20261210-hwmon-pcf8591-v1-v1-0-c68a0f3b769b@qq.com>
 <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
 <0e1281f9-4c58-40d3-99af-37bd49d0cf27@roeck-us.net>
 <axwUDVkSVeEq5LAk@monoceros>
 <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>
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
	protocol="application/pgp-signature"; boundary="itasgj2nn3tmtcsj"
Content-Disposition: inline
In-Reply-To: <ecccff05-fb1b-48a1-b403-d45ff8e0d9a7@roeck-us.net>


--itasgj2nn3tmtcsj
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] hwmon: (pcf8591) convert to
 hwmon_device_register_with_info()
MIME-Version: 1.0

Hello Guenter,

On Fri, Dec 11, 2026 at 07:40:47AM -0800, Guenter Roeck wrote:
> On 12/11/26 07:19, Uwe Kleine-K=F6nig wrote:
> > On Thu, Dec 10, 2026 at 07:45:23PM -0800, Guenter Roeck wrote:
> > > Actually, just for fun, I asked Gemini (using neon-high) to convert
> > > the driver to an iio driver. A few minutes later I had the code below.
> > > Feel free to use it (or not) as starting point.
> > > [...]
> > > +#include <linux/i2c.h>
> > > [...]
> > > +#include <linux/mod_devicetable.h>
> >=20
> > <linux/mod_devicetable.h> is not supposed to be included here. So if you
> > pick up this driver, drop <linux/mod_devicetable.h>. <linux/i2c.h>
> > already provides you with both of_device_id and i2c_device_id.
>
> The submitted iio driver does not include mod_devicetable.h.

Yeah, "if you pick up this driver" was ment to the original patch
submitter if they pick up your prototype. Sorry if that was unclear.

Best regards
Uwe

--itasgj2nn3tmtcsj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfoBgACgkQj4D7WH0S
/k4QFAf6ApzVbu7BCAfBdiDc/X3bkBIyM2uWb/WHUG8U5JIykk2Z+EpltufshaX6
uIcD7Civ8TYEk3X/0Z5dqnWT65wkcuSX7mfVKbeJu4gWzM5bd/jgGVAeKdw0Dsgv
osg5tT+ph5gkEM82BvtQGsm172DQAHdNxEqL/llq3wFYqP16tZJ4uQI5CXmxAkWl
FC+qdPQlZTuEkwtqMEuNnmoycUQ2VfJDpuirBWblnjWxBHpLU+6GTZc0OCtK6JNz
hP5LRThwPKtKqiJMUJPm7BuyRpkVaFon1spDLQny7WW/WljPfR23ce1ZuK5iPhrn
NlfZ099eYyAYd+fqrieh1BkIjpf7dQ==
=WXSK
-----END PGP SIGNATURE-----

--itasgj2nn3tmtcsj--
