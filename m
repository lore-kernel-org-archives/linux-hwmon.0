Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797088052;
	b=jEixqwlHLT03Cr545R8/DpIrfB/Qt/AyHtg99WcPSdz9Wnxghn5dIabNRZy1ayiAN8qA
	 acbc+C/+HfaChjrVjOj56EXAnZ/YMqzv3v9+nGVqhFbyP6Z3Nh6kYmVZnn4GXfYOgJMex
	 0KNs6z7W9QYslbGvMEXY6/flcLwwcAEExBSl6pXVvRBMcUWBquCVaAxnx6fOHpevqcaF4
	 av/3rc5BZffeuTXi/tiAJjYi5gNqKbaXotQ2wbEnnSWDwNbm+ov11O9PULVhQI18nhL7z
	 ynkjiFVmbuoPeAaOeahhUAvtLrgQHhWBXqYO/hjo/r75j0KbVfcmKTpfso5TqTodtdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797088052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
	b=CxicPot7xbQa5BzxYfAr5uhAL0NsWjQBi9rQU8MMQVftjR79p+vv+HZmKqQp76NKZJmS
	 mFyx4JKb55k3KKtinNhTXihWMVdpQjHI3Fl6o/VqQNE3YUBqpwP7SQT+4hC7qj8K6CJyA
	 cXPLSxoCNsb7BUiagCqq5LckNXtpkHhXNABeIzTulOm7cxyx+BYVQ5J5cEBVB905o/I8Z
	 7amXMnK59iFCth8ZozQCYgdFJNqxVzLGcHGJ51ycw+obR0789rBDFvB4lrxeBCdJGQdjK
	 XlANw69FSkYx98NixqFboacRQTAgbOKx1Ycx/o5QV6VQfvOhn6NlOem7ZdP/+yM77+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF3rjOQN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CEB606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50CEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iF3rjOQN
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b360828905so15976317b3.2
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 07:07:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797088051; cv=none;
        d=google.com; s=arc-20260327;
        b=m/eNy3xAdyv+CsoFIh8Be7Oyy3mP39dfWnMLHqFVfS5tQgn+syhB0KLqaKHte8NekA
         XLHjb0Nhp62bDVPuXi9oaW/jnp9ouiDHYMZbKmh5faYBjVqgoslPqQS5NsOToQ13Ckh9
         lHOSJqCKHhUvpkuJlnL8zLEI8Hwi2LoK68JSVuBqziG+Ol5iyYHNaJfxXkuaZSsXqHgq
         LgjhHHx892WH0YEJSXeZ+dzTJm/E0/r48UaiHfpuiG1Wz1epSinXka5Ngd6yIdC5lyjB
         DhSMEhG3xWKqg8ANUWuRYOGQfWD3Nh09uw3FJORtQPK7dU8ILcVL/BsBrDVqQ+udg7V1
         AftA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        fh=OYhp3EASRJFefp/ZhqB9yj7Dvo4AnmbphhCss0Wh7rM=;
        b=C0bxz5OO7CaeMfeVKTPX/Jf7fluEJhfifMPrVeVlyvvH9e/UzZeCNy5hw8RvRe0TGM
         vI4bRUqrwhixNQj29Jinry3oNwoTgmBQuwnjaCRy0YIO1P8BGTlfUlincaZ6+Gh2hrv5
         nPe25ZwrS7ghrYV9IRx7B9GEOVSM9O7BE9/suG5AYUBTe9UDSl/TI78NfSdbkrPeuLwA
         NGKETSsQ+xhMQXcJWkraUOZ5tZcq0p0FdOk39J+0Ofd4nDuEWpoa4YcQBNWEWSCRfoOz
         XYD6Ol1UVfHVTlceB0ywBy1+fsu4C4levSRPFirYVy+vB/oQe1jxWJ3q/iIjPNF6b3go
         ncmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797088051; x=1797692851; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=iF3rjOQNuFN/cNCDhCPGjiZ0yYSVp7xXbowPWkjsFoOP7eUmPS5H8vFUk4pqlGPM6H
         t1ZU/x2MDHMDyRcpWZvCEJ4VrronG847vMQywFpmSSpi7KtbvYa+mNDpl8iz6t7ffHt3
         Oh4SDr1eLAzxroEiPZEAT3YgMQvsav97n5KAXup/jej/ctSx8V5YI1v2HgTBFaIRKavO
         WhXO5V27XLuidP+D5gZRJWw86BRQ9Oh0f3c9kZRAPwUhVjc6KyghO2JG03+wbQaQgwe8
         KHpRMa0bxL2b4UiqGSSo5IAWmBx1YmmMOJAfNRhpUhwaZFuD1DJSt3hiGiDd+R3otC3b
         t4/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797088051; x=1797692851;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GL3k62YaHtXBVO43JcovZPXc8Kj+b3Wc4SSNGN3ULow=;
        b=ZtQy8qbjVioTsEDH1EdyGkhy9orQxOsdVhl8DU3sP5BtS9pJOmLjIwqpc8FDmu5oR4
         18zYfXTEr9DQqaQipvJ5rkYPwYEVX/mS2yncxx6Lwbyz8lahOHB4/MncK9WGOddv3RYD
         kL71iXokYntUqAyDJtpY+VOmtgae14sO1IIOnSEW58ZzGLzdMLIw5PnR9/ryGNQi/aCL
         1osVfENjjYhUZLY7M7wXp6vVpsl+6N0rIJDr4H0o6hjaVUMK/SBEIntMPaPEAEySt6Qt
         vjGCx9onpKAB1a82DgcVTqdtmb/La+TJ9/R1de1pYAMXZIvgh7d6BZiS0jRzrYMEbrUW
         p7Vg==
X-Forwarded-Encrypted: i=1; AL+hErHWrt2vI8Z4iVsZMOSkDMoMmYNJAJZEunVvqitwP2NTGHNUZwXyD8rl+KJEo0dhNGK0b7WIAbtBSNy0vg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/itWn1Xcl6PqbzdHGe2g7fgap5mtK9xFy0p5eu6UJ+Z2Zt42E
	d4EzGauQu/kUNMcKm7QlaYPYYEZFcajHwMtJN8e5puQOxO20EulR1SZj68wdF1wfjuZgjgrDZSg
	+Wc2861K/ROZDdn3nwBf8JlcrlfPYgKw=
X-Gm-Gg: AZFdTZfzMi2BA5GrEpYbNinbxHRzF8fHdkN60kc5L55OgonGwTq0+S+p4MeQjZs5MaP
	fYXF08zL8WrgQ4qiSvrcnawmdxg3Y2R2Z/hZoHHE1OXzYNK2JDMMdhhFJvYOguccp3vuWEDdrC8
	pOCRnm4J5XaWMYq7YKcpBnIZeV37LOFhDjZrJDJZJOfmRDqMarG3I2FC5pBudg09rOAM+kGWzGy
	kF0SkI4gnCOqb8KKYsicS6xi3WZdoRRCPMOqcaDEcXiGpWulYotQw3uwQMs3eGmxz7WIYyNy74/
	g5JxwWnaJ/ToTmXJoWvdTV3csJcQXEQh6Xb32FGFZJpit3p+7aZBI8H54O1zTnQRaCZnF62WH0W
	c/DYKkrl2trRJnrdITiltlJSfSlmUo6meF9ezwuiY96IAQaBjAszIBlKmftnJ1rTll9Fn
X-Received: by 2002:a05:690c:ec3:b0:8b4:d26a:aa7f with SMTP id
 00721157ae682-8b777608818mr2982477b3.34.1797088051327; Sat, 12 Dec 2026
 07:07:31 -0800 (PST)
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
 <20261209-max17135-v2-3-83c7d4e04dba@gmail.com> <sashiko-outbox-259186@kernel.org>
 <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
In-Reply-To: <ae012046-d667-4244-9835-bc44b6979f7c@roeck-us.net>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:07:19 +0100
X-Gm-Features: Aa3M54rIj4zFJaNMp-Dv8mMsayzBuPICdOT8Z20oxwN8FmSYsauwJUi46mJG0S4
Message-ID: <CALcvxfFihKH=JQoeqvJ_0ZS=dqhps-jNngf6KVy3SdhaBqMhMQ@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] hwmon: Add Maxim MAX17135 temperature sensor driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 7:09 PM Guenter Roeck <linux@roeck-us.net> wrote:
> Good point, but it seems to me that should be handled in the regulator
> driver since suspend/resume which sets / clears the bit is implemented
> there.

Agreed. v3 clears the SHUTDOWN bit in the probe function of the
regulator driver. The hwmon driver stays as it is.

Warm regards,

Michiel
