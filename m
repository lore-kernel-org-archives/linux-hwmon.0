Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378161;
	b=TvN3jnpRCdR/f6Hb4dhGOAYwMl0EbdR0Jetmz9esOIZc/txh+rDpW/DBrV8ioQ2Jtf3X
	 DpO1VMGbW93novYLk3HWAkoyWsSlUMMqVtg4mmcQc9KOD6FZOAgPGB/uG5SjPqELopnjo
	 ZJCt9J4+7K6PahXHYsi6VaE5fLgyadlMLlnPU0W20BTYkkkKCvaFpdfnRRS90dJElJdLM
	 rJsbKY9m3da/VZUGhdHr0EFkFZV5w2M8hz98wXsp2Gr73mIz0ls36jSbPE+Vs1Zo0NSwB
	 d1GbasbF8I035pDgvM7ZOviMmyUtn8pKIZe3Vv7ymvc86PjAsTHDsaJmfWFGQopMDRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
	b=lrv+jG9sw+xRdWeKMyoMt4T+WumOaIxbTqVttVhVZU9rziwMEpL9ZbE1HHDOZM+fBTn3
	 gtIRcOd4mqkpygJzmFBK2dPTKpYNZlI3ls8gdh+PQKYXzQQZr7ZYSTB9NFYVJlm+JDTek
	 hdGWWM43ewjzHIa8DFyF0M36TAWHGuiVP9hWBxZ8c53o4eFFICM0ekRw+gBKBqrgu7yW+
	 8+igJ1Q/6sBIMD2kkRNBMFwzwnjDCWnrgkMgL1TWmt/Xv8wSut0obQZ1N9E5f7076EkOw
	 hIAbDk+rd9lpxw0YIs/VRp/FBX8ff22DVFUlgE5+AGzCqyYfMh3M1pG6o0MvGceekRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ph+0gy7t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05ABA606A322
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05ABA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ph+0gy7t
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so14264501fa.0
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:42:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378159; cv=none;
        d=google.com; s=arc-20260327;
        b=bolY7Z5HI0PNYlgtxK9DlU/oUv+8lzRxvTVSIR8O+Blw+LRiw8+zh5dsNoVaqrz1fC
         R6b200P1azW1NdOn9615DAzCKXk9sDTTvcHpQNA1+qEcF/rKQ1MrZ1aHON4/pFdJXcxI
         rQJzC5PZWMuNwN+fZu4d16HbUV+WX4l8JOLkW5ZGV/pgU0onqLR++UHfeMfropEsUSZf
         HiGYcY+NPqGwmVkra3U6P3ynKUgCo53ia/E0MmpT+8Y8lj88VoNDKVPL0rpn+KYdrDz0
         EMRM38qeV8m9dKu8bpDjKFO5Dl4VCm+PuFg+usQF+v7Oin5eNW/OkPwyoqFnKqy60vbf
         Ulsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        fh=0hdvEPJRino8wRvGrrw1gATkOs6ExpSix2L2F38xNVA=;
        b=m8Elv6hqw9RC4M28CcDP+Cgtt6hwzN31SDE3dD/U+3yYi9pcmECkfY6wYi6spn4f3F
         TzHgamGfg9Y12vTaQrGrk4V3E0QbSvDLwG79rBYAE/pJktQCLQk/rj2NqTQfnO7KqkiB
         yUtmGLr5Wouk3Aq65C2pOhHlynBQpT/MXvI328nyqoln4WaxVnEbb9Ueeu7BLJoO+97F
         qr0kLwgMaT8DQDXtxZvJVQ8C0W99Vj7ySitGUcdUeTkj1N7RedW7BuXMG0MyySymKdwJ
         hNckfpFTVrJVGcgSWYVcHSGAw0BJSH5OUxqQNn69kBloR/I+s3R505FBOKDLR6bFNjz7
         aPpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378159; x=1797982959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        b=ph+0gy7tQtI5xAqMi/xt5bzBEKDpnNGrFPsbnKxiiKHjTkcSOY1tZdlLY/ZYSkezdY
         YOqOw1DZRhFKQ6z37zrRJho5j5Uyawyxq4QJThwg0l+TQ3xaOk9JbSC+VsB/dfrSzSKM
         tqfeqBCAAhll+d9pAV1SjRV4wUl0H5IHQjoM93DxSmQzt40jkHuaHAzv1bNzObH4lQmv
         aZe18uPwSKNqeJGjlWQBNkuMkg28GJltiFKOZGVGZN3ZCfw2UPnKF96Y4Inqi8EezfPY
         wzn92Esq7SAWhRCEhycozEcjECSGxYEUf64+0H6R7dpjCFT0jEGKRcf9LZUF6QCkZn+6
         r+Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378159; x=1797982959;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P65hm1eqY5itdceZiVLuO0i/9tYr+Cx+DhTHv+2BHMo=;
        b=k6MVWihUdjD9UzFts0RpWxcx8gCmdmMJOvK9blrZ1UGvYHXdr+lyhyvAXwPwqoTdGq
         sq5LBydhmjkNL/twx5aKuwRKKBHWtc//9vuWBoIIfcnTdGAf0ZCsy9YPkd52RqXLhW/K
         NsCLf6yqPRrMxzIw5Tqri9048WBsbzVXA8xwS0uU+6zV9epeRUUmmOUF8B1iq0t3g6GH
         Gn4JXC5dN2FSjJCIdFX0GeSmeHprp1NfLElPmJ37eKttxGKKe4jpoZYPnmv3/RF+OB3L
         JS5Qdg3BBIpAQ6YNwSWkOJO5BWXlnLrf1sqoYN1GOPNanh8h6v4bSk4rFv+Gs9pCpylk
         8MOQ==
X-Gm-Message-State: AB4q+uG74TDQQwFLdVIqxI+UXyt5LbWvzdQA/dFb1uguC0Vn4Zw+K8V7
	ECaLXbhetrjLU7h5oDy/WqhSdwEuWodIGpyXwz19UhaUroXGGj+dkY82UWNTb8AUDELnDbW0f+J
	g+qNc9i/fA5JYuo8EkP6tLHjQ1ACLzBXk7qTNDIY=
X-Gm-Gg: AZFdTZcI+Fh3nVMvtS1AIOrU90W/MkYERKg1p9yPhU7Li0Ymkn5tyGpz7/7nt3syNbJ
	H6pp+EX6Jmo3aryiqX/fbe5FAtqTg97j7B6SHZH3lbfOhVhv0J2TOZHl8LcLc0LtxjmNKvDdYOe
	mmvsK2qQ6835GFEy/VVvcYEHprPOuGaoQ4sWOU30gFgqdSbYlwDK7EFDjYUemcS0tBfV2/HEj4k
	EK+U11lDOcIhIfpmo0a1OFcGuiHKMWQg7ONOr0vBTMZBF7yex1XzzCuZSJoDy+VuSucSjP7edRk
	f0d00njRFzqrVWlEs0BUVZVirSxCikfxCOfDWc3MptRZhdXwwrOhVEMLDUe0NIXrPy6UKId15tD
	j17xEy56/0XnKsqonU9tIl9f6bkOjqOwQdmnUJR4d4v6FO6jL0oi2mNB2xoeISlOuz7u7ZgZEzZ
	yPHyvbOmL2t5Z0uGntYj5rnyX7160qZHr3kdmXF7V/kznqia8tNzX/tGho7TQ=
X-Received: by 2002:a2e:be88:0:b0:3b0:318e:2c9b with SMTP id
 38308e7fff4ca-3ba06c01b90mr721401fa.0.1797378159021; Tue, 15 Dec 2026
 15:42:39 -0800 (PST)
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
 <20261215232341.2420890-3-christophm30@gmail.com> <sashiko-outbox-271607@kernel.org>
In-Reply-To: <sashiko-outbox-271607@kernel.org>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 00:42:26 +0100
X-Gm-Features: Aa3M54pXqgPMnNLHQ89ltuvuazgFth-XalTO32wiXNvRW4aVY5ie18PT5MPCGso
Message-ID: <CAHB2gtS7xcpCZ2aKcZQs8=+SST7PwWZTmTwTXwOKSMm5-1OnJA@mail.gmail.com>
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
To: sashiko-reviews@lists.linux.dev
Cc: linux-hwmon@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 12:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] platform/x86: huawei-wmi: NULL dereference in
>   huawei_wmi_i8042_filter()
> - [Low] platform/x86: huawei-wmi: stale static state in
>   huawei_wmi_i8042_filter()
> --
>
> commit 16de14aee353794f097d19cfa1206911d86c4683
> Author: Christoph M=C3=BCllner <christophm30@gmail.com>
>
> platform/x86: huawei-wmi: Add keyboard backlight support for MateBook 16s
>
> This commit adds an LED class device for the keyboard backlight on the
> Huawei MateBook 16s using WMI commands, and installs an i8042 filter to
> catch the Fn+F3 scancodes and notify userspace of hardware brightness
> changes.
>
> > diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/h=
uawei-wmi.c
> > index 8cf99cc4dfb4e..f406cec86f129 100644
> > --- a/drivers/platform/x86/huawei-wmi.c
> > +++ b/drivers/platform/x86/huawei-wmi.c
>
> [ ... ]
>
> > @@ -336,6 +346,121 @@ static void huawei_wmi_leds_setup(struct device *=
dev)
>
> [ ... ]
>
> > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char =
str,
> > +                                 struct serio *port, void *context)
> > +{
> > +     struct huawei_wmi *huawei =3D context;
> > +     static bool extended;
> > +
> > +     if (str & I8042_STR_AUXDATA)
> > +             return false;
> > +
> > +     if (data =3D=3D 0xe0) {
> > +             extended =3D true;
> > +             return true;
> > +     }
>
> [Severity: Low]
> Can the function-local static extended flag carry stale state across a
> sysfs unbind and rebind?

Yes, for one scancode. I'll move the flag into struct huawei_wmi and
reset it when the filter is installed.

>
> huawei_wmi_driver allows unbind/rebind via sysfs, and removing the filter
> does not clear extended.  If unbind happens after an 0xe0 byte, the first
> normal scancode after rebind will be treated as an extended scancode.
> Storing this flag in struct huawei_wmi and resetting it on setup would
> avoid that.
>
> Also, if two 0xe0 bytes arrive back-to-back, the second overwrites
> extended without forwarding the first 0xe0 via serio_interrupt().
>
> > +
> > +     if (!extended)
> > +             return false;
> > +
> > +     extended =3D false;
> > +
> > +     switch (data) {
> > +     case KBD_BACKLIGHT_KEYDOWN:
> > +             return true;
> > +     case KBD_BACKLIGHT_KEYUP:
> > +             schedule_work(&huawei->kbd_hotkey_work);
> > +             return true;
> > +     default:
> > +             /* Pass on the filtered 0xe0 before the current byte */
> > +             serio_interrupt(port, 0xe0, 0);
> > +             return false;
> > +     }
> > +}
>
> [Severity: Medium]
> Can port be NULL when serio_interrupt() is called here?

Yes. i8042_handle_data() passes NULL to the filter if the port doesn't
exist, so the 0xe0 must only be passed on if there is a port. I'll add
that check in v2.

The same call is in samsung-galaxybook, hp_accel and panasonic-laptop,
which is where I took the pattern from. They look affected as well.

Thanks,
Christoph

>
> i8042_handle_data() invokes i8042_filter() with a NULL serio pointer
> whenever port->exists is false:
>
> drivers/input/serio/i8042.c:i8042_handle_data() {
>         ...
>                 port =3D &i8042_ports[port_no];
>                 serio =3D port->exists ? port->serio : NULL;
>         ...
>                 filtered =3D i8042_filter(data, str, serio);
>         }
>
>         if (likely(serio && !filtered))
>                 serio_interrupt(serio, data, dfl);
> }
>
> For example, during i8042_remove(), i8042_stop() clears port->exists and
> port->serio before i8042_free_irqs() frees the keyboard IRQ.  If an 0xe0
> followed by a non-hotkey byte arrives in that window, serio_interrupt()
> dereferences &serio->lock, causing a NULL pointer dereference in hard IRQ
> context.  Guarding the call with if (port) avoids the crash.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.24=
20890-1-christophm30@gmail.com?part=3D2
