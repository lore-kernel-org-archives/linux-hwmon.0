Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378019;
	b=uXrl41qySu6Trb7fTZcDikFgNRRumEl6rLLpIhDbd1uzi3WZPjavaf7kHrfXa1G8bJUc
	 oKPki0nJi4tDlnW3zeeGYHU2ZLDXGX+rWMyWTGsoxMJR85R3gKKvuo9R6yqD5KS2xcN2w
	 4fycKxhMu7fBmXMmhgTa/JEOT7RyF6mOl/lmS2kVhV2GWMbzl1Gsdj9WdBQkLlKWyvz2b
	 XaBZf1ZwZZsadQKnVaugXT8NjMFAs6D/BR/4wVL6QChQ4okmUd14OAuGm/cHq0YlvNnMU
	 OE0giBRCByTo3DfpMiphVmr794xXxfeQXO958sZIW0Ntkj9ciyjn91Xim6xWAYcQaaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
	b=Rzwlv7krby3t3yOj5MLs6X7MB6jbGfGP2ddOcmut6HTqwZmYxdRz+yq6OgWt/jipW6Ie
	 +3aGJgbSMdGgnvaDA3Z/R/dXG2x876Q4sLP2weYVmt6YzfNPVq8ChZMAPz47w2WKTWirw
	 uT7FtzAgp2DsZRuFbnIoLqRRwoBwYutb6KoPrfV/zKK55W0Y3M3c1DAKeTTjGsgnTjW22
	 xu7Jtknh1wB3WM4PjBWN7fyaW7eRF6TV4dOuQVDtaCMF4CIpReWoBYfrFNFc9BQ5/x/qv
	 gOhwSq1vMBG92SOiEODp7P3gFtkGCJZ8nui5/GBb7Q3mXGSjKrGz8aIPGFry+Up8SoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVTs0+d7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE411606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:40:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE411606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JVTs0+d7
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b471f641e1so15840791fa.1
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:40:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378016; cv=none;
        d=google.com; s=arc-20260327;
        b=sc9DSeZ3ohJOysEPyQ+RbHp+iui/aCP9wHbZnPHRZMAh+azXcKPdbcPXIRbOVWn6Wz
         fCwIj19gUS8FLqkSvJzmQcSIyf00RbFeRJwXLGQ/zQJGOuC9pLu9eEa67/WTe5SWd2We
         IwkeRZ1LicFLCAR4FDKJVVy4NrFQU9MdHg+ICwzfAmBlV8yNZfAtCYf6ICGGbi62Ud9I
         0b4ieNSMLSZrva4l2GOjgKj/LQ80ogvwZr5tv/qy37yK2a8WR4nhSW+Y77+YURP24BKA
         3kZjsbhkd90Y5v5l02jZLcWkFTAHhdzS26eVEgFFkF+Ex64S4bi2taTgwrE34P8zS8pA
         Y1lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=DMSz5Lh6t7IUtQ17JvEQxZ/cO5deFWSGgiL6r7tW9qsYiq1xaaEE3Qigj3gydN8xXp
         2Wks1wKDfdG9UV31V9q/jEhuPu8PTNG44ZFoMZSylWE743idqdeoxLUPr9jriC5NFHxo
         /3HyaupyblqySzDS/cg4rwODnNoShFjJDrQWw8lRjPzL41IsQEN6Oa0d1b2iD26eIYP/
         4FNtnJmk0GJN3ex1lcTcfcfmjhAMOZHbULZHoILO24lsxcJ4EHSs46v8GGoqRQURXfG5
         TIv/7lG3/DxR9ZlebeqRCsBE9WPdWeo6O1mXYIst5YRDgVptMqUf69eCvRgs4LoXOyM5
         37hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378016; x=1797982816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        b=JVTs0+d7eqwnwNZPB5VpjxF4eFVCTaehzxUFZsJVB5/sZOKmuKKnYmR2bmP3xeE/mc
         p7kE5plExGGYcIEFC2129jGDk6VhbqmONh2kdE3Qrt5W/TTBest5Na9QAW1yJdvg4ihO
         1jlGIrYSgw1dMBzXOGdzfsW2XnUqhH9nZSxtq3gOyHZtviVgpRhoP1qe1ZR4x4PtrB1q
         bf6Jmo/FPcZSSxRRmGrVJ4+LjY5Hiwrw2d0GBR9a5O7qAbsYdCToHin73q+zzezmb+4x
         pUuiqWO7DVvUQH1nog2L3v78fohkM18IoYaNPD5hDocDYL1V/rWOvGT707Bf4x3yYBdk
         QQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378016; x=1797982816;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UCrfzRBhVH+S0tgapq3jaW7ipd5Yc0HlqqCY/w2G7J0=;
        b=Aa4kmJuntWSXPZEHRroMXiJlSMr74ElJVfQZk0vUZTl1xeU/2Igmdg02MVQB1ppYzC
         V+jqnn+LiYh+eDHFfyblW7sWS86O3+ya/fzjM0cGTQu0UyW5tKwzTIzc9qTqRm++YIXx
         7hsn8Ou48oAgz0Qq3DxrTydWjMmlqprkfJLx5vUsSP3VRqCOxKE/RJTw1LuVcpOvCgXh
         JR7K8OmD107DDu+Oae0HrU2oDoe1Pauy/cUnO/42NOEuKyGDSJX/Ka9nzJsT7RX+tcgK
         YzVinyUzgA710Av/BUcyYCaFJp32UnSav2QsNxLTw4L0+xDuFek0KYd4RRzFrkQTZXYF
         nsuw==
X-Gm-Message-State: AB4q+uH2uzan3gZaWWtdgoTcQVqvAqa8/cuPNOpBIhuQvkJzSy2WQ1xr
	iU878UUumJUgZLZeUGa6ncGYoxYcpfnuVxWjfhYRV2NfjOijIa6aDuaLahviYDMbJS+LcfEJWa+
	iTA+iKai0Aa1YpUrlWu/oDZd6J38/J40=
X-Gm-Gg: AZFdTZcWpcFDjDi+ApFlesOKCpnG03RpL79bWcucXg60xmu04f5c6WZbqvLuR5BZm82
	u3okiAiwnujasvgp8rhYGEbi/tzOCt1M5BXBNh8r8UMbqzDxSqdsFaTHbTtH797f6Kx7Ozbh+US
	2rKjaWHCaltT+C2c37WpuVqy6q+AivQvWX3qra20sGy7MkeUMzKBGa8tzglhiiTG7cFavAR/F5d
	9XYV9SMUTPkfBuGjpK++1X9D1RX4oGww90bUd+vGIApwBgt8suNokReUVjjyioGiNajdPfDwBJJ
	VZMC5rrgwhZ2Ca2etd7FET7H1+YxZSF4qfXoaDhQ3ajW/t+yd4Etulh8TTZIatqmBzEYOiRtWcA
	fgHXZl+HaZefU0LXMDUoiOqkN6EJgG7On8rc3lNh9RUt9KP8Brj691U0PXW1epw+WzAxZmy6dQF
	z+Tn2dAkw8Q8/fzu9+RQUe+yhWIBdVfK+hx/by9g62p+yfWkFgg+rMlOHDq5U8
X-Received: by 2002:a05:6512:234f:b0:5c3:3e23:35ef with SMTP id
 2adb3069b0e04-5c54dd22894mr88270e87.19.1797378016053; Tue, 15 Dec 2026
 15:40:16 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com>
 <20261215232341.2420890-2-christophm30@gmail.com> <sashiko-outbox-271591@kernel.org>
In-Reply-To: <sashiko-outbox-271591@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:40:02 +0100
X-Gm-Features: Aa3M54rHBe1rbNrcv7oQOEYWT-meFAgKwPZeax4O98xqBm_8F7vZaDWQpTrblCY
Message-ID: <CAHB2gtSmZgKwMX8RG82se1FrxKYd2K4me3qvha2rXVrZpGAnUA@mail.gmail.com>
Subject: Re: [PATCH 1/5] platform/x86: huawei-wmi: Fix stale charge thresholds
 on MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:31=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] platform/x86: huawei-wmi: unlocked WMI pair in
>   huawei_wmi_battery_set()
> --
>
> commit 11c8d95b5d99cd007bfa9808f8c4e684f62fa156
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
>
> This commit adds a battery_off_stale quirk for the Huawei MateBook 16s
> (CREF-XX) so that disabling battery protection first writes 0-99 before
> sending 0-100, and reports 0-99 or 0-0 back to user space as 0-100.
>
> > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/h=
uawei-wmi.c
> > index 96ee9a97c9b8f..8cf99cc4dfb4e 100644
> > --- a/drivers/platform/x86/huawei-wmi.c
> > +++ b/drivers/platform/x86/huawei-wmi.c
>
> [ ... ]
>
> > @@ -370,6 +391,21 @@ static int huawei_wmi_battery_set(int start, int e=
nd)
> >               msleep(1000);
> >       }
> >
> > +     /*
> > +      * Other models silently ignore 0-0, but store 0-99. So set 0-99 =
before
> > +      * turning battery protection off; huawei_wmi_battery_get() repor=
ts it
> > +      * as 0-100. This means that 0-99 can't be used as a limit, so it=
 turns
> > +      * battery protection off, too.
> > +      */
> > +     if (quirks && quirks->battery_off_stale && start =3D=3D 0 && end =
>=3D 99) {
> > +             arg.args[3] =3D 99;
> > +             err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> > +             if (err)
> > +                     return err;
> > +
> > +             arg.args[3] =3D 100;
> > +     }
> > +
> >       err =3D huawei_wmi_cmd(arg.cmd, NULL, 0);
> >
> >       return err;
>
> [Severity: Medium]
> Can a concurrent threshold write interleave between these two
> huawei_wmi_cmd() calls and leave stale thresholds stored in firmware?

Yes, this can happen, and I have measured it on the machine. With
"60 80" and "0 100" written to charge_control_thresholds at the same
time, 200 times, the commands reached the EC in the order
  0-99, 60-80, 0-100
in 2 cases. The result is as described: battery protection is off, but
60-80 is read back. In the other 198 cases the result was correct.

So with two writers at the same time, the state that this patch fixes
can still occur. A single writer is not affected, and the next write of
"0 100" corrects it.

The existing battery_reset quirk has the same pattern, with a larger
window: it sends 0-0, sleeps for a second and then sends 0-100, without
a lock. The store functions for the start and end thresholds also read
the other value before they write, unlocked. That is why I did not add
a lock for the new quirk alone.

I can add a mutex around huawei_wmi_battery_set() in v2, which would
cover both quirks. I'll wait for feedback from the maintainers on that.

Thanks,
Christoph


>
> huawei_wmi_call() only holds huawei->wmi_lock around a single
> wmi_evaluate_method() call, and the sysfs store handlers do not serialize
> calls to huawei_wmi_battery_set().
>
> CPU0                                 CPU1
> huawei_wmi_battery_set(0, 100)
>   huawei_wmi_cmd(0, 99)
>                                      huawei_wmi_battery_set(40, 80)
>                                        huawei_wmi_cmd(40, 80)
>   huawei_wmi_cmd(0, 100)  <-- disables protection, 40-80 stays stale
>
> CPU1 stores 40-80 after CPU0 writes 0-99, and CPU0's trailing 0-100 then
> turns battery protection off without overwriting 40-80.  Subsequent
> BATTERY_THRESH_GET calls report stale 40-80 thresholds even though
> protection is off.
>
> Serializing battery threshold operations with a mutex would keep the
> two-step update atomic.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.24=
20890-1-christophm30@gmail.com?part=3D1
