Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621240;
	b=JvikX/LlqT40YddVsMAOCOh2LplS/jY3/VRRDj3uBU/MundKBZGARfnrmCiF94Dg9y+a
	 8uMMzvPWEXW2gHLvWyU3eL8Cike58ItWUkhBVZpcdN+NffKPN4lhip788tWOGGJpeBQwc
	 1B6VTHTa855rH46jA4GIKypdzLJOkHjcUohZM9EYj0UkPJxFcapLq97F0Mart2j7hh0V7
	 Za1dl7I645e5sa/IYETyoFTS6q2w0EkeeoIqrN4kbK1BCOFAgbPrTk+koeLGTMKlSV6LI
	 D0HARCwuVpaVl/oCWZo5RKXBhA56bb2ipL+lktYX2ZGAiq1V+wpU8KfqEtt7WfvZFkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
	b=GMEBgjq18PFDHLGPv/zQ0l1MBnzrTmnK/1tyNT/uBkfvGWjkf5aApH1gsxCsI8NSmrTz
	 YYj2CGUGuOBPmMMdvgKcnlDhjIxmMyUZFhL6zQ5BDVP+zUDvoid8CyUvWkyvsoA/fSQcS
	 4iXUY8v09PkC3ZfsH4GwskozOtHuQX2xshCTQz9MD0vSIAO6zqN4GvPBjNptPadVEKRf2
	 dKWvX8Is/HDbZ8rabVU87upJfDlRAAfWodcoi3PVsNUaU0qtzCiajMWxLWVCoPP422Emm
	 /lH6P7WG9/YSBuUWDGmYE32bjJiqawhuLuCKkkK0SfZKx8/z1vDAGeI8f+G57Jf1SiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12162606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 19:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12162606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHEyUXan
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680b930cf8aso2184588d50.1
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 11:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621239; cv=none;
        d=google.com; s=arc-20260327;
        b=ijMZkNVGR+b0RZwyLEYnUxYfXwtwLQ7ku1/uBkS8su/Bl/6l55Wn1JVNPfIyay8XCr
         2SFojMLij7upGZ80qOMX+JJnF2LxE6aJI7ObiRqnVguNT0u9tlYgpgto0kDza66URpYK
         0uifjXAZxMkOI5GevHfSTcHB5et8EuZoJbJpFwHpNEHvZk5jeWCZLm6ecbUhYUt5Adfq
         1Kqhv6mcGY/AOElrruu42sqcBlFU/zBFckLiz/nIDCDEfAwE8/f6XaYQoDmGQvlITuT8
         eU2NRR2EAriBjP4nZ0cGm+8APK1AStGjnbV3IuVdZvFEHUEq/3d7wGgm3jjSAv3CyDCQ
         YB8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        fh=npgFhAXkJrgRywlVft75V5ur/4/DO5+QSOIUOQdwvEo=;
        b=DcaVHXNhLPrbdrQB32+B1PNrRBojqPobRl0mslehg09tDaW4gUQvvYBX6+hrhENFFC
         e7yN9NV+nG7lourss5+yJfW86x6KeElW5y0Ye5//U0RJbvpSy/q3vwefQtFSyzFrlbjR
         BDMhnba7YGPfHos+/NTkfLfl7OB+pxuExcl1EZm6BtFe8vtsJi0LGVPSgMeK0KwH4zWC
         w5A6AXQTbVBg7ML9D1hqWxSVthHsxeQPH3lH9wqFuK/qTR6ycCZLT6um9E1aKzywLteq
         Dkn7jF/jErceHWNLheJHW8ZLduUjARl7pUVfCHtYDZmvtAd7wWjowKyonOrQqpK/gi1/
         Yn5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621239; x=1798226039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=EHEyUXanj2OqNVIjKMeOvp3xGGqB6Iy0IAuPunpWhII8wvYR8NIQGBn9Xt3R2uAn9w
         k21pYaVxXqh5YmkzJjZQrglKyAdmtzZ5dYVkvnSNUFbHiLgeWSaqKuGsb/IdfKk0cgJq
         XP1baiHJeHZ6IUifckiypN5GnTL8je3kHDLnswyhC5wtZ26IsOHD4L80N1U3IWIaI1kS
         8mqw83jhqFIqTcK9oMABOMEXnBRZhiovVEctOGyoDU6eBLjKnRYX/A1gR95I2D3Wpfzg
         fM5TycccEMR+RsdU8ZXkHOLK0ct2cCrSCZYLpir5YLFxwa0+FaPZVcatq1Ujo7YI0VDV
         R0cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621239; x=1798226039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFcuqFwNx2QgBqDNG63f0Hk615W7rMeu7Nm3z9B2Kd8=;
        b=Unx8M4f6lqRu2gICIYapvgXRpmfifNWLpdZtTIidZ9j1wW1ZQfrMt89pE9qf8sHbT/
         3uZDbt3v3AFbEDhOnGE/0MaT+HR4gXJdzSp9eLUVu95lLd1+40UKfUTm+IPa0LVerN4q
         v74VxpJK5YgweQdNN51juYYeZy4rKaskkM3t5wW4TmKQAun0NqXwUQvA32JikKYwux+3
         yXG2xfXUxsm/osbbofVYikQDnYYnG7oV3ij52MTUCAcoB5779WSLyCS1237e2Gp/mGbB
         074H+crsht4c2BvTFc6s4MLgPOjPg14sOXosCkQ0REppWsyME1RQ4K7TEBnigexaDaIE
         zgRA==
X-Forwarded-Encrypted: i=1; AL+hErGZcK/Lr9LkeOu//umw/NIWJbJU+EOEASWRYmOqo73xYvbjm20iqz8r1GfQTuXq0WCFAdJG8O12I86R9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFv3QHLq8vn2VHoEoglwHSJfUYKyw5WllYGPuHoI0MylYxe77LY
	jc8BCox4s1LWeq09TjnuX7W/cLVPg0ar//5+pl0zgd4fiZ8jhijKuzBlWkgGs5jtW9hWu9vFlM8
	tUHJIWiOIn5O8dAh+vWOqVruYuwVOkbc=
X-Gm-Gg: AZFdTZfnCoGqGa6qLNoWbZeKQOqObhkFsfCH1R90CvTznZJ0WaFrxtr3yB3dgdSxJmi
	C3NO7md3KQO40O4bPQWHMpyCUoeCeGBc/YQuOoRyK4b4k3zSGDR4kh2x9z0tKhAbHfilw2lSXsD
	r8iyZax+KkdPOeRG68Jmm6Z0Ee5CUUcxu+n+HskvxSQusefMU6GYvEA+4kPOqjXh5TgDIXKbAIZ
	wq9luQCmbKUlRlYV4H4rN6nVcYEK5VBg6vPSLDqaZHW3Bv0BcDas+fno2Nfx7YvJ4IHTbN0kD1S
	2k5UD5VUorxUJa2LquRhnvh5mBSiAlB9sKspoFpoZsXOgxQNX2FctrjRFNLQiyC+rsEO9cdgyIK
	hziaXro91SGnGU/mCMlgVS0Zg/uVemB6SUIXb1iSUsSV3lGoDPxTJZtuv1virbNWcA0U/jBYxBB
	tRUC94D8SqIKeZkA==
X-Received: by 2002:a05:690e:150b:b0:67d:c309:5416 with SMTP id
 956f58d0204a3-680cfa9e8b0mr1400966d50.105.1797621239142; Fri, 18 Dec 2026
 11:13:59 -0800 (PST)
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
 <20261218-max17135-v3-2-812e15abee9d@gmail.com> <ayVpQGGG2SibpSlD@monoceros>
In-Reply-To: <ayVpQGGG2SibpSlD@monoceros>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Fri, 18 Dec 2026 20:13:48 +0100
X-Gm-Features: Aa3M54qAyqu_KmxFY_yw1tlrqlOar8RCOwFBj51V-f_RHr5UNmAxcQpyOe1su3w
Message-ID: <CALcvxfGvYd6_zUNL71LNDF0EeVo+WJO0S=b=8K0bavN3Bfw7xg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] regulator: Add Maxim MAX17135 driver
To: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:18=E2=80=AFPM Uwe Kleine-K=C3=B6nig
<u.kleine-koenig@baylibre.com> wrote:
> Please don't include <linux/mod_devicetable.h>. You only need
> of_device_id in your driver and <linux/i2c.h> already gives you that.
> So there is no need for a replacement.

Sorry about that, I will drop it in v4. v3 no longer parses the
devicetree itself, so <linux/of.h> went, and I added this one for
of_device_id.

Regards,
Michiel
