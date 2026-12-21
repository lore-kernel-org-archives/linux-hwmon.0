Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797876745;
	b=q6qu3gJ6uo1kmZ2UI78yUz85ZmzP2nXyOQsoscaw3Q+6ma/xKyzkjxuL94vWxl4JHSva
	 e+sNgBakdVbYnJdBANU/M6Gl+pJBjQuRsai9Tm6emv7HAkyrnbW6Uew8Thwq+dS9wQLEX
	 Vo6jFh5xHW+GcJchlqbCB/4DUu8gTa7u4p89Fd/esJ+EPeq6rsltbX9GcgSM05Wxq9QWy
	 jXIv4AWtQqSxhplxfE9F5b+p1QgdiBjrBbdiu/58Wwz9vgasoJ0IQ4bWuHCE6KH98yZ+j
	 Aw5gP28zofyWUmzRAnefASD5FdWuhL/Dy4eoMEOAAeXg+CLDRWgMagadXBDRMVPeehA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
	b=js4VY9mQcodrfc+Us5esewpUqn+1T20QU1KoxvE4osvPrtvb35XJinSbS6WwWhE1oyUo
	 p/D8ulswefV+sYR70QpWwhiFu0TLOR1QSQJ9jD8dtG0mnlMGGSCrs7lU9hIQXl1WgISxA
	 QfhnDDVEhUQhbpDxFsesj4EGgwbLSjZ+0M/yF5oWRV5yEeOcfcS9Al91WhbOMdjg/6foz
	 o5LEthsjWcKLuHFJu+mrqCb6fzLsbmruMGdkss0T9xdZHY5x763kjHPify95mbd1TOrFS
	 bcDouxHFezIa/fIKpquha/RMM/HU74jUqECix8KcWdEC+zmMXRISA+TnfK5s4APYL8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b;
	arc=fail smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E904F606EB08
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 18:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E904F606EB08
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMfiV34b
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681d53ff8f8so78598d50.3
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 10:12:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797876744; cv=none;
        d=google.com; s=arc-20260327;
        b=kfJvJPoz84jE0ui9ibsmPFo4a4RD0bCSB93mr7yGMK9TGJNhQIpTtQk4dJ9ZnvFD6q
         o9x3BrpZLfKAatQwoOT+w0TmDXmrcMPAc3VcA+QrdPOcaANNigVVREs5gOhINMeMxdjS
         iXmBRqebi1R0VllvGbuPKCYnlLDUSRyVKX1qawH8pJwCUTcQ+E9egmIkg4n8kdQvWlX9
         ReuSIWklcsRx0TG54cbt0AOud88UHDx6jxQQMJKPaQnpMk3sxSxr9NmbKr7VxUHFcSVX
         ueTyqjgj4hvgL//sVlVgt7fE2odFgwF+w1P9UN08nkRsmlWdakQtX2fHqmvhkwVGEBy9
         0IKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        fh=8p3BKbhy7UkXENk6/7G+fVWsl3Q88J+wI3NHk7wGGVg=;
        b=VWsou1+T0Z5dSjC4r2DD96N3pDf0LG7fcJQGXcSAN4um5aQAsZRf9hFw9GHIQsHwsR
         nzjs9n3I5rfRavcRQ3nLP1DLXHtaEMYVSIBmbkaRbhzUxIJ2xsKyvq3voB9bcur/4mQg
         GDqpTWt5GZMK1jxZp9/mmazLnMXgKIHY4UpAbFZ4StH7QMcQQCDClf2lIF1ofT+4FLjq
         bB7W5t6miuSN2dGlVoA8H0bUA8FmSfNAQ87OtPcJgc+LbRWSPX6DyxjYd2tt8P+yYuMZ
         Idd1HuC8/JpAV7oH/4rDxxj9JPe/2pJhMFjn1fiTD5kMaarPpkaNGrpCzW6t5n1g4CPG
         9cJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876744; x=1798481544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=wMfiV34blaU46OYnd6z9ZA7TUbXziyV92rBkcKTcprduZdSAVSNX/1Y1OcjpIQqOVh
         J1M7U+te9cWoBdXALqVyl047gyicfQ5Q7o7iaqa9mmk+X9Yw+gP625Sth3wk/ZeG7LdV
         Bk7IBKaWeNvAqQZurvXeE+L3sG68qYFx5rlSjMKaXnG5T2VTZyjvU6bbyHOOt8+gFmC1
         QuttjTKnCKidvuFNx1pAx/pYAQ/KPBeF+M55wQVXofp97FaroZNxvP6MlhgVK/o/3R45
         OickVtv//QGZiyZLY6DwvrorWt8QyYXkFndl5xA0au5uF87G3lVOAFo0cF5lVVRwCCQZ
         WyPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876744; x=1798481544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWM1SaR1OTwZjiFbPzCwtw68zBcn3U839eDG+uW/lB0=;
        b=QyFT+ab2L9vXj7CSSa7T1gsD1r+Z2OZ4be2+3Y1z5Wzn/mUhcFUTZRndmseeFWT37k
         nbhXVUPnA5FjAlJtb0mNM+z2U8ZXuudPR9xcejv8w31HPYmyXhYSiRFNbYdi/xQUo4ma
         I3p1/0m2Q8yp7RG6NYyjTxOeo+u2sidQa+25l+sz8n4YGbVOMoMVZXgbI2hKuDRv4grs
         pPqjDvB0FitkhO0KzNvmK5N4HjaRt48BfciU9EWMsZpViZ+cQ6UCXyC88oidCFphtPc5
         0WsSDScGpjB97G43NOJZkndHsf46fJcLwjt/Z4n3rkZAIaH58at1PWGf5DHsvqW2+9XL
         gavA==
X-Forwarded-Encrypted: i=1; AL+hErGoQijjeNxWAwTRTMV3se/8Z9ut+yo1o0TKRTFHMio2hH3YByv6fD1a6ontI8bwwfaopRLbMnvM2Bml1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE+ojg7ml3tS8KAehXxqbBmfR13p2bwQEeFSFAYo/p5MocWMTKu
	3WHLGpkTqkiwgSaO417UZz/3jIho3y3RZlIK1MCOzK0bT7vE5FMrA4pcsMNq7NF7cxepeLYBiQL
	KKXYSMfPShVWTdh/ODscF/f05vx/LaRM=
X-Gm-Gg: AZFdTZfVO0JP5X+mH/zbBtwmKP8sNpbB7OUFqrGkgXU9V6iLRCtNDTtWnpOgydfBtRo
	OsUISY8yGy6rt8U/7k8hJlnlLol9DEls6Uze8vM8NjZKdOa/l5AASvrhILgP1B1jf7EMAjmAD6C
	zJkWvWWtsHJxoK++imDnUnT6QPh+HxuNqPrcx2jNdnNULVoc7C90egMo6wU6lGn1ilC5ROotxIy
	7FxIUPciTivZXI/bHRO1ug7YSf7FnA7j+EGeUtSecYguwN83q6XNxYAUhuRNb7Cb4d4m+MqqReP
	0dqoLChF505r7jmt0cyAxM+nhUeryTh50KUzqqFtoNK7813pQcL0/sFGUgliF9Z2BhBuXEsI1lx
	cDItYrc+4iM+xGodYYelf6hlE0lpoo84C0g/stVrPgWeXmSttSwwTiJcEbJZksmWYQxLiY0CVE4
	sGhek5rgI4w2eEBQ==
X-Received: by 2002:a05:690e:d53:b0:679:a03c:3cef with SMTP id
 956f58d0204a3-681da7b2f80mr1672883d50.102.1797876743796; Mon, 21 Dec 2026
 10:12:23 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-max17135-v3-0-812e15abee9d@gmail.com>
 <20261218-max17135-v3-1-812e15abee9d@gmail.com> <20261218162238.765007e8@kemnade.info>
 <CALcvxfH0sdgeO5ODYqEDD_V7W60CR5==WAmE0U6yYV28ksLU5w@mail.gmail.com> <20261221-determined-elusive-smilodon-b91bcb@quoll>
In-Reply-To: <20261221-determined-elusive-smilodon-b91bcb@quoll>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Mon, 21 Dec 2026 19:12:13 +0100
X-Gm-Features: Aa3M54pEEtPLoeukANnH6JowdI8UyyOyAXlY3Nbt0lF_U61iSM_m6ZSr2XBHfGk
Message-ID: <CALcvxfHqUdZd7XrFsMx4Qzgrq30zxCd-PQC-St1PYwoeTdYTOA@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Andreas Kemnade <andreas@kemnade.info>, 
	Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:47=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
> I still don't get why do you need to express internal supply
> dependencies. I don't see DTS, so tricky to judge overall usage of it.

The hardware does not need it. It was there because the regulator core
finds the supply of vcom by name, and my board renames the rails:

    regulators {
            max17135_vposneg: vposneg {
                    regulator-name =3D "epd_vposneg";
            };

            max17135_vcom: vcom {
                    regulator-name =3D "epd_vcom";
                    vposneg-supply =3D <&max17135_vposneg>;
            };
    };

I will drop the property in v4 and let the driver follow the
regulator-name of vposneg, as axp20x-regulator does for its internal
supplies.

Regards,
Michiel
