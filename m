Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030533;
	b=UjF6JrI5g9gWI9Vv3k5LaJbXFcHgIMnAyyXv/9JqmLNOPoLEeMnQ3rskX2YlXhiHKda2
	 VRGffkVT1WTf0vvAoxAtKg37sx/esnTbR0/VhBNJfLjnQ9n57FiP+UTi+JtUW0ZEtrQ0u
	 rPEKAD7gyMipJRrCKvqqhBbeanfJ1ngSx1jHLFGLWGhfdHOlZqVGEdtF+hHMQdUItqHZX
	 zA0Io0FII7Fz0CuMvUEpTYgMFOW5GaaX+DijMwAo4Ul/6Yd2JwGpJM5Ct2rG+rWgmpaNl
	 1Q+AVPU0KeQ3fxehHJpc0p9x0vEpcVwbMqknSrBuiEIKR8/VzlL92/2J524j+B3NfRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=dztQcYyV2TiCCAZ0/viGQga576KGjcIEpVmrgCF4heA=;
	b=h3szGMAqRW7mAzjB2HsAy3ocM/YeSiL6CfbAPcU6xFrkp2FA3CM33oF55BcmOc9JJQOA
	 X9UsW3Q543rBGdZsNjmuCjm2xSKJPO4fYS7dzuWhYiCIIbf7w1DUW2ZUPoIylxuizdkOw
	 9JI8bbfj0z/XGTPSnx6N2XP/lHYE14odjZZzYl9Xk2qc71/igCJELuGA4dXhyuwVXhvHx
	 Kz7o98+m5IdGFVXzrywEBea/g1j5S8BZXzcqXx2ixW6JqYVjQGZAxMWGxvc6i2zcFQsiD
	 lKIZcXdrfTUEFZ/KrXKNWyXYZZZx+mlKHV9IpWHRHSOll9czGR+C0ikFXWWtrstzczw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajtasMgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28059606A31C
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 09:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28059606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajtasMgn
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdadf7e248aso4539215a12.3
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 01:22:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796030532; cv=none;
        d=google.com; s=arc-20260327;
        b=oidLSMJFPz4gX3gLn30hRfJ0aE5YUSrGvBrUosG1GImPFtcD+g6FwF/zLdZzJIjol1
         NPCH9GXwKQXDeaIWqwVLFPn3gOFjTLv9SOdxNoSHoygI9IdKueth6GssuZu5t8UhQ33Z
         Z2/bY8hLHAvrNlc8Pt+g28huEQwvjNYkuC++bCYbd8Eocui2mxQb0fca2oLBzuXq/phT
         VNhgfucxr3E8j1jbtdtGwGQCiuAotGMnSHWUi+pLRMKYJSXNXZTDI374nYUH5axZHPbe
         xv9wj9xV+3XN3/CR/rtXC8YMSBeCBHxmK3f6rpP+ZB/AE64AMSb0U3HhkzVfF56xiHOK
         hVmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=dztQcYyV2TiCCAZ0/viGQga576KGjcIEpVmrgCF4heA=;
        fh=NHVnxplLFskBSv+Ymj8thpLZBbLyxe5EWWvcjTOf/xw=;
        b=jZ0ILGkL99xm1xBXO0/ncsQxfgXPtJ/8+Q87CN0rehnGbzbDUnPJk8VdP85gW1yiPI
         EhbHQw5zZC2HBsUtvHvHufUpAdMX6p3j+Irb0nrUBrpYwDSA7l7bIjHM5v9PweVasjeV
         K95ZwrmsyyT+atUE7t+BVB4w7rcoWTbw+ki5gsI+WJISnHtwLnB6YStgUFT3yKd3M27y
         tdgokbEQPwiNXL2/HUE1MfFCeccfyz+K5wUNJ8kri/dN1p9MrNQWqF7zOmSFCiyqGRKC
         6m6juY5LNMZi3ycTb74VeYQoFaFVrO9rJrgCqmouXxudy+iqaQUIlt96N2BeIzHxWCZj
         0LYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796030532; x=1796635332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dztQcYyV2TiCCAZ0/viGQga576KGjcIEpVmrgCF4heA=;
        b=ajtasMgnSkfc0o7VRp/GBibHg9XHFS8AhT/Cmc07qcI2/COxNi6+ic4HZTy7L3WOqY
         nqzqerU5DLn2qGUbATHynH/XeBuy1++vX9XJMU7K+fBsD5vTB8lGYKh+aWbD5z9EDxjx
         6En0411mTUV2jpH/akxjIWIlZ7O5Yk/5YKbQK93Bb007sBb5i7swCRfNqPOnqpUgSTdO
         7512cpqxLc4xpnv5kx8qah2/Mfy4sN3P3IYn5ZrlUOyT3/4EZ9xBy9T2DFIIZu6HXtqs
         hK/gIKahO83XZo8h5G9blVbzOYNSuAiFzdgIELnDFaXOrD4C/e7bJfBmPpTwIIXscJ85
         Lf/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030532; x=1796635332;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dztQcYyV2TiCCAZ0/viGQga576KGjcIEpVmrgCF4heA=;
        b=O7CK1NCLleP0GqEVW34h16ctW1ZfaedkfSdgaVrbGCiptPnaAxwiXgRemS77h7Naep
         wFyCxwq3Xp2YKF9koowEZj1OX2DGwIUZm8QaRLNcXHeDaqYbbeIcCvSEUnAOPJD8ebTw
         y0S4xBhpzhmKjEehcVyHs6KkqpzLVuurzVH7UIsDj+9oJh/yaMKt3GcJehesC0881r3P
         1ik2a+w28YTM7rGHBZCAIoSNaA6dxAo1IZBj/K9Mg16faURRvqyW/S51d4GU0GzqmVLD
         TADLnvP0ElCQFMERMxKa+H0vrIrsUKVxLuLXlAp0T3cr44oTCLEnWHi2ON5VjpBjy3B2
         UBkQ==
X-Gm-Message-State: APuU4Z+NUiK3QuGQY7y4CghZO9JAYqyYU1IpZV0jti+X2mQM9kL1EK3T
	NSjc8Zsw/0HbCIIgRjGSiD5qT/Vpl4faEtdSn3NUJA3r2tPfZ4iwwg/IeVS8Hyl9fhRVJDlQwWz
	c7gVx0Uda7RDIW2/u72tRo2RyYYW7Jd0aCSeKlHDV5g==
X-Gm-Gg: AZFdTZeaB/rJr/YLmL9dliVIWutd9swNaSoqAWO+vuCeVp9jnquwpQJ4SD70MMy5aig
	qZOfXEdeGV0Z0X82+DYp9Vht54N1URJEC2FPlVpEaKsuGydIRsEw4RvJWdUi1CWshlIc/y17cvy
	78J9vcLpnkU08d32tg+nwnwmoMDfAXoxNXprNgIUcGUTIKHzZIPeBQtUVL/FrYd56u+A4cw485H
	+FE5tFXZBDsWY78nD1Ap9lRcMNgbjpiSu7KD7K61/xHPMj/T0ZKAYPxmA6i6JrKNxmZLpFZJhoG
	/pBZz48cXqdXZhW5m/+KMDACqP5tfr0h69IewdDjeiZDoeXMXXOcHiMLV2AykwRit4KAbPcOfk1
	XB349DrsKPfF9aeLVNR/C7e2MlQnClBdeMA7WlHAoUCB17c6SMaRVWogKzOcG3saBa0qnfVsUQi
	t4
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id
 98e67ed59e1d1-3b41c7b5de2mr28508507a91.7.1796030532354; Mon, 30 Nov 2026
 01:22:12 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128200952.2935-1-jdenheijer74@gmail.com> <20261128200952.2935-4-jdenheijer74@gmail.com>
In-Reply-To: <20261128200952.2935-4-jdenheijer74@gmail.com>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Mon, 30 Nov 2026 10:22:01 +0100
X-Gm-Features: Aa3M54rC_GfwReybaOQam-Sy0yrj9GwT9A2H-dOPKUnzytR6EL5sSg2kyRaifog
Message-ID: <CAB95QAR8K63Dj1CyPuqLQxLbXmNXo0vDCRb1xuhkL2eV-DR4og@mail.gmail.com>
Subject: Re: [RFC PATCH v3 3/3] hwmon: (asus-ec-sensors) add MAXIMUS XI HERO
 EXT thermistors
To: John den Heijer <jdenheijer74@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi!

On Sat, 28 Nov 2026 at 21:12, John den Heijer <jdenheijer74@gmail.com> wrote:
>
> BIOS 2004 maps the three optional Fan Extension Card thermistors to EC
> bank-0 registers 0x60, 0x61 and 0x62. Its getter writes 0x68=0x07
> immediately before each read.
>
> Reproduce that sequence only for the opted-in non-WiFi XI HERO and
> return -ENODATA for firmware-invalid values. The bit-level meaning of
> 0x68 is not established.
>
> Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> ---
>  drivers/hwmon/asus-ec-sensors.c | 27 ++++++++++++++++++++++++++-
>  1 file changed, 26 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/hwmon/asus-ec-sensors.c b/drivers/hwmon/asus-ec-sensors.c
> index d9a42b26c..2f2cc6ef3 100644
> --- a/drivers/hwmon/asus-ec-sensors.c
> +++ b/drivers/hwmon/asus-ec-sensors.c
> @@ -49,6 +49,8 @@ static bool enable_ext_fan;
>  #define ASUS_EC_EXT_FAN_RPM_MIN        0xa5
>  #define ASUS_EC_EXT_FAN_ENABLE_REGISTER        0xd4
>  #define ASUS_EC_EXT_FAN_CHANNEL_REGISTER       0x89
> +#define ASUS_EC_EXT_TEMP_PREPARE_REGISTER      0x68
> +#define ASUS_EC_EXT_TEMP_PREPARE_VALUE 0x07
>  #define SENSOR_LABEL_LEN       16
>
>  /*
> @@ -413,6 +415,13 @@ static const struct ec_sensor_info sensors_family_intel_300[] = {
>         [ec_sensor_temp_t_sensor] =
>                 EC_SENSOR("T_Sensor", hwmon_temp, 1, 0x00, 0x3d),
>         [ec_sensor_temp_vrm] = EC_SENSOR("VRM", hwmon_temp, 1, 0x00, 0x3e),
> +       /* BIOS 2004 properties 0x06030032, 0x06030034, 0x06030036 */
> +       [ec_sensor_temp_sensor_extra_1] =
> +               EC_SENSOR("EXT_Sensor1", hwmon_temp, 1, 0x00, 0x60),
> +       [ec_sensor_temp_sensor_extra_2] =
> +               EC_SENSOR("EXT_Sensor2", hwmon_temp, 1, 0x00, 0x61),
> +       [ec_sensor_temp_sensor_extra_3] =
> +               EC_SENSOR("EXT_Sensor3", hwmon_temp, 1, 0x00, 0x62),
>         [ec_sensor_fan_cpu_opt] =
>                 EC_SENSOR("CPU_Opt", hwmon_fan, 2, 0x00, 0xb0),
>         [ec_sensor_fan_vrm_hs] = EC_SENSOR("VRM HS", hwmon_fan, 2, 0x00, 0xb2),
> @@ -1411,6 +1420,15 @@ static int asus_ec_block_read(const struct device *dev,
>                                 if (status)
>                                         goto restore_select;
>                         }
> +                       /* BIOS 2004 performs this write before each EXT probe read. */
> +                       if (ec->ext_fan_enabled && !bank &&
> +                           register_index(ec->registers[ireg]) >= 0x60 &&
> +                           register_index(ec->registers[ireg]) <= 0x62) {
> +                               status = ec_write(ASUS_EC_EXT_TEMP_PREPARE_REGISTER,
> +                                                 ASUS_EC_EXT_TEMP_PREPARE_VALUE);
> +                               if (status)
> +                                       goto restore_select;
> +                       }
>                         status = ec_read(register_index(ec->registers[ireg]),
>                                          ec->read_buffer + ireg);
>                         if (status)
> @@ -1564,6 +1582,10 @@ static int asus_ec_hwmon_read(struct device *dev, enum hwmon_sensor_types type,
>             ec_sensor <= ec_sensor_fan_ext_3 && value < ASUS_EC_EXT_FAN_RPM_MIN)
>                 value = 0;
>         if (sensor_info->type == hwmon_temp) {
> +               if (state->ext_fan_enabled &&
> +                   ec_sensor >= ec_sensor_temp_sensor_extra_1 &&
> +                   ec_sensor <= ec_sensor_temp_sensor_extra_3 && value < -50)
Have you tried `temperature_blank_values`?
> +                       return -ENODATA;
>                 if ((environment_temp_sensors & BIT(ec_sensor)) &&
>                     is_blank_temperature_value(value))
>                         return -ENODATA;
> @@ -1665,7 +1687,10 @@ static int asus_ec_probe(struct platform_device *pdev)
>                                    enable_ext_fan;
>         if (ec_data->ext_fan_enabled)
>                 ec_data->sensor_mask |= SENSOR_FAN_EXT_1 |
> -                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3;
> +                                       SENSOR_FAN_EXT_2 | SENSOR_FAN_EXT_3 |
> +                                       SENSOR_TEMP_SENSOR_EXTRA_1 |
> +                                       SENSOR_TEMP_SENSOR_EXTRA_2 |
> +                                       SENSOR_TEMP_SENSOR_EXTRA_3;
>
>         switch (ec_data->board_info->family) {
>         case family_amd_400_series:
> --
> 2.54.0 (Apple Git-157)
>

Cheers,
Eugene
