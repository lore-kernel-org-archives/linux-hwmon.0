Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797492876;
	b=kojFSJnSpYfQXLNyb0UnjdoxZ1pWY2llfab2vs+2ketQB88fGFMiEyBrHlNwqrBH3TB5
	 0809p1pDkqx5DyVoPHDnpXeR/rmrfojrBybyqv6CeDB80NKy00MYwY6ESxVCAkfRX2Ps2
	 pIlB0Fx5Ck7ISUVhTYhOufNeShuGuQ31QEvl+p/ks5PkMaoyF/WKT6cmi9pNb5/ZiTKum
	 d9LsDhTKqIUGpXhlcrvLFjVyUICt9tyfYY6rFMpDg98UHI1tzxMjvkuc1YOnZ/j1UWjR7
	 bsYX9OOuA4jUjuTZ4PeaVEPNmxvTFnm616RXWLMcTwaR7EL0QHbw0EFZaMZLK0ehOfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
	b=wx/R0RQbyosoj7qcpAIFuAUvyNFcOU1vj43PhkUn2XQE3ELxgPnUjqPkjBK09wQXkeeu
	 MsjlKAiOy3xKB5Vvaq1y+yDkBRFznNzAOToS1/ah4sBYqyMOlL1zPyeHgarJvcUmpAvna
	 MnSlkz/qVNqAVwZAx9G4AKPSHoj4SX+4fnp2Lhcj95ToxZ4e+UsvviiO1p2Sn/Cp3i8j0
	 X9uB/a+tH6pz3w/JHmOySpw4QDCYJ/b/4bJziNhodf6TMe/oVP1vdry7t1x/NxSEvxUxk
	 ZV8v2KnZJRmiJwsLxxD/tjMC6eGSwGVw4T0ivXvHd67EPhE3kqQ8dBekY15ILVHP9aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63;
	arc=fail smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28930606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28930606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh3yzE63
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3aff86b9d91so4384511fa.2
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492874; cv=none;
        d=google.com; s=arc-20260327;
        b=Lzr6w/c4wcYWPOn7eQdo3dlUKCldze/AzchoPB/bQDXPIe3TZkATKFw5KTmdZt362x
         guiHj53ZOp6I8HpYn8YDnkXJ8h2eKqRNsJJ2FEJhzw/n35wliMeslwrlRyFvjaKNnXRT
         iDCtkXQJaN1hDZe+TYQ0e255MyBUXdQF+BnlNYKxkYIXnB+368Sh4l9Ugd0b17hSOFKo
         7LmzwsNrxU4Quxl9v4/87o5lj5TDntXAsHyskvrygIAHxuW8qCLTqNuB0j2X/+IpNC0+
         tXVowJmBX5MwOM82ZIm3ya54bcWLIl4gpQ0JMgIzVstuHjVecv1cXEb/V1AWgDnCpr0P
         iAJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        fh=/7o3FVE4kAJp4y6Zzj4Wi04dQLrz1dgSoHPiylwwG2k=;
        b=DCuwDa3886r8BJWuortmNa2zJ6qxzYLi2lP9pQJHDrTYKLcg1bCvjMIATwsF+H5Qb7
         Hrg6iym91Bxv7/FHYMTBWYbSSXDOtjTNGRnmYKIuDIHxjs3afe2Cd8N+Mbmo2OWFjNyZ
         3MvIH6sYdXM1yrIQxAAxoBbvrEwOJZ1fbcbd7Hu0GALZK09oobe0SztThI0YqwC1pj0O
         5cNlRHQYrp+OeX4KIDbpaYpoMKdEP2WopFRCY9ELKrmllJmzcaV/dT45LAdeGL9XVC02
         RvwqlSOAsSj1SX6feOxqArBj5wgj3BoIwJchpz2TM6qWTbGLFLCZPGAVAn2J9/eQqHCX
         6rwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492874; x=1798097674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=Yh3yzE63jAXN+Y4tOfh3oSvTgNj9fX9OOPyfENfiHueo2Bz7S35m8tT1kbpZcskjyj
         VKXLqcp7FDUKITePDj5mxZc7IYQs7qeWXa4FkTojbkSErqVEEjqzrg8cndd9eQtjGItj
         oo6VvYR9cLGDZzIxyHRowqpvqLoJ4qY8jcGf60gpbJIN/MGxT8damdABSoWFJ7bNALp9
         jj1uaVt4ilECzSArZKrs7rIxzY6dtBVEimRgVYNy55j7fJJvT8EAfd81VK0C1Yd1JTpb
         aeDFzYVzt5ab00/QciYlXvVXMkl9jUF7YpqTiupGhDTXTWf99R5OmMssHwZLEpUdo2bB
         iGoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492874; x=1798097674;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQL+MeULaEYYOf1Q8MgzbqYz8ZcGVyvuGHqDGjIPocU=;
        b=VeCA11d/haIvOtOOv4ODg6OJVMz6CjwdJHosYXiDwZyzhlkNTGAvLh7usH76ZzChuc
         Sv+nPyecmMH7+m6k/w9mh/AmseZg5Zm6HmUfuQrs9sml3gkqvDCIOsEctj4ID4EAb2dh
         PBif3JjhF9WbLG+5zktf06sbwYETGJV4C2Cv8A5E0YcS6xMLVXixiqaBjU9uWDzup3jP
         IhtAwyUuNqobiKIUjmtawn8+F63nfLQKVJPag9cVIzpKEbcKxY2ZS7Wm6afZ6hBQm4Kl
         Jl4+7k35cbsLO/LFR/wVCWdaSN9pgzZjmLSpo2SODTxB3/RjE6NiMqhBr7cqnJbmgTQx
         72Yw==
X-Forwarded-Encrypted: i=1; AL+hErHhU6IUS805w5lz+cOCpV7TaQGSB3P9ao1hFLZRqhSV7PwMbj7vJc/yAxT9JHUPxZoByUD7zQm/hcUN1w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ6Mjju/xttgfoa4y+adki9FF73lOeskKsXrtG4Dot/Kd8XjCj
	qVNiL6Pka2VMYP4x6M0t7KGRI0ECVJDcb+vOD7Uz1BVGKJRNFDh/+/srrBJPv2CCexMdVqb0BwC
	wu7WXYU5w50+AZdWjyQI4SsrgwmiNBSA=
X-Gm-Gg: AZFdTZfujyPgaHPmWC1jWlub+yMSe0UCg45WLVEtoOWyY8TB1xXniI3mkrnzptIdCH7
	OoCV8t9zPfqlVEx6P57QblOijeJ+SlwMP9UxXpRIGiwa535S0+JP4wk2HEMgojzWrdNjSXSbOve
	ejlZHmJRg0szan7GUpYhCSgqNTOxcrdi44+2AUbTlDHm4jyhxhqTS3zpUXpgHVgt+C9zJGkg4cU
	+1djQWbrchG2iel+lZYxFUf/BFn0Ts1QPSwM+NrCwGbYEBS9DIwbGeeSbskPz80jWOj+ctA52Mp
	GZ+d+vurx+/1X9VJvaeHflH4puNVxsxxOlZMc+Y+UZ8nyO/uKV3vHXct4Nb6j0FVbUlj/ELVQuW
	ODCzkZ3wtx2FCWHPefuXpSxe/5cWMXW58kG15qKR8ukvsSngOCZtUy8/3np8=
X-Received: by 2002:a05:651c:a346:b0:3ab:3607:df9e with SMTP id
 38308e7fff4ca-3bba57f45e6mr2330021fa.13.1797492874032; Wed, 16 Dec 2026
 23:34:34 -0800 (PST)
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
 <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net> <CACW=pY5xxR_NiRVDTO27QaFD4Q8GOii_6cm3GadcgzbbRcwk8A@mail.gmail.com>
 <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
In-Reply-To: <2c64d7cb-45dc-42c1-8792-c61efe3bfb4d@roeck-us.net>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Thu, 17 Dec 2026 15:34:22 +0800
X-Gm-Features: Aa3M54oBhAZeTyizntLbbM81HMY1pGkzcD8_RUr9776PHKjJ0lK8fKERX2HDOz8
Message-ID: <CACW=pY54Ve-iNwM47qrUTsjavTbmMWZBTjdBJmChTvo55F7wjw@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
To: Guenter Roeck <linux@roeck-us.net>
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Guenter Roeck <linux@roeck-us.net> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=E6=
=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=8811:58=E5=AF=AB=E9=81=93=EF=BC=9A

> >>> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> > Thank you very much for the feedback. I'll look into folding this into =
emc1403
> > instead of tmp401.
> > Also, I'm busy with other work at the moment, so it may take a while be=
fore
> > I can send out the next version. I'll review emc1403 and work on the po=
rt as
> > soon as I have some time. Thanks for your patience.
> >
>
> No problem; it is too late for v7.5 anyway. Sorry it took so long
> to provide feedback.
>
> Alternatively, please let me know if you want me to submit the patches
> (after all, the AI did the work already). In that case all you'd
> have to do is to review and test the code.

Thank you very much for offering to do this. That would be a big help.
Please feel free to submit the patches (including the dt-binding update).
At the moment, it looks like it may take about two or three weeks before
I can review and test them on the hardware.
Thank you again for your help and time.

>
> Thanks,
> Guenter
>
