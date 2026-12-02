Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238296;
	b=hAKIDH+DVzIyLJfu1ZCPij3hOwv09XZwDntEtOUuISrcop08WzKKZW8jElDgD7yVig6P
	 J9amPeceXxkQ5zI8w/fJO4k1xRigGvwNn5V/Q6rnrw8JTZOC/ga1B8bKLHfFodZGbxTJy
	 q+ujvk94Lwile5elb4QXNoiRWv/8TSQAc0or4qgbVd/5NlNv/5XdZ43lr9Ye6qyYVOXCu
	 5C6frEvHa2eq70kwAPkYgQ5zbfdDHgZjYlV1gn3dEzEnsEhb4luwDYxCw+xjMGwdbQRMa
	 NZ+DryQH/bzx4USUz6ByhQWm6fr0rDMmz15tTg02csLNjOXGZpaO1/j6l/yrGpUxkVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
	b=x50VkpcNEcL63Ww8j4BfaGjoCSsQLikrAP6ffxmyhVt4OOdFiHdaYDo3+WhtMaHvbrE6
	 YXlPQv0z9eSj4rFjfQEcVQSfszzRZww8bZoBSTdLdyDZ8yxYroX7H7tnkEqA2C+8u/sAu
	 TS6ZYEd/zwA/pNK3x70x8qTFkdEYKE+4uzNggdYh0nKzMTyNyOV8NxL/2oPGVwhGocORJ
	 Dt2MJqQvXjp435/lNpJDq0O88g15osfwNG6gvL1/teioR0DCA+L9wk7WSBo43Yu7K1r5e
	 5+zEZmbvIgPhXfyhvfcKa98KJrA0lbcDcyYAjrmnnHaAhprq1fpgBjt6Jx904ILk/Mw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uANalgI/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E9A606A322
	for <linux-hwmon@vger.kernel.org>; Wed,  2 Dec 2026 19:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E9A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uANalgI/
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b595601695so61897387b3.3
        for <linux-hwmon@vger.kernel.org>; Wed, 02 Dec 2026 11:04:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238295; cv=none;
        d=google.com; s=arc-20260327;
        b=dv2Ts+jUOA7x2NPz6iBoEZf+3LLTJOL8cot0EoaM/cojVncAy/ecwSwF7AauHFXVD8
         njcEh/ljkdTdNtyQR+jqYmMmY7Z1c4bwXTlZLpiAgcZE4LB5lpke/ITZSTs4TzCAin8x
         Wb4WErP4VfpD2fRhZXIGj/Y3ldAud/+bg639rngR6kSgItVU3ialKJx2HXTuS5F5TOfi
         9n6TJmIhMcG28xmpCe3tBhY44dNgyY5tSlclt4OkHWKsg5MIfB38m6lqsf4oNwHXtYic
         51Yuuepgp85IAsGzn4EEbmnGlV6fPypcrKYglvLa/I2OKTOUarnzuo0i076twva8CTJa
         p4Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        fh=s8nnFX1K3ZaMO0+CusKUaq3r+EIlo02aEgLLCENrm8Q=;
        b=RAqrEBcBg0yiJR6kn+tKgjnr1urRhcFiNV2Du3+CCjWHquLld2CYdH6rtQvcPfRO1D
         bKXLmF2ojeebD/oMvUO8cRL2ylDyl7i5GshrxsI6ve4rI8ye7L655UXtzjkr3FMPPQLQ
         4DvDt6jlLav+ejWS5nP1R9a+AxxKA02NJCHdJJqcg3aVVxIAciyiPEtCKKNz+7dpHvUK
         ZgywjDSkdZZvJvb1kc+HI5Rsq58l94UKy6sdgUGzjYKmEzMP1RgCzZmQUI5YnHmjBpN1
         epiIUSkPlQg9HMjSahsQerbg8uepCI1onxzYYhfc3SSLvUbW+0qtupaiFdky9OlnAfh1
         HCQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238295; x=1796843095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=uANalgI/TEIDnTel2E1aDYg+qbMIDH0UL2g2DrDMRZ1vda19O6PRSzIskT7EHU/0kJ
         9hSmD0Fuf4JUIDEidVtH1w4C/poMqKe+unlCPRPbu0fAPKjHWt1sNynMREGyY1raGSqK
         U+Fzkk4VzB8mZ5OIbHHK3AtCbXpQrLBw0/i8TL3mtff3k8MdyRATDWVnT2hF/HANCzzS
         k+C29oRnSM1GV7Kn816EQRtyoLCKAC6d0PcLhXRS4LLiGD87sxtS5gn4dbPJp7RO/16J
         ZQ3ixW79zFePW8T/rQQHiZH+OTBgDHgmd+6nFyj8xLJ306N3sb1cRTm/VF1Rp3NfcIWG
         AqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238295; x=1796843095;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dWix+WSdXWUCv3WMGY6m5qfBRIxhPJZmJ//BbLR8Cdg=;
        b=xRuBkHr2xm+MJWTLHfg+IfT+q6oOytbfLIsMJGp17t97qlaocIrzKqmaHbRiQpjF9E
         J+div+a++9GoNumdeHkF3w/d7N5qk74Mg4k8P3ZUsf+PpE9eucCPsyJlG1xrMx1LKx+B
         JQHRDwvLTYgDeMoNL0vPiX56WXBHcmSZz2DHnobbtvuxaT1vszJ2K+saWgwu29aYFaZo
         cLB3VoyckOWvWeJQTJaMWlE1sAwxq6MrVmp4L3irbhSw82uQHZFxiQelJOGfsnh5seLX
         oS+gZr36Q2aXSEqXuWuyps3z/Jwf5mrGSRElgNk/k4ukwlmshRdUbw61h6/qm9AG2Z9Q
         V+Yw==
X-Forwarded-Encrypted: i=1; AL+hErFCRZN+1II0cIKO0N6/RW0rziSsUmhrJxTXorJ4yfCjhZlKpXkZjjp7Xp4ALZtFwKXdCotNwrKl/B57KA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9XGKBA4xESfO9t/HBuyQsDC4ApiIcfqSdWS84BkmNeCfPL9h/N
	Wkd4XsX6afw2EFHhA4BN83ORbZxeXnymFmAnqybE7siwsOszNE23v1sLjzWeR31aG0h5ojdSoVf
	uVwMdZlJmHfRMXHvFqTZDHnQHQ3jgO6Y=
X-Gm-Gg: AZFdTZfDAzEaVKZ4wp9Vj05ItRBp/67SQJlDaLVyEq3y0n3m5c+lAsLkQKcvK/8ZdiM
	X1rCZFel7U2b4Io7KbgelkKF+jmjgBdj7qutpjPlMoD4TDVtY3Q57YL1HaeBKCXhq71ZTytXsWd
	0XwpvTNo2kQljK/M24RosGO36apeObBsfIWWmlSmZiKq0VySbT6kx8mZ96sl99PY0EWPfqPXUTh
	lFJRdw9jDzjE3tVBRkaSVRmEjdjYbNwExqA70n1oFaAqt1cKgTyb0IgqM42ZsRwADLM6QPn9MvH
	z5yLc6lTfL4VjssEkDCZz6DvHywEYjSiAOCDQ2k0GJgGe7/mhnpVWGgv9l7LLhW01zUiZIrcQVw
	08yx183lfWDfJbmgD4v8jHNXwrkkrI4NmBoo3eX/jN3tz2cnS9lFD6/zNlYwfWDa+KW5b
X-Received: by 2002:a05:690c:4d02:b0:8b0:97f5:a858 with SMTP id
 00721157ae682-8b520500410mr154613327b3.59.1796238294862; Wed, 02 Dec 2026
 11:04:54 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-max17135-v1-0-beae6b70d575@gmail.com>
 <20261202-max17135-v1-3-beae6b70d575@gmail.com> <20261202183602.0dc10175@kemnade.info>
In-Reply-To: <20261202183602.0dc10175@kemnade.info>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Wed, 2 Dec 2026 20:04:42 +0100
X-Gm-Features: Aa3M54oFhRN4vJBWO5mSSbndhzE5eM4MU20w_8hgj-RbQPRxFXIH1pBjorecsCk
Message-ID: <CALcvxfE6KDQ1iRZyMjX1ww3O9DitiZD55jXfJuRv_h68pRECqA@mail.gmail.com>
Subject: Re: [PATCH 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Andreas Kemnade <andreas@kemnade.info>
Cc: Michiel van Beers via B4 Relay <devnull+michielvanbeers.gmail.com@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 6:36=E2=80=AFPM Andreas Kemnade <andreas@kemnade.inf=
o> wrote:
> just in general: do have something cooking to use temperature you graphic=
s
> driver?

No, unfortunately not. On the Leaf the panel is driven from user space for
now, which reads the temperature through sysfs and picks the waveform.

The vendor kernel does it the repaper way: its display driver averages
two thermal zones, the battery and a thermistor near the eMMC.

Regards,
Michiel
