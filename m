Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797241240;
	b=bwMQWHroW61ZiwNNWs8X9WN1onNg3ZP7kMbNZ9yIUMLigGx1aYGXkZaP7YVeXlKadYYr
	 MvE3D1xdcrV7k0YuUOtwY9k4+Rxp/9QeBdmqgyhhNuoDJpXYME7P5I7QzHhRYJpdoAgYm
	 YDNGGIHwIyXKV/WY1ZVZ7HChyqh2AKrsHNoKSzwyByJESv2TulY5oFdxL6Yf9J5m9wKKg
	 x7I5g64jQ07imMb7RZ+kzlnRuSgxWCIwvBCmKP+870N9xpR11Zto1Bi3LjBtumaKs94s8
	 bCnRLXfbjn72TUOrP0X3ZZg4Hzf+YKSlbIoZdnlgK1CB6lhXLnV+/sIEmIRmRpqqXfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
	b=yuB5SmGbP0A3LSM/04nDmoR88fNIOytu6BNMnIRKKqpTpUOa1LkqGdXil1S2v6ZauzJ9
	 86fLzVw0YP93SGwL+rGX1whTerY8+CQ71qgH2UwlXAmjT6Xq8r5ufrdZSWtXrdCQObyh2
	 RB/peekk6CmR8SMo5a2ZFM8WT7qZlGbT5Y8A2k+3c7YduySAAwQcQilTYITE/GxnuyB7q
	 4XCcONiq0BDcDCYG/qxGEwSmwyu9qRKIMBiNWIGyKlgbWEFML+FLJav/W//loHwnf9eVF
	 p4Hjhj7wD15QQeRIBrNXQNtEZUN2M0xprE97Pg6YbV8MgARVPxp/qr3uDQtflbxfDsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iIGf2o/g";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBB8606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 09:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBB8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIGf2o/g
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-6804a308d57so2459833d50.3
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 01:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797241239; cv=none;
        d=google.com; s=arc-20260327;
        b=GTVw2RVxq6yi5QKksQXMZvzSGR/bv0X0AGyFAzh9fCLQMWli7Shot1dUhF2errGafS
         FsMyisdC5hLGNEpZNmZHViXYIdm5ZfMbBRFVUfHycA59+w4o24OJcWaVICSeQ1NBMf7R
         SvIJCqHJ1CTUwwHzZZNrdT3pQ/sSsA5jfozcLI4R+I2gKjj21bEILWWGpvGZTsWY9R1k
         SCMB5Vz0Cid1BfQFdsGLlQV9k3jNWeN/Wu6hT9Gxzw9dGotMEXxCa4fX3qPdqs08Ce6t
         JUhK3FX/yOl1w/4c5BKKt+6TFyT/8TZ1WOVcLLNDr0o21i82PJ2RoSj6OCTrFOYghufO
         9UOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        fh=K2ZAg2EXlPurjJLwZ6Jjnx7nHOaxHa1Dnf9/ZNQs+ys=;
        b=GPqHlUn0DSwh726PMDt6u6x6hNnIPba67bTnBsGeI+9nnOOHV/z6nPI2qvOfGw4j1A
         PvEkb2z8v4p2wlzlZSOJGcb3iG0wP2LG9FnkLoHOLGTk7KkMZgTGjEP4cw4LyxkglrKt
         Lsh6Jz5qGL2Xvv78AK2KF6QpbvTSfPN7XyWLydAFxICIkutdBtNsodHod/9naSDAepcb
         dFtUOe8z0Zus9Ba9EEtgUUPKcA+45ImkNVJElHSYKCvmZPkMA2zHZtS+UOGbkRwLf4FA
         0yU3FkUbvUTCkjA4A1Zf3KHMd2/sMf0WqAE0kbMcR5JsLPqOTSEW39yVMg5+CKkMDi7J
         oJNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797241239; x=1797846039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=iIGf2o/gFajDr1EkoVogtshiVvV3QhmpTxrtueAw9+MhmPbbQ10HdU512ffRrZNc3t
         T13vuoTSyiieauBNkvcO31aPU5Arq7Li6auvJKpYvelJncwJ8DSxcXAYWyhvhd9xFY4n
         F2hqTk2a/vYAS5Bp1nAZoiZPfnb4lG3XUjLWP4XbtFYm89Z8ezq2fTApDom8LwK9Lat0
         RCcw0Uy9/uG8XNBSuqQnKwpltJih4IuGYleuErWKIpdFuRBR3raTdflOllvKHW2dM40B
         BNGUBP5mr8/Z7/68s9B8xHijEHBH7VYbQeMqRPXk8lG4pyNqbNtvThNK9Wq/STz9Xrcp
         jI/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241239; x=1797846039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75zTdz/bobVphpdfmLF2+5zc5Iz0lBveM/Nex6JFvE=;
        b=ds6X5E8RpwBcEvibVERNM39jkj3RDeCHFz5kWBZQXBpOHgSEWoYwxb1SuTVKMINsIo
         rS903keepy6DYzeODAcZJA/SNY97mxAj9YrhjtQr1LpS9eBBz/uMuLgiaz63hjeuhWl3
         VUCVULrdTI5oohY40q8J7AgkICpxfYvSytZvgxEN2TIJLTnpC8Rh9Z5ewdmPApcLdHKX
         OGqgnACx5AJj76wnwpI0W6r9h00eBwQ6dXiBwdPJptcQOryZ8soXnhfUHLD+QUpueovI
         vnJczJiElmE3D29M5Vvz9TerW/rFj+mvHbfWGnCFEs4Ey7a1TdQFdBmPSBmfMe4mL/Cd
         D7Fg==
X-Forwarded-Encrypted: i=1; AL+hErFrxo91AVzuZ2iTolrgdCSR5xq2c5apIhJhffRb62njFItZP+aDOak+sKd4DaFhxITDAhRoy58huthfYg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGNaXJwkKdWsr3NyAQmjfhgAQYOz9d1F1iS51kFN6RB/vCRz02T
	K8aZImL/Cao2PSA+bSFx0PlcN6SlVyJH4gRIamOx8OOWokEKxSIlKfhS3EDKkfjwfxqWC/wL1Jm
	5NDAAeEsXt0wWS9ccnTcWH1I7BXzfeTo=
X-Gm-Gg: AZFdTZcEUDvGXwlvNlsMNAsD3ySc7Ki6RmaabkThF5kw4sDSAX2gw+bbBlLu+1wqP00
	EEIZkXQoold/Z3t1sqeMo9DgVhNQJeO0dLxj7tP7RcqL/VlGwSWS7QDb/9bgpZaICd/pV5rfhjU
	YgEbHZK9NJHHInoz/DEIFmXhBN+CEz5CeWzfpXcZFjCTQAnCgL4Q+FAkkfMeCT6qT71DlZBe0/5
	b/5gapoI3Pqdp2ofOTHK3AYShXyLBZj98RCkokSiqUDLZSw9bB4YxCRMkhsOkDSMroVoxk399Gq
	tkOq+s2bGezJmI6YcAZrR+kTgWHIdYG4cPadJSef271aHr0wI6mmINV6vPHFm3HfXKiSogjCNkb
	H2LdVwI/fh6H4ILib1G2GfQoSRoxzZWRKYDAOEPNwxV2VRWLLs7Yq/VwllxravxteKPJD+A==
X-Received: by 2002:a05:690e:1699:b0:680:3741:9723 with SMTP id
 956f58d0204a3-68067cc1d69mr2418142d50.3.1797241239129; Mon, 14 Dec 2026
 01:40:39 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
 <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com> <20261212182723.10b9f120@kemnade.info>
In-Reply-To: <20261212182723.10b9f120@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 14 Dec 2026 10:40:27 +0100
X-Gm-Features: Aa3M54q1lEQ7O0IYCnLCfNnbn-JRu9n-2XKPdXQW4tSP9_x2cb4K0FIxs71LWyg
Message-ID: <CALcvxfGBD_fB49EPPpn7M2yMyCBubHCV0fARYP9LAeD6Do4=Kw@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 6:27=E2=80=AFPM Andreas Kemnade <andreas@kemnade.in=
fo> wrote:
> There are differences here, while FP9931 and SY7636a do not have
> calibrated values in nvmem. TPS65185 has.

Thanks, good point. I'll use the TPS65185 as the reference then.
