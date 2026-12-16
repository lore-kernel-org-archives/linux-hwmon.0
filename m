Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457970;
	b=iE40X4pxhZV3WaNPv6nS33QiZGdbyCY5hL2spSM44PBNk9qloA7keiHpiDCD0kZeiYu+
	 C/p1RRyqw++JxnYRWeeYOeHDnrnyEFyJfu/KDik4wOVKS7nFyAf4L3XkUGPLUUug/3Yz8
	 9nwMlfXYUj824bDiaPbJgUZ9Ioz0mO8N6thhkGr6RTSMRLPefVqT1c7Qaj8IoQp9vi5fo
	 Br/kRO/xTfksTMxVHCHQQwOc3fSF+sc+XDTnz+6OjzM4WHlm3/otDvk5iDHvgXOzWFjw9
	 TYMTp/We+WTOk1N6JXRRj5ETjHfyd4jOuyVyHnvz+Ymf0BuYH5j6yoRppnqdKKcFGgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
	b=H5vhB977Ka5dUq0uY3XB2QNfO1PZLgbR1Eap2q1GTP0c90X1fMmHPB8HJ+1XGV/TJ7L0
	 4JATDWUokw1wzT9Xlgq+RLNtEC013QkJJywisjiIqSEL2NoBshubZOrolZ6hfikKIPkvj
	 F3tpSt5rpqrV5QGvOoNuzJ5cUpnO9VLTQ5KB8zVn6CjJJykYRzmGLdc7SrTwcfXByUHYN
	 4UdUkW2mrpH9hb1sZJfRTO0JpOVbUL/qLKM2hbUfbFWADfwNXWZ5eIVtQupeI9X/Ppge9
	 eVJ7Qd+a/ObM3DNftwgTtHvL6cKrtQaFv58ms6sgCWzv81h+8bTVeHRc0kTyD+KsigA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eC/7G5+d";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00808606A691
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 21:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00808606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eC/7G5+d
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so1076741fa.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 13:52:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457968; cv=none;
        d=google.com; s=arc-20260327;
        b=jL8eRFug1INBRIO8EgWKFQ1rdcdEHAPRWfnpt5nAt6rAzVodbikzM76EscAPrZFC/w
         3XY8eFJiJacQFfoDpIjEQCat9VP4+RsLD/xv7kmLTX5i2lxej4FSjoQZwLG8zsp0/k5G
         B1Q/U9LxrGWNHTYWItPxqMYF2JhQBJi0N9OH+QofVA9JBKDzAJSj/VscduchVw30a6wZ
         nmv/VdAqQKT3DQHyR8GAMdYWjE1O1j/7PLmQWGLCLDAdW+9Y8guJA2Msibmsu0wASabb
         TtNNLSrcWsm7zHyp0SsK+WfWrUOWoUmD4eHvBAbDvwX1Wgxe5B8VIcQoGIyH2PQ3Zp26
         4UVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        fh=Xkkb51xkezBVz205Y9aitzVwyv0spjWoTOuwttC4HUI=;
        b=HpISJIEvLwWhgcG6D6jMASIpQjR0GHpTikp7mrDEIzmfpb32C5+OLg6R8boJnzNuD9
         4cJtww3Ovq5U8nXc0FbG2I2i4Z8rngYASn55kDWYr2Cjem0RBzegoPobMNdGNFmHdj4P
         vWRxIB0cUSn/ywG3EwUjQVzR2d3FexN26xY77CSeyiHlV5fOw7AlNgJn6+/oO5/tV9cd
         +6cR0cOTRNILd4JwudHA+1u79984rNLPv1h157BAvaJCw07f7J71vPCtam2HYZ1zbLvp
         zv8NMa2ixD+7O/rR0gfRRD2BGQium1BrZ5UB3LXHNRBjInn14Eiefj5qppH2E1bOTKm5
         Qmvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457968; x=1798062768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=eC/7G5+d5X6K1TgA3t+L3nJlKTeGZvWT++LPX4OA10NLrRr4Xl03Glf5l9zMEwzgLH
         uJP4b+lyBsaEqLP9+isGL/+HkOuSmzintFm742O2Ij1lL1GW+wq5x6HSYbbYDk2gUT6p
         7rzUwTBlTHu0iYyBcyoaT4HHSbdqLeWfF85+rs5pfuse6NT6RWP0mFE37HYLIiBBP2P8
         nB1BSzl3sJiTE96DgXcGwcE8QiY/cwfAP52xVX66F1FlfTXIb6MGA8WE4CpDOWpg60Qf
         dOlg3gaqiL2VGusBkoqjE/LYMp9Pt5Q+JFhcZpJWTQBuJIKBT7hfMgnbk+B/sfvYhcir
         DuwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457968; x=1798062768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CAEEYzfphsqRYYWibGo2snUraJvZX1IKZeHJyA8+2Ag=;
        b=Q8SgeOEyOFB8zc3zKRvIyA+MK6lLtfU6ToUZBi48vGntPnTbj8e7R2C5ZWMx3dJUYy
         pW773fLrsiceMKhFylapos5iAAD0e8dG3ndXZWgE1zYW2w/Skqqp1rKqpl0ednntDP0d
         CLjOoo59gpVb+SRVfYCd55gF6qq1Y0OW72C6TvVcDyLLGGkppnAuaRbZw2/wnsGUJeK2
         IkKPtkEiO7WeWtVepieWU84ztNZV/YxLS9wXUaUYZkFL3iE+e4MYTCIEky1Jwuo9C4kZ
         pL9CqYEWnl6jwz98PaNpZa6zmP9umW62LPhSi/zpYM4XF0Jn0NNsynPpmxI78WiEXqYS
         jgQQ==
X-Forwarded-Encrypted: i=1; AL+hErFTMEZ1+zWeMKN6nYP4vmr5D669Wqx5NXoAIzdmAWWglbTUwBRSz29072VH4+8bcYr3Gyo4tWVCXVFW+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwBmKx/wZ6Zf7vXzKtDUx424JcfBb1xCmDiYg8WbL1GtIBcPXz
	jE0V7QDLJ+IYH5cmmtBVN6/vBL1YqhicSPIpBVCJ7KYOw1D1tK5bLVkrNZ+cVGcRraO1TOYRizb
	9iMNZoCq6VKu0CC7zhVlepDh1phhqxDw=
X-Gm-Gg: AZFdTZf/px3ifuJSdksf39H8Hlnykuwu8mHc5rlb5phJaUDEYK/ijWRfe2UXUPvYrzK
	o43raf8FBzhSNb0WBuYvU+o0jUmkJI7y4ndU6LBEc+6g3mW5HyI+ane1ZkW471RspSJsfTTMI27
	xwbiIKD0llzeJMFszmYlWUBPxovwMsLs5W6mxMci0dPvb3b3Y1d3uz0LkDdybFihXhDv5hJdaWR
	jetStM/+9IfOW9zQcyz87nimjWazrYiIkiB+anOZFqjQxJjlR1tXnwZpfgCI2RQMDZUkmT4QFgz
	atMmhp5V4+JZU8n6c8Y5EZxRaCQVoeliOlddkRxLaGZ5ZPCeChGXMJ5BNfWPBEqGEpd0QMZPITs
	DiVRTYXleFGV2+W6wFd9rwojcofudSELzKEOfLQoaKwqWTqn6dJ+vFug7ZfPEVKL1+IGcmDqf4V
	d19Kp8LF3J74THoPIvJ2B0VGVGefrtXfmja7jWhNW20mjtoB8hbP5fDACemE7vejG/Th9iFjvAK
	0rlDLRH
X-Received: by 2002:a05:6512:b9d:b0:5c3:99ae:a5ad with SMTP id
 2adb3069b0e04-5c54dd2ae14mr1000742e87.34.1797457968157; Wed, 16 Dec 2026
 13:52:48 -0800 (PST)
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
 <20261215232341.2420890-3-christophm30@gmail.com> <ayHczPljwCTkABL4@ashevche-desk.local>
In-Reply-To: <ayHczPljwCTkABL4@ashevche-desk.local>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:36 +0100
X-Gm-Features: Aa3M54qxSA1Mbs3h3QKQW-r_dA5I9c9A0A2Q8Sf7BI5zYAWbAYIZuZq3eRi1Ouk
Message-ID: <CAHB2gtRpA0YaxmAO8iP8GhisYhgP2tNn3jFQj849awbC=cMtMA@mail.gmail.com>
Subject: Re: [PATCH 2/5] platform/x86: huawei-wmi: Add keyboard backlight
 support for MateBook 16s
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:35=E2=80=AFAM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 16, 2026 at 12:23:38AM +0100, Christoph M=C3=BCllner wrote:
> > The keyboard backlight of the Huawei MateBook 16s (CREF-XX) has three
> > levels, which the EC cycles through when Fn+F3 is pressed. There is no
> > LED device for it so far, and the key ends up as an unknown scancode in
> > atkbd.
> >
> > Add an LED class device on top of the WMI commands 0x0602 (get level) a=
nd
> > 0x0702 (set level). The EC uses the values 0, 2 and 4 for setting the
> > level, but the level is returned in percent.
> >
> > The EC doesn't send a WMI event when the level changes, so use an i8042
> > filter for the scancodes of Fn+F3 and report the new level with
> > led_classdev_notify_brightness_hw_changed(). This also gets rid of the
> > atkbd warnings about the unknown key.
> >
> > Limit this to the tested model.
>
> ...
>
> > +     depends on SERIO_I8042 || SERIO_I8042=3Dn
>
>         depends on SERIO_I8042 if SERIO_I8042
>
> ...
>
> >       help
> >         This driver provides support for Huawei WMI hotkeys, battery ch=
arge
> > -       control, fn-lock, mic-mute LED, and other extra features.
> > +       control, fn-lock, mic-mute LED, keyboard backlight, and other e=
xtra
> > +       features.
>
> To make it scalable you can move to one item per line as a list
>
>           This driver provides support for the following and other extra
>           features:
>           - Huawei WMI hotkeys
>           - battery charge control
>           - fn-lock
>           - keyboard backlight
>           - mic-mute LED
>
> >         To compile this driver as a module, choose M here: the module
> >         will be called huawei-wmi.
>
> ...
>
> > +#include <linux/workqueue.h>
>
> + blank line, while at it.
>
> >  #include <acpi/battery.h>
>
> ...
>
> > +static enum led_brightness huawei_wmi_kbd_backlight_get(struct led_cla=
ssdev *led_cdev)
> > +{
> > +     u8 ret[0x100] =3D { 0 };
>
> '0' is not needed.
>
> > +     int err;
> > +
> > +     err =3D huawei_wmi_cmd(KBD_BACKLIGHT_GET, ret, sizeof(ret));
> > +     if (err)
> > +             return err;
> > +
> > +     /* The level is returned in percent: 0, 50 or 100 */
> > +     return min(ret[2] / 50, KBD_BACKLIGHT_MAX);
> > +}
>
> ...
>
> > +static bool huawei_wmi_i8042_filter(unsigned char data, unsigned char =
str,
> > +                                 struct serio *port, void *context)
> > +{
> > +     struct huawei_wmi *huawei =3D context;
>
> > +     static bool extended;
>
> I was almost about to comment the below conditional, but now I see it's s=
tatic.
> For better maintenance move it outside of the function and name in the gl=
obal
> namespace like huawei_wmi_i8042_extended.

Agreed that it should not be a static in the function. Would a member
of struct huawei_wmi be fine with you as well? The filter already gets
that struct as its context, and the flag would then be reset when the
driver is bound again, which was the second point of the Sashiko review.

All other comments on this patch and on 1/5 and 5/5 are clear, I'll
apply them in v2 (with the Kconfig help text as a list in a separate
patch before this one).

v2 will be smaller: this patch needs a rebase onto Cian Ruane's keyboard
backlight patch that is in for-next now, and 3/5 and 4/5 will most
likely be dropped. Details in my reply to Eren on the cover letter.

Thanks,
Christoph

>
> > +
> > +     if (str & I8042_STR_AUXDATA)
> > +             return false;
> > +
> > +     if (data =3D=3D 0xe0) {
> > +             extended =3D true;
> > +             return true;
> > +     }
>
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
> --
> With Best Regards,
> Andy Shevchenko
>
>
