Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797469465;
	b=YFtbdZ0rOAkm1DKeJ2872gPb9sCLML09kyr3E6Y8YzIy7hXVam8z4TM2e4+syY1+rf5X
	 kwixwaG1+fzbOIxjD7QWPLONDqXzO5u4z/hoYM/M02FtA43uFq9O/o8+BsibyFeBmViwk
	 ubTBs/swiiQQFowGiXuxbR04w85myGCdgk6eauU8pZqWETzw0dpxmYvGy7l5hAwCcmODW
	 vd3CV7qB7G1M12Z2ctkZ9JjhFMhT8sQgwkZEPSmth14yYa+vIi7UtyTBlAJ8yzibofyG8
	 Au5caLGhGKaPZxL0LCIVdB0pFsEeIrnbJTpwSzpHg03ZuSnVFaR2tzriOwdWZ4VR+hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
	b=MS6J525YQ9l4SZrFG4Wk4Z4b3Kc/NwknaZZodVH2mgiY3k5itqpI6fc3yFJcJBxKzt2H
	 jCpzBWDgQcY1H2zrq8SYBodgJds5R25LxlBL9UqiVaxDuncqh4jTuH8BWtkllcQto+YYf
	 W+vCccON0CszKUNHe7iDptlVomiBT3F8mLCNMFFt9RNvIHdMeMCE/8PN0CZzoz8BiBleW
	 5HjpJzdC7r70AW7D1eIDpLzrxwYxZHWbMGDoKIE56XTJ+oKy3hP4DmdcFn3NBcyhUOewl
	 0uGJtX+51UPsrsQQOBIruom+ILRjK1N93XptgQJSDf4e99LhVI0Dl15JJ3dKdBk4/FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2990E606A321
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 01:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2990E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6wwU2Nk
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b049886bb1so2058491fa.2
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 17:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797469463; cv=none;
        d=google.com; s=arc-20260327;
        b=Ux2S32waxO1pCh4ZCXX+ToeYEDXX/dWBuBmxmtkBzVfEzEb85HzaF5JvrtNj8kv979
         wNs4C6B+AGicRJEX/VuCAF6z8Y54WvQrHSlXPDgwldftMzRPoSbkXGrcs77RO6QAJxCS
         uAcDfFqox9mmISagAe7e5a+FzH9tdThGVLYYrhXFw66b+LWGp/Mt8/SPfPUS0dOMXL9Z
         r+oLwAPpDH4lYszVK5km2PCALWv4Pe3Yfwla1lLxKMDW2bQDLaAt3rovVaJKIKEsB5Bp
         Z2sKfOmjlQgV9QKr9XpemR5Cm5BG1YUun6LnYeRGKefmsJuej/0DxbGtFRFfbeoORz8M
         osaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        fh=2KyB1HgX9VE5I5PW8d72ygbcijXYHyc9wpp6iL0O/jA=;
        b=WNtIoGxPfF+XVDfGJURo9Ysdh3Wnhzz81qVYzKMqRF9AlvOk5i32sIK46anmIJr55i
         EMl2BacW+Ucx8A62mp/kzBPdb4ng+pXMUHcYbic0JwUB4yinJYLhZ338AnhL8wSw+MIU
         gbyeBKreVssMy9xSVEvqtf8sCOG+E68KxQ0oyeKLjhx6TcoadSKsbnENmKjgV88b6uKe
         v938ZUYZ4EqhkXqf57AzClJvHQrIQQiNoXSA2gOq5H4DASy0IV0KJblhAal7KQPhbmpk
         GC27Z1m7F+2jtkqb8IIfzAfp8yc/0nEPPnFRya21dzsHOQAF/tVktCALxmI0eZpgFQtJ
         CSUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797469463; x=1798074263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=t6wwU2NkYs1juluxrCs0KB8PNMBJXUGqNQJ1QImEeOJxBMnyRCzCtEhEF3O789STU7
         7xUnGGw2G4iVxO5iR9bSTLw4p3BPzeIv7x7cw0a+2f2XFXaxzuo/sJ6Yjejzgexzj4Su
         SCYwY7RhYcO4xCo2l56+2oOHlvbI3acZVV/y3Y74kSYMEgtCunq9BSkVwWmZMR5Pc5Bm
         PP9Mc70FLZscOGT7/zg/NFLKlJMaNgROaLSjiQWkxLqk6r1n/4rr3KvPlht3O0ZZo2XU
         MjHyN4BRzOez1dTW9m7u7qHcIXD2rdXfQuFIb3aCTpGQ8JYXFgX/zJz4WpawT/6rQbhn
         EOdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797469463; x=1798074263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xo3I4sNjmDHNiRPGLejG/W/QcmVUK8rdcU5Zvkrm8s=;
        b=DeqZuHN7hcgez7ZQ7yw6IZ1oJmF6RpvBbR4QaXJ6tfA+ES2AhE3IKDDCVp01lgv5D6
         8tfCKi8ueS6nzd+qIJNxTtfPvcOxbm+osfnqO7F2vVDKcXnpvzCg3oENvkNFFs+T06yp
         EakG45qEd8/rUpInqDmegOm4jH45fCuWWGfO1s8VoM2ouwd23ce7t8E/dDvQLpYG4Ji5
         ASJ1tUTa1kQONuEVXD6mAOOxbTQP4os28XCHkV34cxTfCHtoVJHDkeAQXLHm1FQu184G
         f3wknrrgN3It7krqLfH5D3O6mC/GULN1uilgHAUFhtcpBC4LdBRS6jvUDTHPtbv2ZOfD
         45Zg==
X-Forwarded-Encrypted: i=1; AL+hErH7cMd++e7rQbJ/wen/z1TgOUDCojJejF1fhSZZvbcM9IMMY4b8yhrv8xov6lzfA/os7sjzxsqvVM8vzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLjafHJJz7hbUZGIIrG07l+bBYtJGwcZVYuMD3GNkt/oBpaLFM
	hRy9JJBGNs6JspJScsLKdaEXDWyc0J5JtNBJ9i6HOYspPvM9K/zuWlcP5loLTKPwX+yUrRNiiO7
	IDFLnuAHaaVX/v6VFjjoI+fV+/aOWB0E=
X-Gm-Gg: AZFdTZdAbmVTqFZLx3U5ERgv5u0u3YyVd2eHPls6zZZ9Vd6Md5M6qDMkvLiKpnOEsEr
	8FPqf4KTzODXzxgCaXeukRa4pZLe0BnZBtsNX1QlNJrxnsoLHsqKx1MVqJhVUOtP4/AH+0jyVxU
	0Xj46j5Vfd+LhXeK71Cmz96frlrSulaLbK4QvL+gMMHa3Ap8IHYFoOxbvkcbs+WSR+DVZh+bsis
	crdlp60tTxIfBiJrnizBQylRNyh9RsbFSuP2i0FYJMp0J8AXeuV0gfWV18TUkmVq65LB4A+cfcL
	fUa4g+BQmGd3fUW+oGd+1d/LtH8QJL87jXcNqeGj5dmZuO2AvPzc1lree4V3FlEJuxKOxACthZW
	Tqt1Gitu5S7Cvu9t/B40NC9hW4QSAYnSleN33tHSvihjGJ23Vp0n/HlbkrDQ=
X-Received: by 2002:a05:651c:1581:b0:3b0:2572:6516 with SMTP id
 38308e7fff4ca-3bba511d614mr252631fa.6.1797469463002; Wed, 16 Dec 2026
 17:04:23 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-3-syhuang3@nuvoton.com>
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
In-Reply-To: <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 09:04:09 +0800
X-Gm-Features: Aa3M54o4ABa2nCDRGAvxzk2UBV_VTFKhlC0rZVLf-8bgLBhzSHXW7zwB_A6Siyc
Message-ID: <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8816=E6=
=97=A5=E9=80=B1=E4=B8=89 =E4=B8=8B=E5=8D=881:56=E5=AF=AB=E9=81=93=EF=BC=9A
>
> Hi,
>
> On Thu, Dec 03, 2026 at 04:46:35PM +0800, hsyemail2@gmail.com wrote:
> > From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> >
> > The NCT7719W has one local and two remote temperature channels.
> > It uses signed temperature values and requires separate SMBus byte
> > accesses for the high and low bytes of remote temperatures and limits.
> >
> > Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
>
> I finally got into this. It ended up being too difficult for me to
> determine how to proceeed, so I ended up asking AI for advice. In short,
> it recommends adding support for the chip to the emc1403 driver.
> You will find the rationale below (best viewed with a markdown file
> viewer). As added bonus it went ahead and implemented the changes.
> You'll also find it below. Please feel free to use it as starting point
> (or not, your call).

Thank you very much for the feedback. I'll look into folding this into emc1=
403
instead of tmp401.
Also, I'm busy with other work at the moment, so it may take a while before
I can send out the next version. I'll review emc1403 and work on the port a=
s
soon as I have some time. Thanks for your patience.

>
> Thanks,
> Guenter
>
