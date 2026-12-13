Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797178364;
	b=Hi2xyuAdII9FDlUUAat0xB+NIJgmdk/UDSBvnDulNuupG6gszJ0FE59Yy8YUeZuBMcz8
	 hBQ9+PuKwY33zBL5EIVflSGgXQtKTKRQBlyfMclHlS9F/Ky4tewS8iiDs8UD88WPDxTGZ
	 36vIQd0dz0g7mukj4QCi7FbyK7Oojz4eXTtLjL6/JejJT3JGXwrKjYlAgnlLp6C5IQG3F
	 b16rjMSHSieguxa9gMnHiFtiaxjqDFuNkv9PKxB6Fc3ZeTWJguKPyXP+BTZ8UCqg5gI/T
	 VV8zOaDJZPaSEqrcULNqFeeUFwlrO5gmZ3zIuKjjf6fALOgAK7rG974UsvZ3bo3APZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
	b=IN0PkrUALBFO0cAoHRl+hRyGdGQoOeKUX+A9FX3Ixhzj4vySqvBT+7/Twj5tBwbw0s88
	 Hk0lOLcRbCWAUGbbYRvMAEiSS2sAQ7ZjW7TdttI+p+RVXdGHx7JE4TUHj+YhXUdza8nYY
	 GedRezu3BWxS9m2v2hmy39/sdNmJvQmaqXvYwl3BRdiCzjHJItkzh+2jGJKJEhCmBh8+I
	 zaXGnox/vUF+E4wzoKgvwi5bEl6tnKk/rWOwLFGtc2z1qPSD41YYR42jIyqhWmcvIeb0P
	 On0lLNpFfaDztWZM/K6N8zNWVW+NRNzyMbVX709/tgiH25dZIIGSgkcPcgwgtDqQPYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AF0606A31D
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 16:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AF0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=byp6jcQx
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55eafee7931so11824181cf.3
        for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 08:12:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797178363; cv=none;
        d=google.com; s=arc-20260327;
        b=A4SaRkBGQjSrx0i6t8mQHL5ePvQp1MiybctFOmL6/GczmqXYAlmrV5MIjVn+XbzYEJ
         ypiRfzjebfrVhW4FjL3lbUvUisBR2x/PxZzkB9LfTP5yUc3bpNB0skfvnLXvWSJj7Vkx
         7rkUv4H85rr+474rsGEYkiw3CIbAGvMo0yIKFmhg5B3ECgvq4UgMSS2nvZQ9uBKd/QYV
         umRNN2S+7FzEVLwi79qhgp2LnY2ugYwbOqn9r7nFU+GF0l2Pw+Y87/ei5d//SMg3s9Fd
         J7lKidnZdzWJYDqeTGmcrXBdBZgZ16h4ZrRqLvC+WAvfVsBZnBoGzQaDMMLkIunD9I9x
         BSkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        fh=iSjKBBsRJ0huQfflGyxvtmt+hCAyhQ6EyqPRnSHu5KU=;
        b=GxXnS7GhmHpJwY9rUoPrDH0AxN75b3zYJR/Viip3YnrOUyXt9UJkrfdlEYgZSWMpoG
         kdP30cIQEQVAL4z6g3iQOCrEDhqDTXeXBHG2oWJF4shd4+EAwzxFg9i3qw6WDqd23wmU
         vFUACdpQshh/nP0kddaoTN0qoVtQHMTylrYwb6O3fVHU8moy3HWhSYOU26jj6/9YLaj9
         91pkIHj49iMBawZTZsnEBw/OjL4Js9VnkO+fTyVtgPz7yCofwroOmvfmuVCmBqamC3kz
         QoHrsp1UBMxt6/hR/wUhT9jB7xHikn8C64wKDpgF5QLvmW+NKa2Bi/AtGnG4A1ozg154
         MrkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797178363; x=1797783163; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=byp6jcQxQsJkRKTadYiUzudhUmWVkN45lTLBJomguhhTQjOWPbQhWwxQ9U5gLyHT4U
         bmThLuIQxzSSX1/BFbyhk7PYN2Uh1BQKrGjCBR2rZOR9RYs6AGwPTQsCjpj6Hzu1rYWF
         oEDfxsbjP+z91Wg5zfR6ZTyN20ESYbfis1apls5AjLEjNCHIplS2/pbAAML/4RHQamaP
         /FxP049JCXusTWQukFifJltSHO0sEpwFRpKccL6jjR3aAPd4NHtgwQt131PKSE2fxUQu
         mu1ROS03JojSl9QiQc+x3rRdFknuoA8GXY+cAriNA/n8t9xxYJ4fpzQqKuq7TsAvTyua
         nKMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797178363; x=1797783163;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HdjuUCsRdQP9uhVuu98VVEjzHKzAdmOIzAzOW0DbgfQ=;
        b=Z+lh6Y6ou8xrQ7sQVO8Hhx9KSTYsDKdUf6+rBX4W7h69zXQTJWsyGJQ0dpP1lY+dqA
         YlFsZMQsKizbYYtA6N60irXWcraiQmjWfZzFEYGw5LaqNzmMOnS+ggpbY2N0b/X/q1Jx
         lXsrX2gOzhxngJIdub/IRX8pVqnq9bbXN2yy6lQs2+2yGRq3Z+sEvvopapwLLyXVXNTd
         n+2Koh8yI8NXGYcYoPfAQwbdXYPD1s79P3dUvPpjOdL1WAXs7CL3SO+U969NlzOHCIzU
         gjseBUmFuphufcTMF+vNndvsBfQDy+Sz+6XE9WdaGNZEi+XOBTWBXqQQbyifhHzfucdx
         M0ow==
X-Forwarded-Encrypted: i=1; AL+hErGAJZmkNknGvfLLM3M13KUX7c+OTB3yvWF5ksuydA6igodl7iM57O3Zq/BnA9POT3cC9AID2GXr1lmebw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/li80IhOyuSc8I1ABNgzHkrhpg45J4x5dk5QKnqm7dthGHwVvR
	tUszNf859APmoiUP72lw8xyXdBINCnEJddJkan+BEo4LAlD4jYsG6T0EF+nKf9bfnTCi2LPVW8r
	IzJt9neVF56CgRX0wWeTEW2B2PKy6g5s=
X-Gm-Gg: AZFdTZemlOHTkcFv240VBCK5JvF+AKeA6sRxgl5lf6kwvg8WqPyvQwkTipjLgqZl6L5
	XHHYl84pNwCdJgQdXQCu+zwaFJNFN0j5Y4qGPTOwBH7CdoQYKpXSKC66nUs53N76DoUV83Sr5VP
	dQRkO0vz3+3vHm90kL9fxq4fGs3gZvmzQcuxR4qfafhIqMkIjCg8V3jCsd7O7/cE/YyEOocxf5Y
	TrPsNgLxOvS7JWQjeoQj2USfQFyGNIo4B4kad7rIkrPwPN3E1G2n0PAzTGK0DSutFWXGLw/ZhV7
	43YWfk4pnL0HgdpUtrRkQ7vBlu2lSsNwI4PxQGJuTiESq6HMyec73V4Ng8oIcK6HfPYLd6XPEZY
	0wVfErJDhdsT+Mb8M7ecfezCbzy3JmOwJdZgyvNOHoocZIOnSKaHK
X-Received: by 2002:a05:622a:514:b0:55d:3682:d238 with SMTP id
 d75a77b69052e-55eab5831admr66041761cf.16.1797178363434; Sun, 13 Dec 2026
 08:12:43 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-huaqin-hqwi-tm2127-v1-0-1b315d8dd4db@gmail.com>
 <20261213-huaqin-hqwi-tm2127-v1-1-1b315d8dd4db@gmail.com> <ax6LQPkMqt4zK7uH@qby-laptop>
 <CAA=we4_rDALH4BcPLq3N+puH3FYHKiPxn3jVpdzm-GiGfbPTwQ@mail.gmail.com> <ax6a0ngjf6o-lwEd@qby-laptop>
In-Reply-To: <ax6a0ngjf6o-lwEd@qby-laptop>
From: Miqi Zhang <tsubakui39@gmail.com>
Date: Mon, 14 Dec 2026 00:12:33 +0800
X-Gm-Features: Aa3M54pzmMENvWTvhc1EeuhHQUCWp_av5S3r7SgbWBm_M9LJH6h7eVeve75BrBc
Message-ID: <CAA=we4_ZJHiLYqW6Jhdsxhq0KcA=aZ9JXFJAZXekO_GeK7rK8Q@mail.gmail.com>
Subject: Re: [PATCH 1/4] platform/x86: bitland-mifs-wmi: Skip platform profile
 on echoed GET
To: Mingyou Chen <qby140326@gmail.com>
Cc: Ilya Gladyshev <ilya.gladyshev@linux.dev>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Yes, the kernel community doesn't accept anonymous or handle-based
> contributions -- the Signed-off-by tag needs to use a standard personal name.
>
> Also, please avoid top-posting on the mailing list.

Got it, thanks. I'll fix both in v2.
