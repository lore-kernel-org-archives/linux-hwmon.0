Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034484;
	b=in1TzJoqvtAx6svKshe1PecUTfFNe4L9YfnKB70/FkuUJu1zLJAln/p8ZZj4PuWDFZmR
	 MBqqI1jrcMciZf+tAdwP9CMYAiMZo4ELVon/NFvmgkQU7XL4+BUf+jmLFTZMiuHcggdID
	 H7YuCG1RVU2vJ+aMBAMkPW3sYL2JZRIBQOCE3e4327UpwhVvPflbvf/IOQuxCtKMjmZhb
	 jw6tXj0DA3HlxAlL97MVaIOuqm00qKHWcwIclId8vH4GRDc76kVih+KIeOehxT+vZnr/S
	 6IFwjMRrwU8c7XehvGJ+8OK6YDEkspmVAsjLlPAJULonWCjGbsoU6FLpGkNSlHNKCUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=FmEj1EHUBFqEXSHupW/P9kW/XUhObBaeAVtRI8dHoMs=;
	b=YjLcKSco24pW2vmvIuQUGsDO3z22zcgmOJo8uvso1YIa2wJLlZz6uNurrM90nQwJc8PP
	 YCFo+6i5cNiAm0+S38N1nOuuedRG0dYNsa8Oc97N/Tr/Z0UFYsTBaMN3XHwj1is5YlHBv
	 0Gj8a2qQ4ZZMzs6/JqR4VxdsM4NMlv8rCAPHihIvGlRTLMsXhV9pEAy8uwoiJ3aJpAPlS
	 RS5+hdOx+bNB41Xu28mNHtHNf7I7zAyj7svYPCJo4kAXw4OkrXV3PNeWusvp9932S1snc
	 gY7KzFvP0Bi2SYarzs+PNSq7al5Lcsr7KE4qAqUNOOJHvI2Z2mk7ra+0CzhxbqwPnbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXdwV2j6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F5E606A330
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 10:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F5E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXdwV2j6
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-945e6d9ceeaso888065285a.0
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 02:28:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796034483; cv=none;
        d=google.com; s=arc-20260327;
        b=BcCqbrXvtXs0ogIBFr7OGg68xRAL6+60Rfzinqj06yCyXNS99pvGXMNnMVbVLLVEt0
         IpuL2RgLWo7Tbn2HN4cSvVvGg6FgGKp+IEE4sngRyxV+0yci9qgu3m5jmn0ZkKUIS+sS
         xPvEhQWqOAAFn9/r2N0exnUPrLUPGzrWn2Z93ma76S04Wbdu97L9Y8d5k57DwL7ti4q2
         6LgV8yh5Q2lyyJmXEj8Ja1W3plB1av8O5jdqUXHMXQMhbxrfajGfTuEEiBt4t7ZH5kf8
         uTTaVDhCV7S4DTTnMaVerc6VmCALcbREydWfLEEr1M9m+E+VtOxCvJUVvRtL/ff5jLcY
         dlwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=FmEj1EHUBFqEXSHupW/P9kW/XUhObBaeAVtRI8dHoMs=;
        fh=XEbE5H6+jI6LW7jZwvNq8HnlggKlr9zL/2DstZ/ifSo=;
        b=mRjw7Un9VrlXfmeWR8NtDjahZVo8X/NZQOQl0FEkHUWi2iY7zRSbrS7AqRTaw2MoOt
         bZzXBTAWX/bE51tLmKDfTL+pKUcC/zP7x3vaQr2zwJSh2+scTlftvSZqrvA5ch7rXadZ
         mTsKCEvs4oaTXsUzWBex8Mtd+/ZvHqSOuLlTHMPI91Bfg0YBmdac5qgFvjkPUs8CKX+8
         dYhkv86cvBHf0V1rxlSu+dt9w7MQgMqlLJMWGlfYIO6hC5h/FC9toGWkLSAhr12LTE+A
         b2jgGt/eZOtmqHviEs1vnVEjsc1mB6UY5AvskHgs/cPu0B/7bvfhlzd4ZEPXrgWWeHCz
         L96Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796034483; x=1796639283; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmEj1EHUBFqEXSHupW/P9kW/XUhObBaeAVtRI8dHoMs=;
        b=iXdwV2j6a6+uJ0ZYfCvjQngBDlda0p5HL2tkYJwJqHviHVepvp5ptzcbknMVHWn9fv
         QnAWkFvLxEKcFbv0s+WPPml8BVUrQYKnpyTRX4zIvGRn+ptwlOrqoyK4nD4/PO4s3Tm/
         RBhKkmwk2/nE3vOhZOTzNsax5jTX0S2IotwrUAIqsD5zkSsj10zTAApEFoR3nMhB1TI8
         wYlKcE8P5M98kL3vMzNM1c2n57SNYCyLtMXI0337FpDzrBjzoMR7YqueL91hjBO3IE5/
         p3uTk/tsyHmZtUpCscqwiXuQYzuLAL6jSYtKcNySSHUBEV/0m0uknx88+cGo2VInQWIL
         8o4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796034483; x=1796639283;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmEj1EHUBFqEXSHupW/P9kW/XUhObBaeAVtRI8dHoMs=;
        b=LC804d4epukS5YLht/DcMWp+KFxgZp5n1vo4McaiVrECB6St1b2EexdWpPtEa/BLe1
         fha4eLSw/rbd0uHBjeEbu55/rAzTmeZJd0nM+ui7WvYi8ggZO5EfX6iwg8iZ5tDX5P9b
         FThWfW2x15L02vwrkWxDP0hyumXuVQ+hwgFpIaXGK7YZlJ9ZZH8XQYeAUSp3p0YOQBSZ
         S8Um7pcfhZPI54if9BEQq5cJsFUKwl8O2FqsgT/ogunLyGFjFV96Elsk967NigNHE9Jt
         Z/fEsPlqgam13CGukWUByDNaFBfoq9iRrK5nbFt3ca5m86m3orCejrSX8/tIL7j+QQ4d
         PSdQ==
X-Gm-Message-State: APuU4Z/nw0H+Uq/zwKXm1O25SUcgbjhFMNO/zcyktjqWo5MDW7hv6f6J
	uiJJbNBDz/zSVHfJVLmqiYYD3AVaQmkPNuiCmjfFE5WcgXHHtDY4sefh9w6N/d7PVYTHeGpIboy
	iTDJlZnrY0+NSs04e0DuBFhEApElBiEHpRg==
X-Gm-Gg: AZFdTZfNMyASSRothxSr0lMxixXwwM1ecrOIKGxare5bC+0ReE2wVhnfvMQLTLnZoeg
	PfCtRDBHwR0Ltw2VBLatOCPvqdCPmyEPKWb9Hafhpo6tTj4GJ4x3HMm5qoKGjbRaoYDaDtMAYRm
	CMvwnIfkNEzs97Ub1t64mN/BmekX7re4RCIsaaYQtwnyOQMMs8yx9XO0v4HA+Bl59F6ZkQ6TdKj
	v2uJJWGOjsfjOt2IudDAPEHnwIFsSehEbeSWFURo60wFzccAWEduKp5lHUtD41Y6s7/aK8/XBT/
	ppzZ5ErJrIve3K5ZXqyFpNdTBYSk5Ew+U3kLvRrSxH32W+ouyDSW1au/i0iRi7/WcMIIn3BknZq
	inptMFrQQo3RUTa8OHI+9PPg71mrnvb3f6ELelQ==
X-Received: by 2002:a05:620a:f15:b0:949:73f3:83c with SMTP id
 af79cd13be357-949ba966a5bmr6016796685a.21.1796034483222; Mon, 30 Nov 2026
 02:28:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:28:02 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:25:24 -0500
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: John den Heijer <jdenheijer74@gmail.com>
In-Reply-To: <CAB95QAR8K63Dj1CyPuqLQxLbXmNXo0vDCRb1xuhkL2eV-DR4og@mail.gmail.com>
References: <20261128200952.2935-1-jdenheijer74@gmail.com> <20261128200952.2935-4-jdenheijer74@gmail.com>
 <CAB95QAR8K63Dj1CyPuqLQxLbXmNXo0vDCRb1xuhkL2eV-DR4og@mail.gmail.com>
Date: Mon, 30 Nov 2026 05:28:02 -0500
X-Gm-Features: Aa3M54qQLMTRdHYMCgt1keMADMQqEXfItr2Z0VvIgJ-mspJPVLAwlLaVjBDcCC0
Message-ID: <CAP-m2G5WVvhN9Q3_QVobJvFrt7g8co9HVxUOyJca_JeXy6HdEw@mail.gmail.com>
Subject: Re: [RFC PATCH v3 3/3] hwmon: (asus-ec-sensors) add MAXIMUS XI HERO
 EXT thermistors
To: Eugene Shalygin <eugene.shalygin@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi Eugene,

> Have you tried `temperature_blank_values`?

Yes, I checked it on the v3 base. All three EXT thermistors are
already in environment_temp_sensors. The common check catches -62,
-60 and -40, including the explicit BIOS sentinel 0xd8 (-40).

The remaining difference is a range check. The BIOS 2004 getter
(PEbiosinterfaceDXE, RVAs 0x46a2..0x46d3) also treats every signed
byte below -50 as invalid. For example, 0xcd (-51) is invalid but
is absent from the common list; 0xce (-50) is valid.

I compared all 256 possible input bytes for each EXT channel in a
host-side check. The common list alone misses 76 byte values that
the BIOS rejects. The v3 range check plus the common list matches
all 256. This was a software comparison; I haven't measured which
code a disconnected probe produces. I'd keep the common list as it
is and scope the extra range check to the XI HERO EXT thermistors.

Thanks,
John

On Mon, 30 Nov 2026 10:22:01 +0100, Eugene Shalygin
<eugene.shalygin@gmail.com> wrote:
> Hi!
>
> On Sat, 28 Nov 2026 at 21:12, John den Heijer <jdenheijer74@gmail.com> wrote:
> >
> > BIOS 2004 maps the three optional Fan Extension Card thermistors to EC
> > bank-0 registers 0x60, 0x61 and 0x62. Its getter writes 0x68=0x07
> > immediately before each read.
> >
> > Reproduce that sequence only for the opted-in non-WiFi XI HERO and
> > return -ENODATA for firmware-invalid values. The bit-level meaning of
> > 0x68 is not established.
> >
> > Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> > ---
> >  drivers/hwmon/asus-ec-sensors.c | 27 ++++++++++++++++++++++++++-
> >  1 file changed, 26 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> > index d9a42b26c..2f2cc6ef3 100644
> > --- a/drivers/hwmon/asus-ec-sensors.c
> > +++ b/drivers/hwmon/asus-ec-sensors.c
> > @@ -49,6 +49,8 @@ static bool enable_ext_fan;
> >  #define ASUS_EC_EXT_FAN_RPM_MIN        0xa5
> >  #define ASUS_EC_EXT_FAN_ENABLE_REGISTER        0xd4
> >  #define ASUS_EC_EXT_FAN_CHANNEL_REGISTER       0x89
> > +#define ASUS_EC_EXT_TEMP_PREPARE_REGISTER      0x68
> > +#define ASUS_EC_EXT_TEMP_PREPARE_VALUE 0x07
> >  #define SENSOR_LABEL_LEN       16
> >
> >  /*
> > @@ -413,6 +415,13 @@ static const struct ec_sensor_info sensors_family_intel_300[] = {
> >         [ec_sensor_temp_t_sensor] =
> >                 EC_SENSOR("T_Sensor", hwmon_temp, 1, 0x00, 0x3d),
> >         [ec_sensor_temp_vrm] = EC_SENSOR("VRM", hwmon_temp, 1, 0x00, 0x3e),
> > +       /* BIOS 2004 properties 0x06030032, 0x06030034, 0x06030036 */
> > +       [ec_sensor_temp_sensor_extra_1] =
> > +               EC_SENSOR("EXT_Sensor1", hwmon_temp, 1, 0x00, 0x60),
> > +       [ec_sensor_temp_sensor_extra_2] =
> > +               EC_SENSOR("EXT_Sensor2", hwmon_temp, 1, 0x00, 0x61),
> > +       [ec_sensor_temp_sensor_extra_3] =
> > +               EC_SENSOR("EXT_Sensor3", hwmon_temp, 1, 0x00, 0x62),
> >         [ec_sensor_fan_cpu_opt] =
> >                 EC_SENSOR("CPU_Opt", hwmon_fan, 2, 0x00, 0xb0),
> >         [ec_sensor_fan_vrm_hs] = EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
> > @@ -1411,6 +1420,15 @@ static int asus_ec_block_read(const struct device *dev,
> >                                 if (status)
> >                                         goto restore_select;
> >                         }
> > +                       /* BIOS 2004 performs this write before each EXT probe read. */
> > +                       if (ec->ext_fan_enabled && !bank &&
> > +                           register_index(ec->registers[ireg]) >= 0x60 &&
> > +                           register_index(ec->registers[ireg]) <= 0x62) {
> > +                               status = ec_write(ASUS_EC_EXT_TEMP_PREPARE_REGISTER,
> > +                                                 ASUS_EC_EXT_TEMP_PREPARE_VALUE);
> > +                               if (status)
> > +                                       goto restore_select;
> > +                       }
> >                         status = ec_read(register_index(ec->registers[ireg]),
> >                                          ec->read_buffer + ireg);
> >                         if (status)
> > @@ -1564,6 +1582,10 @@ static int asus_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
> >             ec_sensor <= ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
> >                 value = 0;
> >         if (sensor_info->type == hwmon_temp) {
> > +               if (state->ext_fan_enabled &&
> > +                   ec_sensor >= ec_sensor_temp_sensor_extra_1 &&
> > +                   ec_sensor <= ec_sensor_temp_sensor_extra_3 && value < -50)
> Have you tried `temperature_blank_values`?
> > +                       return -ENODATA;
> >                 if ((environment_temp_sensors & BIT(ec_sensor)) &&
> >                     is_blank_temperature_value(value))
> >                         return -ENODATA;
> > @@ -1665,7 +1687,10 @@ static int asus_ec_probe(struct platform_device *pdev)
> >                                    enable_ext_fan;
> >         if (ec_data->ext_fan_enabled)
> >                 ec_data->sensor_mask |= SENSOR_FAN_EXT_1 |
> > -                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
> > +                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3 |
> > +                                       SENSOR_TEMP_SENSOR_EXTRA_1 |
> > +                                       SENSOR_TEMP_SENSOR_EXTRA_2 |
> > +                                       SENSOR_TEMP_SENSOR_EXTRA_3;
> >
> >         switch (ec_data->board_info->family) {
> >         case family_amd_400_series:
> > --
> > 2.54.0 (Apple Git-157)
> >
>
> Cheers,
> Eugene
