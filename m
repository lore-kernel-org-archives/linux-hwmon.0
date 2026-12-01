Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163880;
	b=4nxb5IhiF42WQYzKr9nqoJxD2Bi0zR09vUqcjdrD5ccIY6r/xY4qHccnpzPx+2WaroOi
	 6b76jQq1GrCM3rCRp34x25bBQquib+dgpfFCbqnzTBlmLvv638Dq4dIVO80eHIqqdw8Gn
	 bNyFD5XZmPr5ODbd7DL/rmx73m/2vnXnVmp2Cv+2H29+WV4ONOnl6KlFiKzGRssQnh5Sd
	 byaFfBWMTnKHaicAUiXJ3QLWldRBpPJcNrNA1qxrZWUq7wvvO7a9glEvGfupcrkWtT8MN
	 GjnY/jxJBWlmlWJgRNrfNz7SUrWlZr8bMQXgghvi0G+WrcZsts0DzjnK4n+2+xcYIgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163880;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	b=rPpi1rf9dKw6tS0IeIEEepgRl8BzCILJO0yY1fFrMT2pD9Eiop1rSfYyTzZLCcg5g9KV
	 T7urPCUkEAlI643tkObF4Stu2fTZwE/6gzYluV8ua/VVXMwEb9VLJzK3AIKiW+b8zz6PW
	 JyGjdHIOME+xV1l/daEBkDFqzO6AIZZ03HLFLtyc37LQ+01EFZaVDS4WaUkBqy6catMZt
	 gojh5b2bkBx+RgNKhCczRl9q1sGkdwxOuFMB4YRWkS3OcH9UsA5a9AQEGC15VJm+VdGBV
	 UnK5Y6sDB3kav7OIrP8M2q5ObD+km2klGT9yq/8jaSThPUWdP5tcdRCKcfFn3x69Wog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DCB606A329
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AY116eSm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF8C71F0089F
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 22:24:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163879;
	bh=n7bSo3gX6IXKvF8gMghHLn/DlY0Ld/anC9YVjjwYGUE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AY116eSm58sK3r31PfqNXObphJagSfk6z73gwD0W+rDWmTEognDRK2Stz8YZEMYfT
	 FqgiDnEJ6b8Eo/mli12EUkNsPEPvSCqpt/PeSLi0hS0iqXOE7QDWeAGyzajwckzolB
	 Cg4LaGzQWHWTWDkT2FuUjr33Uj/ln+MKyyBqBkckbXMhXx5l4JipZbTjelZmOBcbTE
	 zL6lceRgkOmOR/FwIpIPDCKCzFEasfGdAExfKTZMniqqL7c5x/xm8KkblVopphxy6+
	 QUCVGA6CZoqOKHwwjYAHmyrqoYXnv3cOCe0is5uS9Zdy4fJwH8f6GqFg5oYolah0pl
	 v7gdE8dvMGlTg==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3afa1c39cbdso68139541fa.1
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 14:24:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFmkHdsZM/6jbsz1Ojyv/r1xF4U1aYT8vvxkGjUcli0bwkCECfM+r5ii4AsOXZowc+hQldtspnJ4Dg37g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jvfFuRUKFyHl6E0dG/EqOttUZT0rq2JGdzagBNEBqUgXiW7uw
	yD5hXVvzhvH8gwgajM8BlFhBxc7Hlk7paYW2ETSB40jvzU2c+g8++GvpErb/9lPLgtDqY4HAXiL
	XGbsLDQO+irN78xW7DVuBfUjMp12yQkE=
X-Received: by 2002:a05:6512:1322:b0:5bf:d063:619 with SMTP id
 2adb3069b0e04-5c1bc800ae5mr12099697e87.28.1796163878531; Tue, 01 Dec 2026
 14:24:38 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
In-Reply-To: <20261122-xg6846b-bcmbca-xrdp-reset-v6-0-bf2104a25095@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 23:24:25 +0100
X-Gmail-Original-Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
X-Gm-Features: Aa3M54qBpoL6n1tgnpNQoH87XU3HOQUmV_8zUJoSWiyu7QuCz1qADuypEyraWpw
Message-ID: <CAD++jL=x6expey+mOKbrx-SwX4sR7i5KmFHajgtLSjQGnaExUQ@mail.gmail.com>
Subject: Re: [PATCH v6 0/6] BCMBCA PMB power, clock, reset and hardware
 monitoring support
To: Linus Walleij <linusw@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Ulf Hansson <ulfh@kernel.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	Brian Masney <masneyb@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

On Sun, Nov 22, 2026 at 9:32=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:


> MERGE STRATEGY:
>
> Through an MFD immutable branch once everyone ACKs the subdrivers,
> it will take time I guess. Queue the bindings and drivers in MFD.

I think we have ACKs on all patches with Ulfs coming in, and
just a non-issue Sashiko rambling on patch 1, so I think this
is good to go, if you agree.

Yours,
Linus Walleij
